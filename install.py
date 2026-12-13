#!/usr/bin/env python3
import argparse
import os
import platform
import pwd
import shutil
import subprocess
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parent
HOME = Path.home()
LOCAL_BIN = HOME / ".local/bin"
SUDO = "" if os.geteuid() == 0 else "sudo "
FONT_URL = "https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.tar.xz"

parser = argparse.ArgumentParser(description="Install packages, dotfiles and tools.")
parser.add_argument("--ai", action="store_true", help="also install AI tools (ollama, open-webui)")
args = parser.parse_args()

if platform.system() == "Darwin":
    OS = "mac"
elif platform.system() == "Linux":
    OS = "wsl" if "microsoft" in platform.release().lower() else "linux"
else:
    sys.exit(f"error: unsupported OS: {platform.system()}")

os.environ["PATH"] = f"{LOCAL_BIN}:/opt/homebrew/bin:{os.environ['PATH']}"


def info(msg):
    print(f"==> {msg}", flush=True)


def sh(cmd):
    if subprocess.run(["bash", "-o", "pipefail", "-c", cmd]).returncode != 0:
        sys.exit(f"error: command failed: {cmd}")


def packages():
    if OS == "mac":
        if not shutil.which("brew"):
            sh('NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"')
        sh("brew install wget tmux starship font-jetbrains-mono-nerd-font")
    else:
        sh(f"{SUDO}apt-get update && {SUDO}apt-get upgrade -y")
        sh(f"{SUDO}apt-get install -y git curl wget zsh vim tmux unzip starship"
           " build-essential ca-certificates fontconfig xz-utils")


def dotfiles():
    src_root = ROOT / "home"
    stamp = time.strftime("%Y%m%d%H%M%S")
    for src in sorted(src_root.rglob("*")):
        dst = HOME / src.relative_to(src_root)
        if src.is_dir() or src.name == ".DS_Store" or (dst.is_symlink() and dst.resolve() == src):
            continue
        if dst.exists() or dst.is_symlink():
            print(f"  backup {dst}")
            dst.rename(f"{dst}.bak.{stamp}")
        print(f"  link   {dst}")
        dst.parent.mkdir(parents=True, exist_ok=True)
        dst.symlink_to(src)


def shell():
    if not pwd.getpwuid(os.getuid()).pw_shell.endswith("/zsh"):
        sh("chsh -s /bin/zsh")


def ohmyzsh():
    """The oh-my-zsh installer is not used because it would rewrite ~/.zshrc and run chsh."""
    plugins = HOME / ".oh-my-zsh/custom/plugins"
    for dest, repo in [
        (HOME / ".oh-my-zsh", "ohmyzsh/ohmyzsh"),
        (plugins / "zsh-autosuggestions", "zsh-users/zsh-autosuggestions"),
        (plugins / "zsh-syntax-highlighting", "zsh-users/zsh-syntax-highlighting"),
    ]:
        if dest.exists():
            sh(f"git -C {dest} pull -q --ff-only")
        else:
            sh(f"git clone -q --depth 1 https://github.com/{repo}.git {dest}")


def font():
    font_dir = HOME / ".local/share/fonts/JetBrainsMonoNerdFont"
    if OS == "linux" and not font_dir.exists():
        sh(f"mkdir -p {font_dir} && curl -fsSL {FONT_URL} | tar -xJ -C {font_dir} && fc-cache -f {font_dir}")


def python_tools():
    sh(f"curl -fsSL https://astral.sh/uv/install.sh | UV_INSTALL_DIR={LOCAL_BIN} UV_NO_MODIFY_PATH=1 sh")
    sh("uv python install --default")
    for tool in ["ruff", "ipython", "pre-commit"]:
        sh(f"uv tool install --upgrade {tool}")


def ai_tools():
    if OS == "mac":
        sh("brew install ollama && brew services start ollama")
    elif not shutil.which("ollama"):
        sh(f"{SUDO}apt-get install -y zstd")
        sh("curl -fsSL https://ollama.com/install.sh | sh")
    sh("uv tool install --upgrade --python 3.12 open-webui")


steps = [packages, dotfiles, shell, ohmyzsh, font, python_tools]
if args.ai:
    steps.append(ai_tools)
for step in steps:
    info(step.__name__)
    step()
info("Done. Open a new terminal (or run: exec zsh) to pick up changes.")

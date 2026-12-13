#!/usr/bin/env python3
"""Install local AI tools: Ollama, Open WebUI and a model.

Run by `install.py --ai MODEL`, after the base install, which provides Homebrew
(macOS) and uv. Safe to run again.
"""
import argparse
import os
import platform
import shlex
import shutil
import subprocess
import sys
import time
import urllib.request
from pathlib import Path

LOCAL_BIN = Path.home() / ".local/bin"
SUDO = "" if os.geteuid() == 0 else "sudo "

parser = argparse.ArgumentParser(description="Install Ollama, Open WebUI and a model.")
parser.add_argument("model", help="Ollama model to download, such as qwen3.5:4b")
args = parser.parse_args()

OS = "mac" if platform.system() == "Darwin" else "linux"
os.environ["PATH"] = f"{LOCAL_BIN}:/opt/homebrew/bin:{os.environ['PATH']}"


def info(msg):
    print(f"==> {msg}", flush=True)


def sh(cmd):
    if subprocess.run(["bash", "-o", "pipefail", "-c", cmd]).returncode != 0:
        sys.exit(f"error: command failed: {cmd}")


def ollama():
    if OS == "mac":
        sh("brew install ollama && brew services start ollama")
    elif not shutil.which("ollama"):
        sh(f"{SUDO}apt-get install -y zstd")
        sh("curl -fsSL https://ollama.com/install.sh | sh")


def open_webui():
    sh("uv tool install --upgrade --python 3.12 open-webui")


def ollama_running(wait):
    for _ in range(wait):
        try:
            urllib.request.urlopen("http://127.0.0.1:11434/", timeout=2)
            return True
        except OSError:
            time.sleep(1)
    return False


def model():
    """Pulling needs the Ollama server. It may still be starting after an install,
    and without systemd (some WSL setups) it isn't running at all; then run one
    just for the download."""
    server = None
    if not ollama_running(wait=15):
        server = subprocess.Popen(["ollama", "serve"], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        if not ollama_running(wait=30):
            server.terminate()
            sys.exit("error: the Ollama server did not start")
    try:
        sh(f"ollama pull {shlex.quote(args.model)}")
    finally:
        if server:
            server.terminate()
            server.wait()


for step in [ollama, open_webui, model]:
    info(step.__name__)
    step()

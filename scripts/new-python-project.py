#!/usr/bin/env python3
import shutil
import subprocess
import sys
from pathlib import Path

if len(sys.argv) != 2:
    sys.exit(f"usage: {sys.argv[0]} <project-dir>")
dest = Path(sys.argv[1]).expanduser().absolute()
name, pkg = dest.name, dest.name.lower().replace("-", "_")
if dest.exists():
    sys.exit(f"error: {dest} already exists")
if not shutil.which("uv"):
    sys.exit("error: uv not installed; run install.py first")

shutil.copytree(Path(__file__).resolve().parent.parent / "templates/python", dest)
(dest / "src/__PKG__").rename(dest / "src" / pkg)
for f in dest.rglob("*"):
    if f.is_file():
        f.write_text(f.read_text().replace("__NAME__", name).replace("__PKG__", pkg))
if subprocess.run("git init -q && uv sync", shell=True, cwd=dest).returncode != 0:
    sys.exit("error: project setup failed")
print(f"==> Ready: cd {dest} && uv run {name}")

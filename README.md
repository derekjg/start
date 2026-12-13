# start

Setup scripts and dotfiles for macOS, Ubuntu/Debian, and WSL.

## Install

### macOS

1. Install git: run `git --version` and accept the Xcode Command Line Tools prompt.
2. Clone the repo and run the installer:
   ```sh
   git clone https://github.com/derekjg/start.git ~/code/start
   ~/code/start/install.py
   ```
3. Set your terminal's font to **JetBrainsMono Nerd Font**.
4. Open a new terminal.

### Linux (Ubuntu/Debian)

1. Install git:
   ```sh
   sudo apt install -y git
   ```
2. Clone the repo and run the installer:
   ```sh
   git clone https://github.com/derekjg/start.git ~/code/start
   ~/code/start/install.py
   ```
3. Set your terminal's font to **JetBrainsMono Nerd Font**.
4. Open a new terminal.

### WSL

1. Install git (in the WSL shell):
   ```sh
   sudo apt install -y git
   ```
2. Clone the repo and run the installer:
   ```sh
   git clone https://github.com/derekjg/start.git ~/code/start
   ~/code/start/install.py
   ```
3. Install the font on Windows (in PowerShell):
   ```powershell
   winget install DEVCOM.JetBrainsMonoNerdFont
   ```
   Then choose **JetBrainsMono Nerd Font** in Windows Terminal → Settings → Profile → Appearance.
4. Open a new terminal.

### AI tools (optional)

To also install local AI tools, run the installer with `--ai` and the name of a model to download from the [Ollama library](https://ollama.com/library):

```sh
~/code/start/install.py --ai qwen3.5:4b   # about 3 GB
~/code/start/install.py --ai qwen3.5:9b   # about 7 GB
```

This runs the full installer plus the AI tools. It's safe to run again any time, including after a plain `install.py`: steps that are already done are skipped or brought up to date.

## User guide

### Chat with AI models

Requires the `--ai` install, which also downloads a model. Run:

```sh
robot
```

and open http://localhost:8080. The first time, you create an admin account (it stays on this machine).

## New Python project

`scripts/new-python-project.py` creates a new Python project, ready to run, from the template in `templates/python`. Run it after `install.py`, which installs [uv](https://docs.astral.sh/uv/), the tool the project is built around.

```sh
~/code/start/scripts/new-python-project.py ~/code/my-tool
```

This creates `~/code/my-tool` with:

- a command-line app called `my-tool` (built with [click](https://click.palletsprojects.com/)) in `src/my_tool/main.py`
- a test in `tests/test_main.py` (pytest)
- linting and formatting with ruff, set up in `pyproject.toml`
- Python 3.12, its virtual environment (`.venv`), and all dependencies installed
- a new git repository

The folder name becomes the project and command name. Dashes become underscores in the Python package name (`my-tool` → `my_tool`). The folder must not already exist.

Then work in the project with uv:

```sh
cd ~/code/my-tool
uv run my-tool           # prints "Hello, world!"
uv run my-tool Derek     # prints "Hello, Derek!"
uv run pytest            # run tests
uv run ruff check --fix  # lint
uv run ruff format       # format
uv add requests          # add a dependency
```

Edit `src/my_tool/main.py` to make the command do something useful. The project's own `README.md` lists these commands too.

## What `--ai` installs

- [Ollama](https://ollama.com) runs models locally. It starts as a background service (with `brew services` on macOS, systemd on Linux) and listens only on this machine. The installer downloads the model you name after `--ai`. Models you downloaded earlier are kept; remove one with `ollama rm <model>`. On Linux, the installer skips Ollama if it's already installed; to update it, run `curl -fsSL https://ollama.com/install.sh | sh`.
- [Open WebUI](https://docs.openwebui.com) is a chat interface in the browser for your Ollama models.

`robot` is a shell function that runs `open-webui serve`. It:

- keeps Open WebUI's data (accounts, chats, uploaded files) in `~/.robot`, where updates don't touch it. Start it with `robot` rather than `open-webui serve`, which would use a different data folder.
- listens only on this machine. To reach it from other devices on your network, run `robot --host 0.0.0.0`.
- has Open WebUI use Ollama for document search, so it doesn't download its own model the first time it starts. To search documents you upload, run `ollama pull nomic-embed-text` once.

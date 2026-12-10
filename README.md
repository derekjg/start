# start

Setup scripts and dotfiles for macOS, Ubuntu/Debian, and WSL.

## Install

### macOS

1. Install git: run `git --version` and accept the Xcode Command Line Tools prompt.
2. Clone the repo and run the installer:
   ```sh
   git clone https://github.com/derekjg/start.git ~/code/start
   ~/code/start/install.sh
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
   ~/code/start/install.sh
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
   ~/code/start/install.sh
   ```
3. Install the font on Windows (in PowerShell):
   ```powershell
   winget install DEVCOM.JetBrainsMonoNerdFont
   ```
   Then choose **JetBrainsMono Nerd Font** in Windows Terminal → Settings → Profile → Appearance.
4. Open a new terminal.

## New Python project

`scripts/new-python-project.sh` creates a new Python project, ready to run, from the template in `templates/python`. Run it after `install.sh`, which installs [uv](https://docs.astral.sh/uv/), the tool the project is built around.

```sh
~/code/start/scripts/new-python-project.sh ~/code/my-tool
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

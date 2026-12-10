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

## Notes

The installer runs every step (`packages`, `dotfiles`, `shell`, `ohmyzsh`, `prompt`, `python`) and is safe to re-run.

Put private or machine-specific shell settings in `~/.config/shell/local.sh`.

## New Python project

```sh
~/code/start/scripts/new-python-project.sh ~/code/my-tool
```

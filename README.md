# start

Setup scripts and dotfiles for macOS, Ubuntu/Debian, and WSL.

## Install

1. Install git.
   - **macOS:** run `git --version` and accept the Xcode Command Line Tools prompt.
   - **Linux/WSL:** `sudo apt install -y git`
2. Clone the repo and run the installer:
   ```sh
   git clone https://github.com/derekjg/start.git ~/code/start
   ~/code/start/install.sh
   ```
3. Set your terminal's font to **JetBrainsMono Nerd Font**.
   - **WSL:** install the font on Windows (`winget install DEVCOM.JetBrainsMonoNerdFont`), then choose it in Windows Terminal → Settings → Profile → Appearance.
4. Open a new terminal.

## Notes

The installer runs every step (`packages`, `dotfiles`, `shell`, `ohmyzsh`, `prompt`, `python`) and is safe to re-run.

Put private or machine-specific shell settings in `~/.config/shell/local.sh`.

## New Python project

```sh
~/code/start/scripts/new-python-project.sh ~/code/my-tool
```

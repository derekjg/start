# start

Setup scripts and dotfiles for macOS, Linux, and WSL.

## Install

1. Install git.
   - **macOS:** run `git --version` and accept the Xcode Command Line Tools prompt.
   - **Ubuntu/Debian/WSL:** `sudo apt install -y git`
   - **Fedora:** `sudo dnf install -y git`
   - **Arch:** `sudo pacman -S git`
2. Clone the repo and run the installer:
   ```sh
   git clone https://github.com/derekjg/start.git ~/code/start
   ~/code/start/install.sh
   ```
3. Set your terminal's font to **JetBrainsMono Nerd Font**.
   - **WSL:** install the font on Windows (`winget install DEVCOM.JetBrainsMonoNerdFont`), then choose it in Windows Terminal → Settings → Profile → Appearance.
4. Open a new terminal.

## Install specific steps

```sh
~/code/start/install.sh --list            # show steps
~/code/start/install.sh dotfiles prompt   # run only these
```

Steps: `packages`, `dotfiles`, `shell`, `ohmyzsh`, `prompt`, `python`. Any step can be re-run.

## Options

Use a different Nerd Font:

```sh
NERD_FONT=FiraCode NERD_FONT_CASK=font-fira-code-nerd-font ~/code/start/install.sh prompt
```

Put private or machine-specific shell settings in `~/.config/shell/local.sh`.

## New Python project

```sh
~/code/start/scripts/new-python-project.sh ~/code/my-tool
```

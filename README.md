# start

My dotfiles and setup scripts for a new machine: macOS, Linux (apt/dnf/pacman/zypper), or WSL.

## Quick start

```sh
# Linux/WSL: you may need git first, e.g. `sudo apt install -y git`
# macOS: running `git` prompts you to install the Xcode Command Line Tools
git clone https://github.com/derekjg/start.git ~/code/start
~/code/start/install.sh
```

Run one step or several:

```sh
./install.sh --list
./install.sh dotfiles prompt
```

| Step       | What it does |
|------------|--------------|
| `packages` | Homebrew (macOS), then git, curl, zsh, vim, tmux, build tools |
| `dotfiles` | Symlinks everything in `home/` into `~`. Existing files are moved to `<file>.bak.<timestamp>` |
| `shell`    | Makes zsh the default shell |
| `ohmyzsh`  | [oh-my-zsh](https://ohmyz.sh) with the `zsh-autosuggestions` and `zsh-syntax-highlighting` plugins (re-run to update) |
| `prompt`   | [starship](https://starship.rs) prompt + JetBrainsMono Nerd Font (WSL: prints instructions for installing the font on Windows) |
| `python`   | [uv](https://docs.astral.sh/uv/), latest Python, and `ruff`, `ipython`, `pre-commit` as uv tools |

Every step can be re-run safely.

## Layout

```
install.sh              entry point
scripts/                one script per step, plus lib.sh helpers
home/                   files symlinked into ~
  .zshrc .bashrc .bash_profile .vimrc
  .config/shell/common.sh   shared by bash and zsh: PATH, env, aliases, ssh-agent
  .config/starship.toml
templates/python/       uv project template
```

Because the dotfiles are symlinks, editing `~/.zshrc` edits the file in this repo. Commit the change to keep it.

## Private and per-machine settings

`common.sh` sources `~/.config/shell/local.sh` if it exists. This repo doesn't track that file. Put secrets, work settings, or machine-specific aliases there, or symlink it from a private repo.

## New Python project

```sh
scripts/new-python-project.sh ~/code/my-tool
cd ~/code/my-tool && uv run my-tool
```

This creates a `src/` layout with a click CLI, pytest, ruff, and a `.venv` from `uv sync`.

## Prompt

`home/.config/starship.toml` is a two-line powerline-style prompt:

- **Line 1:** coloured segments for OS icon (plus user@host over ssh), directory, git branch and status, language versions with the active virtualenv, and conda/docker context
- **Line 2:** `❯`, which turns red when the last command failed
- **Right side:** command duration (when ≥2s), background jobs, battery (when low), and the time

A segment only appears when it has something to show. The colours are defined once under `[palettes.start]`, so change them there. Preview edits with `starship explain` or by opening a new shell.

## Changing the font

```sh
NERD_FONT=FiraCode NERD_FONT_CASK=font-fira-code-nerd-font ./install.sh prompt
```

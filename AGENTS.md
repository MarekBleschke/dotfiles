# AGENTS.md

## Overview

Workstation bootstrapping and personal dotfiles managed by [mise](https://mise.jdx.dev/).

## Key commands

- `mise bootstrap` — re-apply symlink mappings and install packages defined in `mise.toml`

## Conventions
- `./bootstrap` installs Homebrew, oh-my-zsh, mise, then runs `mise bootstrap`
- Native APT, Homebrew, and cask packages go in `mise.toml` `[bootstrap.packages]` with an OS restriction.
- Shared CLI and runtime pins go in `mise/config.toml` with both platforms resolved in `mise/mise.lock`.
- Each tool has separate directory for its dotfiles
- Add Mac dotfile mappings to `mise.toml` and Linux dotfile mappings to `linux/workstation.mise.toml`. Keep shared settings in their existing tool directories.
- Define cron jobs in `cron/install.sh` with unique markers and absolute executable paths
- Use `shellcheck` for checking `./bootstrap` file
- Don't write any tests

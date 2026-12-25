# Dotfiles

My personal dotfiles inspired by [Holmans doftiles](https://github.com/holman/dotfiles) and [Omarchy](https://github.com/basecamp/omarchy).


## Stack

- uses [mise](https://mise.jdx.dev/) for workstation bootstrapping and dotfiles management (see [mise.toml](https://github.com/MarekBleschke/dotfiles/blob/new-mise/mise.toml) for config)
- currently using `zsh` + `oh-my-zsh` + `starship` for shell
- use `~/.localrc` if you want something to be sourced but not committed to the repository (e.g., secrets, tokens, private environment variables)
- [bootstrap]() is bootstrapping script which runs basic installs and invokes `mise bootstrap`

## How to use

> [!NOTE]
> [mise.toml](https://github.com/MarekBleschke/dotfiles/blob/new-mise/mise.toml) is configured to use `~/workspace/dotfiles/` as directory for this repo. If you want to change this edit [those lines](https://github.com/MarekBleschke/dotfiles/blob/new-mise/mise.toml#L32-L33) in `mise.toml` before running `./bootrstrap`.

```sh
git clone git@github.com:MarekBleschke/dotfiles.git 
cd dotfiles
./bootstrap
```

## Linux workstation

Run `./linux/apply` as your regular user after installing the workstation packages and mise. The Linux manifest reuses the shared shell, Starship, tmux, and Neovim configuration. It includes a Zsh startup file that runs without Oh My Zsh, plus local copies of LazyVim's writable state files.

The workstation Ansible playbook reads the APT entries in `[bootstrap.packages]`, installs Ruby for the Linux `try` gem, and applies this profile. For a manual install, run `mise bootstrap packages apply --manager apt` from the trusted checkout, then `./linux/apply` and `mise -C "$HOME" install --locked`. The Mac keeps its Homebrew installation of `try`.

## Shared CLI versions

`mise/config.toml` pins the same developer tools on macOS and Ubuntu. `mise/mise.lock` records the macOS ARM64 and Linux x64 builds. After changing a pin, refresh it with `mise lock --platform linux-x64,macos-arm64` from your home directory with the profile applied. Keep the existing lockfile format while the Mac uses mise 2026.11. Zsh makes mise shims available over noninteractive SSH on Linux. Project mise files select the versions needed by each project. Sign in to the agent CLIs on each machine as needed.

### Agent tools

The Mac bootstrap and workstation playbook install the latest Claude Code and Codex CLI with their official installers when needed. Existing native installations and the Mac's Codex Homebrew cask keep their own update paths. The Mac bootstrap also installs Orca Desktop if it is missing. Set Orca’s update behavior under **Settings → General → Updates**. [Claude Code setup](https://code.claude.com/docs/en/setup) · [Codex CLI installation](https://github.com/openai/codex#readme) · [Orca updates](https://orca.dev/docs/install#updates)

The Mac bootstrap and Linux profile also install Skillshare if needed. On a
fresh profile, the bootstrap pulls the personal skills repository and syncs
its skills to Claude Code and Codex. The machine needs Git read access to the
skills repository. Set `SKILLSHARE_SKILLS_REPO` to use a different source.

An existing Skillshare configuration and source checkout are reused as-is.
Use `skillshare status -g` to inspect them and `skillshare pull -g` to update
an existing source when you are ready to reconcile local changes.

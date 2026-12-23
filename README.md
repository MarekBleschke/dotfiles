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

Run `./linux/apply` as your regular user after installing the workstation packages and mise. The Linux manifest reuses the shared shell, Starship, tmux, Neovim, and OpenCode configuration. It includes a Zsh startup file that runs without Oh My Zsh, plus local copies of LazyVim's writable state files.

The workstation Ansible playbook installs the Ubuntu tools and applies a committed revision of this profile. When applying it by hand, run `mise install node aqua:anomalyco/opencode aqua:astral-sh/uv aqua:tree-sitter/tree-sitter` from your home directory. Node and Tree-sitter are used by the shared Neovim setup. Zsh makes mise shims available over noninteractive SSH. Project runtimes are installed from the project's own mise configuration with `mise install`.

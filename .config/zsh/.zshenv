# Read by every zsh. A new Terminal window reads it as ~/.zshenv, a link to
# this file that mac_setup makes. Shells started from another shell (tmux
# panes, Vim, a nested zsh) inherit ZDOTDIR and read it here instead.

# The standard XDG folders. Set explicitly because on macOS some tools only
# use them when these variables exist.
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"
export XDG_CACHE_HOME="$HOME/.cache"

export DOTFILES_DIR="$HOME/.dotfiles"
export WORK_DIR="$HOME/projects"

export EDITOR="vim"
export VISUAL="vim"

export ZDOTDIR="$XDG_CONFIG_HOME/zsh"
# History settings are in $ZDOTDIR/.zshrc: macOS's /etc/zshrc resets them after this file runs.

# Apple Terminal: don't write per-window session files into
# $ZDOTDIR/.zsh_sessions, which is inside this repo. Terminal still restores
# each window's folder; this only drops its "Restored session" line.
export SHELL_SESSIONS_DISABLE=1

# sets English everywhere, so that programs behave predictably. No LC_ALL:
# it would override LANG and every LC_* setting, so none could be changed.
export LANG="en_US.UTF-8"
export LC_CTYPE="en_US.UTF-8" # fixes encoding issue when copying

# Proton Pass as the SSH agent, on Macs where it runs one; elsewhere ssh keeps
# using macOS's own agent
[[ -S $HOME/.ssh/proton-pass-ssh-agent.sock ]] && export SSH_AUTH_SOCK="$HOME/.ssh/proton-pass-ssh-agent.sock"

# ripgrep only reads a config file named by this variable.
export RIPGREP_CONFIG_PATH="$XDG_CONFIG_HOME/rg/ripgreprc"

# This Mac's own settings (DOTFILES_MACHINE, OBSIDIAN_VAULT, ...). The repo
# ignores the file; mac_setup writes it the first time it runs on a Mac.
[[ -r $ZDOTDIR/local.zshenv ]] && source "$ZDOTDIR/local.zshenv"
# brew passes only HOMEBREW_* variables on to the Brewfile, which uses this to
# pick its work or personal part
[[ -n $DOTFILES_MACHINE ]] && export HOMEBREW_DOTFILES_MACHINE=$DOTFILES_MACHINE

# PATH is built in $ZDOTDIR/path.zsh. Login shells load it from .zprofile.
# Other shells load it here, unless HOMEBREW_PREFIX (set by path.zsh) shows
# they inherited the result from a shell that already ran it.
typeset -U path fpath  # keep only the first copy of each entry
[[ -o login || -n $HOMEBREW_PREFIX ]] || source "$ZDOTDIR/path.zsh"


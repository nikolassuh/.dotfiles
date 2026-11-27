# Tool setup for interactive shells: fzf, nvm and pyenv. Homebrew's settings
# are in ~/.config/homebrew/brew.env, and RIPGREP_CONFIG_PATH is in .zshenv.

# fzf: list files with ripgrep (names only, dotfiles included, minus .git and
# anything gitignored) for plain fzf, Vim's :Files, and Ctrl-T.
if command -v rg &> /dev/null; then
  export FZF_DEFAULT_COMMAND='rg --files --hidden --glob "!.git"'
  export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
fi
export FZF_COMPLETION_OPTS='--border --info=inline'
# Ctrl-T (files), Ctrl-R (history), Alt-C (cd) and **<Tab> completion.
if command -v fzf &> /dev/null; then
  source <(fzf --zsh)
fi


# nvm and pyenv each take 70-100 ms to load, which every new shell and tmux
# pane would wait for, so each one loads the first time you run it. Until
# then node, npm and npx come from nvm's default Node, and python and pip
# from pyenv's shims, so those work as usual.
export NVM_DIR="$HOME/.nvm"
if [[ -s $NVM_DIR/nvm.sh ]]; then
  () {
    local v=default bins
    # Follow nvm's default alias through its alias files, e.g.
    # default -> lts/* -> lts/lithium -> v26.13.1
    repeat 5 { [[ -f $NVM_DIR/alias/$v ]] && read -r v < "$NVM_DIR/alias/$v" }
    # That version's newest install, or else the newest Node installed
    bins=("$NVM_DIR"/versions/node/v${v#v}(|.*)/bin(Nn))
    (( $#bins )) || bins=("$NVM_DIR"/versions/node/v*/bin(Nn))
    (( $#bins )) && path=("$bins[-1]" $path)
  }
  nvm() {
    unfunction nvm
    source "$NVM_DIR/nvm.sh"
    [[ -s $NVM_DIR/bash_completion ]] && source "$NVM_DIR/bash_completion"
    nvm "$@"
  }
fi

export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
if command -v pyenv &> /dev/null; then
  path=("$PYENV_ROOT/shims" $path)
  pyenv() {
    unfunction pyenv
    # --no-rehash: pyenv already rebuilds its shims after pyenv install and
    # pip install, so it needn't do that on every load too
    eval "$(command pyenv init - --no-rehash zsh)"
    pyenv "$@"
  }
fi

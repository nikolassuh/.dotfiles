# Tool setup for interactive shells: fzf, nvm and pyenv. Homebrew's settings
# are in ~/.config/homebrew/brew.env, and RIPGREP_CONFIG_PATH is in ~/.zshenv.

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


export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion


export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
command -v pyenv &> /dev/null && eval "$(pyenv init - zsh)"

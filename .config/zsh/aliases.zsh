# using double quotes will evaluate vars once when the alias is set
# using single quotes will evaluate vars on invocation
# $DOTFILES_DIR and $WORK_DIR come from .zshenv, $CONFIGS_DIR from .zshrc.

# existing
alias chmod='chmod -v'
alias chown='chown -v'

alias cp='cp -v'

alias curl='curl --progress-bar --styled-output' # nicer progress bar

alias ln='ln -v'

alias mv='mv -v'

alias mkdir='mkdir -p'

alias rm='rm -v'

alias which='which -a'

# custom
alias dirls='dirs -v'
# 1-20 jump to that entry in dirls. It's cd -N, not +N, because .zshrc sets
# PUSHDMINUS, which swaps the two.
for index ({1..20}) alias "$index"="cd -${index}"; unset index

alias ll='ls -AhlF --color'

alias rmr='rm -R -f -v'

# cd
alias dls='cd $HOME/Downloads'
alias dots='cd $DOTFILES_DIR'
alias work='cd $WORK_DIR'

# python
alias python='python3'

# vim
alias vi='vim -u NORC'  # vim basic (without any config)
alias vrc='vim $CONFIGS_DIR/vim/vimrc'

# zsh
alias als='vim $ZDOTDIR/aliases.zsh'
alias zrc='vim $ZDOTDIR/.zshrc'
alias sozsh='source $ZDOTDIR/.zshrc'

# helpers
alias ip='echo "My IP Address:" && curl ifconfig.me && echo ""'
alias QQ='exit'
alias cpeditorconfig='cp $DOTFILES_DIR/templates/.editorconfig .'

# Login shells only (every new Terminal window). macOS's /etc/zprofile runs
# just before this and calls path_helper, which moves the system folders to
# the front of PATH, so PATH is built here instead of in .zshenv.
source "$ZDOTDIR/path.zsh"

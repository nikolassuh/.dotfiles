# Builds PATH.
#
# Login shells (every new Terminal window) source this from .zprofile, after
# macOS's /etc/zprofile has run path_helper and moved the system folders to
# the front. Other shells source it from .zshenv, unless they inherited PATH
# from a shell that already ran this. `typeset -U` in .zshenv keeps only the
# first copy of each entry, so entries listed earlier win. pyenv puts its
# shims in front of all of this later, in programs.zsh (interactive shells).

# Homebrew: sets PATH, HOMEBREW_PREFIX, MANPATH, INFOPATH, and fpath for the
# completions it installs. Skipped on a fresh Mac until Homebrew is installed.
[[ -x /opt/homebrew/bin/brew ]] && eval "$(/opt/homebrew/bin/brew shellenv zsh)"

# The vault's scripts go after the system folders: they still run by name, but
# a file that syncs into the vault can't shadow a command like git or ls.
path=(
  "$HOME/.local/bin"
  $path  # Homebrew (added just above), then the system folders
  "$HOME/Library/Mobile Documents/iCloud~md~obsidian/Documents/niks-vault/bin"  # Obsidian vault scripts
  /Applications/Obsidian.app/Contents/MacOS  # lets you run Obsidian from the shell
)

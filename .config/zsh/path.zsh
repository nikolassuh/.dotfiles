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

# The vault's scripts ($OBSIDIAN_VAULT/bin, on a Mac with a vault; see
# local.zshenv) go after the system folders: they still run by name, but a
# file that syncs into the vault can't shadow a command like git or ls.
path=(
  "$HOME/.local/bin"
  $path  # Homebrew (added just above), then the system folders
  ${OBSIDIAN_VAULT:+"$OBSIDIAN_VAULT/bin"}  # Obsidian vault scripts
  /Applications/Obsidian.app/Contents/MacOS  # lets you run Obsidian from the shell
)

# DOTFILES_DIR comes from .zshenv. CONFIGS_DIR is used by aliases.zsh.
CONFIGS_DIR="$DOTFILES_DIR/.config"

# comments in interactive mode (useful for copypasting)
setopt INTERACTIVE_COMMENTS

# navigation
setopt AUTO_CD              # Go to folder path without using cd.

setopt AUTO_PUSHD           # Push the old directory onto the stack on cd.
setopt PUSHD_IGNORE_DUPS    # Do not store duplicates in the stack.
setopt PUSHD_SILENT         # Do not print the directory stack after pushd or popd.

setopt CORRECT              # Spelling correction
setopt CDABLE_VARS          # Change directory to a path stored in a variable.
setopt EXTENDED_GLOB        # Use extended globbing syntax.

# Use Git-like -N instead of the default +N (e.g. cd -2 as opposed to cd +2).
setopt PUSHDMINUS

# completion
# TAB⇥ to show a menu of all completion suggestions.
# TAB⇥ a second time to enter the menu.
# TAB⇥ again to circulate through the list, or use the arrow keys.
# ENTER to accept a completion from the menu.
setopt AUTO_MENU
setopt ALWAYS_TO_END  # Move the cursor to the end of the word after accepting a completion.

# history
# Set here rather than in .zshenv: macOS's /etc/zshrc runs in between and
# resets all three. Not exported, so other shells (like bash) don't use them.
# The file lives in ~/.local/state, outside the dotfiles repo.
HISTFILE="${XDG_STATE_HOME:-$HOME/.local/state}/zsh/history"
[[ -d ${HISTFILE:h} ]] || mkdir -p ${HISTFILE:h}
HISTSIZE=50000
SAVEHIST=50000
setopt EXTENDED_HISTORY          # Write the history file in the ':start:elapsed;command' format.
# HIST_IGNORE_ALL_DUPS also covers HIST_IGNORE_DUPS and HIST_EXPIRE_DUPS_FIRST.
setopt HIST_IGNORE_ALL_DUPS      # Delete an old recorded event if a new event is a duplicate.
setopt HIST_FIND_NO_DUPS         # Do not display a previously found event.
setopt HIST_IGNORE_SPACE         # Do not record an event starting with a space.
setopt HIST_REDUCE_BLANKS
setopt HIST_SAVE_NO_DUPS         # Do not write a duplicate event to the history file.
setopt HIST_VERIFY               # Do not execute immediately upon history expansion.
# SHARE_HISTORY also saves each command as soon as it runs; the zsh manual
# says not to combine it with INC_APPEND_HISTORY.
setopt SHARE_HISTORY             # Share history between all sessions.


# The completion cache goes in the cache folder, outside the dotfiles repo.
zcompdump="${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompdump"
[[ -d ${zcompdump:h} ]] || mkdir -p ${zcompdump:h}
autoload -Uz compinit
compinit -d "$zcompdump"
unset zcompdump


CONFIG_FILES=(
  aliases
  prompt_config
  plugins
  programs
  vimify
)
for config_file in "${CONFIG_FILES[@]}"; do
  file="$ZDOTDIR/$config_file.zsh"
  if [[ -f "$file" ]] ; then
    source "$file"
  else
    print "\033[1;33m$file not found\033[0m"
  fi
done

# dotfiles

Config for zsh, git, Vim, tmux, ripgrep, Karabiner-Elements and Homebrew on
macOS. `mac_setup` links it all into place and installs what it needs.

## New Mac

1. Install Apple's Command Line Tools, which include git. A dialog opens;
   wait for it to finish.

   ```bash
   xcode-select --install
   ```

2. Clone this repo to `~/.dotfiles`:

   ```bash
   git clone https://github.com/nikolassuh/.dotfiles.git ~/.dotfiles
   ```

3. Run the setup script. It asks for your password (Homebrew and some apps
   need it) and for the name and email to use for git commits.

   ```bash
   ~/.dotfiles/mac_setup
   ```

   It installs Homebrew and everything in the Brewfile, links the dotfiles
   into `~` and `~/.config` (moving anything already in the way to
   `~/.dotfiles-backup/`), installs nvm with Node LTS and pyenv with
   Python 3.15, installs the Vim plugins and applies the macOS settings.
   Running it again only does what's still missing.

4. Finish by hand (the script prints this list at the end too):
   - System Settings > Privacy & Security: approve Karabiner-Elements' driver
     and give it Input Monitoring.
   - Terminal > Settings > Profiles > Keyboard: turn on "Use Option as Meta
     key".
   - Proton Pass: turn on its SSH agent.
   - Sign in to your apps.
   - Log out and back in so the keyboard settings apply everywhere.

## Day to day

- After installing something with Homebrew, add it to
  `.config/homebrew/Brewfile`. `brew bundle check --global --verbose` lists
  anything missing, and `brew bundle cleanup --global` lists what's installed
  but not in the Brewfile. Keep `--global` even when brew's own hints leave
  it out: without it, brew looks for a Brewfile in the current folder.
- Your git name and email live in `~/.config/git/config.local`, outside the
  repo. Change them there rather than with `git config --global`, which
  would write them into the tracked config.
- In a repo that existed before this setup, run `git init` once to add the
  large-file pre-commit hook.

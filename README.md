# dotfiles

Config for zsh, git, Vim, tmux, ripgrep, Karabiner-Elements and Homebrew on
macOS. `mac_setup` links it all into place and installs what it needs. It's
safe to run again at any time: it only does what's still missing, and never
upgrades anything. The one thing it sets back is a macOS setting from its
list (keyboard, Finder, Dock, hot corner, window tiling, Terminal's profile)
that you've changed in System Settings since, so change those in
`mac_setup` instead.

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

3. Run the setup script:

   ```bash
   ~/.dotfiles/mac_setup
   ```

   The first time, it asks whether this is your work or personal Mac, where
   this Mac's Obsidian vault is (if it has one), and the name and email to use
   for git commits. It also asks for your password when Homebrew and some
   apps install.

   It installs Homebrew and the Brewfile (the shared part plus this Mac's
   part), links the dotfiles into `~` and `~/.config` (moving anything already
   in the way to `~/.dotfiles-backup/`), installs nvm with Node LTS and pyenv
   with the newest Python 3, installs the Vim plugins and applies the macOS
   settings.

4. Finish by hand (the script prints this list at the end too):
   - System Settings > Privacy & Security: approve Karabiner-Elements' driver
     and give it Input Monitoring.
   - Terminal > Settings > Profiles > Clear Dark > Keyboard: turn on "Use
     Option as Meta key".
   - Proton Pass, if this Mac uses it: turn on its SSH agent.
   - Sign in to your apps.
   - Log out and back in so the keyboard and window settings apply
     everywhere.

## Work Mac, where your account isn't an admin

Only Homebrew and the Brewfile need an admin account; everything else runs as
you.

1. `xcode-select --install`, as above. Its installer asks for an admin's name
   and password.
2. Clone the repo, as above.
3. Run `~/.dotfiles/mac_setup` as yourself and answer `work`. It skips the
   Homebrew steps and, at the end, prints the command for the next step.
4. Install Homebrew and the Brewfile as the admin account. `su` asks for that
   account's password:

   ```bash
   su ADMIN-ACCOUNT -c "$HOME/.dotfiles/mac_setup --homebrew"
   ```

5. Run `~/.dotfiles/mac_setup` again as yourself. Now that pyenv is installed,
   it sets up Python too.

Homebrew then belongs to the admin account: you can use everything it
installs, but install or upgrade with `su ADMIN-ACCOUNT -c "brew ..."`. Add
apps for the work Mac to the `work` part of the Brewfile.

## This Mac's settings

`~/.config/zsh/local.zshenv` holds what differs between your Macs:
`DOTFILES_MACHINE` (work or personal, which picks the Brewfile's part) and
`OBSIDIAN_VAULT` (wiki.vim and the vault's scripts use it). `mac_setup`
writes it the first time it runs; the repo ignores it, so edit it freely and
add other variables that only one Mac needs.

## Day to day

- After installing something with Homebrew, add it to
  `.config/homebrew/Brewfile`, in the shared part or this Mac's part.
  `brew bundle check --global --verbose` lists anything missing or outdated,
  and `brew bundle cleanup --global` lists what's installed but not in the
  Brewfile. Keep `--global` even when brew's own hints leave it out: without
  it, brew looks for a Brewfile in the current folder.
- Your git name and email live in `~/.config/git/config.local`, outside the
  repo. Change them there rather than with `git config --global`, which
  would write them into the tracked config.
- In a repo that existed before this setup, run `git init` once to add the
  large-file pre-commit hook.

# Dotfiles

My dotfiles.

## Local

To ensure the dotfiles are sourced correctly, clone this repo **into your home directoy** and run the following command:

```sh
cd $HOME && ln -s -f dotfiles/dotfiles/.* ./
```

This will symlink all of the dotfiles into your home directory.

Run `find -L $HOME -maxdepth 1 -type l -print` to list broken sym links.

Create a directory for git repos:

```sh
mkdir ~/repos
```

## `.config`

```sh
mkdir -p ~/.config/mpv
ln -s -f ~/dotfiles/config/mpv/* ~/.config/mpv/

mkdir -p ~/.config/ghostty
ln -s -f ~/dotfiles/config/ghostty/* ~/.config/ghostty/

# Link only config.toml; the rest of ~/.config/herdr is runtime state (logs, sockets, sessions)
mkdir -p ~/.config/herdr
rm -f ~/.config/herdr/config.toml
ln -s -f ~/dotfiles/config/herdr/config.toml ~/.config/herdr/config.toml
```

## Work

Work-specific stuff can go in `~/.work`. Every file in `~/.work/` is sourced, in alphabetical order, if the directory exists.

## ZLE

ZLE is the **zsh line editor**, and [this post](http://sgeb.io/posts/2014/04/zsh-zle-custom-widgets/) explains how to use it. Used for e.g. `copy-kill-whole-line`, see `dotfiles/.zshrc`.

## To install

- `zsh`
- `ripgrep`
- `fzf`
- `zoxide`
- `tmux`
- `herdr`
- `fd`
- `bat`
- `delta`
- `jq`
- `uv`
- `fnm`
- `mpv`

## Repos

My repos are under:

- https://github.com/kylebebak
- https://github.com/fortana-co

## Multiple SSH keys for GitHub

In `~/.ssh/config`:

```
Host github.com
  HostName github.com
  IdentityFile ~/.ssh/<work_ssh_key>
  IdentitiesOnly yes

# Personal GitHub account
Host github-personal
  HostName github.com
  IdentityFile ~/.ssh/<personal_ssh_key>
  IdentitiesOnly yes
```

Then run something like `git remote set-url origin git@github-personal:kylebebak/dotfiles.git`. This configures `git` to use personal SSH key when interacting with `kylebebak/dotfiles.git`.

## `mpv`

Don't install with `brew`, it includes too much cruft. Install app bundle from https://github.com/mpv-player/mpv/releases, then run `ln -s "/Applications/mpv.app/Contents/MacOS/mpv" ~/.local/bin/mpv` to get the CLI. It must be "unquarantined" via **Privacy & Security** settings.

Remove it from quarantined apps: `xattr -d com.apple.quarantine /Applications/mpv.app`

## `fnm`

```sh
fnm install <version>
fnm default <version>
npm install -g oxlint
```

`fnm`'s `npm` installs things under `${HOME}/.local/share/fnm/aliases/default/bin`. The path should be in `dotfiles/.zprofile`, so it's picked up by all login shells, including GUI apps launched from a login shell, like Sublime.

If we want to use `nvm` instead, here's the path:

```sh
[[ -r ~/.nvm/alias/default ]] && PATH="$HOME/.nvm/versions/node/v$(<~/.nvm/alias/default)/bin:$PATH"
```

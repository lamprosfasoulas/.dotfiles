# dotfiles

## Install

```sh
mkdir -p ~/.config ~/.local/bin ~/.bash_aliases.d ~/.ssh/conf.d
chmod 700 ~/.ssh

cd ~/.dotfiles_new/personal
stow -n -v */   # dry run
stow */         # link all
```

## Common commands

```sh
stow -R */                 # re-link all (after adding/removing files)
stow -R nvim               # re-link one package
stow -D tmux               # remove one package
git pull --ff-only && stow -R */   # update
```

## Notes

- `~/.ssh/config` should contain `Include ~/.ssh/conf.d/*.conf`.

# dotfiles

Personal configuration files. `install.sh` symlinks them into `$HOME`,
backing up any existing file to `~/.dotfiles_backup/<timestamp>/`.

```sh
git clone <repo-url> ~/Repos/dotfiles
~/Repos/dotfiles/install.sh
```

Machine-specific git settings go in `~/.gitconfig.local` (not tracked).
Never commit secrets, shell history, or keys.

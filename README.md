# Dotfiles

My personal Linux configuration files.

## Included

- Kitty
- Neovim / LazyVim
- Starship
- Zsh
- Fastfetch
- mpv

## Structure

```text
dotfiles/
├── kitty/
├── nvim/
├── starship/
├── zsh/
├── fastfetch/
├── mpv/
├── install.sh
├── README.md
└── .gitignore
```

## Automatic Installation

On a fresh machine:

```bash
git clone git@github.com:mdborhan-dev/.dotfiles.git ~/dotfiles
cd ~/dotfiles
chmod +x install.sh
./install.sh
```

The installer creates symlinks from the expected configuration locations to this repository.

## Manual Installation

You can also create the symlinks manually.

### Kitty

```bash
mkdir -p ~/.config
mv ~/.config/kitty ~/.config/kitty.backup 2>/dev/null
ln -s ~/dotfiles/kitty ~/.config/kitty
```

### Neovim / LazyVim

```bash
mkdir -p ~/.config
mv ~/.config/nvim ~/.config/nvim.backup 2>/dev/null
ln -s ~/dotfiles/nvim ~/.config/nvim
```

### Starship

```bash
mkdir -p ~/.config
mv ~/.config/starship.toml ~/.config/starship.toml.backup 2>/dev/null
ln -s ~/dotfiles/starship/starship.toml ~/.config/starship.toml
```

### Fastfetch

```bash
mkdir -p ~/.config
mv ~/.config/fastfetch ~/.config/fastfetch.backup 2>/dev/null
ln -s ~/dotfiles/fastfetch ~/.config/fastfetch
```

> [!NOTE]
> To use ASCII art instead of a PNG, rename config.jsonc.ascii to config.jsonc . To go back to png update your `logo` configuration to set `type` to `kitty-icat` and `source` to `~/.config/fastfetch/rei_clean.txt`:
>
> ```jsonc
> {
>   "logo": {
>     "type": "file-raw",
>     "source": "~/.config/fastfetch/ascii.txt",
>   },
> }
> ```
>
> Also it the fastfetch "png" config works perfectly with konsole, but kitty might have some problems when resizing window (logo get's misplaced). to fix that pres `f5` and logo will get placed correctly again (which will clean and reload your terminal)

### mpv

```bash
mkdir -p ~/.config
mv ~/.config/mpv ~/.config/mpv.backup 2>/dev/null
ln -s ~/dotfiles/mpv ~/.config/mpv
```

### Zsh

```bash
mv ~/.zshrc ~/.zshrc.backup 2>/dev/null
ln -s ~/dotfiles/zsh/.zshrc ~/.zshrc
```

After installing the Zsh configuration:

```bash
exec zsh
```

## Symlink Layout

The repository is the source of truth for the configuration files.

```text
~/.config/kitty         -> ~/dotfiles/kitty
~/.config/nvim          -> ~/dotfiles/nvim
~/.config/starship.toml -> ~/dotfiles/starship/starship.toml
~/.config/fastfetch   -> ~/dotfiles/fastfetch
~/.config/mpv           -> ~/dotfiles/mpv
~/.zshrc                -> ~/dotfiles/zsh/.zshrc
```

## Updating

Because the configuration files are symlinked, editing the files normally also changes the files in the repository.

After making changes:

```bash
cd ~/dotfiles
git status
git add .
git commit -m "Update config"
git push
```

## Notes

Do not commit:

- API keys
- Passwords
- Tokens
- Private keys
- Machine-specific secrets
- Caches
- Temporary files
- Backup files

Machine-specific configuration should be kept outside the repository when possible.

# Dotfiles for VIM/Conky/etc.

## F.A.Q.

Q: What can I find here?  
A: You can find here my settings for VIM/conky/etc. programms

Q: Can I use this for my own purposes?  
A: Of course, you can use it easily

Q: Why do you use separate configs for VIM and NeoVIM instead of using a single file?  
A: There are two main reasons: 
- I wrote [an article](https://habr.com/ru/post/224979/) that explains how to setup Vim for Python development. In addition to it a certain group of developers would like to get an identical setup described in the article. So I kinda restricted in experimenting and changing the original `.vimrc` file
- With NeoVIM I can freely experimenting in the way that I would like. Also NeoVIM has a lot improvements in comparison to the original VIM, so I can get a better development experience when switching between different programming languages and environments

## How to install VIM settings

1) Installing VIM lastest version (skip this step, if already installed):
```bash
sudo add-apt-repository ppa:fcwu-tw/ppa
sudo apt-get update
sudo apt-get install vim
```

2) Install [powerline-fonts](https://github.com/Lokaltog/powerline-fonts) for vim-airline

3) Install Vundle plugin
```bash
git clone https://github.com/gmarik/Vundle.vim.git ~/.vim/bundle/Vundle.vim
```

4) Clone my repository somewhere and copy settings:
```bash
git clone https://github.com/Relrin/dotfiles.git ~/Downloads/dotfiles/
cp -r ~/Downloads/dotfiles/vim/* ~/.vim/
mv ~/Downloads/dotfiles/vim/.vimrc ~/
```

5) Run VIM and enter:
```bash
:PluginInstall
```

6) Restart VIM and get fun ;)

## How to install NeoVIM setting
Built on top of [LazyVim](https://github.com/LazyVim/LazyVim): LazyVim itself is pulled in as a plugin, so the `nvim` directory contains only my own settings and overrides for it (see `nvim/lua/config` and `nvim/lua/plugins`).

1) Install NeoVIM 0.11.2 or newer. Follow the instruction descibed [here](https://github.com/neovim/neovim/blob/master/INSTALL.md)

2) Install [Nerd fonts](https://www.nerdfonts.com/). Just pick any that you like the most. I personally prefer to use Caskaydia Cove Nerd Font.

3) Install [ripgrep](https://github.com/BurntSushi/ripgrep) and [fd](https://github.com/sharkdp/fd)

4) Install [lazygit](https://github.com/jesseduffield/lazygit)

5) Install latest Node.js (for LSP support).

6) Make sure that `git`, `curl`, `tar` and a C compiler are available (required for building the Treesitter parsers). The `tree-sitter` CLI is installed automatically on the first run if it is missing.

7) If you have used the previous version of these settings (or any other NeoVIM configuration), move it away first. The old files don't work with the new setup:
```bash
mv ~/.config/nvim{,.bak}
mv ~/.local/share/nvim{,.bak}
mv ~/.local/state/nvim{,.bak}
mv ~/.cache/nvim{,.bak}
```

8) Clone my repository and copy all the files to the nvim directory:
```bash
git clone https://github.com/Relrin/dotfiles.git ~/Downloads/dotfiles/
mkdir -p ~/.config/nvim
cp -r ~/Downloads/dotfiles/nvim/* ~/.config/nvim/
```

9) Run NeoVIM (just `nvim`, without opening a file) and wait until it finishes installing the plugins, tools and Treesitter parsers.

10) Restart NeoVIM and get fun ;)

Additional language support (LSP, formatters, linters, debuggers) can be enabled at any moment via the `:LazyExtras` command. Run `:checkhealth` or `:LazyHealth` if something doesn't work as expected.

## How to install Sublime Text settings

1) Copy my settings for Sublime Text 3 into settings folder (but first of all don't forget to make a backup of old preferences):
```bash
git clone https://github.com/Relrin/dotfiles.git ~/Downloads/
# for example, Mac OS X using ~/Library/Application Support/Sublime Text 3/Packages/ folder
cd ~/Downloads/
cp -r ~/Downloads/dotfiles/sublime/Packages/* ~/Library/Application Support/Sublime Text 3/Packages/
```

2) Get list of packages from [requirements.txt](https://raw.githubusercontent.com/Relrin/dotfiles/master/sublime/requirements.txt) and install via [PackageControl](https://packagecontrol.io/)

3) Restart Sublime Text 3 and get fun ;)

## Screenshots

VIM:
  ![alt text](https://raw.githubusercontent.com/Relrin/dotfiles/master/screenshots/vim.png)
Sublime Text 3:
  ![alt text](https://raw.githubusercontent.com/Relrin/dotfiles/master/screenshots/sublime.png)

## Useful articles about setting up NeoVIM
- [A working Rust Environment with NeoVIM](https://blog.fyber.space/posts/2019-04-28-rust-environment.html)

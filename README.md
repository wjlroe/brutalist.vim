# brutalist.vim

A low distraction, minimalistic color theme for Vim, in light (`brutalist`) and
dark (`brutalist-dark`) versions. It is a port of
[brutalist-theme](https://git.madhouse-project.org/algernon/brutalist-theme.el)
for Emacs. There is also a
[VS Code version](https://github.com/wjlroe/vscode-brutalist).

## Brutalist

![Vim with the brutalist theme](screenshot.png)

## Brutalist Dark

![Vim with the brutalist-dark theme](screenshot-dark.png)

## Installation

### vim-plug

Add this to your `~/.vimrc` and run `:PlugInstall` in Vim:

    Plug 'wjlroe/brutalist.vim'

### Vundle

Add this to your `~/.vimrc` and run `:PluginInstall` in Vim:

    Plugin 'wjlroe/brutalist.vim'

### Pathogen

    cd ~/.vim/bundle
    git clone https://github.com/wjlroe/brutalist.vim.git

### Manual

    git clone https://github.com/wjlroe/brutalist.vim.git
    mkdir -p ~/.vim/colors
    cp brutalist.vim/colors/*.vim ~/.vim/colors/

## Usage

Add this to your `~/.vimrc`, after any plugin manager lines:

    syntax on
    colorscheme brutalist

For the dark version, use `colorscheme brutalist-dark`.

If your terminal supports 24-bit color, add `set termguicolors` before the
`colorscheme` line to get the exact colors. Without it, Vim uses the nearest of
256 colors.

Italic and underlined text appear only in GUI Vim. Terminals show bold text only.

## Updating the screenshots

Run `scripts/screenshot.sh`. It needs
[ttyd](https://formulae.brew.sh/formula/ttyd) and
[playwright-cli](https://formulae.brew.sh/formula/playwright-cli). It runs Vim
with [scripts/sample.c](scripts/sample.c) open, and writes `screenshot.png` and
`screenshot-dark.png`.

## License

GPL version 3 or later, the same as the Emacs theme that this one is based on.
See [LICENSE](LICENSE).

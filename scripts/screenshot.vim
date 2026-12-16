" Vim settings for scripts/screenshot.sh, which sets g:theme.
set nocompatible termguicolors
set tabstop=4 number cursorline hlsearch laststatus=2 noshowcmd noruler shortmess+=I
syntax on
exec 'colorscheme' g:theme

" Two windows, to show the active and inactive status lines
autocmd VimEnter * vsplit | wincmd l | exec 'normal! 32Gzt' | wincmd h
	\ | let @/ = 'nwords' | call cursor(20, 1) | redraw!

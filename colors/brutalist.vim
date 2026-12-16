" Copyright (C) 2013-2016 Marian Schubert
" Copyright (C) 2018-2023 Gergely Nagy
" Copyright (C) 2019-2026 William Roe
" SPDX-License-Identifier: GPL-3.0-or-later
" Based on https://git.madhouse-project.org/algernon/brutalist-theme.el

set background=light
highlight clear
if exists("syntax_on")
	syntax reset
endif
let g:colors_name="brutalist"

" Colors from https://github.com/wjlroe/vscode-brutalist, as [gui, cterm].
" Vim has no transparency, so see-through colors are mixed with the background.
let s:none = ['NONE', 'NONE']
let s:fg = ['#111111', 233]
let s:dim = ['#585858', 240]
let s:line_nr = ['#696969', 242]
let s:string = ['#0000ff', 21]
let s:error = ['#b53100', 130]
let s:cursor = ['#111111', 233]
let s:border = ['#ddddd8', 253]

let s:bg = ['#fffff8', 231]
let s:bg_dim = ['#eeeee8', 255]
let s:bg_line = ['#ddddd8', 253]
let s:bg_bar = ['#ddddd8', 253]
let s:bg_select = ['#fff1aa', 229]
let s:bg_search = ['#bcf5ba', 157]
let s:bg_match = ['#eeeee8', 255]
" The nearest terminal colors are grey, so these use a green and a red
let s:bg_added = ['#edffec', 194]
let s:bg_added_text = ['#b6f6b4', 157]
let s:bg_removed = ['#fff0ee', 224]

" Terminals get bold only. Italic and underlined text was almost invisible on
" a plain console.
function! s:hi(group, fg, bg, attr) abort
	let l:cterm = a:attr =~# 'bold' ? 'bold' : 'NONE'
	exec 'highlight' a:group
		\ 'guifg=' . a:fg[0] 'ctermfg=' . a:fg[1]
		\ 'guibg=' . a:bg[0] 'ctermbg=' . a:bg[1]
		\ 'gui=' . a:attr 'cterm=' . l:cterm
endfunction

call s:hi('Normal', s:fg, s:bg, 'NONE')

" Syntax groups have no background, so that CursorLine and diff colors show
" behind the text.
call s:hi('Comment', s:dim, s:none, 'italic')
call s:hi('SpecialComment', s:dim, s:none, 'NONE')
call s:hi('Todo', s:dim, s:none, 'bold')
call s:hi('Error', s:error, s:none, 'bold')

call s:hi('Statement', s:fg, s:none, 'bold')
call s:hi('Operator', s:fg, s:none, 'NONE')
call s:hi('StorageClass', s:fg, s:none, 'bold')
call s:hi('Type', s:fg, s:none, 'underline')

call s:hi('PreProc', s:fg, s:none, 'NONE')
call s:hi('Include', s:fg, s:none, 'italic')
call s:hi('Define', s:fg, s:none, 'italic')
call s:hi('Macro', s:fg, s:none, 'italic')
call s:hi('PreCondit', s:fg, s:none, 'italic')

call s:hi('Identifier', s:fg, s:none, 'NONE')
call s:hi('Function', s:fg, s:none, 'NONE')
call s:hi('Special', s:fg, s:none, 'NONE')
call s:hi('Paren', s:fg, s:none, 'NONE')
call s:hi('Constant', s:fg, s:none, 'NONE')
call s:hi('Boolean', s:fg, s:none, 'bold')
call s:hi('String', s:string, s:none, 'NONE')
call s:hi('Character', s:string, s:none, 'NONE')
call s:hi('SpecialChar', s:string, s:none, 'NONE')

call s:hi('Title', s:fg, s:none, 'bold')
call s:hi('Tag', s:fg, s:none, 'underline')
call s:hi('Underlined', s:string, s:none, 'underline')
call s:hi('Added', s:fg, s:none, 'NONE')
call s:hi('Changed', s:fg, s:none, 'NONE')
call s:hi('Removed', s:fg, s:none, 'NONE')

" Language groups that Vim links to a group with the wrong style
call s:hi('rustSigil', s:fg, s:none, 'NONE')
call s:hi('cOperator', s:fg, s:none, 'bold')
call s:hi('javaScriptOperator', s:fg, s:none, 'bold')
call s:hi('pythonOperator', s:fg, s:none, 'bold')
call s:hi('htmlTag', s:fg, s:none, 'bold')
call s:hi('htmlEndTag', s:fg, s:none, 'bold')
call s:hi('htmlArg', s:fg, s:none, 'italic')
call s:hi('cssTagName', s:fg, s:none, 'NONE')
call s:hi('cssProp', s:fg, s:none, 'NONE')
call s:hi('cssImportant', s:fg, s:none, 'bold')
call s:hi('diffFile', s:fg, s:none, 'NONE')
call s:hi('diffLine', s:fg, s:none, 'NONE')
call s:hi('markdownCode', s:fg, s:none, 'italic')
call s:hi('markdownUrl', s:string, s:none, 'underline')
call s:hi('markdownHeadingDelimiter', s:dim, s:none, 'NONE')
call s:hi('markdownListMarker', s:dim, s:none, 'NONE')
call s:hi('markdownBlockquote', s:dim, s:none, 'NONE')
call s:hi('markdownCodeDelimiter', s:dim, s:none, 'NONE')
call s:hi('markdownBoldDelimiter', s:dim, s:none, 'NONE')
call s:hi('markdownItalicDelimiter', s:dim, s:none, 'NONE')

" Editor
call s:hi('Cursor', s:bg, s:cursor, 'NONE')
call s:hi('CursorLine', s:none, s:bg_line, 'NONE')
call s:hi('CursorColumn', s:none, s:bg_line, 'NONE')
call s:hi('ColorColumn', s:none, s:bg_dim, 'NONE')
call s:hi('LineNr', s:line_nr, s:none, 'NONE')
call s:hi('CursorLineNr', s:fg, s:none, 'NONE')
call s:hi('SignColumn', s:fg, s:none, 'NONE')
call s:hi('FoldColumn', s:line_nr, s:none, 'NONE')
call s:hi('Folded', s:dim, s:bg_dim, 'NONE')
call s:hi('NonText', s:line_nr, s:none, 'NONE')
call s:hi('SpecialKey', s:line_nr, s:none, 'NONE')
call s:hi('Conceal', s:dim, s:none, 'NONE')
call s:hi('MatchParen', s:string, s:none, 'bold')
call s:hi('Visual', s:none, s:bg_select, 'NONE')
call s:hi('Search', s:fg, s:bg_search, 'NONE')
call s:hi('IncSearch', s:fg, s:bg_match, 'bold')
call s:hi('CurSearch', s:fg, s:bg_match, 'bold')
call s:hi('QuickFixLine', s:none, s:bg_select, 'NONE')
call s:hi('SpellBad', s:fg, s:none, 'bold')
call s:hi('SpellCap', s:fg, s:none, 'bold')
call s:hi('SpellLocal', s:fg, s:none, 'bold')
call s:hi('SpellRare', s:fg, s:none, 'bold')

" Changed text in a line uses the stronger color, as added text does in VS Code
call s:hi('DiffAdd', s:none, s:bg_added, 'NONE')
call s:hi('DiffChange', s:none, s:bg_added, 'NONE')
call s:hi('DiffText', s:none, s:bg_added_text, 'NONE')
call s:hi('DiffDelete', s:dim, s:bg_removed, 'NONE')

" Windows, menus and messages
call s:hi('StatusLine', s:fg, s:bg_bar, 'bold')
call s:hi('StatusLineNC', s:dim, s:bg_dim, 'NONE')
call s:hi('StatusLineTerm', s:fg, s:bg_bar, 'bold')
call s:hi('StatusLineTermNC', s:dim, s:bg_dim, 'NONE')
call s:hi('VertSplit', s:border, s:none, 'NONE')
call s:hi('TabLine', s:dim, s:none, 'NONE')
call s:hi('TabLineSel', s:fg, s:none, 'bold')
call s:hi('TabLineFill', s:none, s:none, 'NONE')
call s:hi('Pmenu', s:fg, s:bg_dim, 'NONE')
call s:hi('PmenuSel', s:fg, s:bg_select, 'NONE')
call s:hi('PmenuSbar', s:none, s:bg_bar, 'NONE')
call s:hi('PmenuThumb', s:none, s:line_nr, 'NONE')
call s:hi('WildMenu', s:fg, s:bg_select, 'NONE')
call s:hi('Directory', s:fg, s:none, 'bold')
call s:hi('ErrorMsg', s:error, s:none, 'bold')
call s:hi('WarningMsg', s:error, s:none, 'NONE')
call s:hi('ModeMsg', s:fg, s:none, 'bold')
call s:hi('MoreMsg', s:fg, s:none, 'bold')
call s:hi('Question', s:fg, s:none, 'bold')

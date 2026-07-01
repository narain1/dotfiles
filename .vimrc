" Minimal Vim configuration - no plugin manager or packages

" General behavior
set nocompatible
set encoding=utf-8
set background=dark
set mouse=a
set ttyfast
set display+=lastline
set shortmess-=S

" Search
set ignorecase
set smartcase
set incsearch
set hlsearch

" Line numbers
set number
set relativenumber

" Indentation and tabs
set tabstop=8
set softtabstop=0
set shiftwidth=2
set expandtab
set smarttab
set autoindent
set fileformat=unix

" Show whitespace clearly
set list
set listchars=tab:>-,trail:·,extends:>,precedes:<

" Folding
set foldcolumn=1
set foldmethod=indent
set foldlevelstart=99

" File handling
set backupdir=~/vimfiles/tmp,.
set directory=~/vimfiles/tmp,.
set undofile
set undodir=~/vimfiles/tmp,.

" Clipboard, when available
if has('clipboard')
  set clipboard=unnamedplus
endif

" Syntax and filetype support
syntax on
filetype plugin indent on

" Python defaults
let python_highlight_all = 1
augroup python_settings
  autocmd!
  autocmd FileType python setlocal shiftwidth=4 tabstop=4 softtabstop=4 textwidth=119 foldmethod=indent
augroup END

" Cursor shape in capable terminals
if &term =~# 'xterm\|screen\|tmux'
  let &t_SI .= "\e[5 q"
  let &t_EI .= "\e[1 q"
  let &t_ti .= "\e[1 q"
  let &t_te .= "\e[0 q"
endif

" Leader mappings
let mapleader = "\\"
nnoremap <Leader>ve :split $MYVIMRC<CR>
nnoremap <Leader>vs :source $MYVIMRC<CR>
nnoremap <Leader>= <C-W>=
nnoremap <Leader><CR> <C-W>_
nnoremap <Leader><Up> <C-W><Up><C-W>_
nnoremap <Leader><Down> <C-W><Down><C-W>_

" Split navigation
nnoremap <C-J> <C-W><C-J>
nnoremap <C-K> <C-W><C-K>
nnoremap <C-L> <C-W><C-L>
nnoremap <C-H> <C-W><C-H>

" Folding and tags
nnoremap <Space> za
nnoremap <C-]> g<C-]>
nnoremap g] :stj<CR>

" Toggle highlighting of the word under cursor with Enter
let g:highlighting = 0
function! Highlighting() abort
  if g:highlighting == 1 && @/ =~# '^\<'.expand('<cword>').'\>$'
    let g:highlighting = 0
    return ":silent nohlsearch\<CR>"
  endif
  let @/ = '\<'.expand('<cword>').'\>'
  let g:highlighting = 1
  return ":silent set hlsearch\<CR>"
endfunction
nnoremap <silent> <expr> <CR> Highlighting()

" Lee's semi-minimal vimrc for Vim-class 
" with Vim-Plug plugin manager
" Last change: 2026 December
"
" Place this at ~/.vimrc
"
" If you don't understand a setting in here, just type ':h setting'.

" Use Vim settings, rather than Vi settings (much better!).
" This must be first, because it changes other options as a side effect.
set nocompatible

" Allow backspacing over autoindent, line breaks and start of insert action
set backspace=indent,eol,start

" Switch syntax highlighting on
syntax on

" Enable file type detection and do language-dependent indenting.
filetype plugin indent on

" Display cursor position on last line or status bar
set ruler

" Display status line
set laststatus=2

" Turn on numbering on left side
set number

" indent according to previous line
set autoindent 
" tab indents 2 spaces
set softtabstop=2
" Tabs are equivalent to two spaces
set shiftwidth=2

" highlight search results
set incsearch " highlight while searching
set hlsearch  " keeps matches highlighted

" show matching brackets when text indicator over them
set showmatch

" always show status line
set laststatus=2
" show as much of last line as possible
set display=lastline
" show current mode
set showmode
" show already typed keys
set showcmd 

" This setting means that yanking in vim will place the text in the system
" dependent on having +clipboard +X11 in Vim
set clipboard=unnamedplus

call plug#begin('~/.vim/plugged')
" Plugins will go here in the middle.
Plug 'tpope/vim-sensible'

" distraction-free writing in vim
Plug 'junegunn/goyo.vim'

" Vimwiki
"Plug 'vimwiki/vimwiki'

" Prettier - currently removed since no node.js/npm
"Plug 'prettier/vim-prettier', { 'do': 'npm install' }

call plug#end()

" allow saving with W (pesky shift key!)
command! W :w
command! Wq :wq
command! WQ :wq


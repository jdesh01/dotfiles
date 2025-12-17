" ===================
" ===   General   ===
" ===================
" Disable VI compatibility mode
set nocompatible

" Enable fast updates - increases rendering performance
set ttyfast

" Set encoding
set encoding=utf-8

" Enable command auto completion menu when pressing <Tab>
set wildmenu



" =====================
" ===   Searching   ===
" =====================
" Note: Use ":noh" to clear search

" Enable highlight all occurrences while searching
set hlsearch

" Enable searching to move to the first occurrence while typing
set incsearch

" Enable ignoring character case when searching
set ignorecase

" Smart Case - When uppercase characters are used, search becomes case sensative again
set smartcase



" ========================
" ===   Text Editing   ===
" ========================
" Enable line wrapping
set wrap

" Set text width
set textwidth=80

" Don't break lines in the middle of a word
set linebreak

" Set the amount lines to show above or below the cursor
set scrolloff=20

" Set the columns to show to the left or right of the cursor when wrapping is not enabled
set sidescrolloff=5



" ================================
" ===   Indentation Behavior   ===
" ================================
" Disable using spaces instead of tab characters
set noexpandtab

" Enable shift rounding. When indenting, the shift will be rounded to a multiple
" of shiftwidth
set shiftround

" Enable smart tab indentation
set smarttab

" Enable auto indentations
set autoindent

" Set the amount of space characters that will be used when indenting
" If tabstop is 4, and shiftwidth is 4, it will use a tab
" If tabstop is 4, and shiftwidth is 6, it will use a tab and two spaces
set shiftwidth=4

" Set the amount of space characters a tab character represents
set tabstop=4

" Set the amount of space characters that will be used when pressing <Tab>
set softtabstop=4



" ======================
" ===   Appearance   ===
" ======================
" Set Color Scheme
colorscheme habamax

" Enable Syntax Highlighting
syntax enable

" Enable highlight of matching paraentheses 
set showmatch

" Enable showing the command that is currently being typed in the status bar
set showcmd

" Enable line numbers
set number

" Enable relative line numbers
set relativenumber

" Enable ruler - shows the current cursor position
set ruler

" Enable status bar always showing
set laststatus=2

" Enable error bell
set noerrorbells

" Enable showing the file name in the status bar
set title

" Set history length
set history=1000

" Enable spellcheck
set nospell

" Enable file type checking
filetype on

" Enable plugins based on file type
filetype plugin on

" Enable indent detection based on file type
filetype indent on

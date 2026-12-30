"
" .vimrc
"

" general
"

unlet! skip_defaults_vim
source $VIMRUNTIME/defaults.vim

" encoding
"

set encoding=utf-8

" viewing
"

set number
set sidescroll=1

" editing
"

set autoindent
set showmatch

set whichwrap=b,s,h,l,<,>,[,]
set completeopt=menu,menuone,preview

set expandtab
set shiftwidth=4
set softtabstop=-1

" searching
"

set hlsearch
set ignorecase
set smartcase

" keybinding
"

" make PageUp and PageDown keep the original cursor position
nnoremap <silent> <PageUp> <C-U><C-U>
vnoremap <silent> <PageUp> <C-U><C-U>
inoremap <silent> <PageUp> <C-\><C-O><C-U><C-\><C-O><C-U>
nnoremap <silent> <PageDown> <C-D><C-D>
vnoremap <silent> <PageDown> <C-D><C-D>
inoremap <silent> <PageDown> <C-\><C-O><C-D><C-\><C-O><C-D>

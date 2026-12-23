set nocompatible
syntax on
filetype plugin indent on

set number
set relativenumber                 " line numbers
set ignorecase smartcase   " case matters only if you type a capital
set incsearch hlsearch     " show matches as you type, and highlight them
set expandtab tabstop=4 shiftwidth=4
set autoindent
set backspace=indent,eol,start
set wildmenu               " menu when completing commands
set scrolloff=10

" Space then e: open or close the tree
let mapleader = " "
nnoremap <leader>e :Lexplore<CR>
set rtp+=/opt/homebrew/opt/fzf | nnoremap <Space>f :FZF --preview head\ -100\ {}<CR>

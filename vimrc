" ===== General =====
set clipboard=unnamedplus
set nocompatible
filetype plugin indent on
syntax on

" ===== Escape mapping =====
inoremap jj <Esc>

" ===== Line numbers =====
set number
set relativenumber

" ===== Tabs / Indentation =====
set tabstop=4
set shiftwidth=4
set softtabstop=4
set expandtab
set autoindent
set smartindent

" ===== Search =====
set incsearch       " Show matches as you type
set hlsearch        " Highlight all matches
set ignorecase      " Case-insensitive search...
set smartcase       " ...unless you use a capital letter

" ===== UI/UX =====
set scrolloff=8     " Keep 8 lines visible above/below cursor

" ===== Splits =====
set splitright      " Vertical splits open to the right
set splitbelow      " Horizontal splits open below


" ===== Backups/swap (optional: turn off if they annoy you) =====
set nobackup
set nowritebackup
set noswapfile

" ===== Leader key =====
let mapleader=" "

" ===== Netrw (file explorer) =====
nnoremap <leader>pv :Ex<CR>


" ===== Move selected lines up/down (visual mode) =====
vnoremap J :m '>+1<CR>gv=gv
vnoremap K :m '<-2<CR>gv=gv

" ===== Keep cursor centered when scrolling =====
nnoremap <C-d> <C-d>zz
nnoremap <C-u> <C-u>zz
nnoremap n nzzzv
nnoremap N Nzzzv

" ===== Clear search highlight =====
nnoremap <leader>nh :nohlsearch<CR>

" ===== Quick save/quit =====
nnoremap <leader>w :w<CR>
nnoremap <leader>q :q<CR>


" Neovim settings. Plugins come from Nix (home.nix, programs.neovim.plugins); this file is
" sourced from your checkout, so edits apply the next time nvim starts, no switch needed.

syntax enable
set background=dark

if has('mac') | let g:netrw_browsex_viewer = 'open' | endif

set ignorecase
set laststatus=2
"set tags=./tags,tags;$HOME
set ruler
set number
set shiftwidth=4
set smartindent
set tabstop=4
set softtabstop=4
"set expandtab
set autochdir
set incsearch
set backspace=indent,eol,start

autocmd FileType make setlocal noexpandtab
autocmd FileType /etc/sudoers.tmp setlocal noexpandtab
autocmd FileType *.py setlocal expandtab
autocmd FileType python nnoremap <silent> K :terminal python3 -c 'from %:r import *; help(<cword>)' \| less<CR>
autocmd BufRead *.tpp setlocal syntax=cpp
autocmd BufRead *.inl setlocal syntax=cpp
autocmd BufRead *.ini setlocal syntax=cpp
autocmd BufRead *.mm setlocal syntax=cpp

map <C-\> :vsp <CR>:exec("tag ".expand("<cword>"))<CR>

imap kj <ESC>

nnoremap mm :w<CR>
nnoremap Y y$
nnoremap * :tselect <C-R><C-W><CR>
nnoremap & :Ggrep <C-R><C-W><CR>
nnoremap <silent> <C-j> <C-e>
nnoremap <silent> <C-k> <C-y>
nnoremap <silent> <C-a> :CtrlPMRU<CR>
nnoremap <silent> <C-f> :CtrlPTag<CR>

inoremap {      {}<Left>
inoremap {<CR>  {<CR>}<Esc>O
inoremap {{     {
inoremap {}     {}

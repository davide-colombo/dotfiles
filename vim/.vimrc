" The Vi IMproved text editor configuration file

" show line numbers
set number

" show relative numbers
set relativenumber

" enable syntax highlight
syntax on

" set preferred color scheme
colorscheme desert

" set the viminfo option
set viminfo='100,f1

" restore the position of the cursor
au BufReadPost * if line("'\"") > 0 && line("'\"") <= line("$") | exe "normal! g`\"" | endif

" Number of spaces for a Tab
set tabstop=4

" Number of spaces for each auto indentation step
set shiftwidth=4


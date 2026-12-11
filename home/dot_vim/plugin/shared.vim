" Options, keys and autocommands that Vim and Neovim share.
"
" Vim loads this from ~/.vim, and Neovim from the same place, which its
" config adds to 'runtimepath'. Both load it with the other plugins, after
" ~/.vimrc or init.lua, so the settings below win over theirs. Settings that
" only one editor has stay in ~/.vimrc or ~/.config/nvim.

" Line numbers, and the line the cursor is on.
set number
set cursorline

" Wrap at 80 columns and mark the first column past it. Typed text is not
" wrapped, only comments.
set textwidth=80
set colorcolumn=+1
set formatoptions-=t
set linebreak

" Show tabs.
set list
set listchars=tab:>=

" Use the system clipboard. The + register is the clipboard on X11 and
" Wayland, where * is the primary selection, and both are the same on macOS
" and Windows.
set clipboard=unnamedplus

" Open every fold.
set foldlevel=99

set wildmode=longest,list:longest
set wildmenu
set complete=.,kspell,t
" Do not show scratch docs when completing.
set completeopt=menuone

" Highlight search matches.
set hlsearch

" Persist undos.
set undofile

" Bind vim style movement keys for command mode.
cnoremap <C-h> <Left>
cnoremap <C-j> <Down>
cnoremap <C-k> <Up>
cnoremap <C-l> <Right>
" Bind standard movement C-a for moving to the start of the line.
" C-e is already bound.
cnoremap <C-a> <C-b>

" Spell checking.
nnoremap <F5> :setlocal spell! spelllang=en_us<CR>

" Map Ctrl-/ to clear highlighting.
nnoremap <silent> <C-_> :nohl<CR>

" Toggle the tree viewer.
nnoremap <C-Bslash> :NERDTreeToggle<CR>

" Do not hide the quotes in JSON or the markup in TeX.
let g:vim_json_syntax_conceal = 0
let g:tex_conceal = 0

let g:rg_highlight = 1
let g:SuperTabDefaultCompletionType = 'context'
let g:startify_change_to_dir = 0
let g:startify_custom_header = 'startify#fortune#quote()'

" Strip trailing whitespace on save, except in Markdown, where two trailing
" spaces are a line break. The command is vim-better-whitespace's, so this does
" nothing before the plugins are installed.
function! s:StripWhitespaceOnSave() abort
  if &filetype !~# 'markdown' && exists(':EnableStripWhitespaceOnSave') == 2
    EnableStripWhitespaceOnSave
  endif
endfunction

augroup shared
  autocmd!
  autocmd BufEnter * call s:StripWhitespaceOnSave()
  " The C and rust.vim ftplugins use block or unspaced comments.
  autocmd FileType c,rust setlocal commentstring=//\ %s
  autocmd FileType ott setlocal commentstring=%\ %s
  " Goyo leaves the colors wrong when it closes, so load them again.
  autocmd User GoyoLeave colorscheme nixpulvis
augroup END

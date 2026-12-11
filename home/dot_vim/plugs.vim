" Plugins that Vim and Neovim share. Each editor sources this between its
" plug#begin() and plug#end(), next to the plugins only it uses. It is not in
" plugin/, so neither editor loads it by itself.
Plug 'Yggdroot/indentLine'
Plug 'airblade/vim-gitgutter'
" Detects #lang scribble in .rkt files, which the bundled racket files do not.
Plug 'benknoble/vim-racket'
Plug 'elixir-lang/vim-elixir'
Plug 'elzr/vim-json'
Plug 'ervandew/supertab'
Plug 'itchyny/lightline.vim'
Plug 'jremmen/vim-ripgrep'
Plug 'junegunn/goyo.vim'
Plug 'jvoorhis/coq.vim'
Plug 'kmyk/brainfuck-highlight.vim'
Plug 'mbbill/undotree'
Plug 'mhinz/vim-startify'
Plug 'ntpeters/vim-better-whitespace'
Plug 'preservim/nerdtree'
Plug 'psosera/ott-vim'
" :RustFmt and :Cargo, with vim-cargo's :CargoBuild and the like.
Plug 'rust-lang/rust.vim'
Plug 'timonv/vim-cargo'
Plug 'tpope/vim-commentary'
Plug 'tpope/vim-sleuth'
Plug 'tpope/vim-surround'

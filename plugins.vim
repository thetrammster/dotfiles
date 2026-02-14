set nocompatible
call plug#begin()
    Plug 'sheerun/vim-polyglot'
    Plug 'ghifarit53/tokyonight-vim'
    "Plug 'neoclide/coc.nvim', {'branch': 'release'}
    Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
    Plug 'junegunn/fzf.vim'
    Plug 'itchyny/lightline.vim'
    "Plug 'vim-airline/vim-airline'
    Plug 'dracula/vim', { 'as': 'dracula' }
    Plug 'ludovicchabant/vim-gutentags'
    Plug 'tpope/vim-fugitive'
    "Plug 'vim-airline/vim-airline-themes'
    Plug 'mg979/vim-visual-multi', {'branch': 'master'}
    Plug 'blazkowolf/gruber-darker.nvim'    
    Plug 'preservim/tagbar'
    Plug 'christoomey/vim-tmux-navigator'
    Plug 'mkarmona/materialbox'
    Plug 'ayu-theme/ayu-vim'
    Plug 'mhinz/vim-startify'
    Plug 'tpope/vim-unimpaired'
    Plug 'voldikss/vim-floaterm'
    Plug 'skywind3000/asynctasks.vim'
    Plug 'skywind3000/asyncrun.vim'
    Plug 'tribela/vim-transparent' 
call plug#end()

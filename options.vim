autocmd GUIEnter * simalt ~x
set number
set relativenumber

filetype plugin indent on
"set autochdir
set hidden
"set hlsearch
set incsearch
set autowrite
set expandtab
set shiftwidth=4
set softtabstop=4
set tabstop=4
set smartindent
set nowrap
set colorcolumn=80
set backspace=indent,eol,start
set encoding=utf-8 
set guifont=Iosevka_NFM:h17":cANSI:qDRAFT set guioptions-=m set guioptions-=T
set scrolloff=10
set guioptions-=r 
set guioptions-=L
set guioptions-=m 
set guioptions-=T
set shell=powershell
set noswapfile
let g:netrw_banner = 0

"let g:netrw_keepdir = 0
"let g:netrw_winsize = 20
"let g:netrw_liststyle = 3

syntax on
set tags+=./;
set path+=./;

function! s:FindRoot()
  return finddir('.git', '.;') != ''
        \ ? fnamemodify(finddir('.git', '.;'), ':h')
        \ : getcwd()
endfunction

function! SetMakePrg()
  let root = s:FindRoot()

  if filereadable(root . '/Makefile')
    let &makeprg = 'make -C ' . shellescape(root)

  elseif filereadable(root . '/build.ninja')
    let &makeprg = 'ninja -C ' . shellescape(root)

  elseif filereadable(root . '/CMakeLists.txt')
    let &makeprg = 'cmake --build ' . shellescape(root)

  elseif filereadable(root . '/meson.build')
    let &makeprg = 'meson compile -C ' . shellescape(root . '/build')

  elseif filereadable(root . '/mate.c')
    let &makeprg = '.\mate.exe'

  else
    echohl WarningMsg
    echom 'No known build system found'
    echohl None
    return
  endif

  echom 'makeprg set to: ' . &makeprg
endfunction

augroup AutoMakeprg
  autocmd!
  autocmd VimEnter * call SetMakePrg()
  autocmd DirChanged * call SetMakePrg()
augroup END

augroup quickfix
    autocmd!
    autocmd QuickFixCmdPost [^l]* cwindow
    autocmd QuickFixCmdPost l* lwindow
augroup END



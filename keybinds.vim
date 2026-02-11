let mapleader = " "

nnoremap <leader>pv :Ex<CR>
nnoremap <C-MouseUp> :silent! let &guifont = substitute( &guifont, ':h\zs\d\+', '\=eval(submatch(0)-1)', '')<CR>
nnoremap <C-MouseDown> :silent! let &guifont = substitute( &guifont,':h\zs\d\+','\=eval(submatch(0)+1)', '')<CR>
nnoremap <leader>fn :FloatermNew<CR>

function! s:get_dir(path) abort
    if isdirectory(a:path)
      let dir = fnamemodify(a:path, ':p')
    elseif filereadable(a:path)
      let dir = fnamemodify(a:path, ':p:h')
    else
      let dir = fnamemodify(getcwd(), ':p')
    endif
    let dir = fnamemodify(dir, ':~')
    let dir = escape(dir, ' %#|"')
    return dir
endfunction

nnoremap <silent><expr> <C-f> g:floaterm#buflist#curr() == -1 ?
      \   ':<c-u>FloatermNew --cwd=<C-R>=<sid>get_dir(expand("%"))<CR><CR>'
      \ : ':<c-u>FloatermToggle<CR>'
tnoremap <silent> <C-f>  <C-\><C-n>:<c-u>FloatermToggle<cr>

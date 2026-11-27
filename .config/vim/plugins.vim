call plug#begin()

" Homebrew's fzf (it's in the Brewfile), so Vim and the shell share one copy
Plug '/opt/homebrew/opt/fzf'
Plug 'junegunn/fzf.vim'
Plug 'kana/vim-textobj-user'
" only loaded on a Mac with an Obsidian vault ($OBSIDIAN_VAULT, from
" ~/.config/zsh/local.zshenv); without one it would complain on every
" markdown file
Plug 'lervag/wiki.vim', isdirectory($OBSIDIAN_VAULT) ? {} : {'on': []}
" lets . repeat vim-surround's cs, ds and ys
Plug 'tpope/vim-repeat'
Plug 'tpope/vim-surround'

call plug#end()

packadd! editorconfig
let g:EditorConfig_exclude_patterns = ['scp://.*']
" gcc / gc{motion} toggle comments
packadd! comment
" % also jumps between if/else/endif, HTML tags and the like
packadd! matchit

" fzf's own settings are top-level g:fzf_* variables
let g:fzf_layout = { 'window': { 'width': 0.9, 'height': 0.9 } }
" Enable per-command history
" - History files will be stored in the specified directory
" - When set, CTRL-N and CTRL-P will be bound to 'next-history' and
"   'previous-history' instead of 'down' and 'up'.
let g:fzf_history_dir = (empty($XDG_DATA_HOME) ? expand('~/.local/share') : $XDG_DATA_HOME) . '/fzf-history'

" fzf.vim's settings go in g:fzf_vim, without the fzf_ prefix
let g:fzf_vim = {}
let g:fzf_vim.preview_window = ['right,60%,<70(up,40%)', 'ctrl-/']
" [Buffers] Jump to the existing window if possible
let g:fzf_vim.buffers_jump = 1

" Open buffers
nnoremap <Leader>ls :Buffers<CR>

" Lines in current buffer
nnoremap <C-f> :BLines<CR>

" Lines in loaded buffers
nnoremap <Leader><C-f> :Lines<CR>

" using ripgrep with fzf.vim
nnoremap <Leader>rg :Rg<CR>
nnoremap <Leader>rgw :Rg <C-r><C-w><CR>

" Files (runs $FZF_DEFAULT_COMMAND if defined)
nnoremap <Leader>f<Space> :Files<Space>
nnoremap <Leader>ff :Files .<CR>

" Git files (git ls-files)
nnoremap <Leader>gf :GFiles<CR>
" Git files (git status)
nnoremap <Leader>gfs :GFiles?<CR>

" v:oldfiles and open buffers
nnoremap <Leader>hi :History<CR>
" Command history
nnoremap <Leader>ch :History:<CR>
" Search history
nnoremap <Leader>sh :History/<CR>

nnoremap <Leader>ma :Marks<CR>


" wiki.vim, only inside this Mac's Obsidian vault, so other markdown files
" keep their usual keys. In the vault: <CR> follows a [[link]], <BS> goes
" back, <Tab>/<S-Tab> jump between links and <Leader>ww opens the vault's
" index.md.
let g:wiki_root = $OBSIDIAN_VAULT
let g:wiki_global_load = 0
" Obsidian writes [[Note]] for a note in any folder (its "shortest" link
" format). When wiki.vim's own lookup, next to the current note, finds no
" file, look the note up by name anywhere in the vault, shortest path first.
" --no-hidden skips hidden folders such as .obsidian and .trash, as Obsidian
" does (ripgreprc turns hidden files on everywhere else).
function! s:WikiResolveLikeObsidian(url) abort
  let l:url = wiki#url#resolvers#wiki(a:url)
  if !filereadable(l:url.path)
    let l:name = escape(fnamemodify(l:url.path, ':t'), '\[]{}*?')
    let l:found = systemlist('rg --files --no-hidden --iglob ' . shellescape(l:name) . ' ' . shellescape(wiki#get_root()))
    if !v:shell_error && !empty(l:found)
      let l:url.path = sort(l:found, {a, b -> len(a) - len(b)})[0]
    endif
  endif
  return l:url
endfunction
let g:wiki_link_schemes = {'wiki': {'resolver': function('s:WikiResolveLikeObsidian')}}


" vim-textobj-user
" create your own custom text objects
call textobj#user#plugin('datetime', {
\   'date': {
\     'pattern': '\<\d\d\d\d-\d\d-\d\d\>',
\     'select': ['ad', 'id'],
\   },
\   'time': {
\     'pattern': '\<\d\d:\d\d:\d\d\>',
\     'select': ['am', 'im'],
\   },
\ })


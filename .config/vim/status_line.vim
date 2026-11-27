" Current git branch (if applicable), read from the repo's .git/HEAD. It's
" cached per buffer and refreshed when you enter a buffer or come back to Vim,
" so redraws don't read the disk and nothing runs git.
function! StatuslineGitBranch() abort
  if !exists('b:statusline_git_branch')
    let b:statusline_git_branch = ''
    let l:gitdir = finddir('.git', expand('%:p:h') . ';')
    let l:head_file = empty(l:gitdir) ? '' : fnamemodify(l:gitdir, ':p') . 'HEAD'
    if filereadable(l:head_file)
      let l:head = get(readfile(l:head_file, '', 1), 0, '')
      if l:head =~# '^ref: refs/heads/'
        let b:statusline_git_branch = '(' . l:head[16:] . ')'
      endif
    endif
  endif
  return b:statusline_git_branch
endfunction

augroup statuslineGitBranch
  autocmd!
  autocmd BufEnter,FocusGained * unlet! b:statusline_git_branch
augroup END

" File path relative to the current folder (or to ~)
function! StatuslinePath() abort
  return empty(expand('%')) ? '[No Name]' : expand('%:~:.')
endfunction

" [help], [+] modified, [-] can't be modified, [RO] read-only, [spell]
function! StatuslineFlags() abort
  let l:flags = []
  if &buftype ==# 'help' | call add(l:flags, '[help]') | endif
  if &modified | call add(l:flags, '[+]') | endif
  if !&modifiable | call add(l:flags, '[-]') | endif
  if &readonly | call add(l:flags, '[RO]') | endif
  if &spell | call add(l:flags, '[spell]') | endif
  return empty(l:flags) ? '' : join(l:flags) . ' '
endfunction

" Word count for prose (not code), recounted only after the text changes
let s:prose_filetypes = ['markdown', 'text', 'gitcommit', 'mail', 'rst', 'asciidoc']
function! StatuslineWords() abort
  if index(s:prose_filetypes, &filetype) < 0
    return ''
  endif
  if get(b:, 'statusline_words_tick', -1) != b:changedtick
    let b:statusline_words_tick = b:changedtick
    let b:statusline_words = wordcount().words
  endif
  return b:statusline_words . ' words  '
endfunction

" Left: path (cut from the left when the window is too narrow), flags,
" filetype, git branch. Right: word count (prose only), line/total lines,
" screen column, percentage through the file.
let &statusline = '%<%{StatuslinePath()} %{StatuslineFlags()}%y %{StatuslineGitBranch()}%=%{StatuslineWords()}Ln %l/%L  Col %v  %p%%'

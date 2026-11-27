" This makes vim act like all other editors, buffers can
" exist in the background without being in a window.
" http://items.sjbach.com/319/configuring-vim-right
set hidden

set autoindent smartindent
" use appropriate number of spaces to act as a <Tab>
set expandtab
set shiftwidth=2 shiftround
set softtabstop=2 tabstop=2

" Search down into subfolders
" Provides tab-completion for all file-related tasks
set path=.,**

set wildmenu
" show command-line completions in a popup menu, with fuzzy matching
set wildoptions=pum,fuzzy
set wildignore+=**dist/**,**/node_modules/**,*.pyc,.git/**,venv*/**,.venv/**
set wildignore+=*DS_Store*,*.png,*.jpg,*.jpeg,*.gif
" Tab completes the longest common part and opens the popup; Tab again moves
" through the matches
set wildmode=longest:full,full

" When a file has been detected to have been changed outside of Vim and
" it has not been changed inside of Vim, automatically read it again.
set autoread

set backspace=indent,eol,start

set breakindent

" yank to system register
set clipboard=unnamed,unnamedplus

set colorcolumn=80

set complete+=kspell
" completion details show in a popup instead of a preview split
set completeopt=menuone,longest,popup

set confirm

set cursorline

" Start diff mode with vertical splits
set diffopt+=vertical

" Stop newline continuation of comments
" (filetype plugins add it back, so autocmds.vim removes it again)
set formatoptions=tqn2j

" Set folding
set foldmethod=indent
set foldlevel=99

" set grep program
if executable('rg')
  set grepprg=rg\ --vimgrep
endif

" search
set hlsearch
set incsearch
set ignorecase
" uses case matching if uppercase is used in the search
set smartcase

" always show last status
set laststatus=2

" Display extra whitespace
set list
set listchars=tab:»\ ,trail:·,nbsp:␣

" for security reasons
set modelines=0
set nomodeline

set nobackup
set nowritebackup
set noerrorbells
set noswapfile

" always use one space when joining lines
"set nojoinspaces

set mouse=a

" numbers
set number
set numberwidth=5
"set relativenumber

" Omni completion provides smart autocompletion for programs.
" When invoked, the text before the cursor is inspected to guess what might follow
" native vim feature that is disabled by default
set omnifunc=syntaxcomplete#Complete

set scrolloff=10

" show the tab line only when there are two or more tabs
set showtabline=1

set splitbelow splitright

" Find tags relative to current file and directory
set tags=./tags;.tags;

" Keep undo history across sessions, by storing in file.
" Only works all the time.
if has("persistent_undo")
  " g:vim_state_dir is set in vimrc (~/.local/state/vim)
  let target_path = g:vim_state_dir . '/undo'

  " create the directory and any parent directories
  " if the location does not exist.
  if !isdirectory(target_path)
    call mkdir(target_path, "p", 0700)
  endif

  let &undodir=target_path
  set undofile
endif

set title

set timeoutlen=300
" key codes, such as the Esc that starts an arrow key's sequence, time out
" after 10 ms, so Esc takes effect at once; mappings still get timeoutlen
set ttimeout ttimeoutlen=10
set updatetime=250

" 24-bit colour, so onedark shows its exact colours
set termguicolors

" Command history, marks and registers go next to the undo files instead of
" in ~/.viminfo, unless the command line picked a file (vim -i FILE, or
" -i NONE for none at all)
if empty(&viminfofile)
  let &viminfofile = g:vim_state_dir . '/viminfo'
endif

" Markdown, read by Vim's own markdown filetype and syntax files: highlight
" code in fenced blocks, and fold by headings
let g:markdown_fenced_languages = ['bash=sh', 'sh', 'zsh', 'python', 'vim', 'json', 'yaml', 'javascript']
let g:markdown_folding = 1

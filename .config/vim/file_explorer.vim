" NETRW FILE EXPLORER (Vex)
function ToggleNetRW()
	if exists("g:netrw_buffer") && bufexists(g:netrw_buffer)
		exe "bd".g:netrw_buffer | unlet g:netrw_buffer
	else
		Vexplore | let g:netrw_buffer=bufnr("%")
	endif
endfunction

let g:netrw_browse_split=0  " open in same window
let g:netrw_liststyle=3  " tree view
let g:netrw_altv=1 " open splits to the right
let g:netrw_winsize=40
" keep netrw's history (.netrwhist) and bookmarks out of this folder
let g:netrw_home = g:vim_state_dir


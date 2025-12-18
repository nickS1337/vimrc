
"plugin settings for airline
let g:airline_statusline_ontop = 1
let g:airline#extensions#tabline#enabled = 1
let g:airline#extensions#tabline#left_sep = ' '
let g:airline#extensions#tabline#left_alt_sep = '|'
let g:airline#extensions#tabline#formatter = 'default'

"vim-plug from https://github.com/junegunn/vim-plug
call plug#begin()
	Plug 'preservim/nerdtree'
	Plug 'neoclide/coc.nvim', {'branch': 'release'}

	"an autocomplete of sorts https://github.com/junegunn/fzf.vim
	Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
	Plug 'junegunn/fzf.vim'

	"Linting/inline syntax checker
	"https://github.com/dense-analysis/ale?ref=solarwinter.net
	Plug 'dense-analysis/ale'

	"color theme https://github.com/NLKNguyen/papercolor-theme
	Plug 'NLKNguyen/papercolor-theme'

	"Multi-line editing https://github.com/Yggdroot/indentLine
	Plug 'mg979/vim-visual-multi', {'branch': 'master'}

	"Nice file tab line for files https://github.com/vim-airline/vim-airline
	Plug 'vim-airline/vim-airline'
	Plug 'vim-airline/vim-airline-themes'

call plug#end()

"enable mouse support, click to select
set mouse=a

"use wildmode, for autocomplete when typing a command
"see https://vi.stackexchange.com/questions/11411/is-there-a-version-of-vim-or-plugin-with-a-command-mode-auto-completion
set wildmenu
set wildmode=longest,full,full
set wildoptions=pum

"use the papercolor theme
set background=dark
colorscheme PaperColor

"Automatically set line numbers for each file, as well as the status bar
set number
set laststatus=2

"smarter tab line (vim-airplane)
"let g:airline#extensions#tabline#enabled = 1
"let g:airline#extensions#tabline#left_sep = ' '
"let g:airline#extensions#tabline#left_alt_sep = '|'
"let g:airline#extensions#tabline#formatter = 'default'
"as well as the status line on top
"let g:airline_statusline_ontop=1

"automatically enter NERDTree at the start
autocmd VimEnter * NERDTree | wincmd p


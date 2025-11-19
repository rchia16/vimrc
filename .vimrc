source $VIMRUNTIME/vimrc_example.vim
" source $VIMRUNTIME/mswin.vim

" Use the internal diff if available.
" Otherwise use the special 'diffexpr' for Windows.
if &diffopt !~# 'internal'
  set diffexpr=MyDiff()
endif

set nocompatible
filetype plugin on
filetype plugin indent on    " required
" To ignore plugin indent changes, instead use:
"filetype plugin on


" set the runtime path to include vim-plug and initialize
call plug#begin('~/vimfiles/plugged')

Plug 'vim-scripts/indentpython.vim' " auto-indentation
Plug 'tmhedberg/SimpylFold'
" Plug 'prabirshrestha/asyncomplete.vim'
Plug 'vim-syntastic/syntastic'
Plug 'octol/vim-cpp-enhanced-highlight'
Plug 'nvie/vim-flake8' " Pep8 checking
Plug 'jnurmine/Zenburn'
Plug 'altercation/vim-colors-solarized'
Plug 'flazz/vim-colorschemes'

Plug 'scrooloose/nerdtree'
Plug 'junegunn/fzf'
Plug 'junegunn/fzf.vim'
" Plug 'vim-airline/vim-airline'
" Plug 'vim-airline/vim-airline-themes'
Plug 'itchyny/lightline.vim'
Plug 'terryma/vim-multiple-cursors'
Plug 'junegunn/vim-easy-align' " Reading tabular data, incant ':%Align' and commas line up
Plug 'tpope/vim-commentary' " comments/uncomments entire blocks of text, select
                      " with visual and hit gc
Plug 'airblade/vim-gitgutter'
Plug 'sudar/vim-arduino-syntax'
"Plug 'vim-scripts/ShowTrailingWhitespace'
" Plug 'ntpeters/vim-better-whitespace'
" Plug 'vim-latex/vim-latex'
Plug 'lervag/vimtex'
Plug 'ajmwagar/vim-dues'
Plug 'OmniSharp/omnisharp-vim'
Plug 'tpope/vim-dispatch'
Plug 'kien/ctrlp.vim'
Plug 'jvirtanen/vim-octave'
Plug 'ghifarit53/tokyonight-vim'
" Plug 'vim-syntastic/syntastic'

" Plugin: Completion and snippets
" Plug 'valloric/youcompleteme'
" Plug 'neoclide/coc.nvim', {'branch': 'release'}
" Plug 'Shougo/neco-vim'
" Plug 'Shougo/neoinclude.vim'
" Plug 'neoclide/coc-neco'
" Plug 'jsfaint/coc-neoinclude'
" Plug 'SirVer/ultisnips'

call plug#end()

filetype plugin indent on " Filetype auto-detection
syntax on " Syntax highlighting

" let &pythonthreedll = 'C:\Users\raych\AppData\Local\Programs\Python\Python36-32\python36.dll'

" turn hybrid line numbers on
set number relativenumber
set nu rnu
set cursorline
set autoindent
set autoread

let g:netrw_keepdir = 0

set shiftwidth=4
set tabstop=4
set softtabstop=4
set textwidth=79
set expandtab
set autoindent
set smartindent
set foldmethod=indent
set so=5

let g:SimpylFold_docstring_preview=1

" set fileformat=unix

set grepprg=grep\ -nH\ $*
let g:tex_flavor='latex'
let g:Tex_BibtexFlavor='biber'
" let g:Tex_TEXINPUTS = '~\vimfiles\bundle\vim-latex\ftplugin\latex-suite\packages\'

autocmd BufNewFile,BufRead *.tex setlocal sw=2 ts=2 sts=2
autocmd BufNewFile,BufRead *.py setlocal sw=4 ts=4 sts=4
autocmd BufNewFIle,BufRead *.cs setlocal sw=4 ts=4 sts=4
autocmd BufNewFIle,BufRead *.m setlocal commentstring=%\ %s


" if (&ft == 'cs')
"     colorscheme deus
" else
"     colorscheme desert
"     " colorscheme phd
"     " colorscheme kib_darktango
" endif

set wrap
set incsearch "live incremental searching
set showmatch "live match highlighting
"set hlsearch " highlight matches

set virtualedit+=block " allow curser to go anywhere in visual block mode

set laststatus=2
set ttimeoutlen=50
"let g:airline#extensions#whitespace#enabled = 1
set showcmd
set showmode
set iskeyword+=

set guifont=Courier_New:h11:cANSI

if strftime("%H") < 17 && strftime("%H") > 6
    set background=light
    colorscheme solarized
    " colorscheme summerfruit
else
    let g:tokyonight_style = 'night' " available: night, storm
    let g:tokyonight_enable_italic = 1
    colorscheme tokyonight
    " colorscheme Dark
    " colorscheme harlequin
    " or gruvbox
    " or monokain
endif

set guioptions-=m
set guioptions-=T

set encoding=utf-8
" vimtex {{{
" let g:tex_flavor='latex'
let g:vimtex_compiler_method='latexmk'
let g:vimtex_compiler_latexmk={'out_dir': 'build'}
syntax enable
" let g:vimtex_view_method='SumatraPDF'
let g:vimtex_view_general_viewer = 'SumatraPDF'
let g:vimtex_view_general_options 
    \ = '-reuse-instance -forward-search @tex @line @pdf'
" let g:vimtex_view_general_options_latexmk = '-reuse-instance'

" This is new style
" let g:vimtex_quickfix_open_on_warning=0
" let g:vimtex_toc_config={
"   \ 'split_pos': 'full',
"   \ 'layer_status': {'content': 1,'label': 0,'todo': 0,'include': 0},
"   \ 'show_help': 0
"   \ }
" let g:vimtex_view_method='skim'
" let g:vimtex_view_skim_activate=0
" let g:vimtex_view_skim_reading_bar=0
" let g:vimtex_compiler_progname='nvr'
" nmap <localleader>lp <plug>(vimtex-compile-ss)
" let g:vimtex_syntax_conceal={
"   \ 'math_bounds': 0,
"   \ 'math_super_sub': 0
"   \ } " overwrite g:tex_conceal

" " }}}
"
if (&ft == 'tex')
    let &rtp = '~\vimfiles\plugged\vimtex,' . &rtp
    let &rtp .= ',~\vimfiles\plugged\vimtex\after'

    " let g:Tex_DefaultTargetFormat = 'pdf'
    " let g:Tex_MultipleCompileFormats = 'pdf,aux'
    " let g:Tex_FormatDependency_pdf = 'dvi,ps,pdf'
    " let g:Tex_CompileRule_pdf = 'pdflatex -interaction=nonstopmode $*
    "     \ bibtex $*
    "     \ pdflatex -interaction=nonstopmode $*
    "     \ pdflatex -interaction=nonstopmode $*'
    " :TCTarget pdf
    
    " let g:Tex_CompileRule_pdf = 'pdflatex -interaction=nonstopmode $* biblatex $* pdflatex -interaction=nonstopmode $* pdflatex -interaction=nonstopmode $*'
else
    " Split navigations
    nnoremap <C-J> <C-W><C-J>
    nnoremap <C-K> <C-W><C-K>
    nnoremap <C-L> <C-W><C-L>
    nnoremap <C-H> <C-W><C-H>
    nnoremap <space> za
endif

if (&ft == 'cshtml')
    let g:setf html
end

highlight clear SignColumn
" highlight GitGutterAdd guibg=black ctermfg = green
" highlight GitGutterChange guibg=black ctermfg = yellow
" highlight GitGutterDelete guibg=black ctermfg = red
" highlight GitGutterChangeDelete guibg=black ctermfg = yellow


" Syntax "
set statusline+=%#warningmsg#
set statusline+=%{SyntasticStatuslineFlag()}
set statusline+=%*

let g:syntastic_always_populate_loc_list = 1
let g:syntastic_auto_loc_list = 1
let g:syntastic_check_on_open = 1
let g:syntastic_check_on_wq = 0
let g:syntastic_loc_list_height = 2

let g:cpp_class_scope_highlight = 1
let g:cpp_member_variable_highlight = 1
let g:cpp_class_decl_highlight = 1
let python_highlight_all=1
let g:OmniSharp_server_stdio = 1

" let g:OmniSharp_highlight_types = 2
" let g:OmniSharp_proc_debug = 1
" let g:OmniSharp_loglevel = 'debug'

let g:OmniSharp_highlight_groups = {
\ 'csUserIdentifier': [
\   'constant name', 'enum member name', 'field name', 'identifier',
\   'local name', 'parameter name', 'property name', 'static symbol'],
\ 'csUserInterface': ['interface name'],
\ 'csUserMethod': ['extension method name', 'method name'],
\ 'csUserType': ['class name', 'enum name', 'namespace name', 'struct name']
\}

syntax on

set autochdir

" highlight ShowTrailingWhitespace ctermbg=Red guibg=Red
" let g:ShowTrailingWhitespace = 0

hi Search guibg = peru guifg=white
nnoremap <silent> <Leader>rts :call TrimWhiteSpace()<CR>
map <F5> <C-W>_<C-W><Bar>
" nmap <leader>gd <Plug>(coc-definition)
" nmap <leader>gr <Plug>(coc-references)
nnoremap <C-p> :GFiles<CR>

" Start interactive EasyAlign in visual mode (e.g. vipga)
" = Around the 1st occurrences
" 2= Around the 2nd occurrences
" *= Around all occurrences
" **= Left/Right alternating alignment around all occurrences
" <Enter> Switching between left/right/center alignment modes
xmap ga <Plug>(EasyAlign)
" Start interactive EasyAlign for a motion/text object (e.g. gaip)
nmap ga <Plug>(EasyAlign)

" behave mswin
" Removes trailing spaces
"

" :TCTarget dvi

" TextEdit might fail if hidden is not set.
set hidden

" Some servers have issues with backup files, see #649.
set nobackup
set nowritebackup

" Give more space for displaying messages.
set cmdheight=2

" Having longer updatetime (default is 4000 ms = 4 s) leads to noticeable
" delays and poor user experience.
set updatetime=300

" Don't pass messages to |ins-completion-menu|.
set shortmess+=c

" " Highlight the symbol and its references when holding the cursor.
" autocmd CursorHold * silent call CocActionAsync('highlight')
"
let g:coc_enable_locationlist = 0
autocmd User CocLocationsChange CocList --normal location
let g:coc_confing_home = 'C:/Users/raych/vimfiles/coc-settings.json'

" GoTo code navigation.
nmap <silent> gd <Plug>(coc-definition)
nmap <silent> gy <Plug>(coc-type-definition)
nmap <silent> gi <Plug>(coc-implementation)
nmap <silent> gr <Plug>(coc-references)

" Make <CR> auto-select the first completion item and notify coc.nvim to
" format on enter, <cr> could be remapped by other vim plugin
inoremap <silent><expr> <cr> pumvisible() ? coc#_select_confirm()
                              \: "\<C-g>u\<CR>\<c-r>=coc#on_enter()\<CR>"

function! TrimWhiteSpace()
    %s/\s\+$//e
endfunction

" Use K to show documentation in preview window.
nnoremap <silent> K :call <SID>show_documentation()<CR>

" Use tab for trigger completion with characters ahead and navigate.
" NOTE: Use command ':verbose imap <tab>' to make sure tab is not mapped by
" other plugin before putting this into your config.
" inoremap <silent><expr> <TAB>
"       \ pumvisible() ? "\<C-n>" :
"       \ <SID>check_back_space() ? "\<TAB>" :
"       \ coc#refresh()
" inoremap <expr><S-TAB> pumvisible() ? "\<C-p>" : "\<C-h>"

function! s:show_documentation()
  if (index(['vim','help'], &filetype) >= 0)
    execute 'h '.expand('<cword>')
  elseif (coc#rpc#ready())
    call CocActionAsync('doHover')
  else
    execute '!' . &keywordprg . " " . expand('<cword>')
  endif
endfunction

function MyDiff()
  let opt = '-a --binary '
  if &diffopt =~ 'icase' | let opt = opt . '-i ' | endif
  if &diffopt =~ 'iwhite' | let opt = opt . '-b ' | endif
  let arg1 = v:fname_in
  if arg1 =~ ' ' | let arg1 = '"' . arg1 . '"' | endif
  let arg1 = substitute(arg1, '!', '\!', 'g')
  let arg2 = v:fname_new
  if arg2 =~ ' ' | let arg2 = '"' . arg2 . '"' | endif
  let arg2 = substitute(arg2, '!', '\!', 'g')
  let arg3 = v:fname_out
  if arg3 =~ ' ' | let arg3 = '"' . arg3 . '"' | endif
  let arg3 = substitute(arg3, '!', '\!', 'g')
  if $VIMRUNTIME =~ ' '
    if &sh =~ '\<cmd'
      if empty(&shellxquote)
        let l:shxq_sav = ''
        set shellxquote&
      endif
      let cmd = '"' . $VIMRUNTIME . '\diff"'
    else
      let cmd = substitute($VIMRUNTIME, ' ', '" ', '') . '\diff"'
    endif
  else
    let cmd = $VIMRUNTIME . '\diff'
  endif
  let cmd = substitute(cmd, '!', '\!', 'g')
  silent execute '!' . cmd . ' ' . opt . arg1 . ' ' . arg2 . ' > ' . arg3
  if exists('l:shxq_sav')
    let &shellxquote=l:shxq_sav
  endif
endfunction


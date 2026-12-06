" init.vim: Neovim configuration
"
" Folds:   zo open · zc close · za toggle · zR open all · zM close all
" Plugins: :PlugInstall · :PlugUpdate · :PlugUpgrade (updates vim-plug itself)
"          vim-plug: https://github.com/junegunn/vim-plug
" ----------------------------------------------------------------------------

" Plugins {{{
call plug#begin('~/.vim/plugged')

" Shared dependencies {{{
Plug 'nvim-lua/plenary.nvim'                " used by neo-tree, todo-comments, hardtime
Plug 'MunifTanjim/nui.nvim'                 " used by neo-tree, hardtime
" }}}

" Colors & status line {{{
Plug 'folke/tokyonight.nvim'                " colorscheme, also provides the lightline theme
Plug 'itchyny/lightline.vim'                " status line and tab line
Plug 'ryanoasis/vim-devicons'               " file-type icons in the tab line
" }}}

" Syntax & editing {{{
" Parsers are listed in the Treesitter settings below; update them with :TSUpdate
Plug 'nvim-treesitter/nvim-treesitter', {'branch': 'main', 'do': ':TSUpdate'}
Plug 'dense-analysis/ale'                   " asynchronous linting and fixing
Plug 'andymass/vim-matchup'                 " better % matching
Plug 'windwp/nvim-autopairs'                " auto-close brackets and quotes
"Plug 'windwp/nvim-ts-autotag'               " auto-close HTML tags
" }}}

" Navigation {{{
Plug 'nvim-neo-tree/neo-tree.nvim'          " file tree
Plug 'mluders/comfy-line-numbers.nvim'      " relative numbers that are easier to type
" }}}

" UI {{{
Plug 'mhinz/vim-startify'                   " start screen
Plug 'lewis6991/gitsigns.nvim'              " git changes in the sign column
Plug 'lukas-reineke/indent-blankline.nvim'  " indent guides
Plug 'TheGLander/indent-rainbowline.nvim'   " rainbow colors for the indent guides
Plug 'folke/todo-comments.nvim'             " highlight TODO, FIX, NOTE, HACK, WARN, PERF, TEST
Plug 'folke/which-key.nvim'                 " popup listing possible key combinations
Plug 'chentoast/marks.nvim'                 " show marks in the sign column
Plug 'yochem/jumpsigns.nvim'                " show H/M/L jump targets in the sign column
Plug 'sphamba/smear-cursor.nvim'            " animated cursor
" }}}

" Tools {{{
Plug 'm4xshen/hardtime.nvim'                " break bad movement habits
Plug 'vimwiki/vimwiki'                      " personal wiki
Plug 'Kicamon/markdown-table-mode.nvim'     " markdown table formatting
Plug 'akinsho/git-conflict.nvim'            " resolve git conflicts
" }}}

call plug#end()
" }}}

" Options {{{
" Neovim already defaults to: syntax on, filetype plugin indent on, hlsearch,
" incsearch, autoindent, ruler, wildmenu, laststatus=2, encoding=utf-8, wrap,
" foldenable. They are not repeated here.

" Tabs {{{
set tabstop=4           " show a tab as 4 columns
set shiftwidth=4        " indent by 4 columns (>>, <<, auto-indent)
set noexpandtab         " indent with real tabs, not spaces
" }}}

" Interface {{{
set number              " show line numbers...
set relativenumber      " ...relative to the cursor line
set cursorline          " highlight the current line
set showmatch           " briefly jump to the matching bracket
set noshowmode          " the mode is already shown by lightline
set showtabline=2       " always show the tab line
set title               " set the terminal title to the file name
set mouse=a             " enable the mouse everywhere
set lazyredraw          " don't redraw while running macros
set splitbelow          " open horizontal splits below
set splitright          " open vertical splits to the right
set linebreak           " wrap long lines at word boundaries
set foldlevelstart=10   " open most folds when opening a file
" }}}

" Search {{{
set ignorecase          " case-insensitive search...
set smartcase           " ...unless the pattern contains an uppercase letter
" }}}

" Completion {{{
set wildmode=longest,list,full
set completeopt=longest,menuone,preview
set complete+=kspell    " complete from the spell dictionary when spell is on
set omnifunc=syntaxcomplete#Complete   " fallback for filetypes without an omnifunc
set tags=../tags,tags
set path+=.,../,include/,/usr/include/
" }}}

" Spell checking {{{
set spelllang=en_us     " toggle spell checking with \o
" }}}
" }}}

" Colors {{{
" Limited terminals (Linux console, screen, PuTTY...) get a built-in
" 16-color scheme; everything else gets true-color tokyonight.
if $TERM =~ '^\(rxvt\|screen\|interix\|putty\|linux\)\(-.*\)\?$'
	set notermguicolors
	colorscheme koehler
else
	set termguicolors
	colorscheme tokyonight-moon   " variants: tokyonight-{night,storm,day,moon}
endif
" }}}

" Mappings {{{
" <leader> is \ (the default)

" General {{{
" \o: toggle spell checking (o = orthography)
nnoremap <leader>o <Cmd>setlocal spell!<CR>

" j/k move by screen line through wrapped text, but with a count (5j) they
" move by real lines so the relative line numbers stay correct.
nnoremap <expr> j v:count ? 'j' : 'gj'
nnoremap <expr> k v:count ? 'k' : 'gk'
xnoremap <expr> j v:count ? 'j' : 'gj'
xnoremap <expr> k v:count ? 'k' : 'gk'

" CTRL+h/j/k/l: move between splits
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l
" }}}

" Tabs {{{
" Note: these replace CTRL+T (jump back in the tag stack) and
" CTRL+X (decrement number) in normal mode.
nnoremap <C-t> <Cmd>tabnew<CR>
nnoremap <C-n> <Cmd>tabnext<CR>
nnoremap <C-p> <Cmd>tabprevious<CR>
nnoremap <C-x> <Cmd>tabclose<CR>
" }}}

" Clipboard {{{
" Needs a clipboard tool (xclip/xsel, wl-clipboard, pbcopy or win32yank).
" CTRL+C (visual): copy to the system clipboard and the primary selection
xnoremap <C-c> "+ygv"*y
" CTRL+V: paste from the system clipboard (replaces the selection in visual
" mode). This takes over visual-block mode's key: use CTRL+Q for that instead.
nnoremap <C-v> "+P
xnoremap <C-v> "+P
" }}}

" Completion menu {{{
" Enter accepts the selected item while the menu is open
inoremap <expr> <CR> pumvisible() ? "\<C-y>" : "\<C-g>u\<CR>"

" CTRL+N: keyword completion with the first item highlighted
inoremap <expr> <C-n> pumvisible() ? "\<C-n>" :
	\ '<C-n><C-r>=pumvisible() ? "\<lt>Down>" : ""<CR>'

" ALT+,: omni-completion with the first item highlighted
inoremap <expr> <M-,> pumvisible() ? '<C-n>' :
	\ '<C-x><C-o><C-n><C-p><C-r>=pumvisible() ? "\<lt>Down>" : ""<CR>'

" CTRL+Space: omni-completion, falling back to keyword completion when the
" filetype has no omnifunc or omni-completion finds nothing.
" (Some terminals send CTRL+Space as CTRL+@, so map that too.)
function! s:OmniComplete() abort
	if pumvisible() || &omnifunc ==# ''
		return "\<C-n>"
	endif
	return "\<C-x>\<C-o>\<C-r>=pumvisible() ? \"\\<C-n>\\<C-p>\\<C-n>\" : \" \\<BS>\\<C-n>\"\<CR>"
endfunction
inoremap <expr> <C-Space> <SID>OmniComplete()
inoremap <expr> <C-@> <SID>OmniComplete()
" }}}

" Plugins {{{
" \l: toggle the file tree
nnoremap <leader>l <Cmd>Neotree toggle<CR>
" }}}
" }}}

" Plugin settings {{{
" ALE {{{
" Lint on save and when leaving insert mode (not while typing or on open),
" and remove trailing whitespace and blank lines on save.
" Problems open in a 5-line location list that closes once they're fixed.
let g:ale_lint_on_text_changed = 'never'
let g:ale_lint_on_enter = 0
let g:ale_fix_on_save = 1
let g:ale_fixers = {'*': ['remove_trailing_lines', 'trim_whitespace']}
let g:ale_echo_msg_format = '[%linter%] %s [%severity%]'
let g:ale_open_list = 1
let g:ale_list_window_size = 5
" }}}

" Lightline {{{
let g:lightline = {
	\ 'colorscheme': 'tokyonight',
	\ 'component': {'lineinfo': ' %3l:%-2v'},
	\ 'component_function': {
	\	'filename': 'LightlineFilename',
	\	'readonly': 'LightlineReadonly',
	\ },
	\ 'tab_component_function': {'tabnum': 'LightlineWebDevIcons'},
	\ 'separator':    {'left': '', 'right': ''},
	\ 'subseparator': {'left': '', 'right': ''},
	\ }

" File name, the full path for terminal buffers, or the list type for
" quickfix/location list windows
function! LightlineFilename() abort
	if &buftype ==# 'terminal'
		return expand('%:p')
	elseif &buftype ==# 'quickfix'
		return getwininfo(win_getid())[0].loclist ? '[Location List]' : '[Quickfix List]'
	endif
	return expand('%:t') !=# '' ? expand('%:t') : '[No Name]'
endfunction

" RO marker for read-only buffers
function! LightlineReadonly() abort
	return &readonly ? 'RO' : ''
endfunction

" File-type icon in place of the tab number
function! LightlineWebDevIcons(n) abort
	let l:bufnr = tabpagebuflist(a:n)[tabpagewinnr(a:n) - 1]
	return WebDevIconsGetFileTypeSymbol(bufname(l:bufnr))
endfunction
" }}}

" Vimwiki & markdown tables {{{
" Vimwiki treats every .md file as a wiki file, so turn on table mode for
" vimwiki buffers. Without vimwiki, use "FileType markdown" instead.
augroup vimrc
	autocmd!
	autocmd FileType vimwiki ++once Mtm
augroup END
" }}}

" Lua plugins {{{
lua << EOF
-- Treesitter ----------------------------------------------------------------
local parsers = {
	"bash", "c", "cpp", "css", "dockerfile", "html", "javascript", "latex",
	"lua", "make", "markdown", "markdown_inline", "php", "scss", "vim", "zsh",
}
require("nvim-treesitter").install(parsers)  -- skips parsers already installed

-- Turn on treesitter highlighting and indentation for any filetype that has
-- a parser installed.
vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("vimrc_treesitter", { clear = true }),
	callback = function(args)
		if pcall(vim.treesitter.start, args.buf) then
			vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
		end
	end,
})

-- require("nvim-ts-autotag").setup({
-- 	opts = { enable_close_on_slash = true },
-- })

-- Autopairs -----------------------------------------------------------------
local npairs = require("nvim-autopairs")
local Rule = require("nvim-autopairs.rule")

npairs.setup({
	enable_check_bracket_line = false,  -- add a closing bracket even if one already follows
})

-- Also pair < > in PHP and Blade files
npairs.add_rules({ Rule("<", ">", { "php", "blade" }) })

-- Enter between {}: open the block, and recenter the screen if the cursor
-- is outside the middle third of the window.
npairs.get_rule("{"):replace_map_cr(function()
	local res = "<c-g>u<CR><CMD>normal! ====<CR><up><end><CR>"
	local line = vim.fn.winline()
	local height = vim.api.nvim_win_get_height(0)
	if line < height / 3 or height * 2 / 3 < line then
		-- "x" is a placeholder so the indentation isn't lost
		res = res .. "x<ESC>zzs"
	end
	return res
end)

-- UI ------------------------------------------------------------------------
require("gitsigns").setup()
require("ibl").setup(require("indent-rainbowline").make_opts({}))
require("todo-comments").setup()
require("which-key").setup()
require("marks").setup()
require("jumpsigns").setup()
require("comfy-line-numbers").setup()

require("smear_cursor").setup({
	smear_between_buffers = true,
	smear_between_neighbor_lines = true,
	scroll_buffer_space = true,
	smear_insert_mode = true,
})

-- Tools ---------------------------------------------------------------------
require("git-conflict").setup()                   -- adds :GitConflict* commands
require("markdown-table-mode").setup({})

require("hardtime").setup({
	restriction_mode = "hint",  -- "hint" or "block"
	disable_mouse = false,
	disabled_keys = {           -- allow the arrow keys
		["<Up>"] = false,
		["<Down>"] = false,
		["<Left>"] = false,
		["<Right>"] = false,
	},
})
EOF
" }}}
" }}}

" GUI {{{
if exists('g:neovide')
	set guifont=Iosevka\ Nerd\ Font\ Mono:h18   " h18 = font height in px
	let g:neovide_refresh_rate = 240             " about 2x your monitor's refresh rate
endif
" }}}

" DO NOT REMOVE THIS LINE
" vim:foldmethod=marker:foldlevel=0

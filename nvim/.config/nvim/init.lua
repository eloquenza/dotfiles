-- Plugin management remains with the existing vim-plug installation.
vim.cmd([[
  call plug#begin('~/.config/nvim/plugged')
  Plug 'craftzdog/solarized-osaka.nvim'
  Plug 'chriskempson/base16-vim'
  Plug 'ntpeters/vim-better-whitespace'
  Plug 'tpope/vim-surround'
  Plug 'tpope/vim-commentary'
  Plug 'easymotion/vim-easymotion'
  Plug 'godlygeek/tabular'
  Plug 'mbbill/undotree'
  Plug 'kana/vim-operator-user'
  Plug 'machakann/vim-highlightedyank'
  Plug 'w0rp/ale'
  Plug 'vim-airline/vim-airline'
  Plug 'vim-airline/vim-airline-themes'
  Plug 'majutsushi/tagbar'
  call plug#end()
]])

vim.g.python3_host_prog = vim.fn.exepath('python3')
vim.g.ale_completion_enabled = 1
vim.g.ale_sign_column_always = 1
vim.g.ale_sign_error = '>>'
vim.g.ale_sign_warning = '--'
vim.g.ale_echo_msg_error_str = 'ERR'
vim.g.ale_echo_msg_warning_str = 'WAR'
vim.g.ale_echo_msg_format = '[%severity%] - [%linter%] %s'
vim.g.ale_statusline_format = { 'E %d', 'W %d', 'TEST' }
vim.g.airline_powerline_fonts = 1
vim.g.airline_symbols_ascii = 1
vim.g['airline#extensions#ale#enabled'] = 1

local opt = vim.opt
opt.encoding = 'utf-8'
opt.scrolloff = 7
opt.wildmenu = true
opt.wildignore = { '*.o', '*~', '*.pyc' }
opt.ruler = true
opt.cmdheight = 1
opt.hidden = true
opt.backspace = { 'eol', 'start', 'indent' }
opt.whichwrap:append('<,>,h,l')
opt.list = true
opt.showbreak = '↪'
opt.listchars = { eol = '¬', extends = '…', precedes = '…', tab = '→ ', nbsp = '␣', trail = '•' }
opt.matchpairs:append('<:>')
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true
opt.showmatch = true
opt.matchtime = 2
opt.expandtab = true
opt.smarttab = true
opt.shiftwidth = 4
opt.tabstop = 4
opt.linebreak = true
opt.textwidth = 500
opt.autoindent = true
opt.smartindent = true
opt.wrap = true
opt.cursorline = true
opt.relativenumber = true
opt.number = true
opt.splitbelow = true
opt.splitright = true
opt.inccommand = 'nosplit'
opt.backupdir = vim.fn.stdpath('config') .. '/tmp/backups//'
opt.undodir = vim.fn.stdpath('config') .. '/tmp/undo//'
opt.backup = false
opt.undofile = true
opt.undolevels = 500
opt.undoreload = 500
opt.clipboard = 'unnamedplus'
opt.laststatus = 2

vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
local map = vim.keymap.set
map('n', '<Space>', '<Nop>')
map('x', '<Leader>y', '"+y')
map('x', '<Leader>d', '"+d')
map('n', '<Leader>yy', '"+yy')
map({ 'n', 'x' }, '<Leader>p', '"+p')
map({ 'n', 'x' }, '<Leader>P', '"+P')
map('x', '<C-c>', '"*y')
map('n', '<C-J>', '<C-W><C-J>')
map('n', '<C-K>', '<C-W><C-K>')
map('n', '<C-L>', '<C-W><C-L>')
map('n', '<C-H>', '<C-W><C-H>')
vim.cmd([[cabbrev Wq wq
cabbrev W w
cabbrev Q q
cmap w!! w !sudo tee % > /dev/null]])
map('n', '<F5>', '<Cmd>UndotreeToggle<CR>')
map('n', '<F6>', '<Cmd>TagbarToggle<CR>')
map('n', '<Leader>k', '<Plug>(ale_previous_wrap)')
map('n', '<Leader>j', '<Plug>(ale_next_wrap)')

local group = vim.api.nvim_create_augroup('user_config', { clear = true })
vim.api.nvim_create_autocmd('FileType', {
  group = group,
  pattern = { 'markdown', 'yaml', 'text' },
  callback = function() vim.opt_local.wrap = true; vim.opt_local.linebreak = true end,
})
vim.api.nvim_create_autocmd('BufWritePre', {
  group = group,
  callback = function()
    if vim.fn.exists(':StripWhitespace') == 2 then vim.cmd('StripWhitespace') end
  end,
})
vim.api.nvim_create_autocmd('ColorScheme', {
  group = group,
  callback = function() vim.api.nvim_set_hl(0, 'Comment', { italic = true }) end,
})
vim.api.nvim_create_autocmd('VimEnter', {
  group = group,
  once = true,
  callback = function()
    local ok = pcall(vim.cmd.colorscheme, 'noctalia')
    if not ok then pcall(vim.cmd.colorscheme, 'solarized-osaka') end
  end,
})

vim.cmd([[set cpoptions+=y
inoreabbrev dennis@ dennisgrabowski@gmx.de
inoreabbrev dennis.@ dennis.grabowski@stud.hs-hannover.de
inoreabbrev grabowski@ grabowski@tixeltec.com]])

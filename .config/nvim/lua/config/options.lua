local opt = vim.opt

opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.wrap = true
opt.linebreak = true
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.autoindent = true
vim.o.breakindent = true
opt.smartindent = true
opt.swapfile = false
opt.signcolumn = "yes"
opt.winborder = "rounded"
opt.termguicolors = true
opt.undofile = true
opt.showmatch = true
opt.confirm = true
opt.mouse = "a"
opt.conceallevel = 1

opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true
opt.inccommand = "split"

opt.splitbelow = true
opt.splitright = true
opt.clipboard = vim.env.SSH_TTY and "" or "unnamedplus"

opt.redrawtime = 10000
opt.maxmempattern = 20000

vim.g.autoformat = true

vim.wo.foldmethod = "expr"
opt.foldlevel = 99
vim.o.foldtext = ""
vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"

vim.o.sessionoptions = "blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions"

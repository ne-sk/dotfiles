local map = vim.keymap.set

map("n", "<Space>", "<Nop>")
map("n", "q", "<Cmd>q<CR>", { silent = true })

map("n", "m", "q") -- move macro record to m

map("n", ";", ":")

-- Better line start/end (more comfortable than $ and ^)
map({ "n", "x" }, "ge", "$", { desc = "Go to end of line" })
map({ "n", "x" }, "ga", "^", { desc = "Go to start of line" })

-- Tab/Shift-Tab: Like browser tabs, feels natural
map("n", "<Tab>", "<cmd>bnext<CR>", { desc = "Next buffer" })
map("n", "<S-Tab>", "<cmd>bprevious<CR>", { desc = "Previous buffer" })

-- Save file (works in all modes)
map({ "i", "x", "n", "s" }, "<C-s>", "<cmd>w<cr><esc>", { desc = "Save File" })

-- Smart j/k: moves by visual lines when no count, real lines with count
map({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { desc = "Down", expr = true, silent = true })
map({ "n", "x" }, "<Down>", "v:count == 0 ? 'gj' : 'j'", { desc = "Down", expr = true, silent = true })
map({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { desc = "Up", expr = true, silent = true })
map({ "n", "x" }, "<Up>", "v:count == 0 ? 'gk' : 'k'", { desc = "Up", expr = true, silent = true })

-- Move between windows with Ctrl+hjkl or Ctrl+Arrows (like tmux)
map("n", "<C-h>", "<C-w>h", { desc = "Go to Left Window", remap = true })
map("n", "<C-j>", "<C-w>j", { desc = "Go to Lower Window", remap = true })
map("n", "<C-k>", "<C-w>k", { desc = "Go to Upper Window", remap = true })
map("n", "<C-l>", "<C-w>l", { desc = "Go to Right Window", remap = true })

map("n", "<C-Left>", "<C-w>h", { desc = "Go to Left Window", remap = true })
map("n", "<C-Down>", "<C-w>j", { desc = "Go to Lower Window", remap = true })
map("n", "<C-Up>", "<C-w>k", { desc = "Go to Upper Window", remap = true })
map("n", "<C-Right>", "<C-w>l", { desc = "Go to Right Window", remap = true })

map({ "i", "n" }, "<esc>", "<cmd>noh<cr><esc>", { desc = "Escape and Clear hlsearch" })

-- x deletes without clobbering the unnamed register
map({ "n", "v" }, "x", '"_x')

-- Better paste (doesn't replace clipboard with deleted text)
map("v", "p", '"_dP', { noremap = true, silent = true })

-- LSP Code Keymaps
map("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code Actions" })
map("n", "<leader>cr", vim.lsp.buf.rename, { desc = "Code Rename" })
map("n", "<leader>k", vim.lsp.buf.hover, { desc = "Hover Documentation" })
map("n", "K", vim.lsp.buf.hover, { desc = "Hover (alt)" })
map("n", "gd", vim.lsp.buf.definition, { desc = "Goto Definition" })

-- delete buffer
map("n", "<leader>bd", "<cmd>bp|bd #<CR>", { desc = "Close current buffer" })

-- exit terminal mode to normal mode
vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], { desc = "Exit terminal mode" })

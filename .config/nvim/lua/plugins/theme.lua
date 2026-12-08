vim.pack.add({ "https://github.com/sainnhe/gruvbox-material" })

vim.g.gruvbox_material_enable_italics = true
vim.g.gruvbox_material_background = "medium"
vim.g.gruvbox_material_better_performance = 1
vim.cmd.colorscheme("gruvbox-material")

-- vim.pack.add({ "https://github.com/sainnhe/everforest" })
--
-- vim.g.everforest_enable_italics = true
-- vim.g.everforest_background = "hard"
-- vim.g.everforest_better_performance = 1
-- vim.cmd.colorscheme("everforest")

vim.cmd(":hi statusline guibg=NONE")

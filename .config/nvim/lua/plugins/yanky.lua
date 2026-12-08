vim.pack.add({ "https://github.com/gbprod/yanky.nvim" })

require("yanky").setup({
	highlight = {
		on_put = false,
		on_yank = false,
		timer = 500,
	},
})

require("telescope").load_extension("yank_history")

vim.keymap.set({ "n", "x" }, "p", "<Plug>(YankyPutAfter)")
vim.keymap.set({ "n", "x" }, "P", "<Plug>(YankyPutBefore)")
vim.keymap.set({ "n", "x" }, "gp", "<Plug>(YankyGPutAfter)")
vim.keymap.set({ "n", "x" }, "gP", "<Plug>(YankyGPutBefore)")

vim.keymap.set("n", "<c-p>", "<Plug>(YankyPreviousEntry)")
vim.keymap.set("n", "<c-n>", "<Plug>(YankyNextEntry)")

vim.keymap.set("n", "<leader>p", "<cmd>Telescope yank_history <CR>", { desc = "Yank History (Telescope)" })

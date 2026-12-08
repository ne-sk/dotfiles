vim.pack.add({ "https://github.com/folke/trouble.nvim" })

require("trouble").setup({
	win = {
		wo = {
			wrap = true,
		},
	},
})

vim.keymap.set("n", "<leader>xx", ":Trouble diagnostics toggle<CR>", { desc = "Trouble" })

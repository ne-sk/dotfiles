vim.pack.add({
	{
		src = "https://github.com/nvim-telescope/telescope.nvim",
		version = vim.version.range("*"),
	},
	-- dependencies
	"https://github.com/nvim-lua/plenary.nvim",
})


local builtin = require("telescope.builtin")

vim.keymap.set("n", "<leader><Space>", builtin.find_files, { desc = "Telescope find files" })
vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Telescope live grep" })
vim.keymap.set("n", "<leader>,", builtin.buffers, { desc = "Telescope buffers" })
vim.keymap.set("n", "<leader>fr", builtin.oldfiles, { desc = "Recent files" })
vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Telescope help tags" })
vim.keymap.set("n", "<leader>fc", function()
	builtin.find_files({ cwd = "~/.config/nvim" })
end, { desc = "Find config files" })

vim.pack.add({
	{
		src = "https://github.com/obsidian-nvim/obsidian.nvim",
		version = vim.version.range("*"), -- use latest release, remove to use latest commit
	},
})

require("obsidian").setup({
	legacy_commands = false, -- this will be removed in 4.0.0
	workspaces = {
		{
			name = "personal",
			path = "~/notes",
		},
	},
	frontmatter = { enabled = false },
	templates = { folder = "Templates" },
	ui = { enable = false },
	attachments = {
		folder = "Attachments",
	},
	note_id_func = require("obsidian.builtin").title_id,
})

local builtin = require("telescope.builtin")

vim.keymap.set("n", "<leader>og", function()
	builtin.live_grep({ cwd = "~/writing" })
end, { desc = "Grep Obsidian file contents" })
vim.keymap.set("n", "<leader>os", "<cmd>:Obsidian quick_switch<cr>", { desc = "Search filenames in Obsidian" })
vim.keymap.set("n", "<leader>on", "<cmd>:Obsidian new<cr>", { desc = "Create new file in Obsidian" })

vim.pack.add({
	"https://github.com/nvim-tree/nvim-web-devicons",
	"https://github.com/nvim-lualine/lualine.nvim",
})

require("lualine").setup({
	options = {
		theme = "gruvbox-material",
		-- section_separators = "",
		-- component_separators = "",
		-- ...any other options you already have
	},
	tabline = {
		lualine_a = {
			{
				"buffers",
				mode = 0,
				max_length = vim.o.columns,
				-- buffers_color = {
				-- 	active = { bg = "#dddddd", fg = "#0e0e0e", gui = "bold" },
				-- 	inactive = { bg = "#2a2a2a", fg = "#9a9a9a" },
				-- },
			},
		},
		lualine_z = { "branch" },
	},
})

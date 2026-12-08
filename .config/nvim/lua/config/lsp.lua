vim.lsp.enable({
	"lua_ls",
	"cssls",
	"eslint",
	"html",
	"astro",
	"jsonls",
	"pyright",
	"texlab",
	"tsc",
	"yamlls",
	"bashls",
	"ruff_format",
	"emmet_language_server",
	-- "tailwindcss",
	"tinymist",
})

vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			diagnostics = {
				globals = { "vim" },
			},
		},
	},
})

vim.lsp.config("tinymist", {
	cmd = { "tinymist" },
	filetypes = { "typst" },
	settings = {},
})

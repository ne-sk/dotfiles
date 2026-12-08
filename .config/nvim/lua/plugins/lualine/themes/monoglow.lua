-- ~/.config/nvim/lua/lualine/themes/monoglow.lua
-- Mono Glow lualine theme (palette from wnkz/monoglow.nvim, APACHE-2.0)

local c = {
	bg = "#121212",
	bg_dark = "#0e0e0e",
	fg = "#cccccc",
	fg_light = "#dddddd",
	gray = "#7a7a7a",
	surface = "#2a2a2a",
	overlay = "#4a4a4a",
	green = "#1bfd9c",
	red = "#fd1b7c",
	slate = "#708090",
	cyan = "#66b2b2",
}

local function mode(color)
	return {
		a = { bg = color, fg = c.bg_dark, gui = "bold" },
		b = { bg = c.surface, fg = c.fg },
		c = { bg = c.bg_dark, fg = c.gray },
	}
end

return {
	normal = mode(c.fg_light),
	insert = mode(c.green),
	visual = mode(c.slate),
	replace = mode(c.red),
	command = mode(c.cyan),
	terminal = mode(c.green),
	inactive = {
		a = { bg = c.surface, fg = c.gray },
		b = { bg = c.surface, fg = c.gray },
		c = { bg = c.bg_dark, fg = c.overlay },
	},
}

---@type frosty.Theme
local M = {
	alt = "#698992",
	alt_bg = "#2c2d39",
	bg = "#16161c",
	comment = "#676580",
	constant = "#c7c6e2",
	fg = "#dcdce2",
	func = "#8c8a98",
	keyword = "#8c8a98",
	line = "#16161c",
	number = "#82aab4",
	operator = "#a28ac0",
	property = "#dcdce2",
	string = "#ca9f66",
	type = "#ab8657",
	visual = "#2c2d39",
	diag_red = "#698992",
	diag_blue = "#8c8a98",
	diag_yellow = "#698992",
	diag_green = "#a34f6a",
	mini_diff_add = "#7c9291",
	mini_diff_cha = "#ca9f66",
	mini_diff_del = "#c15d7c",
	indent_hl = "#2c2d39",
}

---@type frosty.Theme.Terminal
M.colormap = {
	black = M.alt_bg,
	grey = M.comment,
	red = M.diag_red,
	orange = M.number,
	green = M.property,
	yellow = M.func,
	blue = M.constant,
	purple = M.keyword,
	magenta = M.type,
	cyan = M.string,
	white = M.fg,
}

return M

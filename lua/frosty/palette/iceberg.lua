---@type frosty.Theme
local M = {
	alt = "#5d708a",
	alt_bg = "#272c42",
	bg = "#161821",
	comment = "#6b7089",
	constant = "#c6c8d1",
	fg = "#d2d4de",
	func = "#818596",
	keyword = "#818596",
	line = "#161821",
	number = "#748cad",
	operator = "#8b81ae",
	property = "#d2d4de",
	string = "#78a0aa",
	type = "#91acd1",
	visual = "#272c42",
	diag_red = "#5d708a",
	diag_blue = "#818596",
	diag_yellow = "#5d708a",
	diag_green = "#a65a5b",
	mini_diff_add = "#9ca573",
	mini_diff_cha = "#c38f6b",
	mini_diff_del = "#c36a6b",
	indent_hl = "#272c42",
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

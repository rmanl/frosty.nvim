---@type frosty.Theme
local M = {
	alt = "#5e81ac",
	alt_bg = "#2e3440",
	bg = "#191d24",
	comment = "#616e88",
	constant = "#b8bfcc",
	fg = "#cdd2dc",
	func = "#7b88a1",
	keyword = "#7b88a1",
	line = "#191d24",
	number = "#b48ead",
	operator = "#81a1c1",
	property = "#cdd2dc",
	string = "#a3be8c",
	type = "#8fbcbb",
	visual = "#2e3440",
	diag_red = "#5e81ac",
	diag_blue = "#7b88a1",
	diag_yellow = "#5e81ac",
	diag_green = "#a25259",
	mini_diff_add = "#a3be8c",
	mini_diff_cha = "#ebcb8b",
	mini_diff_del = "#bf616a",
	indent_hl = "#2e3440",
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

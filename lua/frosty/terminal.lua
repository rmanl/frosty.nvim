local M = {}
local Util = require("frosty.util")

---Returns the terminal colors associated with a theme, and optionally the entire
---palette.
---@param with_palette boolean include the theme's palette colors
---@return table
function M.colors(with_palette)
	---@type frosty.Config
	local Config = require("frosty").options()
	local palette = require("frosty.palette").get(Config.theme)
	palette.dim = Util.blend(palette.bg, 0.9, "#000000")
	if with_palette then
		return vim.tbl_deep_extend("force", palette.colormap, palette)
	end
	return palette.colormap
end

---Sets the vim terminal colors if `term_colors` is set in `frosty.Config`.
function M.setup()
	---@type frosty.Config
	local Config = require("frosty").options()
	if not Config.term_colors then
		return
	end
	local colors = M.colors(false)
	vim.g.terminal_color_0 = colors.black
	vim.g.terminal_color_1 = colors.red
	vim.g.terminal_color_2 = colors.green
	vim.g.terminal_color_3 = colors.yellow
	vim.g.terminal_color_4 = colors.blue
	vim.g.terminal_color_5 = colors.purple
	vim.g.terminal_color_6 = colors.cyan
	vim.g.terminal_color_7 = colors.white
	vim.g.terminal_color_8 = colors.grey
	vim.g.terminal_color_9 = colors.orange
	vim.g.terminal_color_10 = colors.green
	vim.g.terminal_color_11 = colors.yellow
	vim.g.terminal_color_12 = colors.blue
	vim.g.terminal_color_13 = colors.magenta
	vim.g.terminal_color_14 = colors.cyan
	vim.g.terminal_color_15 = colors.white
end

---Sets the terminal's default bg to the theme bg while nvim runs, if `transparent` and `terminal_bg` are set.
function M.set_bg()
	---@type frosty.Config
	local Config = require("frosty").options()
	local group = vim.api.nvim_create_augroup("frosty_terminal_bg", { clear = true })
	if not (Config.transparent and Config.terminal_bg) then
		return
	end
	local palette = require("frosty.palette").get(Config.theme)
	local bg = Config.alt_bg and palette.alt_bg or palette.bg
	local function set()
		vim.api.nvim_ui_send("\27]11;" .. bg .. "\7")
	end
	local function reset()
		vim.api.nvim_ui_send("\27]111\7")
	end
	set()
	vim.api.nvim_create_autocmd("VimResume", { group = group, callback = set })
	vim.api.nvim_create_autocmd({ "VimSuspend", "VimLeavePre" }, { group = group, callback = reset })
end

return M

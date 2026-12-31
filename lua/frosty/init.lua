local Config = require("frosty.config")
local M = {
	---@type frosty.Config
	__opts = {},
	---@type frosty.Config
	__user_opts = {},
}

---Returns a read-only copy of the config.
---@return frosty.Config
function M.options()
	return vim.deepcopy(M.__opts)
end

---Apply the colorscheme (same as `:colorscheme frosty`).
---@param theme string?
function M.load(theme)
	M.__opts.theme = theme or M.__opts.theme
	vim.cmd("hi clear")
	if vim.fn.exists("syntax_on") then
		vim.cmd("syntax reset")
	end
	vim.o.termguicolors = true
	vim.g.colors_name = M.__opts.theme
	require("frosty.highlights").setup()
	require("frosty.terminal").setup()
	require("frosty.terminal").set_bg()
end

---Set the config options.
---@param opts frosty.Config
function M.setup(opts)
	M.__user_opts = vim.deepcopy(opts or {})
	---@type frosty.Config
	M.__opts = vim.tbl_deep_extend("force", Config.default, M.__user_opts)
	M.__theme = M.__opts.theme
end

---Apply per-colorscheme overrides (e.g. `alt_bg`) on top of the options given to `setup()`.
---@param overrides frosty.Config
function M.setup_variant(overrides)
	---@type frosty.Config
	M.__opts = vim.tbl_deep_extend("force", Config.default, M.__user_opts, overrides or {})
	M.__theme = M.__opts.theme
end

return M

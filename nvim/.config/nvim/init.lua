require("vimconfig")
require("remappings")

-- Lazy
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable", -- latest stable release
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup("plugins")
require("current-theme")

vim.g.tmux_resizer_resize_count = 3
vim.g.tmux_resizer_vertical_resize_count = 3

------------------------------------------------

local choose_alpha_theme = function(opts)
	local pickers = require("telescope.pickers")
	local finders = require("telescope.finders")
	local actions = require("telescope.actions")
	local action_state = require("telescope.actions.state")
	opts = opts or {}
	pickers
		.new(opts, {
			prompt_title = "Choose a theme",
			finder = finders.new_table({ results = { "Dashboard", "Startify", "Theta" } }),
			sorter = require("telescope.config").values.generic_sorter(opts),
			attach_mappings = function(prompt_bufnr, map)
				actions.select_default:replace(function()
					actions.close(prompt_bufnr)
					local selection = action_state.get_selected_entry()
					vim.g.alpha_theme = selection.value
					set_alpha_theme(selection.value)
				end)
				return true
			end,
		})
		:find()
end

local set_alpha_theme = function(theme)
	if type(theme) ~= string then
		return nil
	end
	-- nvim.api.
end

vim.keymap.set("n", "<leader>ta", function()
	choose_alpha_theme({ layout_config = { width = 0.4, height = 0.5 }, layout_strategy = "center" })
end)

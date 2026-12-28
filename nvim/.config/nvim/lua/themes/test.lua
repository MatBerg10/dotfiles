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
					vim.g.alpha_theme = selection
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
end

choose_alpha_theme()

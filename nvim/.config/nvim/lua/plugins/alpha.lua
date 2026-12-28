local choose_alpha_theme = function()
	local pickers = require("telescope.pickers")
	local finders = require("telescope.finders")

	pickers
		.new({}, {
			prompt_title = "Choose a theme",
			finder = finders.new_table({ results = { "Dashboard", "Startify", "Theta" } }),
			sorter = require("telescope.config").values.generic_sorter({}),
		})
		:find()
end

local set_alpha_theme = function(theme)
	if type(theme) ~= string then
		return nil
	end
end

return {
	"goolord/alpha-nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		require("alpha").setup(require("themes.theta").config)
		width = 1920
		height = 1080
	end,
}

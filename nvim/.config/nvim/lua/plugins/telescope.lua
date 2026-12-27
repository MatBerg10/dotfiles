return {
	{
		"nvim-lua/plenary.nvim",
		dependencies = {
			{ "nvim-telescope/telescope.nvim" },
		},
	},

	{
		"nvim-telescope/telescope.nvim",
		dependencies = { { "nvim-lua/plenary.nvim" } },
		config = function()
			-- TRY TO MAKE TELESCOPE COLOR CHANGE PER COLORSCHEME (EDIT COLORSCHEME PLUGIN) -> BROWSE HIGHLIGHT GROUPS ==> :Telescope highlights
			local colors = require("catppuccin.palettes").get_palette()
			local function set_telescope_hl()
				local TelescopeColor = {

					TelescopeNormal = { bg = colors.mantle, fg = colors.text },
					TelescopeBorder = { bg = colors.mantle, fg = colors.mantle },

					TelescopePromptNormal = { bg = colors.surface0 },
					TelescopePromptTitle = { bg = colors.red, fg = "#000000", bold = true },
					TelescopePromptBorder = { bg = colors.surface0, fg = colors.surface0 },
					TelescopePromptCounter = { bg = colors.surface0 },

					TelescopeResultsTitle = { fg = colors.mantle, bg = colors.surface0 },

					TelescopeSelection = { bg = colors.surface0 },

					TelescopePreviewTitle = { bg = colors.green, fg = colors.mantle, bold = true },
					TelescopeMatching = { fg = colors.red },
				}

				for hl, col in pairs(TelescopeColor) do
					vim.api.nvim_set_hl(0, hl, col)
				end
			end

			set_telescope_hl()
			vim.api.nvim_create_autocmd("ColorScheme", { callback = set_telescope_hl })

			require("telescope").setup({
				defaults = {
					vimgrep_arguments = {
						"rg",
						"-L",
						"--color=never",
						"--no-heading",
						"--with-filename",
						"--line-number",
						"--column",
						"--smart-case",
					},
					prompt_prefix = " ⌕ ",
					selection_caret = "  ",
					entry_prefix = "  ",
					initial_mode = "insert",
					selection_strategy = "reset",
					sorting_strategy = "ascending",
					layout_strategy = "horizontal",
					results_title = false,
					layout_config = {
						horizontal = {
							prompt_position = "top",
							-- results = {
							-- 	height = 0.5,
							-- },
							-- preview_width = 0.55,
							-- results_width = 0.8,
						},
						vertical = {
							mirror = false,
							prompt_position = "top",
						},
						width = 0.8,
						height = 0.9,
						preview_cutoff = 120,
					},
				},
				file_sorter = require("telescope.sorters").get_fuzzy_file,
				file_ignore_patterns = { "node_modules" },
				generic_sorter = require("telescope.sorters").get_generic_fuzzy_sorter,
				path_display = { "truncate" },
				winblend = 0,
				border = {},
				borderchars = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" }, --{ " ", " ", " ", " ", " ", " ", " ", " " },
				color_devicons = true,
				set_env = { ["COLORTERM"] = "truecolor" }, -- default = nil,
				file_previewer = require("telescope.previewers").vim_buffer_cat.new,
				grep_previewer = require("telescope.previewers").vim_buffer_vimgrep.new,
				qflist_previewer = require("telescope.previewers").vim_buffer_qflist.new,
				-- Developer configurations: Not meant for general override
				buffer_previewer_maker = require("telescope.previewers").buffer_previewer_maker,
				mappings = {
					i = {
						["<esc>"] = require("telescope.actions").close,
						["<C-u>"] = false,
					},
					n = {
						["q"] = require("telescope.actions").close,
					},
				},
				extensions = {
					fzf = {
						fuzzy = true, -- false will only do exact matching
						override_generic_sorter = true, -- override the generic sorter
						override_file_sorter = true, -- override the file sorter
						case_mode = "smart_case", -- or "ignore_case" or "respect_case"
						-- the default case_mode is "smart_case"
					},
				},

				pickers = {
					find_files = {
						hidden = true,
					},
				},
				preview = {
					treesitter = true,
				},
			})
		end,
	},

	{
		"nvim-telescope/telescope-fzf-native.nvim",
		dependencies = { "nvim-telescope/telescope.nvim", "nvim-lua/plenary.nvim" },
		build = "make",
		config = function()
			require("telescope").load_extension("fzf")
		end,
	},

	{
		"nvim-telescope/telescope-ui-select.nvim",
		dependencies = { "nvim-telescope/telescope.nvim", "nvim-lua/plenary.nvim" },
		config = function()
			require("telescope").setup({
				extensions = {
					["ui-select"] = {
						require("telescope.themes").get_dropdown({}),
					},
				},
			})
			require("telescope").load_extension("ui-select")
		end,
	},

	{
		"nvim-telescope/telescope-file-browser.nvim",
		dependencies = { "nvim-telescope/telescope.nvim", "nvim-lua/plenary.nvim" },
		keys = {
			{
				"<leader>fb",
				function()
					require("telescope").extensions.file_browser.file_browser({ path = vim.fn.expand("%:p:h") })
				end,
			},
		},
	},

	{
		"andrewberty/telescope-themes",
		dependencies = { "nvim-telescope/telescope.nvim", "nvim-lua/plenary.nvim" },
		config = function()
			require("telescope").load_extension("themes")
		end,

		keys = {
			{ "<leader>ts", "<cmd>Telescope themes<CR>" },
		},
	},
}

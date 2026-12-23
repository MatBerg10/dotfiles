return {
	"stevearc/conform.nvim",
	event = { "BufReadPre", "BufNewFile" },
	config = function()
		local conform = require("conform")
		conform.setup({
			formatter_by_ft = {
				assembly = { "asmfmt" },
				bash = { "shellcheck", "shfmt" },
				c = { "clang-format", "ast-grep" },
				cmake = { "cmake_format" },
				csharp = { "csharpier" },
				cpp = { "clang-format", "ast-grep" },
				css = { "prettierd", "ast-grep" },
				go = { "goimports", "goimports_reviser", "golines", "ast-grep" },
				html = { "prettierd", "ast-grep" },
				json = { "prettierd", "biome-check" },
				javascript = { "ast-grep", "biome-check" },
				kotlin = { "ktfmt", "ast-grep" },
				lua = { "stylua", "ast-grep" },
				make = { "mbake" },
				markdown = { "markdown" },
				python = { "black", "ast-grep", "isort", "json-repair" },
				rust = { "rustfmt", "ast-grep" },
				typescript = { "eslint_d", "ast-grep", "biome-check" },
				lua = { "stylua", "ast-grep" },
				csharp = { "csharpier", "ast-grep" },
				cmake = { "cmake_format" },
				java = { "google-java-format", "ast-grep" },
				yaml = { "yamlfmt" },
			},
			format_on_save = {
				lsp_fallback = true,
				async = false,
				timeout_ms = 500,
			},
			vim.keymap.set({ "n", "v" }, "gf", function()
				conform.format({
					lsp_fallback = true,
					async = false,
					timeout_ms = 500,
				})
			end),

			vim.api.nvim_create_autocmd("BufWritePre", {
				pattern = "*",
				callback = function(args)
					require("conform").format({ bufnr = args.buf })
				end,
			}),
		})
	end,
}

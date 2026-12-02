return {
	{
		"williamboman/mason.nvim",
		config = function()
			require("mason").setup({
				ensure_installed = {
					"ast_grep",
					"bacon",
					"bacon_ls",
					"biome",
					"checkmake",
					"cmakelang",
					"cmakelint",
					"codespell",
					"cpplint",
					"htmlhint",
					"jsonlint",
					"pylint",
					"shellharden",
					"standardjs",
					"standardts",
					"write_good",

					"asmfmt",
					"black",
					"clang_format",
					"csharpier",
					"goimports",
					"golines",
					"isort",
					"jq",
					"prettier",
					"prettierd",
					"rustfmt",
					"shfmt",
					"stylua",
				},
			})
		end,
	},

	{
		"williamboman/mason-lspconfig.nvim",
		config = function()
			require("mason-lspconfig").setup({
				ensure_installed = {
					"asm_lsp",
					"ast_grep",
					"bashls",
					"biome",
					"clangd",
					"cssls",
					"gopls",
					"harper_ls",
					"html",
					"jdtls",
					"jsonls",
					"lua_ls",
					"markdown_oxide",
					"neocmake",
					"omnisharp",
					"pylsp",
					"rust_analyzer",
					"tailwindcss",
					"ts_ls",
				},
			})
		end,
	},

	{
		"neovim/nvim-lspconfig",
		config = function()
			local lspconfig = require("lspconfig")
			local capabilities = require("cmp_nvim_lsp").default_capabilities()

			vim.lsp.config("asm_lsp", {
				cmd = {"asm_lsp"},
				capabilities = capabilities,
				filetypes = {"asm", "s", "S"},
			})
			vim.lsp.config("ast_grep", {
				cmd = {"ast_grep"},
				capabilities = capabilities,
				filetypes = {"c", "cpp", "rs", "go", "java", "py", "cs", "js", "jsx", "ts", "html", "css", "kt", "dart", "lua" }
			})
			vim.lsp.config("bashls", {
				cmd = {"bashls"},
				capabilities = capabilities,
				filetypes = {"sh"},
			})
			vim.lsp.config("biome", {
				cmd = {"biome"},
				capabilities = capabilities,
				filetypes = {"json", "js", "ts"},
			})
			vim.lsp.config("clangd", {
				cmd = {"clangd"},
				capabilities = capabilities,
				filetypes = {"c", "cpp"},
			})
			vim.lsp.config("cssls", {
				cmd = {"cssls"},
				capabilities = capabilities,
				filetypes = {"css", "less", "scss"},
			})
			vim.lsp.config("gopls", {
				cmd = {"gopls"},
				capabilities = capabilities,
				filetypes = {"go"},
			})
			vim.lsp.config("harper_ls", {
				capabilities = capabilities,
				filetypes = {"md", "rs", "ts", "js", "py", "go", "c", "cpp", "rb", "cs", "toml", "lua", "java" },
			})
			vim.lsp.config("html", {
				-- cmd = {"html"},
				capabilities = capabilities,
				filetypes = {},
			})
			vim.lsp.config("jdtls", {
				cmd = {"jdtls"},
				capabilities = capabilities,
				filetypes = {"java"},
			})
			vim.lsp.config("jsonls", {
				cmd = {"jsonls"},
				capabilities = capabilities,
				filetypes = {"json"},
			})
			vim.lsp.config("lua_ls", {
				-- cmd = {"lua_ls"},
				capabilities = capabilities,
				filetypes = {"lua"},
			})
			vim.lsp.config("markdown_oxide", {
				cmd = {"markdown_oxide"},
				capabilities = capabilities,
				filetypes = {"md"},
			})
			vim.lsp.config("neocmake", {
				cmd = {"neocmake"},
				capabilities = capabilities,
			})
			vim.lsp.config("omnisharp", {
				cmd = {"omnisharp"},
				capabilities = capabilities,
				filetypes = {"cs"},
			})
			vim.lsp.config("pylsp", {
				cmd = {"pylsp"},
				capabilities = capabilities,
				filetypes = {"py"},
			})
			vim.lsp.config("tailwindcss", {
				cmd = {"tailwindcss"},
				capabilities = capabilities,
				filetypes = {"css"},
			})
			vim.lsp.config("rust_analyzer", {
				settings = {
					["rust_analyzer"] = {
						diagnostics = {
							experimental = {
								enable = true,
							},
						},
					},
				},
				capabilities = capabilities,
			})
			vim.lsp.config("ts_ls", {
				cmd = {"ts_ls"},
				capabilities = capabilities,
				filetypes = {"ts", "js"},
			})
		end
	},

	{
		"nvimtools/none-ls.nvim",
		config = function()
			local null_ls = require("null-ls")
			null_ls.setup({
				sources = {
					null_ls.builtins.diagnostics.ast_grep,
					null_ls.builtins.diagnostics.bacon,
					null_ls.builtins.diagnostics.bacon_ls,
					null_ls.builtins.diagnostics.biome,
					null_ls.builtins.diagnostics.checkmake,
					null_ls.builtins.diagnostics.cmakelang,
					null_ls.builtins.diagnostics.cmakelint,
					null_ls.builtins.diagnostics.codespell,
					null_ls.builtins.diagnostics.cpplint,
					null_ls.builtins.diagnostics.htmlhint,
					null_ls.builtins.diagnostics.jsonlint,
					null_ls.builtins.diagnostics.pylint,
					null_ls.builtins.diagnostics.rstcheck,
					null_ls.builtins.diagnostics.shellharden,
					null_ls.builtins.diagnostics.standardjs,
					null_ls.builtins.diagnostics.standardts,
					null_ls.builtins.diagnostics.stylelint,
					null_ls.builtins.diagnostics.write_good,

					null_ls.builtins.formatting.asmfmt,
					null_ls.builtins.formatting.ast_grep,
					null_ls.builtins.formatting.biome,
					null_ls.builtins.formatting.black,
					null_ls.builtins.formatting.clang_format,
					null_ls.builtins.formatting.cmakelang,
					null_ls.builtins.formatting.csharpier,
					null_ls.builtins.formatting.goimports,
					null_ls.builtins.formatting.golines,
					null_ls.builtins.formatting.isort,
					null_ls.builtins.formatting.jq,
					null_ls.builtins.formatting.prettier,
					null_ls.builtins.formatting.prettierd,
					null_ls.builtins.formatting.rustfmt,
					null_ls.builtins.formatting.shellharden,
					null_ls.builtins.formatting.shfmt,
					null_ls.builtins.formatting.standardjs,
					null_ls.builtins.formatting.standardts,
					null_ls.builtins.formatting.stylua,

					-- null_ls.builtins .. stylua,
				},
			})
		end,
	},
}

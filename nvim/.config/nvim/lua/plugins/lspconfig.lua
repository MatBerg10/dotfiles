return {
	{
		"williamboman/mason.nvim",
		config = function()
			require("mason").setup({
				ensure_installed = {
					"asm_lsp",
					"asmfmt",
					"bashls",
					"shellcheck",
					"shfmt",
					"clangd",
					"clang_tidy",
					"clang_format",
					"csharp_ls",
					"trivy",
					"csharpier",
					"neocmake",
					"cmakelint",
					"cssls",
					"stylelint",
					"gopls",
					"revive",
					"goimports",
					"goimports_reviser",
					"golines",
					"html",
					"htmlhint",
					"prettierd",
					"hyprls",
					"jsonls",
					"jsonlint",
					"biome",
					"jdtls",
					"checkstyle",
					"ts_ls",
					"standardjs",
					"standardts",
					"kotlin_lsp",
					"ktfmt",
					"detekt",
					"lua_ls",
					"selene",
					"stylua",
					"markdown_oxide",
					"mbake",
					"write_good",
					"pylsp",
					"pylint",
					"json_repair",
					"isort",
					"black",
					"rust_analyzer",
					"yamlls",
					"yamllint",
					"yamlfmt",
				},
			})
		end,
	},

	{
		"williamboman/mason-lspconfig.nvim",
		config = function()
			require("mason-lspconfig").setup({
				ensure_installed = {
					"ast_grep",
					"asm_lsp",
					"bashls",
					"clangd",
					"cssls",
					"neocmake",
					"gopls",
					"html",
					"hyprls",
					"jsonls",
					"biome",
					"jdtls",
					"ts_ls",
					"kotlin_lsp",
					"lua_ls",
					"markdown_oxide",
					"pylsp",
					"rust_analyzer",
					"yamlls",
				},
			})
		end,
	},

	{
		"neovim/nvim-lspconfig",
		config = function()
			local lspconfig = require("lspconfig")
			local capabilities = require("cmp_nvim_lsp").default_capabilities()

			vim.lsp.config("ast_grep", {
				cmd = { "ast_grep" },
				capabilities = capabilities,
				filetypes = {
					"c",
					"cpp",
					"rs",
					"go",
					"java",
					"py",
					"cs",
					"js",
					"jsx",
					"ts",
					"html",
					"css",
					"kt",
					"dart",
					"lua",
				},
			})
			vim.lsp.config("asm_lsp", {
				cmd = { "asm-lsp" },
				capabilities = capabilities,
				filetypes = { "asm", "s", "S" },
			})
			vim.lsp.config("bash-language-server", {
				cmd = { "bashls" },
				capabilities = capabilities,
				filetypes = { "sh" },
			})
			vim.lsp.config("clangd", {
				cmd = { "clangd", "--clang-tidy" },
				capabilities = capabilities,
				filetypes = { "c", "cpp" },
			})
			vim.lsp.config("csharpier_ls", {
				cmd = { "csharpier" },
				capabilities = capabilities,
				filetypes = { "cs" },
			})
			vim.lsp.config("cssls", {
				cmd = { "vscode-css-language-server" },
				capabilities = capabilities,
				filetypes = { "css", "less", "scss" },
			})
			vim.lsp.config("neocmake", {
				cmd = { "neocmakelsp" },
				capabilities = capabilities,
				filetypes = { "" },
			})
			vim.lsp.config("gopls", {
				cmd = { "gopls" },
				capabilities = capabilities,
				filetypes = { "go" },
			})
			vim.lsp.config("html", {
				cmd = { "vscode-html-language-server" },
				capabilities = capabilities,
				filetypes = { "html" },
			})
			vim.lsp.config("hyprls", {
				cmd = { "hyprls" },
				capabilities = capabilities,
				-- filetypes = { "conf" },
			})
			vim.lsp.config("jsonls", {
				cmd = { "vscode-json-language-server" },
				capabilities = capabilities,
				filetypes = { "json" },
			})
			vim.lsp.config("biome", {
				cmd = { "biome" },
				capabilities = capabilities,
				filetypes = { "json", "js", "ts" },
			})
			vim.lsp.config("jdtls", {
				cmd = { "jdtls" },
				capabilities = capabilities,
				filetypes = { "java" },
			})
			vim.lsp.config("kotlin_lsp", {
				cmd = { "intellij_server" },
				capabilities = capabilities,
				filetypes = { "kt" },
			})
			vim.lsp.config("lua_ls", {
				cmd = { "lua_ls" },
				capabilities = capabilities,
				filetypes = { "lua" },
			})
			vim.lsp.config("markdown_oxide", {
				cmd = { "markdown_oxide" },
				capabilities = capabilities,
				filetypes = { "md, txt" },
			})
			vim.lsp.config("pylsp", {
				cmd = { "pylsp" },
				capabilities = capabilities,
				filetypes = { "py" },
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
				cmd = { "ts_ls" },
				capabilities = capabilities,
				filetypes = { "ts", "js" },
			})
			vim.lsp.config("yamlls", {
				cmd = { "yamlls" },
				capabilities = capabilities,
				filetypes = { "yaml" },
			})
		end,
	},

	-- {
	-- 	"nvimtools/none-ls.nvim",
	-- 	dependencies = {
	--        "gbprod/none-ls-shellcheck.nvim",
	-- 		},
	-- 	config = function()
	-- 		local null_ls = require("null-ls")
	-- 		null_ls.setup({
	-- 			sources = {
	-- 				null_ls.builtins.formatting.asmfmt,
	--
	-- 				require("none-ls-shellcheck.diagnostics"),
	-- 				require("none-ls-shellcheck.code_actions"),
	-- 				null_ls.builtins.formatting.shellharden,
	-- 				null_ls.builtins.formatting.shfmt,
	--
	-- 				null_ls.builtins.formatting.clang_format,
	--
	-- 				null_ls.builtins.diagnostics.sonarlint,
	-- 				null_ls.builtins.formatting.csharpier,
	--
	-- 				null_ls.builtins.diagnostics.cmake_lint,
	--
	-- 				null_ls.builtins.diagnostics.stylelint,
	--
	-- 				null_ls.builtins.formatting.gofmt,
	-- 				null_ls.builtins.diagnostics.revive,
	-- 				null_ls.builtins.formatting.goimports,
	-- 				null_ls.builtins.formatting.goimports_reviser,
	-- 				null_ls.builtins.formatting.golines,
	--
	-- 				null_ls.builtins.diagnostics.markuplint,
	-- 				null_ls.builtins.formatting.prettierd,
	--
	-- 				null_ls.builtins.diagnostics.jsonlint,
	-- 				null_ls.builtins.formatting.biome,
	--
	-- 				null_ls.builtins.diagnostics.checkstyle,
	--
	-- 				null_ls.builtins.diagnostics.standardjs,
	-- 				null_ls.builtins.formatting.standardjs,
	-- 				null_ls.builtins.diagnostics.standardts,
	-- 				null_ls.builtins.formatting.standardts,
	--
	-- 				null_ls.builtins.formatting.ktfmt,
	-- 				null_ls.builtins.diagnostics.detekt,
	--
	-- 				null_ls.builtins.diagnostics.selene,
	-- 				null_ls.builtins.formatting.stylua,
	--
	-- 				null_ls.builtins.diagnostics.mbake,
	-- 				null_ls.builtins.formatting.mbake,
	-- 				null_ls.builtins.diagnostics.write_good,
	--
	-- 				null_ls.builtins.diagnostics.pylint,
	-- 				null_ls.builtins.formatting.json_repair,
	-- 				null_ls.builtins.formatting.isort,
	-- 				null_ls.builtins.formatting.black,
	--
	-- 				null_ls.builtins.diagnostics.yamllint,
	-- 				null_ls.builtins.formatting.yamlfmt,
	--
	-- 				null_ls.builtins.hover.printenv,
	-- 			}
	-- 			-- sources = {
	-- 			-- 	null_ls.builtins.diagnostics.ast_grep,
	-- 			-- 	null_ls.builtins.diagnostics.bacon,
	-- 			-- 	null_ls.builtins.diagnostics.bacon_ls,
	-- 			-- 	null_ls.builtins.diagnostics.biome,
	-- 			-- 	null_ls.builtins.diagnostics.checkmake,
	-- 			-- 	null_ls.builtins.diagnostics.cmakelang,
	-- 			-- 	null_ls.builtins.diagnostics.cmakelint,
	-- 			-- 	null_ls.builtins.diagnostics.codespell,
	-- 			-- 	null_ls.builtins.diagnostics.cpplint,
	-- 			-- 	null_ls.builtins.diagnostics.htmlhint,
	-- 			-- 	null_ls.builtins.diagnostics.jsonlint,
	-- 			-- 	null_ls.builtins.diagnostics.pylint,
	-- 			-- 	null_ls.builtins.diagnostics.rstcheck,
	-- 			-- 	null_ls.builtins.diagnostics.shellharden,
	-- 			-- 	null_ls.builtins.diagnostics.standardjs,
	-- 			-- 	null_ls.builtins.diagnostics.standardts,
	-- 			-- 	null_ls.builtins.diagnostics.stylelint,
	-- 			-- 	null_ls.builtins.diagnostics.write_good,
	-- 			--
	-- 			-- 	null_ls.builtins.formatting.asmfmt,
	-- 			-- 	null_ls.builtins.formatting.ast_grep,
	-- 			-- 	null_ls.builtins.formatting.biome,
	-- 			-- 	null_ls.builtins.formatting.black,
	-- 			-- 	null_ls.builtins.formatting.clang_format,
	-- 			-- 	null_ls.builtins.formatting.cmakelang,
	-- 			-- 	null_ls.builtins.formatting.csharpier,
	-- 			-- 	null_ls.builtins.formatting.goimports,
	-- 			-- 	null_ls.builtins.formatting.golines,
	-- 			-- 	null_ls.builtins.formatting.isort,
	-- 			-- 	null_ls.builtins.formatting.jq,
	-- 			-- 	null_ls.builtins.formatting.prettier,
	-- 			-- 	null_ls.builtins.formatting.prettierd,
	-- 			-- 	null_ls.builtins.formatting.rustfmt,
	-- 			-- 	null_ls.builtins.formatting.shellcheck,
	-- 			-- 	null_ls.builtins.formatting.shfmt,
	-- 			-- 	null_ls.builtins.formatting.standardjs,
	-- 			-- 	null_ls.builtins.formatting.standardts,
	-- 			-- 	null_ls.builtins.formatting.stylua,
	-- 			--
	-- 			-- 	-- null_ls.builtins .. stylua,
	-- 			-- },
	-- 		})
	-- 	end,
	-- },
}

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
					"jls",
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
		dependencies = {
			"idelice/nvim-jls"
		},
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
			vim.lsp.config("jls", {
				cmd = { "jls" },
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
			vim.lsp.config("*", {
				root_markers = { ".git" },
			})
		end,
	},
	{
		"folke/lazydev.nvim",
		ft = "lua", -- only load on lua files
		opts = {
			library = {
				-- See the configuration section for more details
				-- Load LuaLS's bundled luv types when `vim.uv` is found (Neovim < 0.12).
				{ path = "${lua_ls}/luv/library", words = { "vim%.uv" } },
				-- Load nvim-lspconfig's generated types for `lspconfig.settings.*` annotations.
				{ path = "nvim-lspconfig/lua/lspconfig/types/lsp", words = { "lspconfig%.settings%." } },
			},
		},
	},
}

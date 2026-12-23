return {
	"mfussenegger/nvim-lint",
	event = { "BufReadPre", "BufNewFile" },
	config = function()
		local lint = require("lint")

		lint.linters_by_ft = {
			bash = { "shellcheck" },
			c = { "clangtidy" },
			cmake = { "cmakelint" },
			cpp = { "clangtidy" },
			csharp = { "trivy" },
			css = { "stylelint" },
			go = { "revive" },
			html = { "htmlhint", "biome" },
			java = { "checkstyle" },
			javascript = { "standardjs", "biome" },
			json = { "jsonlint" },
			kotlin = { "detekt" },
			lua = { "selene" },
			make = { "mbake" },
			markdown = { "markdownlint" },
			python = { "pylint" },
			typescript = { "ts-standard", "biome" },
			yaml = { "yamllint" },
		}
	end,
}

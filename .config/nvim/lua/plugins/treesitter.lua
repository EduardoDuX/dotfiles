return {
	"nvim-treesitter/nvim-treesitter",
	build = ":TSUpdate",
	event = { "BufReadPre", "BufNewFile" },
	config = function()
		-- On the `main` branch, setup only configures the install dir;
		-- highlighting is enabled through Neovim's own `vim.treesitter.start`.
		require("nvim-treesitter").setup({})

		local parsers = require("nvim-treesitter.parsers")

		vim.api.nvim_create_autocmd("FileType", {
			callback = function(args)
				local lang = vim.treesitter.language.get_lang(args.match)
				if not lang or not parsers[lang] then
					return
				end

				local ok = pcall(vim.treesitter.start, args.buf, lang)
				if ok then
					vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
					vim.wo[0][0].foldmethod = "expr"
				else
					require("nvim-treesitter.install").install({ lang })
				end
			end,
		})
	end,
}

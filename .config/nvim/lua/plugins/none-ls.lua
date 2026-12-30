return {
	"nvimtools/none-ls.nvim",
	config = function()
		local null_ls = require("null-ls")

		null_ls.setup({
			sources = {
				null_ls.builtins.formatting.stylua,
			},
		})

		-- Formata arquivos Lua ao salvar
		vim.api.nvim_create_autocmd("BufWritePre", {
			pattern = "*.lua",
			callback = function()
				vim.lsp.buf.format({ async = false })
			end,
		})

		-- Atalho para formatar o arquivo atual
		vim.keymap.set("n", "<C-f>", function()
			vim.lsp.buf.format({ async = true })
		end, { desc = "Formatar arquivo" })
	end,
}

return {
	{
		"williamboman/mason.nvim",
		opts = {},
	},
	{
		"williamboman/mason-lspconfig.nvim",
		dependencies = { "williamboman/mason.nvim" },
		opts = {}, -- `automatic_enable = true` enables all Mason-installed servers
	},
	{
		"neovim/nvim-lspconfig",
		dependencies = { "hrsh7th/cmp-nvim-lsp" },
		config = function()
			vim.lsp.config("*", {
				capabilities = require("cmp_nvim_lsp").default_capabilities(),
			})

			vim.api.nvim_create_autocmd("LspAttach", {
				callback = function(args)
					local buf = args.buf
					local map = function(mode, lhs, fn, desc)
						vim.keymap.set(mode, lhs, fn, { buffer = buf, desc = desc })
					end

					map("n", "K", vim.lsp.buf.hover, "LSP Hover")
					map("n", "gd", vim.lsp.buf.definition, "LSP Go to Definition")
					map("n", "gD", vim.lsp.buf.declaration, "LSP Go to Declaration")
					map("n", "gi", vim.lsp.buf.implementation, "LSP Go to Implementation")
					map("n", "gr", vim.lsp.buf.references, "LSP References")
					map("n", "gs", vim.lsp.buf.signature_help, "LSP Signature Help")
					map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, "LSP Code Action")
					map("n", "<leader>cr", vim.lsp.buf.rename, "LSP Rename")
					map("n", "<leader>e", vim.diagnostic.open_float, "Line Diagnostics")
					map("n", "[d", vim.diagnostic.goto_prev, "Previous Diagnostic")
					map("n", "]d", vim.diagnostic.goto_next, "Next Diagnostic")
				end,
			})

			vim.diagnostic.config({
				-- Mostra a mensagem do warning/erro na própria linha do código
				virtual_text = {
					prefix = "●",
					spacing = 4,
				},
				-- Mantém o W / E / I / H na coluna lateral (sign column)
				signs = {
					text = {
						[vim.diagnostic.severity.ERROR] = "E",
						[vim.diagnostic.severity.WARN] = "W",
						[vim.diagnostic.severity.INFO] = "I",
						[vim.diagnostic.severity.HINT] = "H",
					},
				},
				underline = true,
				update_in_insert = false,
				severity_sort = true,
			})
		end,
	},
}

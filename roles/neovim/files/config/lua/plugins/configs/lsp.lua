vim.diagnostic.config({ virtual_text = true })

vim.keymap.set("n", "<LocalLeader>e", vim.diagnostic.open_float)
vim.keymap.set("n", "<LocalLeader>q", vim.diagnostic.setloclist)

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		local bufopts = { buffer = args.buf }

		vim.opt.signcolumn = "yes"

		vim.keymap.set("n", "gd", vim.lsp.buf.definition, bufopts)
		vim.keymap.set("n", "<C-w>d", function()
			vim.cmd("vsplit")
			vim.lsp.buf.definition()
		end, bufopts)
		vim.keymap.set("n", "<C-w><C-d>", function()
			vim.cmd("vsplit")
			vim.lsp.buf.definition()
		end, bufopts)
		vim.keymap.set("n", "<C-w>gd", function()
			vim.cmd("tab split")
			vim.lsp.buf.definition()
		end, bufopts)
		vim.keymap.set("n", "<C-w><C-g>d>", function()
			vim.cmd("tab split")
			vim.lsp.buf.definition()
		end, bufopts)
		vim.keymap.set("n", "<C-w><C-g><C-d>", function()
			vim.cmd("tab split")
			vim.lsp.buf.definition()
		end, bufopts)
		vim.keymap.set("n", "gh", vim.lsp.buf.hover, bufopts)
		vim.keymap.set("n", "gr", require("fzf-lua").lsp_references, bufopts)
		vim.keymap.set("n", "<LocalLeader>rn", vim.lsp.buf.rename, bufopts)
		vim.keymap.set("n", "<LocalLeader>ca", vim.lsp.buf.code_action, bufopts)
		vim.keymap.set({ "n", "v" }, "<LocalLeader>f", function()
			vim.lsp.buf.format({ async = true })
		end, bufopts)
	end,
})

vim.lsp.config("*", {
	capabilities = require("blink.cmp").get_lsp_capabilities(),
})

pcall(require, "plugins.configs.lsp.postinit")

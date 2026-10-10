-- Merge completion capabilities (blink.cmp if available, else baseline).
local capabilities = vim.lsp.protocol.make_client_capabilities()
local ok, blink = pcall(require, "blink.cmp")
if ok and blink.get_lsp_capabilities then
	capabilities = blink.get_lsp_capabilities(capabilities)
end
vim.lsp.config("*", { capabilities = capabilities })

-- Rust-focused: only enable servers whose binaries exist (quiet on phones
-- where lua/clangd/pyright are often not installed).
local servers = { "lua_ls", "clangd", "pyright" }
local bins = { lua_ls = "lua-language-server", clangd = "clangd", pyright = "pyright-langserver" }
local enabled = vim.tbl_filter(function(name)
	return vim.fn.executable(bins[name]) == 1
end, servers)
vim.lsp.enable(enabled) -- We handle rust_analyzer using rustaceanvim.lua

-- Phone-friendly LSP maps (defaults grn/gra/grr/gri exist but are awkward
-- on touch keyboards). buffer-local, so they don't pollute other modes.
vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("FerrisLspAttach", { clear = true }),
	callback = function(args)
		local map = vim.keymap.set
		local b = { buffer = args.buf, silent = true }
		map("n", "<leader>ld", vim.lsp.buf.definition, vim.tbl_extend("force", b, { desc = "Goto definition" }))
		map("n", "<leader>lr", vim.lsp.buf.references, vim.tbl_extend("force", b, { desc = "References" }))
		map("n", "<leader>ln", vim.lsp.buf.rename, vim.tbl_extend("force", b, { desc = "Rename" }))
		map("n", "<leader>la", vim.lsp.buf.code_action, vim.tbl_extend("force", b, { desc = "Code action" }))
		map("n", "<leader>lh", vim.lsp.buf.hover, vim.tbl_extend("force", b, { desc = "Hover" }))
		map("n", "[d", function()
			vim.diagnostic.jump({ count = -1, float = true })
		end, vim.tbl_extend("force", b, { desc = "Prev diagnostic" }))
		map("n", "]d", function()
			vim.diagnostic.jump({ count = 1, float = true })
		end, vim.tbl_extend("force", b, { desc = "Next diagnostic" }))
	end,
})

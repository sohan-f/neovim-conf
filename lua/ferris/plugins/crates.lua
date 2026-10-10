return {
	"Saecki/crates.nvim",
	tag = "stable",
	event = { "BufReadPre Cargo.toml" },
	dependencies = { "nvim-lua/plenary.nvim" },
	keys = {
		{ "<leader>cu", "<cmd>Crates update_crate<cr>", desc = "Update crate" },
		{ "<leader>cU", "<cmd>Crates upgrade_crate<cr>", desc = "Upgrade crate" },
		{ "<leader>co", "<cmd>Crates show_popup<cr>", desc = "Crate popup" },
	},
	config = function()
		require("crates").setup({
			lsp = {
				enabled = true,
				actions = true,
				completion = true,
				hover = true,
			},
		})
	end,
}

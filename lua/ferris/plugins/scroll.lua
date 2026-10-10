return {
	"karb94/neoscroll.nvim",
	event = "VeryLazy",
	-- Smooth-scroll redraw storms feel laggy over SSH; use native scroll there.
	cond = vim.env.SSH_CONNECTION == nil,
	opts = {
		duration = 80,
		easing = "sine",
		mappings = { "<C-u>", "<C-d>", "<C-b>", "<C-f>", "zt", "zz", "zb" },
	},
}

return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	opts = {
		preset = "modern",
		-- Only show after a real hesitation, not on every prefix press.
		delay = 800,
		-- Only <leader> triggers auto-popup; g/z/d/y/" etc. stay silent
		-- (still available on demand via <leader>?).
		triggers = {
			{ "<leader>", mode = { "n", "v" } },
			{ "<localleader>", mode = { "n", "v" } },
		},
		plugins = {
			marks = false,
			registers = false,
			presets = {
				operators = false,
				motions = false,
				text_objects = false,
				windows = true,
				nav = true,
				z = true,
				g = true,
			},
		},
		win = {
			border = "rounded",
			padding = { 1, 2 },
			title = true,
			title_pos = "center",
		},
		layout = {
			spacing = 3,
		},
		spec = {
			{ "<leader>b", group = "Buffer", icon = "󰓩 " },
			{ "<leader>c", group = "Cargo/Crates", icon = "󰏗 " },
			{ "<leader>g", group = "Git", icon = "󰊢 " },
			{ "<leader>h", group = "Hunk", icon = "󰊢 " },
			{ "<leader>l", group = "LSP", icon = "󰒋 " },
			{ "<leader>f", group = "Find", icon = "󰍉 " },
			{ "<leader>r", group = "Rust", icon = "󱘗 " },
			{ "<leader>d", group = "Diagnostics", icon = "󰃤 " },
			{ "<leader>u", group = "UI/Toggle", icon = "󰨙 " },
		},
	},
	keys = {
		{
			"<leader>?",
			function()
				require("which-key").show({ global = false })
			end,
			desc = "Buffer Keymaps",
		},
	},
}

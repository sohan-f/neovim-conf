return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	lazy = false,
	config = function()
		local lualine = require("lualine")
		local lazy_status = require("lazy.status") -- to configure lazy pending updates count

		local mode = {
			"mode",
			fmt = function(str)
				return "" .. str
			end,
		}

		local diff = {
			"diff",
			colored = true,
			symbols = { added = " ", modified = " ", removed = " " }, -- changes diff symbols
			cond = function()
				return vim.o.columns > 85
			end,
		}

		local filename = {
			"filename",
			file_status = true,
			path = 0,
		}

		local branch = {
			"branch",
			icon = { "", color = { fg = "#A6D4DE" } },
			"|",
			cond = function()
				return vim.o.columns > 85
			end,
		}

		lualine.setup({
			icons_enabled = true,
			options = {
				theme = "auto",
				component_separators = { left = "|", right = "|" },
				section_separators = { left = "|", right = "" },
			},
			sections = {
				lualine_a = { mode },
				lualine_b = { branch },
				lualine_c = { diff, filename },
				lualine_x = {
					{
						-- require("noice").api.statusline.mode.get,
						-- cond = require("noice").api.statusline.mode.has,
						lazy_status.updates,
						cond = lazy_status.has_updates,
						color = { fg = "#ff9e64" },
					},
					-- { "encoding",},
					-- { "fileformat" },
					{ "filetype" },
				},
			},
		})
	end,
}

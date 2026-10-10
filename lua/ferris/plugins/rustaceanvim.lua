return {
	{
		"mrcjkb/rustaceanvim",
		version = "^8",
		ft = { "rust" },
		dependencies = {
			"mfussenegger/nvim-dap",
		},
		config = function()
			local codelldb_path = vim.fn.exepath("codelldb")

			local codelldb_cmd, liblldb_path

			if codelldb_path ~= "" then
				-- Derive paths relative to the codelldb binary, e.g.
				-- .../codelldb/extension/adapter/codelldb
				-- .../codelldb/extension/lldb/lib/liblldb.so
				local adapter_dir = vim.fn.fnamemodify(codelldb_path, ":h")
				local extension_dir = vim.fn.fnamemodify(adapter_dir, ":h")

				codelldb_cmd = codelldb_path

				local lib_ext = vim.uv.os_uname().sysname == "Darwin" and "liblldb.dylib" or "liblldb.so"
				local candidates = {
					extension_dir .. "/lldb/lib/" .. lib_ext,
					extension_dir .. "/lldb/bin/" .. lib_ext,
				}

				for _, candidate in ipairs(candidates) do
					if vim.uv.fs_stat(candidate) then
						liblldb_path = candidate
						break
					end
				end
			else
				codelldb_cmd = "codelldb"
			end

			vim.g.rustaceanvim = {
				server = {
					capabilities = (function()
						local caps = vim.lsp.protocol.make_client_capabilities()
						local ok, blink = pcall(require, "blink.cmp")
						if ok and blink.get_lsp_capabilities then
							return blink.get_lsp_capabilities(caps)
						end
						return caps
					end)(),
					settings = {
						["rust-analyzer"] = {
							-- clippy on check: best single source of lint on
							-- low-power/SSH machines (running both check+clippy
							-- doubles CPU). Trigger manually with <leader>rf.
							check = {
								command = "clippy",
							},
							imports = {
								granularity = {
									group = "module",
								},
								prefix = "self",
							},
							cargo = {
								buildScripts = {
									enable = true,
								},
							},
							procMacro = {
								enable = true,
							},
						},
					},
				},

				dap = (function()
					-- codelldb is often missing on phones/minimal installs.
					-- Return no adapter so RustLsp debuggables fails with a
					-- clear message instead of a cryptic spawn error.
					if codelldb_path == "" and vim.fn.executable("codelldb") == 0 then
						return nil
					end
					return {
						adapter = require("rustaceanvim.config").get_codelldb_adapter(
							codelldb_cmd,
							liblldb_path
						),
					}
				end)(),
			}
		end,
	},
}

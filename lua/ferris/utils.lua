local M = {}

M.map = vim.keymap.set
M.api = vim.api
M.buf = { buffer = 0, silent = true }
M.terminals = {}

M.focus_buf = function(bufnr)
	for _, win in ipairs(M.api.nvim_list_wins()) do
		if M.api.nvim_win_get_buf(win) == bufnr then
			M.api.nvim_set_current_win(win)
			return true
		end
	end
end

M.run = function(cmd, key)
	if M.terminals[key] and M.api.nvim_buf_is_valid(M.terminals[key]) then
		if not M.focus_buf(M.terminals[key]) then
			vim.cmd("botright sb " .. M.terminals[key])
			vim.cmd("resize 12")
		end
	else
		-- Bottom split with capped height: horizontal sb halves a 24-line
		-- phone screen, this keeps code visible above cargo output.
		vim.cmd("botright split | resize 12 | terminal " .. (cmd ~= "" and cmd or ""))
		M.terminals[key] = M.api.nvim_get_current_buf()
	end
	vim.cmd.startinsert()
end

M.input_run = function(prompt, base, key, default)
	vim.ui.input({ prompt = prompt, default = default or "" }, function(args)
		if not args then
			return
		end
		M.run(base .. (args ~= "" and (" " .. args) or ""), key)
	end)
end

-- Close all tracked runner terminals (frees phone screen, kills cargo).
M.kill_all = function()
	for key, bufnr in pairs(M.terminals) do
		if M.api.nvim_buf_is_valid(bufnr) then
			pcall(M.api.nvim_buf_delete, bufnr, { force = true })
		end
		M.terminals[key] = nil
	end
end

return M

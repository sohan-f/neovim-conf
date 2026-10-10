return {
	{
		"NeogitOrg/neogit",
		cmd = "Neogit",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"sindrets/diffview.nvim",
			"nvim-telescope/telescope.nvim",
		},
		keys = {
			{ "<leader>gg", "<cmd>Neogit<CR>", desc = "Neogit status" },
			{ "<leader>gC", "<cmd>Neogit commit<CR>", desc = "Neogit commit" },
			{ "<leader>gp", "<cmd>Neogit push<CR>", desc = "Neogit push" },
			{ "<leader>gl", "<cmd>Neogit pull<CR>", desc = "Neogit pull" },
			{ "<leader>gf", "<cmd>Neogit fetch<CR>", desc = "Neogit fetch" },
			{ "<leader>gb", "<cmd>Neogit branch<CR>", desc = "Neogit branch" },
			{ "<leader>gL", "<cmd>Neogit log<CR>", desc = "Neogit log" },
			{ "<leader>gS", "<cmd>Neogit stash<CR>", desc = "Neogit stash" },
			{ "<leader>gm", "<cmd>Neogit merge<CR>", desc = "Neogit merge" },
			{ "<leader>gd", "<cmd>DiffviewOpen<CR>", desc = "Diffview open" },
			{ "<leader>gD", "<cmd>DiffviewOpen HEAD~1<CR>", desc = "Diffview last commit" },
			{ "<leader>gh", "<cmd>DiffviewFileHistory %<CR>", desc = "File history" },
			{ "<leader>gH", "<cmd>DiffviewFileHistory<CR>", desc = "Branch history" },
			{ "<leader>gt", "<cmd>DiffviewToggleFiles<CR>", desc = "Diffview toggle files" },
			{ "<leader>gx", "<cmd>DiffviewClose<CR>", desc = "Diffview close" },
		},
		opts = {
			integrations = {
				diffview = true,
				telescope = true,
			},
			-- Phone/SSH: horizontal splits keep code visible on 24-line screens.
			kind = "split",
			-- Spinner + console feedback matters on laggy links.
			process_spinner = true,
			console_timeout = 2000,
			auto_show_console = true,
			auto_close_console = true,
			-- Persist popup flags (e.g. push --force-with-lease) per project.
			remember_settings = true,
			use_per_project_settings = true,
			sort_branches = "-committerdate",
			commit_order = "topo",
			graph_style = "unicode",
			word_diff_highlight = true,
			git_services = {
				["github.com"] = {
					pull_request = "https://github.com/${owner}/${repository}/compare/${branch_name}?expand=1",
					commit = "https://github.com/${owner}/${repository}/commit/${oid}",
					tree = "https://github.com/${owner}/${repository}/tree/${branch_name}",
				},
				["gitlab.com"] = {
					pull_request = "https://gitlab.com/${owner}/${repository}/merge_requests/create?merge_request[source_branch]=${branch_name}",
					commit = "https://gitlab.com/${owner}/${repository}/-/commit/${oid}",
					tree = "https://gitlab.com/${owner}/${repository}/-/tree/${branch_name}?ref_type=heads",
				},
			},
			status = {
				recent_commit_count = 10,
			},
			-- Signs in the status buffer (visible fold markers aid touch use).
			signs = {
				hunk = { "", "" },
				item = { ">", "v" },
				section = { ">", "v" },
			},
			-- See staged diff while writing the commit message.
			commit_editor = {
				kind = "split",
				show_staged_diff = true,
				staged_diff_split_kind = "split",
				spell_check = true,
			},
			commit_view = {
				kind = "split",
			},
			commit_select_view = {
				kind = "split",
			},
			log_view = {
				kind = "split",
			},
			rebase_editor = {
				kind = "split",
			},
			reflog_view = {
				kind = "split",
			},
			merge_editor = {
				kind = "split",
			},
			stash = {
				kind = "split",
			},
			refs_view = {
				kind = "split",
			},
			sections = {
				sequencer = {
					folded = false,
					hidden = false,
				},
				bisect = {
					folded = false,
					hidden = false,
				},
				recent = {
					folded = true,
					hidden = false,
				},
				untracked = {
					folded = false,
					hidden = false,
				},
				unstaged = {
					folded = false,
					hidden = false,
				},
				staged = {
					folded = false,
					hidden = false,
				},
				stashes = {
					folded = true,
					hidden = false,
				},
				unpulled_upstream = {
					folded = true,
					hidden = false,
				},
				unmerged_upstream = {
					folded = false,
					hidden = false,
				},
				unpulled_pushRemote = {
					folded = true,
					hidden = false,
				},
				unmerged_pushRemote = {
					folded = false,
					hidden = false,
				},
				rebase = {
					folded = true,
					hidden = false,
				},
			},
		},
	},
}

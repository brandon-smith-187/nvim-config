-- Neo-tree is a Neovim plugin to browse the file system
-- https://github.com/nvim-neo-tree/neo-tree.nvim

return {
	"nvim-neo-tree/neo-tree.nvim",
	version = "*",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-tree/nvim-web-devicons", -- not strictly required, but recommended
		"MunifTanjim/nui.nvim",
	},
	lazy = false,
	keys = {
		{ "\\", ":Neotree toggle position=float<CR>", desc = "NeoTree show", silent = true },
		{
			"]",
			":Neotree toggle position=float source=git_status<CR>",
			desc = "NeoTree show git tree",
			silent = true,
		},
		{ "[", ":Neotree toggle position=float source=buffers<CR>", desc = "NeoTree show buffers", silent = true },
	},
	opts = {
		filesystem = {
			window = {
				mappings = {
					["\\"] = "close_window",
				},
			},
			filtered_items = {
				hide_hidden = false,
				visible = true,
				never_show = {
					".DS_Store",
				},
			},
			renderers = {
				file = {
					{ "icon" },
					{ "name", use_git_status_colors = true },
					{ "diagnostics" },
					{ "git_status", highlight = "NeoTreeDimText" },
				},
			},
		},
	},
}

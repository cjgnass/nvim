return {
	"stevearc/oil.nvim",
	opts = {
		keymaps = {
			["<C-h>"] = false,
			["<C-l>"] = false,
			["gr"] = "actions.refresh",
		},
		view_options = { 
			show_hidden = true
		}
	},
	dependencies = { "nvim-tree/nvim-web-devicons" },
	lazy = false,
}

return {
	"neovim/nvim-lspconfig",
	dependencies = {
		"williamboman/mason-lspconfig.nvim",
	},
	config = function()
		vim.lsp.config("pyright", {
			before_init = function(_, config)
				local python = vim.fn.has("win32") == 1 and "Scripts/python.exe" or "bin/python"
				local active_venv = vim.env.VIRTUAL_ENV
				local project_venv = config.root_dir and vim.fs.joinpath(config.root_dir, ".venv")

				for _, venv in ipairs({ active_venv or "", project_venv or "" }) do
					if venv ~= "" then
						local path = vim.fs.joinpath(venv, python)
						if vim.fn.executable(path) == 1 then
							config.settings.python.pythonPath = path
							return
						end
					end
				end
			end,
		})
		vim.lsp.config("lua_ls", {
			settings = {
				Lua = {
					diagnostics = {
						globals = { "vim" },
					},
				},
			},
		})
		require("mason-lspconfig").setup()
	end,
}

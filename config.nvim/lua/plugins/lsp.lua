return {
	{
		"mason-org/mason-lspconfig.nvim",
		opts = {
			ensure_installed = {
				"clangd",              -- C, C++
				"html",                -- HTML
				"cssls",               -- CSS
				"ts_ls",               -- JavaScript, TypeScript
				"autotools_ls",        -- Makefile
				"lua_ls",              -- Lua
				"vimls",               -- Vimscript
				"dockerls",            -- Dockerfile
				"yamlls",              -- Docker Compose (YAML)
				"jsonls",              -- JSON
				"pyright",             -- Python (alternative)
				"bashls",              -- Bash
			},
		},
		automatic_installation = true,
		dependencies = {
			{ "mason-org/mason.nvim", opts = {} },
			"neovim/nvim-lspconfig",
		},
	},
	{
		"L3MON4D3/LuaSnip",
		version = "v2.*",
		build = "make install_jsregexp"
	}
}
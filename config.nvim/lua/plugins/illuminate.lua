return {
	{  
		"RRethy/vim-illuminate",
		config = function()
			require("illuminate").configure({
			providers = {
				"lsp",
				"treesitter",
				"regex",
			},
			delay = 100,
			filetype_overrides = {},
			filetypes_denylist = {
				"dirbuf",
				"dirvish",
				"fugitive",
			},
			filetypes_allowlist = {},
			modes_denylist = {},
			modes_allowlist = {},
			providers_regex_syntax_denylist = {},
			providers_regex_syntax_allowlist = {},
			under_cursor = true,
			large_file_cutoff = 10000,
			large_file_overrides = nil,
			min_count_to_highlight = 1,
			should_enable = function(bufnr) return true end,
			case_insensitive_regex = false,
			disable_keymaps = false,
			})
		end,
	},
	{
		"lukas-reineke/indent-blankline.nvim",
		main = "ibl",
		---@module "ibl"
		---@type ibl.config
		opts = {},
		config = function(_, opts)
			require("ibl").setup {
				indent = { highlight = { "Whitespace" } }, -- 일반 들여쓰기선은 Whitespace(~감추기 효과)
			}
		end,
	}
}

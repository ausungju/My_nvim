return{
	{
		'akinsho/bufferline.nvim', 
		dependencies = 'nvim-tree/nvim-web-devicons'
		, opts = {
			options = {
				-- mode = "tabs",
				diagnostics = "nvim_lsp",
				diagnostics_update_in_insert = false,
				diagnostics_indicator = function(count, level, diagnostics_dict, context)
					local s = " "
					for e, n in pairs(diagnostics_dict) do
						local sym = e == "error" and " "
							or (e == "warning" and " " or " ")
						s = s .. n .. sym
					end
					return s
				end,
				separator_style = "slant",
				show_buffer_close_icons = true,
				show_close_icon = false,
				offsets = {
					{
						filetype = "neo-tree",
						text = "File Explorer",
						highlight = "Directory",
						text_align = "left",
					},
				},
				hover = {
					enabled = true,
					delay = 200,
					reveal = {'close'}
				},
			},
		},
	}
}

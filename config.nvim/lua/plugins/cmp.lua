return {
	{	
		"hrsh7th/nvim-cmp",
		event = "InsertEnter", -- Insert 모드 진입 시 로드
		dependencies = {
			"hrsh7th/cmp-nvim-lsp",
			"hrsh7th/cmp-buffer",
			"hrsh7th/cmp-path",
			"L3MON4D3/LuaSnip",  -- snippet 엔진 (없으면 <Tab> 확장 안됨)
			"saadparwaiz1/cmp_luasnip",
		},
		config = function()
			local cmp = require("cmp")
			local luasnip = require("luasnip")

			cmp.setup({
			snippet = {
				expand = function(args)
				luasnip.lsp_expand(args.body) -- LuaSnip 사용
				end,
			},

			mapping = cmp.mapping.preset.insert({
				["<C-b>"] = cmp.mapping.scroll_docs(-4),
				["<C-f>"] = cmp.mapping.scroll_docs(4),
				["<C-Space>"] = cmp.mapping.complete(),
				["<C-e>"] = cmp.mapping.abort(),
				["<CR>"] = cmp.mapping.confirm({ select = true }), -- Enter로 선택 완료
				["<Tab>"] = cmp.mapping(function(fallback)
				if cmp.visible() then
					cmp.select_next_item()
				elseif luasnip.expand_or_jumpable() then
					luasnip.expand_or_jump()
				else
					fallback()
				end
				end, { "i", "s" }),
				["<S-Tab>"] = cmp.mapping(function(fallback)
				if cmp.visible() then
					cmp.select_prev_item()
				elseif luasnip.jumpable(-1) then
					luasnip.jump(-1)
				else
					fallback()
				end
				end, { "i", "s" }),
			}),

			sources = cmp.config.sources({
				{ name = "nvim_lsp" },
				{ name = "luasnip" },
				{ name = "path" },
			}, {
				{ name = "buffer" },
			}),

			formatting = {
				format = function(entry, item)
				-- 심플하게 kind + abbr 표기
				item.menu = ({
					nvim_lsp = "[LSP]",
					buffer   = "[BUF]",
					path     = "[PATH]",
					luasnip  = "[SNIP]",
				})[entry.source.name]
				return item
				end,
			},

			experimental = {
				ghost_text = true, -- 투명하게 미리보기
			},
			})
		end,
	}
}
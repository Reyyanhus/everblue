return {
	{
		"bjarneo/aether.nvim",
		name = "aether",
		priority = 1000,
		opts = {
			disable_italics = false,
			colors = {
				-- Monotone shades (base00-base07)
				base00 = "#111117", -- Default background
				base01 = "#42424c", -- Lighter background (status bars)
				base02 = "#111117", -- Selection background
				base03 = "#919191", -- Comments, invisibles
				base04 = "#8FC5D5", -- Dark foreground
				base05 = "#d0e8ef", -- Default foreground
				base06 = "#d0e8ef", -- Light foreground
				base07 = "#8FC5D5", -- Light background

				-- Accent colors (base08-base0F)
				base08 = "#7288b6", -- Variables, errors, red
				base09 = "#adbad7", -- Integers, constants, orange
				base0A = "#7AA7D5", -- Classes, types, yellow
				base0B = "#85B7D5", -- Strings, green
				base0C = "#698FCE", -- Support, regex, cyan
				base0D = "#96a2bf", -- Functions, keywords, blue
				base0E = "#9cabc9", -- Keywords, storage, magenta
				base0F = "#bed5ed", -- Deprecated, brown/yellow
			},
		},
		config = function(_, opts)
			require("aether").setup(opts)
			vim.cmd.colorscheme("aether")

			-- Enable hot reload
			require("aether.hotreload").setup()
		end,
	},
	{
		"LazyVim/LazyVim",
		opts = {
			colorscheme = "aether",
		},
	},
}

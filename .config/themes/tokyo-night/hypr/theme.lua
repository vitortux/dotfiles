local palette = {
	bg = "rgb(222436)",
	bg_dark = "rgb(1e2030)",
	bg_dark1 = "rgb(191b29)",
	bg_highlight = "rgb(2f334d)",
	blue = "rgb(82aaff)",
	blue0 = "rgb(3e68d7)",
	blue1 = "rgb(65bcff)",
	blue2 = "rgb(0db9d7)",
	blue5 = "rgb(89ddff)",
	blue6 = "rgb(b4f9f8)",
	blue7 = "rgb(394b70)",
	comment = "rgb(636da6)",
	cyan = "rgb(86e1fc)",
	dark3 = "rgb(545c7e)",
	dark5 = "rgb(737aa2)",
	fg = "rgb(c8d3f5)",
	fg_dark = "rgb(828bb8)",
	fg_gutter = "rgb(3b4261)",
	green = "rgb(c3e88d)",
	green1 = "rgb(4fd6be)",
	green2 = "rgb(41a6b5)",
	magenta = "rgb(c099ff)",
	magenta2 = "rgb(ff007c)",
	orange = "rgb(ff966c)",
	purple = "rgb(fca7ea)",
	red = "rgb(ff757f)",
	red1 = "rgb(c53b53)",
	teal = "rgb(4fd6be)",
	terminal_black = "rgb(444a73)",
	yellow = "rgb(ffc777)",
	git = {
		add = "rgb(b8db87)",
		change = "rgb(7ca1f2)",
		delete = "rgb(e26a75)",
	},
}

return {
	palette = palette,
	layer_rules = {
		{
			name = "rofi-blur",
			match = { namespace = "^rofi$" },
			blur = true,
			ignore_alpha = 0.2,
		},
	},
	overrides = {
		general = {
			gaps_in = 8,
			gaps_out = { top = 20, right = 20, bottom = 20, left = 20 },

			border_size = 0,

			col = {
				active_border = {
					colors = { palette.blue, palette.magenta },
					angle = 45,
				},
				inactive_border = palette.fg_gutter,
			},
		},
		decoration = {
			rounding = 15,
			rounding_power = 3,

			active_opacity = 0.9,
			inactive_opacity = 0.8,

			shadow = {
				enabled = true,
				range = 4,
				render_power = 3,
				-- color = palette.bg_dark,
				color = 0xee1a1a1a,
			},

			blur = {
				enabled = true,
				size = 20,
				passes = 3,
				vibrancy = 0.1696,
			},
		},
		group = {
			col = {
				border_active = {
					colors = { palette.blue, palette.magenta },
					angle = 45,
				},
				border_inactive = palette.fg_gutter,
			},
			groupbar = {
				render_titles = false,
				col = {
					active = {
						colors = { palette.blue, palette.magenta },
						angle = 45,
					},
					inactive = palette.fg_gutter,
				},
			},
		},
	},
}

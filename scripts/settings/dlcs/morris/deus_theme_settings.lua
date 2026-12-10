require("scripts/utils/colors")

DeusThemeSettings = DeusThemeSettings or {
	wastes = {
		light_probe_tint = { 1.0, 1.0, 1.0 },
		color = Colors.get_color_table_with_alpha("white", 255),
		journey_title = "deus_theme_title_wastes",
		journey_description = "deus_theme_description_wastes",
	},
	khorne = {
		light_probe_tint = { 1.0, 0.86, 0.87 },
		icon = "icon_khorne",
		text_icon = "icon_khorne_small",
		color = Colors.get_color_table_with_alpha("crimson", 255),
		curse_description_color = { 255, 238, 64, 60 },
		journey_title = "deus_theme_title_khorne",
		journey_description = "deus_theme_description_khorne",
		curse_title = "deus_curse_title_khorne",
		deity_name = "display_name_khorne",

		mutators = {
			"no_sorcerers",
		},
	},
	nurgle = {
		light_probe_tint = { 0.75, 1.0, 0.80 },
		icon = "icon_nurgle",
		text_icon = "icon_nurgle_small",
		color = Colors.get_color_table_with_alpha("green_yellow", 255),
		curse_description_color = { 255, 160, 241, 73 },
		journey_title = "deus_theme_title_nurgle",
		journey_description = "deus_theme_description_nurgle",
		curse_title = "deus_curse_title_nurgle",
		deity_name = "display_name_nurgle",
	},
	tzeentch = {
		light_probe_tint = { 0.75, 0.73, 1.0 },
		icon = "icon_tzeentch",
		text_icon = "icon_tzeentch_small",
		color = Colors.get_color_table_with_alpha("turquoise", 255),
		curse_description_color = { 255, 73, 87, 241 },
		journey_title = "deus_theme_title_tzeentch",
		journey_description = "deus_theme_description_tzeentch",
		curse_title = "deus_curse_title_tzeentch",
		deity_name = "display_name_tzeentch",
	},
	slaanesh = {
		light_probe_tint = { 0.76, 0.76, 1.00 },
		icon = "icon_slaanesh",
		text_icon = "icon_slaanesh_small",
		color = Colors.get_color_table_with_alpha("deep_pink", 255),
		curse_description_color = { 255, 241, 73, 156 },
		journey_title = "deus_theme_title_slaanesh",
		journey_description = "deus_theme_description_slaanesh",
		curse_title = "deus_curse_title_slaanesh",
		deity_name = "display_name_slaanesh",
	},
	belakor = {
		light_probe_tint = { 0.76, 0.76, 1.00 },
		icon = "deus_icon_belakor",
		text_icon = "deus_icon_belakor_small",
		color = Colors.get_color_table_with_alpha("belakor", 255),
		curse_description_color = {255, 172, 134, 218},
		journey_title = "deus_theme_title_belakor",
		journey_description = "deus_theme_description_belakor",
		curse_title = "deus_curse_title_belakor",
		deity_name = "display_name_belakor",
	},
}

DEUS_THEME_TYPES = DEUS_THEME_TYPES or {
	WASTES = "wastes",
	KHORNE = "khorne",
	NURGLE = "nurgle",
	TZEENTCH = "tzeentch",
	SLAANESH = "slaanesh",
	BELAKOR = "belakor",
}

DEUS_THEME_INDEX = DEUS_THEME_INDEX or {
	"wastes",
	"khorne",
	"nurgle",
	"tzeentch",
	"slaanesh",
	"belakor",
}

DEUS_GOD_TYPES = DEUS_GOD_TYPES or {
	KHORNE = "khorne",
	NURGLE = "nurgle",
	TZEENTCH = "tzeentch",
	SLAANESH = "slaanesh",
	BELAKOR = "belakor",
}

DEUS_GOD_INDEX = DEUS_GOD_INDEX or {
	"khorne",
	"nurgle",
	"tzeentch",
	"slaanesh",
	"belakor",
}

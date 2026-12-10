local utils = require("scripts/ui/cutscene_overlay_templates/cutscene_utils")

local template_settings = {
	template_1 = {
		{
			start_timestamp = "00:00:00",
			end_timestamp = "00:03:90",

			fade_in_duration = 0.5,
			fade_out_duration = 0.4,

			text = "tutorial_intro_fatshark_games",
			font_size = 70,
			font_type = "hell_shark_header",
			localize = true,
			font_upper_case = true,
			color = Colors.get_color_table_with_alpha("white", 255),
			offset = { 0, 0, 0 },
		},
		{
			start_timestamp = "00:08:90",
			end_timestamp = "00:12:80",

			fade_in_duration = 0.5,
			fade_out_duration = 0.4,

			text = "tutorial_intro_games_workshop",
			font_size = 70,
			font_type = "hell_shark_header",
			localize = true,
			font_upper_case = true,
			color = Colors.get_color_table_with_alpha("white", 255),
			offset = { 0, 0, 0 },
		},
		{
			start_timestamp = "00:17:80",
			end_timestamp = "00:21:70",

			fade_in_duration = 0.5,
			fade_out_duration = 0.4,

			text = "tutorial_intro_end_times_adventure",
			font_size = 60,
			font_type = "hell_shark_header",
			localize = true,
			font_upper_case = true,
			color = Colors.get_color_table_with_alpha("white", 255),
			offset = { 0, 0, 0 },
		},
		{
			start_timestamp = "00:28:70",
			end_timestamp = "00:33:21",

			fade_in_duration = 1.0,
			fade_out_duration = 0.51,

			image = "vermintide_2_logo_tutorial",
			image_size = { 1920, 1080 },
			offset = { 0, 0, 0 },
		},
	},
	template_2 = {
		{
			start_timestamp = "00:00:00",
			end_timestamp = "00:03:90",

			fade_in_duration = 0.5,
			fade_out_duration = 0.4,

			text = "tutorial_intro_presents",
			font_size = 30,
			font_type = "hell_shark",
			localize = true,
			font_upper_case = false,
			color = Colors.get_color_table_with_alpha("white", 255),
			offset = { 0, -50, 0 },
		},
		{
			start_timestamp = "00:08:90",
			end_timestamp = "00:12:80",

			fade_in_duration = 0.5,
			fade_out_duration = 0.4,

			text = "tutorial_intro_in_association_with",
			font_size = 28,
			font_type = "hell_shark",
			localize = true,
			font_upper_case = false,
			color = Colors.get_color_table_with_alpha("white", 255),
			offset = { 0, 50, 0 },
		},
		{ 
			start_timestamp = "00:17:80",
			end_timestamp = "00:21:70",

			fade_in_duration = 0.4,
			fade_out_duration = 0.5,

			text = "tutorial_intro_an",
			font_size = 30,
			font_type = "hell_shark",
			localize = true,
			font_upper_case = false,
			color = Colors.get_color_table_with_alpha("white", 255),
			offset = { 0, 50, 0 },
		},
	},
	template_3 = {
		{
			start_timestamp = "00:00:00",
			end_timestamp = "00:03:90",

			fade_in_duration = 0.5,
			fade_out_duration = 0.4,

			text = "",
			font_size = 30,
			font_type = "hell_shark",
			localize = false,
			font_upper_case = false,
			color = Colors.get_color_table_with_alpha("white", 255),
			offset = { 0, -50, 0 },
		},
		{
			start_timestamp = "00:08:90",
			end_timestamp = "00:12:80",

			fade_in_duration = 0.5,
			fade_out_duration = 0.4,

			text = "",
			font_size = 28,
			font_type = "hell_shark",
			localize = false,
			font_upper_case = false,
			color = Colors.get_color_table_with_alpha("white", 255),
			offset = { 0, 50, 0 },
		},
		{
			start_timestamp = "00:17:80",
			end_timestamp = "00:21:70",

			fade_in_duration = 0.4,
			fade_out_duration = 0.5,

			text = "tutorial_intro_adventure",
			font_size = 30,
			font_type = "hell_shark",
			localize = true,
			font_upper_case = false,
			color = Colors.get_color_table_with_alpha("white", 255),
			offset = { 0, -45, 0 },
		},
	},
}

utils.convert_string_timestamps_to_seconds(template_settings)

return { templates = template_settings }

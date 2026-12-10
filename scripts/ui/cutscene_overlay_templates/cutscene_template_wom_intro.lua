local utils = require("scripts/ui/cutscene_overlay_templates/cutscene_utils")

local start_layer = 700

local template_settings = {
	template_1 = {
		{
			start_timestamp = "00:26:02",
			end_timestamp = "00:28:20",

			fade_in_duration = 0.3,
			fade_out_duration = 0.3,

			text = "wom_intro_subtitle_01",
			font_size = 30,
			word_wrap = true,
			font_type = "hell_shark",
			vertical_alignment = "bottom",
			horizontal_alignment = "center",
			localize = true,
			font_upper_case = false,
			color = Colors.get_color_table_with_alpha("white", 255),
			offset = { 0, 20, start_layer },
		},
		{
			start_timestamp = "00:29:20",
			end_timestamp = "00:31:20",

			fade_in_duration = 0.3,
			fade_out_duration = 0.3,

			text = "wom_intro_subtitle_02",
			font_size = 30,
			word_wrap = true,
			font_type = "hell_shark",
			vertical_alignment = "bottom",
			horizontal_alignment = "center",
			localize = true,
			font_upper_case = false,
			color = Colors.get_color_table_with_alpha("white", 255),
			offset = { 0, 20, start_layer },
		},
		{
			start_timestamp = "00:35:00",
			end_timestamp = "00:37:00",

			fade_in_duration = 0.3,
			fade_out_duration = 0.3,

			text = "wom_intro_subtitle_03",
			font_size = 30,
			word_wrap = true,
			font_type = "hell_shark",
			vertical_alignment = "bottom",
			horizontal_alignment = "center",
			localize = true,
			font_upper_case = false,
			color = Colors.get_color_table_with_alpha("white", 255),
			offset = { 0, 20, start_layer },
		},
		{
			start_timestamp = "01:05:15",
			end_timestamp = "01:08:15",

			fade_in_duration = 0.3,
			fade_out_duration = 0.3,

			text = "wom_intro_subtitle_04",
			font_size = 35,
			word_wrap = true,
			font_type = "hell_shark",
			vertical_alignment = "bottom",
			horizontal_alignment = "center",
			localize = true,
			font_upper_case = false,
			color = Colors.get_color_table_with_alpha("orange", 255),
			offset = { 0, 20, start_layer },
		},
		{
			start_timestamp = "01:21:06",
			end_timestamp = "01:24:05",

			fade_in_duration = 0.3,
			fade_out_duration = 0.3,

			text = "wom_intro_subtitle_05",
			font_size = 35,
			word_wrap = true,
			font_type = "hell_shark",
			vertical_alignment = "bottom",
			horizontal_alignment = "center",
			localize = true,
			font_upper_case = false,
			color = Colors.get_color_table_with_alpha("orange", 255),
			offset = { 0, 20, start_layer },
		},
		{
			start_timestamp = "01:28:05",
			end_timestamp = "01:30:10",

			fade_in_duration = 0.3,
			fade_out_duration = 0.3,

			text = "wom_intro_subtitle_06",
			font_size = 35,
			word_wrap = true,
			font_type = "hell_shark",
			vertical_alignment = "bottom",
			horizontal_alignment = "center",
			localize = true,
			font_upper_case = false,
			color = Colors.get_color_table_with_alpha("orange", 255),
			offset = { 0, 20, start_layer },
		},
		{
			start_timestamp = "01:57:18",
			end_timestamp = "02:00:24",

			fade_in_duration = 0.3,
			fade_out_duration = 0.3,

			text = "wom_intro_subtitle_07",
			font_size = 30,
			word_wrap = true,
			font_type = "hell_shark",
			vertical_alignment = "bottom",
			horizontal_alignment = "center",
			localize = true,
			font_upper_case = false,
			color = Colors.get_color_table_with_alpha("white", 255),
			offset = { 0, 20, start_layer },
		},
		{
			start_timestamp = "02:13:18",
			end_timestamp = "02:16:18",

			fade_in_duration = 0.3,
			fade_out_duration = 0.3,

			text = "wom_intro_subtitle_08",
			font_size = 30,
			word_wrap = true,
			font_type = "hell_shark",
			vertical_alignment = "bottom",
			horizontal_alignment = "center",
			localize = true,
			font_upper_case = false,
			color = Colors.get_color_table_with_alpha("white", 255),
			offset = { 0, 20, start_layer },
		},
		{
			start_timestamp = "02:19:00",
			end_timestamp = "02:22:06",

			fade_in_duration = 0.3,
			fade_out_duration = 0.3,

			text = "wom_intro_subtitle_09",
			font_size = 30,
			word_wrap = true,
			font_type = "hell_shark",
			vertical_alignment = "bottom",
			horizontal_alignment = "center",
			localize = true,
			font_upper_case = false,
			color = Colors.get_color_table_with_alpha("white", 255),
			offset = { 0, 20, start_layer },
		},
	},
}

utils.convert_string_timestamps_to_seconds(template_settings)

return { templates = template_settings }

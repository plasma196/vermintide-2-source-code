local SIZE_X, SIZE_Y = 1920, 1080
local ENTRY_LENGTH = 300
local RETAINED_MODE_ENABLED = true

local scenegraph_definition = {
	root = {
		position = { 0, 0, UILayer.hud },
		size = { SIZE_X, SIZE_Y },
		is_root = true,
	},
	pivot = {
		parent = "root",
		position = { -ENTRY_LENGTH - 10, -80, 1 },
		size = { 0, 0 },
		vertical_alignment = "top",
		horizontal_alignment = "right",
	},
}

local function create_log_entry(index)
	local icon_width, icon_height = 20, 20

	return {
		element = {
			passes = {
				{ pass_type = "texture",
					texture_id = "texture_icon",
					style_id = "texture_icon",
					retained_mode = RETAINED_MODE_ENABLED,
				},
				{ pass_type = "texture",
					texture_id = "texture_icon_bg",
					style_id = "texture_icon_bg",
					retained_mode = RETAINED_MODE_ENABLED,
				},
				{ pass_type = "texture",
					texture_id = "texture_fade_bg",
					style_id = "texture_fade_bg",
					retained_mode = RETAINED_MODE_ENABLED,
				},
				{ pass_type = "text",
					text_id = "title_text",
					style_id = "title_text",
					retained_mode = RETAINED_MODE_ENABLED,
				},
				{ pass_type = "text",
					text_id = "task_text",
					style_id = "task_text",
					retained_mode = RETAINED_MODE_ENABLED,
				},
			},
		},
		content = {
			texture_icon = "hud_quest_icon_01_fg",
			texture_icon_bg = "hud_quest_icon_01_bg",
			texture_fade_bg = "ingame_contract_bg_02",
			title_text = "n/a",
			task_text = "n/a",
		},
		style = {
			texture_icon = {
				size = { icon_width, icon_height },
				color = { 200, 255, 255, 255 },
				offset = { ENTRY_LENGTH - 20, 10, 4 },
			},
			texture_icon_bg = {
				size = { icon_width, icon_height },
				color = { 200, 255, 255, 255 },
				offset = { ENTRY_LENGTH - 20, 10, 3 },
			},
			texture_fade_bg = {
				size = { ENTRY_LENGTH + 60, 5 },
				color = { 200, 255, 255, 255 },
				offset = { -40, -15, 2 },
			},
			title_text = {
				size = { ENTRY_LENGTH, 10 },
				offset = { -5 - (icon_width + 3), 10, 4 },
				text_color = { 170, 255, 255, 255 },
				font_type = "hell_shark",
				font_size = 16,
				horizontal_alignment = "right",
				vertical_alignment = "bottom",
			},
			task_text = {
				
				dynamic_height = true,
				word_wrap = true,
				size = { ENTRY_LENGTH*2, 20 },
				offset = { -5 - ENTRY_LENGTH, 10, 4 },
				text_color = { 170, 255, 255, 255 },
				font_type = "hell_shark",
				font_size = 20,
				horizontal_alignment = "right",
				vertical_alignment = "top",
			},
		},
		offset = { 0, 0, 0 },
		scenegraph_id = "pivot",
	}

end

local widget_definitions = {
	title_text = {
		element = {
			passes = {
				{ pass_type = "text",
					text_id = "title_text",
					style_id = "title_text",
					retained_mode = RETAINED_MODE_ENABLED,
				},
				{ pass_type = "texture",
					texture_id = "texture_fade_bg",
					style_id = "texture_fade_bg",
					retained_mode = RETAINED_MODE_ENABLED,
				},
			},
		},
		content = {
			title_text = Localize("dlc1_3_1_hud_contract_log_title") .. ":",
			texture_fade_bg = "ingame_contract_bg_02",
		},
		style = {
			title_text = {
				size = { ENTRY_LENGTH, 50 },
				offset = { -20, 30, 5 },
				text_color = Colors.get_color_table_with_alpha("cheeseburger", 200),
				font_type = "hell_shark",
				font_size = 24,
				horizontal_alignment = "right",
				vertical_alignment = "bottom",
			},
			texture_fade_bg = {
				size = { ENTRY_LENGTH + 60, 30 },
				color = { 200, 255, 255, 255 },
				offset = { -40, 33, 4 },
			},
		},
		offset = { 0, 0, 0 },
		scenegraph_id = "pivot",
	},
}

local entry_widget_definitions = {}
for i = 1, 3 do
	entry_widget_definitions[i] = create_log_entry(i)
end

return {
	scenegraph_definition = scenegraph_definition,
	entry_widget_definitions = entry_widget_definitions,
	widget_definitions = widget_definitions,
	ENTRY_LENGTH = ENTRY_LENGTH,
}

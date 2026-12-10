local SIZE_X, SIZE_Y = 1920, 1080
local RETAINED_MODE_ENABLED = true

local scenegraph_definition = {
	root = {
		position = { 0, 0, UILayer.hud },
		size = { SIZE_X, SIZE_Y },
		scale = "hud_scale_fit",
	},
	pivot_root = {
		parent = "root",
		position = { 150, 18, 1 },
		size = { 0, 0 },
		vertical_alignment = "bottom",
		horizontal_alignment = "left",
	},
	pivot_parent = {
		parent = "pivot_root",
		position = { UISettings.INSIGNIA_OFFSET, 0, 0 }, 

		size = { 0, 0 },
		vertical_alignment = "bottom",
		horizontal_alignment = "left",
	},
	pivot = {
		parent = "pivot_parent",
		position = { 0, 0, 0 },
		size = { 0, 0 },
		vertical_alignment = "bottom",
		horizontal_alignment = "left",
	},
	pivot_dragger = {
		parent = "pivot",
		position = { 0, 0, 0 },
		size = { 66*5+8*4, 66*3+8*2 },
		vertical_alignment = "bottom",
		horizontal_alignment = "left",
	},
	buff_pivot = {
		parent = "pivot",
		position = { 0, 0, 1 },
		size = { 0, 0 },
		vertical_alignment = "center",
		horizontal_alignment = "center",
	}
}

if not IS_WINDOWS then
	scenegraph_definition.root.scale = "hud_fit"
	scenegraph_definition.root.is_root = false
end

local BUFF_SIZE = { 66, 66 }
local BUFF_SPACING = 8

local buff_widget_definition = {
	element = {
		passes = {
			{ pass_type = "texture",
				texture_id = "texture_icon",
				style_id = "texture_icon_bg",
				retained_mode = RETAINED_MODE_ENABLED,
			},
			{ pass_type = "texture",
				texture_id = "texture_icon",
				style_id = "texture_icon",
				retained_mode = RETAINED_MODE_ENABLED,
				content_check_function = function(content)
					return content.is_cooldown
				end,
			},
			{ pass_type = "texture",
				texture_id = "icon_mask",
				style_id = "icon_mask",
				retained_mode = RETAINED_MODE_ENABLED,
				content_change_function = function(content, style, _, dt)
					style.color[1] = 255 *(1 - content.progress)
				end,
			},
			{ pass_type = "texture",
				texture_id = "texture_frame",
				style_id = "texture_frame",
				retained_mode = RETAINED_MODE_ENABLED,
			},
			{ pass_type = "text",
				text_id = "stack_count",
				style_id = "stack_count",
				retained_mode = RETAINED_MODE_ENABLED,
				content_check_function = function(content)
					return content.stack_count > 1
				end,
			},
			{ pass_type = "text",
				text_id = "stack_count",
				style_id = "stack_count_shadow",
				retained_mode = RETAINED_MODE_ENABLED,
				content_check_function = function(content)
					return content.stack_count > 1
				end,
			},
			{ pass_type = "gradient_mask_texture",
				texture_id = "texture_cooldown",
				style_id = "texture_cooldown",
				retained_mode = RETAINED_MODE_ENABLED,
				content_check_function = function(content)
					return content.is_cooldown
				end,
				content_change_function = function(content, style, _, dt)
					style.color[1] = 255 *(1 - content.progress)
				end,
			},
			{ pass_type = "gradient_mask_texture",
				texture_id = "texture_duration",
				style_id = "texture_duration",
				retained_mode = RETAINED_MODE_ENABLED,
				content_check_function = function(content)
					return not content.is_cooldown
				end,
				content_change_function = function(content, style, _, dt)
					style.color[1] = 255 *(1 - content.progress)
				end,
			},







		},
	},
	content = {
		gris = "rect_masked",
		is_cooldown = false,
		set_unsaturated = false,
		progress = 0,
		texture_frame = "buff_frame",
		icon_mask = "buff_gradient_mask",
		texture_icon = "teammate_consumable_icon_medpack",
		texture_cooldown = "buff_cooldown_gradient",
		texture_duration = "buff_duration_gradient",
		stack_count = 1,
		last_stack_count = 1,


	},
	style = {
		texture_icon_bg = {
			saturated = false,
			size = { 60, 60 },
			color = { 255, 255, 255, 255 },
			offset = { 3, 3, 1 },
		},
		texture_icon = {
			masked = true,
			saturated = false,
			size = { 60, 60 },
			color = { 255, 100, 100, 100 },
			offset = { 3, 3, 2 },
		},
		icon_mask = {
			size = { 60, 60 },
			color = { 255, 255, 255, 255 },
			offset = { 3, 3, 2 },
		},
		texture_cooldown = {
			size = { 60, 60 },
			color = { 255, 255, 255, 255 },
			offset = { 3, 3, 3 },
		},
		texture_frame = {
			size = BUFF_SIZE,
			color = { 255, 255, 255, 255 },
			offset = { 0, 0, 4 },
		},
		texture_duration = {
			size = { 70, 70 },
			color = { 150, 255, 255, 255 },
			offset = { -2, -2, 5 },
		},
		stack_count = {
			size = { 60, 60 },
			offset = { -2, 2, 9 },
			horizontal_alignment = "right",
			vertical_alignment = "bottom",
			localize = false,
			upper_case = true,
			word_wrap = true,
			font_size = 26,
			font_type = "hell_shark",
			text_color = Colors.get_color_table_with_alpha("white", 255),
		},
		stack_count_shadow = {
			size = { 60, 60 },
			offset = { 0, 0, 8 },
			horizontal_alignment = "right",
			vertical_alignment = "bottom",
			localize = false,
			upper_case = true,
			word_wrap = true,
			font_size = 26,
			font_type = "hell_shark",
			text_color = Colors.get_color_table_with_alpha("black", 255),
		},












	},
	offset = { 0, 0, 0 },
	scenegraph_id = "buff_pivot",
}

local MAX_BUFF_ROWS, MAX_BUFF_COLUMNS = 3, 5
local MAX_NUMBER_OF_BUFFS = MAX_BUFF_ROWS*MAX_BUFF_COLUMNS

return {
	BUFF_SIZE = BUFF_SIZE,
	BUFF_SPACING = BUFF_SPACING,
	MAX_NUMBER_OF_BUFFS = MAX_NUMBER_OF_BUFFS,
	MAX_BUFF_ROWS = MAX_BUFF_ROWS,
	MAX_BUFF_COLUMNS = MAX_BUFF_COLUMNS,
	scenegraph_definition = scenegraph_definition,
	buff_widget_definition = buff_widget_definition,
}
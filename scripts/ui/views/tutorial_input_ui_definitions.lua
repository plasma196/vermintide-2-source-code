local RETAINED_MODE_ENABLED = false
local NUMBER_OF_TOOLTIP_INPUT_WIDGETS = 5

local scenegraph_definition = {
	screen = {
		size = { 1920, 1080 },
		position = { 0, 0, UILayer.tutorial },
		scale = "fit",
	},
	center_root = {
		parent = "screen",
		size = { 1920, 1080 },
		position = { 0, 0, 0 },
		vertical_alignment = "center",
		horizontal_alignment = "center",
	},
	tutorial_tooltip_root = {
		parent = "screen",
		position = { 0, 0, 0 },
		size = { 0, 0 },
		vertical_alignment = "center",
		horizontal_alignment = "center",
	},
	tutorial_tooltip = {
		parent = "tutorial_tooltip_root",
		position = { 0, -270, 10 },
		size = { 0, 0 },
		vertical_alignment = "center",
		horizontal_alignment = "center",
	},
	tutorial_tooltip_background = {
		parent = "tutorial_tooltip",
		position = { 0, 0, 0 },
		size = { 680, 160 },
		vertical_alignment = "center",
		horizontal_alignment = "center",
	},
	tutorial_tooltip_description = {
		parent = "tutorial_tooltip_background",
		position = { 0, -46, 1 },
		size = { 1200, 0 },
		vertical_alignment = "top",
		horizontal_alignment = "center",
	},
	tutorial_tooltip_sub_description = {
		parent = "tutorial_tooltip_background",
		position = { 0, -32, 1 },
		size = { 1200, 0 },
		vertical_alignment = "center",
		horizontal_alignment = "center",
	},
	tutorial_tooltip_input_field = {
		parent = "tutorial_tooltip_background",
		position = { 0, 0, 1 },
		size = { 0, 0 },
		vertical_alignment = "center",
		horizontal_alignment = "center",
	},
	tutorial_tooltip_unassigned = {
		parent = "tutorial_tooltip_background",
		position = { 0, 0, 1 },
		size = { 0, 0 },
		vertical_alignment = "top",
		horizontal_alignment = "center",
	},
}

local alpha = 0

local function create_tutorial_tooltip_input_description_definitions(amount, unassigned)
	local input_description_widgets = {}

	for i = 1, amount do
		local scenegraph_root_id = "input_description_root_" .. i
		local scenegraph_id = "input_description_" .. i
		local scenegraph_prefix_text_id = "input_description_prefix_text_" .. i
		local scenegraph_suffix_text_id = "input_description_suffix_text_" .. i
		local scenegraph_button_text_id = "input_description_button_text_" .. i
		local scenegraph_icon_id = "input_description_icon_" .. i

		scenegraph_definition[scenegraph_root_id] = {	
			parent = "tutorial_tooltip_input_field",
			size = { 0, 0 },
			position = { 0, -20, 1 },
			vertical_alignment = "center",
			horizontal_alignment = "top",
		}
		
		scenegraph_definition[scenegraph_id] = {	
			parent = scenegraph_root_id,
			size = { 0, 0 },
			position = { 0, -15, 1 },
			vertical_alignment = "center",
			horizontal_alignment = "center",
		}
		
		scenegraph_definition[scenegraph_button_text_id] = {	
			parent = scenegraph_icon_id,
			size = { 0, 40 },
			position = { 0, 0, 2 },
			vertical_alignment = "center",
			horizontal_alignment = "center",
		}
		
		scenegraph_definition[scenegraph_icon_id] = {	
			parent = scenegraph_id,
			size = { 0, 40 },
			position = { 0, 0, 1 },
			vertical_alignment = "center",
			horizontal_alignment = "left",
		}
		
		scenegraph_definition[scenegraph_prefix_text_id] = {	
			parent = scenegraph_icon_id,
			size = { 0, 40 },
			position = { 0, 0, 1 },
			vertical_alignment = "center",
			horizontal_alignment = "left",
		}
		
		scenegraph_definition[scenegraph_suffix_text_id] = {	
			parent = scenegraph_icon_id,
			size = { 0, 40 },
			position = { 0, 0, 1 },
			vertical_alignment = "center",
			horizontal_alignment = "right",
		}

		local widget_definition = {
			element = {
				passes = {
					{	pass_type = "text",
						style_id = "prefix_text",
						text_id = "prefix_text",
						retained_mode = RETAINED_MODE_ENABLED,
						content_check_function = function(content)
							return content.prefix_text ~= ""
						end
					},
					{	pass_type = "text",
						style_id = "prefix_text_shadow",
						text_id = "prefix_text",
						retained_mode = RETAINED_MODE_ENABLED,
						content_check_function = function(content)
							return content.prefix_text ~= ""
						end
					},
					{	pass_type = "text",
						style_id = "suffix_text",
						text_id = "suffix_text",
						retained_mode = RETAINED_MODE_ENABLED,
						content_check_function = function(content)
							return content.suffix_text ~= ""
						end
					},
					{	pass_type = "text",
						style_id = "suffix_text_shadow",
						text_id = "suffix_text",
						retained_mode = RETAINED_MODE_ENABLED,
						content_check_function = function(content)
							return content.suffix_text ~= ""
						end
					},
					{	pass_type = "text",
						style_id = "button_text",
						text_id = "button_text",
						retained_mode = RETAINED_MODE_ENABLED,
						content_check_function = function(content)
							return content.button_text ~= ""
						end
					},
					{	pass_type = "text",
						style_id = "button_text_shadow",
						text_id = "button_text",
						retained_mode = RETAINED_MODE_ENABLED,
						content_check_function = function(content)
							return content.button_text ~= ""
						end
					},
					{	pass_type = "multi_texture",
						texture_id = "icon",
						style_id = "icon",
						content_check_function = function(content)
							local icon = content.icon
							return icon and #icon > 0
						end
					},
				},
			},
			content = {
				prefix_text = "",
				suffix_text = "",
				button_text = "",
				icon = nil,
			},
			style = {
				prefix_text = {
					font_size = 42,
					word_wrap = false,
					dynamic_font = true,
					pixel_perfect = true,
					localize = false,
					font_type = "hell_shark",
					vertical_alignment = "center",
					horizontal_alignment = "right",
					text_color = Colors.get_color_table_with_alpha("white", alpha),
					offset = { 0, 0, 2 },
					scenegraph_id = scenegraph_prefix_text_id,
				},
				prefix_text_shadow = {
					font_size = 42,
					word_wrap = false,
					dynamic_font = true,
					pixel_perfect = true,
					localize = false,
					font_type = "hell_shark",
					vertical_alignment = "center",
					horizontal_alignment = "right",
					text_color = Colors.get_color_table_with_alpha("black", alpha),
					offset = { 2, -2, 1 },
					scenegraph_id = scenegraph_prefix_text_id,
				},
				suffix_text = {
					font_size = 42,
					word_wrap = false,
					dynamic_font = true,
					pixel_perfect = true,
					localize = false,
					font_type = "hell_shark",
					vertical_alignment = "center",
					horizontal_alignment = "left",
					text_color = Colors.get_color_table_with_alpha("white", alpha),
					offset = { 0, 0, 2 },
					scenegraph_id = scenegraph_suffix_text_id,
				},
				suffix_text_shadow = {
					font_size = 42,
					word_wrap = false,
					dynamic_font = true,
					pixel_perfect = true,
					localize = false,
					font_type = "hell_shark",
					vertical_alignment = "center",
					horizontal_alignment = "left",
					text_color = Colors.get_color_table_with_alpha("black", alpha),
					offset = { 2, -2, 1 },
					scenegraph_id = scenegraph_suffix_text_id,
				},
				button_text = {
					font_size = 42,
					word_wrap = false,
					dynamic_font = true,
					pixel_perfect = true,
					localize = false,
					font_type = "hell_shark",
					vertical_alignment = "center",
					horizontal_alignment = "center",
					text_color = Colors.get_color_table_with_alpha("font_title", alpha),
					offset = { 0, 0, 2 },
					scenegraph_id = scenegraph_button_text_id,
				},
				button_text_shadow = {
					font_size = 42,
					word_wrap = false,
					dynamic_font = true,
					pixel_perfect = true,
					localize = false,
					font_type = "hell_shark",
					vertical_alignment = "center",
					horizontal_alignment = "center",
					text_color = Colors.get_color_table_with_alpha("black", alpha),
					offset = { 2, -2, 1 },
					scenegraph_id = scenegraph_button_text_id,
				},
				icon = {
					texture_sizes = {
						{ 20, 36 },
					},
					offset = { 0, 0, 1 },
					color = Colors.get_color_table_with_alpha("white", alpha),
					scenegraph_id = scenegraph_icon_id,
				},
			},
			scenegraph_id = scenegraph_id,
		}
		input_description_widgets[#input_description_widgets+1] = UIWidget.init(widget_definition)
	end
	return input_description_widgets
end

local widget_definitions = {
	tutorial_tooltip = {
		element = {
			passes = {
				{	pass_type = "texture",
					style_id = "background",
					texture_id = "background",
				},
				{	pass_type = "texture",
					style_id = "divider",
					texture_id = "divider",
				},
				{	pass_type = "texture",
					style_id = "completed_texture",
					texture_id = "completed_texture",
					content_check_function = function(content)
						return content.completed
					end,
				},
				{	pass_type = "texture",
					style_id = "completed_texture_shadow",
					texture_id = "completed_texture",
					content_check_function = function(content)
						return content.completed
					end,
				},
				{	pass_type = "text",
					style_id = "description",
					text_id = "description",
				},
				{	pass_type = "text",
					style_id = "description_shadow",
					text_id = "description",
				},
				{	pass_type = "text",
					style_id = "sub_description",
					text_id = "sub_description",
				},
				{	pass_type = "text",
					style_id = "sub_description_shadow",
					text_id = "sub_description",
				},
				{	pass_type = "text",
					style_id = "unassigned",
					text_id = "unassigned_id",
					content_check_function = function(content)
						return content.unassigned
					end,
				},
				{	pass_type = "text",
					style_id = "unassigned_shadow",
					text_id = "unassigned_id",
					content_check_function = function(content)
						return content.unassigned
					end,
				},
				{	pass_type = "texture",
					style_id = "unassigned_background",
					texture_id = "background",
					content_check_function = function(content)
						return content.unassigned
					end,	
				},
			},
		},
		content = {
			completed = false,
			completed_texture = "tutorial_input_completed",
			background = "tab_menu_bg_02",
			divider = "divider_01_top",
			description = "tutorial_tooltip_advanced_enemy_armor",
			sub_description = "",
			unassigned_id = "unassigned_keymap",
			unassigned = false,
		},
		style = {
			background = {
				offset = { 0, 0, 0 },
				color = {alpha, 255, 255, 255},
				scenegraph_id = "tutorial_tooltip_background",
			},
			divider = {
				offset = { 0, 0, 2 },
				texture_size = { 264, 32 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				color = {alpha, 255, 255, 255},
				scenegraph_id = "tutorial_tooltip_background",
			},
			completed_texture = {
				offset = { 0, 0, 21 },
				texture_size = { 408, 179 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				color = Colors.get_color_table_with_alpha("font_title", alpha),
				scenegraph_id = "tutorial_tooltip_background",
			},
			completed_texture_shadow = {
				offset = { 2, -2, 20 },
				texture_size = { 408, 179 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				color = Colors.get_color_table_with_alpha("black", alpha),
				scenegraph_id = "tutorial_tooltip_background",
			},
			description = {
				word_wrap = false,
				dynamic_font_size = true,   
				pixel_perfect = true,
				localize = true,
				font_type = "hell_shark_header",
				font_size = 52,
				text_color = Colors.get_color_table_with_alpha("white", alpha),
				offset = { 0, 0, 2 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				scenegraph_id = "tutorial_tooltip_description",
			},
			description_shadow = {
				word_wrap = false,
				dynamic_font_size = true,   
				pixel_perfect = true,
				localize = true,
				font_type = "hell_shark_header",
				font_size = 52,
				text_color = Colors.get_color_table_with_alpha("black", alpha),
				offset = { 2, -2, 1 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				scenegraph_id = "tutorial_tooltip_description",
			},
			sub_description = {
				word_wrap = false,
				dynamic_font_size = true,   
				pixel_perfect = true,
				localize = false,
				font_type = "hell_shark_header",
				font_size = 36,
				text_color = Colors.get_color_table_with_alpha("font_default", alpha),
				offset = { 0, 0, 2 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				scenegraph_id = "tutorial_tooltip_sub_description",
			},
			sub_description_shadow = {
				word_wrap = false,
				dynamic_font_size = true,   
				pixel_perfect = true,
				localize = false,
				font_type = "hell_shark_header",
				font_size = 36,
				text_color = Colors.get_color_table_with_alpha("black", alpha),
				offset = { 2, -2, 1 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				scenegraph_id = "tutorial_tooltip_sub_description",
			},
			unassigned = {
				word_wrap = false,
				dynamic_font = true,   
				pixel_perfect = true,
				localize = true,
				font_type = "hell_shark_header",
				font_size = 20,
				text_color = Colors.get_color_table_with_alpha("red", alpha),
				offset = { 0, 15, 1 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				scenegraph_id = "tutorial_tooltip_unassigned",
			},
			unassigned_shadow = {
				word_wrap = false,
				dynamic_font = true,   
				pixel_perfect = true,
				localize = true,
				font_type = "hell_shark_header",
				font_size = 20,
				text_color = Colors.get_color_table_with_alpha("black", alpha),
				offset = { 2, 15-2, 0 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				scenegraph_id = "tutorial_tooltip_unassigned",
			},
			unassigned_background = {
				offset = { 0, 15, 0 },
				texture_size = { 411 * 0.75, 61 * 0.75, },
				color = {alpha, 255, 255, 255},
				horizontal_alignment = "center",
				vertical_alignment = "center",
				scenegraph_id = "tutorial_tooltip_unassigned",
			},
		},
		scenegraph_id = "tutorial_tooltip",
	},
}

local tutorial_tooltip_input_widgets = create_tutorial_tooltip_input_description_definitions(NUMBER_OF_TOOLTIP_INPUT_WIDGETS)

return {
	scenegraph = scenegraph_definition,
	widgets = widget_definitions,
	tutorial_tooltip_input_widgets = tutorial_tooltip_input_widgets,
	NUMBER_OF_TOOLTIP_INPUT_WIDGETS = NUMBER_OF_TOOLTIP_INPUT_WIDGETS,
}

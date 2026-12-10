local RETAINED_MODE_ENABLED = true
local NUMBER_OF_TOOLTIP_INPUT_WIDGETS = 4

local scenegraph_definition = {
	root = {
		size = { 1920, 1080 },
		position = { 0, 0, UILayer.tutorial },
		is_root = true,
	},
	center_root = {
		parent = "root",
		size = { 1920, 1080 },
		position = { 0, 0, 0 },
		vertical_alignment = "center",
		horizontal_alignment = "center",
	},
	screen_fit = {
		position = {0,0, UILayer.tutorial},
		size = {1920, 1080},
		scale = "fit",
	},
	tutorial_tooltip_root = {
		parent = "root",
		position = { 0, 0, 0 },
		size = { 0, 0 },
		vertical_alignment = "center",
		horizontal_alignment = "center",
	},
	tutorial_tooltip = {
		parent = "tutorial_tooltip_root",
		position = { 0, -330, 10 },
		size = { 0, 0 },
		vertical_alignment = "center",
		horizontal_alignment = "center",
	},
	tutorial_tooltip_description = {
		parent = "tutorial_tooltip",
		position = { 0, 25, 1 },
		size = { 400, 0 },
		vertical_alignment = "bottom",
		horizontal_alignment = "center",
	},
	tutorial_tooltip_background = {
		parent = "tutorial_tooltip",
		position = { 0, 0, 0 },
		size = { 482, 80 },
		vertical_alignment = "center",
		horizontal_alignment = "center",
	},
	tutorial_tooltip_input_field = {
		parent = "tutorial_tooltip",
		position = { 0, 0, 1 },
		size = { 1920, 0 },
		vertical_alignment = "top",
		horizontal_alignment = "center",
	},
}

local function create_tutorial_tooltip_input_description_definitions(amount)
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
			position = { 0, 0, 1 },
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
						style_id = "suffix_text",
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
				icon = { "pc_button_icon_left", },
			},
			style = {
				prefix_text = {
					font_size = 24,
					word_wrap = false,
					dynamic_font = true,
					pixel_perfect = true,
					localize = false,
					font_type = "hell_shark",
					vertical_alignment = "center",
					horizontal_alignment = "right",
					text_color = Colors.get_color_table_with_alpha("white", 255),
					offset = { 0, 0, 1 },
					scenegraph_id = scenegraph_prefix_text_id,
				},
				suffix_text = {
					font_size = 24,
					word_wrap = false,
					dynamic_font = true,
					pixel_perfect = true,
					localize = false,
					font_type = "hell_shark",
					vertical_alignment = "center",
					horizontal_alignment = "left",
					text_color = Colors.get_color_table_with_alpha("white", 255),
					offset = { 0, 0, 1 },
					scenegraph_id = scenegraph_suffix_text_id,
				},
				button_text = {
					font_size = 24,
					word_wrap = false,
					dynamic_font = true,
					pixel_perfect = true,
					localize = false,
					font_type = "hell_shark",
					vertical_alignment = "center",
					horizontal_alignment = "center",
					text_color = Colors.get_color_table_with_alpha("white", 255),
					offset = { 0, 0, 1 },
					scenegraph_id = scenegraph_button_text_id,
				},
				icon = {
					texture_sizes = {
						{ 20, 36 },
					},
					offset = { 0, 0, 1 },
					color = { 255, 255, 255, 255 },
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
				{	pass_type = "rotated_texture",
					style_id = "background",
					texture_id = "background",
					retained_mode = RETAINED_MODE_ENABLED,
				},
				{	pass_type = "text",
					style_id = "description",
					text_id = "description",
					retained_mode = RETAINED_MODE_ENABLED,
				},
			},
		},
		content = {
			background = "hud_difficulty_unlocked_bg",
			description = "tutorial_tooltip_advanced_enemy_armor"
		},
		style = {
			background = {
				offset = { 0, 0, 1 },
				pivot = { 241, 40 },
				angle = math.pi,
				color = {255, 255, 255, 255},
				scenegraph_id = "tutorial_tooltip_background",
			},
			description = {
				word_wrap = false,
				dynamic_font = true,   
				pixel_perfect = true,
				localize = true,
				font_type = "hell_shark",
				font_size = 24,
				text_color = Colors.get_color_table_with_alpha("white", 255),
				offset = { 0, 0, 1 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				scenegraph_id = "tutorial_tooltip_description",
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

local SIZE_X, SIZE_Y = 1920, 1080

local WIDGET_SIZE = { 420, 120 }
local MAX_NUMBER_OF_NEWS = 5
local NEWS_SPACING = 10

local scenegraph_definition = {
	root = {
		position = { 0, 0, UILayer.hud },
		size = { SIZE_X, SIZE_Y },
		scale = "hud_scale_fit",
	},
	pivot = {
		parent = "root",
		position = { -20, -300, 1 },
		size = { 0, 0 },
		vertical_alignment = "top",
		horizontal_alignment = "right",
	},
}

if not IS_WINDOWS then
	scenegraph_definition.root.scale = "hud_fit"
	scenegraph_definition.root.is_root = false
end


local function create_news_widget(index, specific_scenegraph_id)
	local scenegraph_id = specific_scenegraph_id
	if not scenegraph_id then
		scenegraph_id = "news_pivot_" .. index
		scenegraph_definition[scenegraph_id] = { 
			parent = "pivot",
			horizontal_alignment = "right",
			vertical_alignment = "top",
			size = {WIDGET_SIZE[1], WIDGET_SIZE[2]}, 
			position = { 0, 0, 1 }
		}
	end
	
	return {
		element = {
			passes = {
				{ pass_type = "text",
					text_id = "title_text",
					style_id = "title_text",
				},
				{ pass_type = "text",
					text_id = "title_text",
					style_id = "title_text_shadow",
				},
				{ pass_type = "text",
					text_id = "text",
					style_id = "text",
				},
				{ pass_type = "text",
					text_id = "text",
					style_id = "text_shadow",
				},
				{ pass_type = "texture",
					texture_id = "icon",
					style_id = "icon",
					content_check_function = function(content, style)
						return content.icon ~= nil
					end,
				},
				{ pass_type = "texture",
					texture_id = "background",
					style_id = "background",
				},
				{ pass_type = "rotated_texture",
					texture_id = "effect",
					style_id = "effect",
				},
			},
		},
		content = {
			text = "text \n text \n text",
			title_text = "title_text",
			background = "news_feed_background",
			effect = "sparkle_effect",
			icon = nil,
		},
		style = {
			title_text = {
				offset = { -(2 + 10), 2 - 10, 2 },
				horizontal_alignment = "right",
				vertical_alignment = "top",
				localize = false,
				upper_case = true,
				word_wrap = true,
				font_size = 24,
				font_type = "hell_shark",
				dynamic_font_size = true,
				text_color = Colors.get_color_table_with_alpha("font_title", 255),
			},
			title_text_shadow = {
				offset = { -10, -10, 1 },
				horizontal_alignment = "right",
				vertical_alignment = "top",
				localize = false,
				upper_case = true,
				word_wrap = true,
				font_size = 24,
				font_type = "hell_shark",
				dynamic_font_size = true,
				text_color = Colors.get_color_table_with_alpha("black", 255),
			},
			text = {
				offset = { -(2+10), 2 - 36, 2 },
				horizontal_alignment = "right",
				vertical_alignment = "top",
				localize = false,
				upper_case = true,
				word_wrap = true,
				font_size = 18,
				font_type = "hell_shark",
				text_color = Colors.get_color_table_with_alpha("white", 255),
			},
			text_shadow = {
				offset = { -10, -36, 1 },
				horizontal_alignment = "right",
				vertical_alignment = "top",
				localize = false,
				upper_case = true,
				word_wrap = true,
				font_size = 18,
				font_type = "hell_shark",
				text_color = Colors.get_color_table_with_alpha("black", 255),
			},
			icon = {
				horizontal_alignment = "left",
				vertical_alignment = "bottom",
				color = Colors.get_color_table_with_alpha("white", 255),
			},
			background = {
				offset = { 0, 0, 0 },
				color = Colors.get_color_table_with_alpha("white", 255),
			},
			effect = {
				angle = 0,
				offset = { 120, 120, 4 },
				pivot = { 256/2, 256/2 },
				texture_size = { 256, 256 },
				vertical_alignment = "top",
				horizontal_alignment = "right",
				color = Colors.get_color_table_with_alpha("white", 255),
			},
		},
		offset = { 0, 0, 0 },
		scenegraph_id = scenegraph_id,
	}
end

local buff_widget_definitions = {}

for i = 1, MAX_NUMBER_OF_NEWS do
	buff_widget_definitions[i] = create_news_widget(i)
end

return {
	WIDGET_SIZE = WIDGET_SIZE,
	NEWS_SPACING = NEWS_SPACING,
	MAX_NUMBER_OF_NEWS = MAX_NUMBER_OF_NEWS,
	scenegraph_definition = scenegraph_definition,
	buff_widget_definitions = buff_widget_definitions,
}

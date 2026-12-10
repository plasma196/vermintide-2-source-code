local_require("scripts/ui/ui_widgets")

local FONT_SIZE = 18
local MAX_NUMBER_OF_MESSAGES = 5

local scenegraph_definition = {
	root = {
		scale = "hud_scale_fit",
		position = {0, 0, UILayer.hud},
		size = { 1920, 1080 },
	},
	pivot = {
		parent = "root",
		position = { 0, 0, 0 },
		size = { 0, 0 },
		horizontal_alignment = "right",
		vertical_alignment = "top",
	},
	pivot_dragger = {
		parent = "message_animated",
		size = { 232, 68 },
		position = { (150/2) - 232/2, -68/2, 0 },
		horizontal_alignment = "left",
		vertical_alignment = "bottom",
	},
	message_animated = {
		parent = "pivot",
		position = {-190, -60, 1},
		size = { 0, 0 },
		horizontal_alignment = "right",
		vertical_alignment = "top",
	},
	message_animated_base = {
		parent = "pivot",
		position = {-190, -60, 1},
		size = { 0, 0 },
		horizontal_alignment = "right",
		vertical_alignment = "top",
	},
	message_animated_offset = {
		parent = "pivot",
		position = {-190 - 275, -60, 1},
		size = { 0, 0 },
		horizontal_alignment = "right",
		vertical_alignment = "top",
	},
}

if platform ~= "win32" then
	scenegraph_definition.root.scale = "hud_fit"
	scenegraph_definition.root.is_root = false
end

local widget_definitions = {
	message_animated = {
		element = {
			passes = {
				
				
				
				
				
				{
					pass_type = "texture",
					texture_id = "icon_1",
					style_id = "icon_1",
					content_check_function = function(content)
						if not content.icon_1 then
							return false
						end
						return true
					end,
				},
				{
					pass_type = "texture",
					texture_id = "icon_2",
					style_id = "icon_2",
					content_check_function = function(content)
						if not content.icon_2 then
							return false
						end
						return true
					end,
				},
				{
					pass_type = "texture",
					texture_id = "icon_3",
					style_id = "icon_3",
					content_check_function = function(content)
						if not content.icon_3 then
							return false
						end
						return true
					end,
				},
			},
		},
		content = {
			icon_1 = nil,
			icon_2 = nil,
			icon_3 = nil,
			message_tables = { },
			icon_texture = "",
			text = "",
		},
		style = {
			text = {
				font_size = FONT_SIZE,
				font_type = "hell_shark",
				dynamic_font = true,
				vertical_alignment = "bottom",
				horizontal_alignment = "right",
				text_color = Colors.get_table("white"),
				offset = { 0, -25, 0 },
			},
			icon_1 = {
				size = { 50, 50 },
				offset = { 0, 0, 0 },
				color = Colors.get_table("white"),
			},
			icon_2 = {
				size = { 50, 50 },
				offset = { 75, 0, 0 },
				color = Colors.get_table("white"),
			},
			icon_3 = {
				size = { 50, 50 },
				offset = { 150, 0, 0 },
				color = Colors.get_table("white"),
			},
		},
		scenegraph_id = "message_animated",
	},
}

local function create_message_widgets(number_of_slots)
	local entries = {}
	for i = 1, number_of_slots do
		local message = {
			element = {
				passes = {
					
					
					
					
					
					{
						pass_type = "texture",
						texture_id = "icon_1",
						style_id = "icon_1",
						content_check_function = function(content)
							if not content.icon_1 then
								return false
							end
							return true
						end,
					},
					{
						pass_type = "texture",
						texture_id = "icon_2",
						style_id = "icon_2",
						content_check_function = function(content)
							if not content.icon_2 then
								return false
							end
							return true
						end,
					},
					{
						pass_type = "texture",
						texture_id = "icon_3",
						style_id = "icon_3",
						content_check_function = function(content)
							if not content.icon_3 then
								return false
							end
							return true
						end,
					},
				},
			},
			content = {
				message_tables = { },
				icon_texture = "hud_tutorial_icon_info",
				text = "",
			},
			style = {
				text = {
					font_size = FONT_SIZE,
					font_type = "hell_shark",
					dynamic_font = true,
					vertical_alignment = "bottom",
					horizontal_alignment = "right",
					text_color = Colors.get_table("white"),
					offset = { 0, -25, 0 },
				},
				icon_1 = {
					size = { 50, 50 },
					offset = { 0, 0, 0 },
					color = Colors.get_table("white"),
				},
				icon_2 = {
					size = { 50, 50 },
					offset = { 75, 0, 0 },
					color = Colors.get_table("white"),
				},
				icon_3 = {
					size = { 50, 50 },
					offset = { 150, 0, 0 },
					color = Colors.get_table("white"),
				},
			},
			offset = { 0, 0, 0 },
			scenegraph_id = "message_animated",
		}
		
		entries[i] = message
	end
	return entries
end


local function create_reinforcement_widget(scenegraph_id, frame_settings_name, scale, retained_mode)
	scale = scale or 1
	local frame_settings = UIPlayerPortraitFrameSettings[frame_settings_name]

	local default_color = {255,255,255,255}
	local default_offset = {0,0,0}

	local widget = { element = {} }
	local passes = {}
	local content = {
		scale = scale,
		frame_settings_name = frame_settings_name,
	}
	local style = {}
	local texte_style_ids = {}
	local widget_length = 150

	local center_icon_name = "icon"
	passes[#passes + 1] = {	
		pass_type = "texture",
		texture_id = center_icon_name,
		style_id = center_icon_name,
		retained_mode = retained_mode,
	}
	content[center_icon_name] = "icons_placeholder"
	style[center_icon_name] = {
		color = table.clone(default_color),
		offset = { (widget_length/2) - 40/2 - 8, -40/2, 2 },
		size = { 40, 40 },
	}
	texte_style_ids[#texte_style_ids+1] = center_icon_name

	local background_name = "background"
	passes[#passes + 1] = {	
		pass_type = "texture",
		texture_id = background_name,
		style_id = background_name,
		retained_mode = retained_mode,
	}
	content[background_name] = "reinforcement_background"
	style[background_name] = {
		color = table.clone(default_color),
		offset = { (widget_length/2) - 232/2, -68/2, 0 },
		size = { 232, 68 },
	}
	texte_style_ids[#texte_style_ids+1] = background_name

	local arrow_name = "arrow"
	passes[#passes + 1] = {	
		pass_type = "texture",
		texture_id = arrow_name,
		style_id = arrow_name,
		retained_mode = retained_mode,
	}
	content[arrow_name] = "reinforcement_arrow"
	style[arrow_name] = {
		color = table.clone(default_color),
		offset = { (widget_length/2) - 8, -26/2, 1 },
		size = { 35, 26 },
	}
	texte_style_ids[#texte_style_ids+1] = arrow_name

	for i = 1, 2 do
		local portrait_offset = { (i-1)*widget_length, 0, 3 }

		local portrait_texture = "icons_placeholder"
		local portrait_size = {86, 108}
		portrait_size[1] = portrait_size[1]*scale
		portrait_size[2] = portrait_size[2]*scale

		local offset = table.clone( default_offset )
		offset[1] = portrait_offset[1] - (portrait_size[1]/2) + (offset[1]*scale)
		offset[2] = portrait_offset[2] - (portrait_size[2]/2) + (offset[2]*scale)
		offset[3] = portrait_offset[3]

		local portrait_name = "portrait_" .. i
		passes[#passes + 1] = {
			pass_type = "texture_uv",
			content_id = portrait_name,
			style_id = portrait_name,
			retained_mode = retained_mode,
		}
		local uvs = i == 1 and { { 0, 0 }, { 1, 1 } } or { { 1, 0 }, { 0, 1 } }
		content[portrait_name] = {
			texture_id = portrait_texture,
			uvs = uvs,
		}
		style[portrait_name] = {
			color = default_color,
			offset = offset,
			size = portrait_size,
			portrait_offset = portrait_offset,
		}

		texte_style_ids[#texte_style_ids+1] = portrait_name
	end

	passes[#passes + 1] = {
		pass_type = "text",
		text_id = "count_text",
		style_id = "count_text",
		content_check_function = function(content)
			return content.count_text
		end,
	}
	passes[#passes + 1] = {
		pass_type = "text",
		text_id = "count_text",
		style_id = "count_text_shadow",
		content_check_function = function(content)
			return content.count_text
		end,
	}
	content["count"] = nil
	content["count_text"] = nil
	style["count_text"] = {
		font_size = 26,
		font_type = "hell_shark",
		vertical_alignment = "center",
		horizontal_alignment = "right",
		text_color = Colors.get_table("white"),
		use_shadow = true,
		offset = { -37, 0, 1 },
	}
	style["count_text_shadow"] = {
		font_size = 26,
		font_type = "hell_shark",
		vertical_alignment = "center",
		horizontal_alignment = "right",
		text_color = Colors.get_table("black"),
		use_shadow = true,
		offset = { -37+1.5, -1.5, 0 },
	}
	style["count_text"].color = style["count_text"].text_color 
	style["count_text_shadow"].color = style["count_text"].text_color
	texte_style_ids[#texte_style_ids+1] = "count_text"
	texte_style_ids[#texte_style_ids+1] = "count_text_shadow"

	content.texte_style_ids = texte_style_ids

	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,0,0}
	widget.scenegraph_id = scenegraph_id

	return  widget
end

local message_widgets = {}
for i = 1, MAX_NUMBER_OF_MESSAGES do
	local widget = create_reinforcement_widget("message_animated", "positive_reinforcement", 1.0)
	message_widgets[i] = widget
end

return {
	scenegraph_definition = scenegraph_definition,
	animated_message_widget = widget_definitions.message_animated,
	message_widgets = message_widgets,
	MAX_NUMBER_OF_MESSAGES = MAX_NUMBER_OF_MESSAGES,
}

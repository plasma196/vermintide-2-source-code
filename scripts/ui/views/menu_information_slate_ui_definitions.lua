local panel_scroll_area = 800 - 210

local scenegraph_definition = {
	screen = { scale = "fit", size = { 1920, 1080 }, position = { 0, 0, UILayer.default+1  } },
	area = { parent = "screen", horizontal_alignment = "center",		vertical_alignment = "center", size = { 1920, 1080 }, position = { 0, 0, 0 }	},    
	switch_panel = { parent = "area", horizontal_alignment = "right", vertical_alignment = "top", size = { 0, 64 }, position = {-50, -50, 0} },
	panel = { parent = "area", horizontal_alignment = "right", vertical_alignment = "top", size = { 475, 800 }, position = {-50, -50, 0} },
    top_panel = { parent = "panel", horizontal_alignment = "left", vertical_alignment = "top", size = {475, 210}, position = {0,0,0}},
	panel_mask = { parent = "panel", horizontal_alignment = "right", vertical_alignment = "top", size = { 475, 0 }, position = {0, -210, 0} },
    top_banner = { parent = "panel", horizontal_alignment = "left", vertical_alignment = "top", size = { 475, 3 }, position = {0, 0, 1} },
    dot = { parent = "panel", horizontal_alignment = "left", vertical_alignment = "top", size = {44, 44}, position = {10, -20, 1}},
    alert_name = { parent = "dot", horizontal_alignment = "right", vertical_alignment = "center", position = {0,0,0}, size = { 0, 28}},
    header = { parent = "top_panel", horizontal_alignment = "left", vertical_alignment = "bottom", position = { 20, 85, 1}, size = {440,300}},
    sub_header = { parent = "header", horizontal_alignment = "left", vertical_alignment = "bottom", position = {0, -15, 0}, size = {440, 25}},
	information = { parent = "top_panel", horizontal_alignment = "left", vertical_alignment = "bottom", position = { 20, 50, 1}, size = {0,0}},
	triangle = { parent = "top_panel", horizontal_alignment = "left", vertical_alignment = "bottom", position = { 180, 33, 1}, size = {0,0}},
    body = { parent = "top_panel", horizontal_alignment = "left", vertical_alignment = "top", position = { 20, -210, 1}, size = {475 - 50, 0}},
    body_anchor = { parent = "body"},
    scrollbar_anchor = { parent = "top_panel", horizontal_alignment = "left", vertical_alignment = "top", position = { 20, -210, 1}, size = {475 - 40, 800 - 250}},
    scrolbar_window = { parent = "scrollbar_anchor", size = {475 - 40, 800 - 250} },
}

local alert_name_text_style = {
	localize = false,
	upper_case = true,
	font_size = 25,
	font_type = "hell_shark_header",
	vertical_alignment = "top",
	horizontal_alignment = "left",
	text_color 	= { 255, 164, 164, 164},
	offset = {0,0,0},
}

local header_text_style = {
	localize = false,
	upper_case = true,
	font_size = 56,
	dynamic_font_size = true,
	font_type = "hell_shark_header",
	vertical_alignment = "bottom",
	horizontal_alignment = "left",
	text_color 	= { 255, 192, 192, 192},
	offset = {0,0,0},
}

local sub_header_text_style = {
	localize = false,
	upper_case = false,
	dynamic_font_size = true,
	font_size = 25,
	font_type = "hell_shark_header",
	vertical_alignment = "top",
	horizontal_alignment = "left",
	text_color 	= { 255, 192, 192, 192},
	offset = {0,0,0},
}

local info_text_style = {
	localize = false,
	upper_case = false,
	font_size = 25,
	font_type = "hell_shark_header",
	vertical_alignment = "top",
	horizontal_alignment = "left",
	text_color 	= { 255, 128, 128, 128},
    base_color 	= { 255, 128, 128, 128},
    hover_color = { 255, 255, 255, 255},
	offset = {0,0,0},
}

local body_text_style = {
    localize = false,
	upper_case = false,
    word_wrap = true,
	font_size = 25,
	font_type = "hell_shark_masked",
	vertical_alignment = "top",
	horizontal_alignment = "left",
	text_color 	= { 255, 255, 255, 255},
	offset = {0,0,0},
}

local body_parsing_data = {
    text = {
        default_text_style = body_text_style,
        spacing = 25,
    },
    image = {
        spacing = 25,
    }
}

function create_hotspot_text(text, scenegraph_id, text_style)
	return  {
		element = {
			passes = {
                {   pass_type = "hotspot",
                    content_id = "hotspot",
                    style_id = "hotspot",
                },
				{	pass_type = "text",
					text_id = "text",
					style_id = "text",
                    content_change_function = function(content, style)
                        local is_hover = content.hotspot.is_hover
                        if is_hover then
                            style.text_color = style.hover_color
                        else
                            style.text_color = style.base_color
                        end
                    end,
				},
			},
		},
		content = {
            hotspot = {},
			text = text,
		},
		style = {
			text = text_style,
            hotspot = {
                area_size = {475 - 40, 60},
                horizontal_alignment = "left",
                vertical_alignment = "bottom",
                offset = {0, -50, 0},
            }
		},
		offset = {0,0,0},
		scenegraph_id = scenegraph_id,
	}
end

function create_gamepad_input(scenegraph_id, color)
	local definition =  {
		element = {
			passes = {
				{	pass_type = "texture",
					style_id = "texture_id",
					texture_id = "xb_input",
					content_check_function = function(content, style)
						local gamepad_active = Managers.input:is_device_active("gamepad")

						local use_ps4_input_icons = UISettings.use_ps4_input_icons
	
                        local input_device = Managers.input:get_most_recent_device()
                        local device_type = input_device.type()
                        local is_ps_pad = device_type == "sce_pad"
                        use_ps4_input_icons = is_ps_pad or use_ps4_input_icons

						return gamepad_active and not use_ps4_input_icons
					end
				},
				{	pass_type = "texture",
					style_id = "texture_id",
					texture_id = "ps_input",
					content_check_function = function(content, style)
						local gamepad_active = Managers.input:is_device_active("gamepad")

						local use_ps4_input_icons = UISettings.use_ps4_input_icons
	
                        local input_device = Managers.input:get_most_recent_device()
                        local device_type = input_device.type()
                        local is_ps_pad = device_type == "sce_pad"
                        use_ps4_input_icons = is_ps_pad or use_ps4_input_icons

						return gamepad_active and use_ps4_input_icons
					end
				},
			},
		},
		content = {
			xb_input = IS_CONSOLE and "xbone_button_icon_menu_large" or "xbone_button_icon_x",
			ps_input = IS_CONSOLE and "ps4_button_icon_options" or "ps4_button_icon_square",
		},
		style = {
			texture_id = {
				texture_size = { 34, 34},
				color = color or {255,255,255,255},
				offset = {5 + -34 * 0.5,-34 * 0.5,1},
			},
		},
		offset = {0,0,0},
		scenegraph_id = scenegraph_id
	}

	return definition
end

local create_switch_panel = function(information_data)
	local num_information_slates = #information_data
	local widget_def = {}
	local element = { passes = {} }
	local passes = element.passes
	local content = {}
	local style = {}

	
	passes[#passes+1] = {
		pass_type = "texture_uv",
		content_id = "right_arrow",
		style_id = "right_arrow",
		content_check_function = function(content, style)
			local gamepad_active = Managers.input:is_device_active("gamepad")
			return not gamepad_active
		end,
		content_change_function = function(content, style)
			local hotspot = content.parent.right_arrow_hotspot
			local intensity_multiplier = hotspot.is_hover and 1 or 0.6
			style.color[2] = 255 * intensity_multiplier
			style.color[3] = 255 * intensity_multiplier
			style.color[4] = 255 * intensity_multiplier
		end
	}

	passes[#passes+1] = {
		pass_type = "hotspot",
		content_id = "right_arrow_hotspot",
		style_id = "right_arrow",
	}

	passes[#passes+1] = {
		pass_type = "texture",
		texture_id = "right_shoulder",
		style_id = "right_shoulder",
		content_check_function = function(content, style)
			local gamepad_active = Managers.input:is_device_active("gamepad")
			return gamepad_active
		end,
		content_change_function = function(content, style)
			if IS_PS4 or IS_XB1 then
				return
			end

			local use_ps4_input_icons = UISettings.use_ps4_input_icons

			local input_device = Managers.input and Managers.input:get_most_recent_device()
			if input_device then
				local device_type = input_device.type()
				local is_ps_pad = device_type == "sce_pad"
				use_ps4_input_icons = is_ps_pad or use_ps4_input_icons
			end
			content.right_shoulder = use_ps4_input_icons and "ps4_button_icon_r1" or "xbone_button_icon_rb"
		end,
	}

	style.right_arrow = {
		horizontal_alignment = "center",
		vertical_alignment = "center",
		
		area_size = { 30, 30 },
		texture_size = { 12, 16 },
		color = { 255, 255, 255, 255},
	}

	style.right_shoulder = {
		horizontal_alignment = "center",
		vertical_alignment = "center",
		
		texture_size = { 36, 26 },
		color = { 255, 255, 255, 255},
	}

	content.right_arrow_hotspot = {}
	content.right_arrow = { uvs = {{1,0}, {0, 1}}, texture_id = "info_slate_arrow" }
	content.right_shoulder = IS_PS4 and "ps4_button_icon_r1" or "xbone_button_icon_rb"
	

	content.current_index = nil

	local slate_size = { 16, 16}
	local spacing = 8
	local horizontal_offset = -12 - 16

	for i=num_information_slates, 1, -1 do
		local slate_data = information_data[i]

		local slate_name = "slate_" .. i
		passes[#passes+1] = {
			pass_type = "rect",
			content_id = slate_name,
			style_id = slate_name,
			content_change_function = function(content, style)
				local alert_color = style.alert_color
				local hotspot = content.parent[slate_name .. "_hotspot"]
				local is_selected = hotspot.is_hover or content.index == content.parent.current_index
				local intensity_multiplier = hotspot.is_hover and 1 or 0.8
				style.color[1] = 255
				style.color[2] = (is_selected and alert_color[2] or 255) * intensity_multiplier
				style.color[3] = (is_selected and alert_color[3] or 255) * intensity_multiplier
				style.color[4] = (is_selected and alert_color[4] or 255) * intensity_multiplier
			end
		}

		passes[#passes+1] = {
			pass_type = "hotspot",
			content_id = slate_name .. "_hotspot",
			style_id = slate_name,
		}

		content[slate_name .. "_hotspot"] = {}
		content[slate_name] = { index = i }

		style[slate_name] = {
			vertical_alignment = "center",
			horizontal_alignment = "center",
			alert_color = slate_data.alert_color,
			texture_size = slate_size,
			area_size = { slate_size[1] * 1.5, slate_size[2] * 1.5 },
			color = {255,255,255,255},
			offset = {horizontal_offset, 0, 0},
		}

		horizontal_offset = horizontal_offset - slate_size[1] - spacing
	end 

	horizontal_offset = horizontal_offset - 4

	
	passes[#passes+1] = {
		pass_type = "texture",
		texture_id = "left_arrow",
		style_id = "left_arrow",
		content_check_function = function(content, style)
			local gamepad_active = Managers.input:is_device_active("gamepad")
			return not gamepad_active
		end,
		content_change_function = function(content, style)
			local hotspot = content.left_arrow_hotspot
			local intensity_multiplier = hotspot.is_hover and 1 or 0.6
			style.color[2] = 255 * intensity_multiplier
			style.color[3] = 255 * intensity_multiplier
			style.color[4] = 255 * intensity_multiplier
		end
	}

	passes[#passes+1] = {
		pass_type = "texture",
		texture_id = "left_shoulder",
		style_id = "left_shoulder",
		content_check_function = function(content, style)
			local gamepad_active = Managers.input:is_device_active("gamepad")
			return gamepad_active
		end,
		content_change_function = function(content, style)
			if IS_PS4 or IS_XB1 then
				return
			end

			local use_ps4_input_icons = UISettings.use_ps4_input_icons

			local input_device = Managers.input and Managers.input:get_most_recent_device()
			if input_device then
				local device_type = input_device.type()
				local is_ps_pad = device_type == "sce_pad"
				use_ps4_input_icons = is_ps_pad or use_ps4_input_icons
			end
			content.left_shoulder = use_ps4_input_icons and "ps4_button_icon_l1" or "xbone_button_icon_lb"
		end,
	}

	passes[#passes+1] = {
		pass_type = "hotspot",
		content_id = "left_arrow_hotspot",
		style_id = "left_arrow",
	}

	style.left_arrow = {
		horizontal_alignment = "center",
		vertical_alignment = "center",
		
		area_size = { 30, 30 },
		texture_size = { 12, 16 },
		color = { 255, 255, 255, 255},
		offset = { horizontal_offset, 0, 0},
	}

	style.left_shoulder = {
		horizontal_alignment = "center",
		vertical_alignment = "center",
		
		texture_size = { 36, 26 },
		color = { 255, 255, 255, 255},
		offset = { horizontal_offset, 0, 0},
	}

	content.left_arrow_hotspot = {}
	content.left_arrow = "info_slate_arrow"
	content.left_shoulder = IS_PS4 and "ps4_button_icon_l1" or "xbone_button_icon_lb"
	

	widget_def.element = element
	widget_def.content = content
	widget_def.style = style
	widget_def.scenegraph_id = "switch_panel"
	widget_def.offset = {-5,0,0}

	return widget_def
end

local disable_with_gamepad = true
local widgets = {
	panel = UIWidgets.create_simple_rect("panel", { 192, 0, 0, 0}, nil, nil, scenegraph_definition.top_panel.size),
	panel_mask = UIWidgets.create_simple_texture("mask_rect", "panel_mask", nil, nil, { 255, 255, 255, 255}),
    top_banner = UIWidgets.create_simple_rect("top_banner", { 255, 255, 255, 255}, 0, {0,0,0}),
    dot_glow = UIWidgets.create_simple_texture("dot_glow", "dot", nil, nil, { 255, 255, 255, 255}),
    dot = UIWidgets.create_simple_texture("dot", "dot", nil, nil, { 255, 255, 255, 255}, { 0,0,10} ),
    alert_name = UIWidgets.create_simple_text("ALERT NAME", "alert_name", 25, {255, 255, 255, 255}, alert_name_text_style),
    header = UIWidgets.create_simple_text("Header", "header", 25, {255, 255, 255, 255}, header_text_style),
    sub_header = UIWidgets.create_simple_text("Sub Header", "sub_header", 25, {255, 255, 255, 255}, sub_header_text_style),
	more_information = create_hotspot_text(Managers.localizer:exists("info_slate_more_information") and Localize("info_slate_more_information") or "More Information", "information", info_text_style),
	less_information = create_hotspot_text(Managers.localizer:exists("info_slate_less_information") and Localize("info_slate_less_information") or "Less Information", "information", info_text_style),
	triangle_right = UIWidgets.create_simple_triangle("triangle", { 255, 255, 255, 255}, "right", {10, 10}, disable_with_gamepad),
    triangle_down = UIWidgets.create_simple_triangle("triangle", { 255, 255, 255, 255}, "down", {10, 10}, disable_with_gamepad),
	input = create_gamepad_input("triangle", { 255, 255, 255, 255}),
}

local animation_definitions = {
	animate_switch_panel_in = {
		{
			name = "fade_in",
			start_progress = 0.0,
			end_progress = 0.5,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
				ui_scenegraph.switch_panel.position[1] = 200
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_progress = math.easeOutCubic(progress)
				ui_scenegraph.switch_panel.position[1] = 200 - 250 * anim_progress
				local switch_panel_widget = widgets["switch_panel"]
				if switch_panel_widget then
					switch_panel_widget.content.alpha_value = anim_progress * anim_progress
				end
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)

			end,
		},
	},
	animate_switch_panel_out = {
		{
			name = "fade_in",
			start_progress = 0.0,
			end_progress = 0.5,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
				ui_scenegraph.switch_panel.position[1] = 0
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_progress = math.easeOutCubic(progress)
				ui_scenegraph.switch_panel.position[1] = 250 * anim_progress
				local switch_panel_widget = widgets["switch_panel"]
				if switch_panel_widget then
					switch_panel_widget.content.alpha_value = 1 - (anim_progress * anim_progress)
				end
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)

			end,
		},
	},
	animate_in = {
		{
			name = "fade_in",
			start_progress = 0.0,
			end_progress = 0.5,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
				params.render_settings.alpha_multiplier = 0
				ui_scenegraph.panel.position[1] = 200
				widgets["more_information"].content.visible = true
				widgets["less_information"].content.visible = false
                widgets["triangle_right"].content.visible = true
                widgets["triangle_down"].content.visible = false
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_progress = math.easeOutCubic(progress)
				params.render_settings.alpha_multiplier = anim_progress * anim_progress
				ui_scenegraph.panel.position[1] = 200 - 250 * anim_progress
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)

			end,
		},
	},
	animate_out = {
		{
			name = "fade_out",
			start_progress = 0.0,
			end_progress = 0.25,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
				params.render_settings.alpha_multiplier = 1
				params.render_settings.scrollbar_alpha = 0
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_progress = math.easeOutCubic(progress)
				params.render_settings.alpha_multiplier = 1 -anim_progress * anim_progress
				ui_scenegraph.panel.position[1] = 250 * anim_progress
				local switch_panel_widget = widgets["switch_panel"]
				if switch_panel_widget then
					switch_panel_widget.content.alpha_value = params.render_settings.alpha_multiplier
				end
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)
				ui_scenegraph.panel_mask.size[2] = 0
				widgets["panel"].style.rect.texture_size[2] = scenegraph_definition.top_panel.size[2]
			end,
		},
	},
	expand = {
		{
			name = "expand",
			start_progress = 0.0,
			end_progress = 0.5,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
				ui_scenegraph.panel_mask.size[2] = 0
				widgets["more_information"].content.visible = false
				widgets["less_information"].content.visible = true
                widgets["triangle_right"].content.visible = false
                widgets["triangle_down"].content.visible = true
                params.render_settings.scrollbar_alpha = 0
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_progress = math.easeOutCubic(progress)
				ui_scenegraph.panel_mask.size[2] = (800 - 210) * anim_progress
                widgets["panel"].style.rect.texture_size[2] = math.lerp(scenegraph_definition.top_panel.size[2], scenegraph_definition.panel.size[2], anim_progress)
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)

			end,
		},
        {
			name = "fade_scrollbar",
			start_progress = 0.5,
			end_progress = 0.75,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_progress = math.easeOutCubic(progress)
				params.render_settings.scrollbar_alpha = anim_progress
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)

			end,
		},
	},
	expand_instantly = {
		{
			name = "expand",
			start_progress = 0.0,
			end_progress = 0.0,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
				ui_scenegraph.panel_mask.size[2] = 0
				widgets["more_information"].content.visible = false
				widgets["less_information"].content.visible = true
                widgets["triangle_right"].content.visible = false
                widgets["triangle_down"].content.visible = true
                params.render_settings.scrollbar_alpha = 1
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				ui_scenegraph.panel_mask.size[2] = (800 - 210)
                widgets["panel"].style.rect.texture_size[2] = scenegraph_definition.panel.size[2]
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)

			end,
		},
	},
	collapse = {
		{
			name = "collapse",
			start_progress = 0.0,
			end_progress = 0.5,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
				ui_scenegraph.panel_mask.size[2] = (800 - 210)
				widgets["more_information"].content.visible = true
				widgets["less_information"].content.visible = false
                widgets["triangle_right"].content.visible = true
                widgets["triangle_down"].content.visible = false
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_progress = math.easeOutCubic(progress)
				ui_scenegraph.panel_mask.size[2] = (800 - 210) * (1 -anim_progress)
                widgets["panel"].style.rect.texture_size[2] = math.lerp(scenegraph_definition.panel.size[2], scenegraph_definition.top_panel.size[2], anim_progress)
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)

			end,
		},
	},
	collapse_instantly = {
		{
			name = "collapse",
			start_progress = 0.0,
			end_progress = 0.0,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
				ui_scenegraph.panel_mask.size[2] = (800 - 210)
				widgets["more_information"].content.visible = true
				widgets["less_information"].content.visible = false
                widgets["triangle_right"].content.visible = true
                widgets["triangle_down"].content.visible = false
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_progress = math.easeOutCubic(progress)
				ui_scenegraph.panel_mask.size[2] = (800 - 210) * (1 -anim_progress)
                widgets["panel"].style.rect.texture_size[2] = math.lerp(scenegraph_definition.panel.size[2], scenegraph_definition.top_panel.size[2], anim_progress)
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)

			end,
		},
	},
}

return {
    widget_definitions = widgets,
    body_parsing_data = body_parsing_data,
    animation_definitions = animation_definitions,
    scenegraph_definition = scenegraph_definition,
	panel_scroll_area = panel_scroll_area,
	create_switch_panel_func = create_switch_panel,
}
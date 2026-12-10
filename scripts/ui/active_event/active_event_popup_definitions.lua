local SIZE_X, SIZE_Y = 1920,1080
local content_margin = 50
local window_width = 600
local window_height = 900
local_require("scripts/ui/views/deus_menu/ui_widgets_deus")
local content_width = window_width - content_margin * 2

local scenegraph_definition = {
	screen =                {                           position = {0,0, UILayer.item_display_popup}, size = {SIZE_X, SIZE_Y}, scale = "fit"},
	background =            {parent = "screen",         position = {0,0,1},             size = {0,0},                           vertical_alignment = "center",      horizontal_alignment = "center"},
	window =                {parent = "background",     position = {0,0,2},             size = {window_width, window_height},   vertical_alignment = "center",      horizontal_alignment = "center"},
	logo =                	{parent = "window",    		position = {0,-40,2},          size = {0, 0}, 							vertical_alignment = "top",      	horizontal_alignment = "center"},
	event_logo =            {parent = "logo",    		position = {0,-40,2},          size = {0, 0}, 							vertical_alignment = "top",      	horizontal_alignment = "center"},
	window_top_detail =     {parent = "window",         position = {0,0,6},             size = {45,12},                         vertical_alignment = "top",         horizontal_alignment = "center"},
	window_mask = 			{parent = "window",			position = {0, 0, 10}, 			size = {window_width, window_height},	horizontal_alignment = "center",	vertical_alignment = "center"},
	body_text =             {parent = "window",         position = {0, 0,1},            size = {540, 300},        				vertical_alignment = "center",         horizontal_alignment = "center"},
	close_button =          {parent = "window",         position = {0,-16,10},          size = {480,42},                        vertical_alignment = "bottom",      horizontal_alignment = "center"},
	action_buttons_anchor = {parent = "window",         position = {0,80,10},         	size = {0,0},                           	vertical_alignment = "bottom",      horizontal_alignment = "center"},
}

local title_text_style = {
    size = {540, 300},
    area_size =  {540, 300},
	use_shadow = true,
	dynamic_font_size_word_wrap = true,
	word_wrap = true,
	font_size = 36,
	upper_case = false,
	localize = false,
	font_type = "hell_shark_header",
	vertical_alignment = "center",
	horizontal_alignment = "center",
	text_color = Colors.get_color_table_with_alpha("white", 255),
	offset = {0,0,2}
}

local disable_with_gamepad = true
local skip_side_detail = true
local widget_definitions = {
	logo = UIWidgets.create_simple_texture("hero_view_home_logo", "logo", nil, nil, nil, {-(390*1.2)*0.5, -(197*1.2), 1}, {390*1.2, 197*1.2}),
	event_logo = UIWidgets.create_simple_texture("simple_rect_texture", "event_logo", nil, nil, {86,160,0,160}, {-(390*1.2)*0.5, -(197*1.2), 1}, {390*1.2, 197*1.2}),
	window_mask = UIWidgets.create_simple_texture("mask_rect", "window_mask"),
	window_background = UIWidgets.create_simple_texture("icons_placeholder", "screen", true, nil, nil, nil,{1920,1080}),
	background_fade =  UIWidgets.create_simple_texture("event_upsell_background_fade", "window", nil, nil, {160,255,255,255}),
	window_top_detail = UIWidgets.create_simple_texture("tab_selection_01_bottom", "window_top_detail"),
	window_frame = UIWidgets.create_frame("window", { scenegraph_definition.window.size[1] + 50, scenegraph_definition.window.size[2] +50 },"menu_frame_02", 5 ),
	screen_background = UIWidgets.create_simple_rect("screen", {50,0,0,0}),
	body_text = UIWidgets.create_simple_text("not_assigned", "body_text", nil, nil, title_text_style),
	close_button = UIWidgets.create_default_button("close_button", scenegraph_definition.close_button.size, nil, nil, "n/a", nil, nil, nil,34, disable_with_gamepad, skip_side_detail)
}


function create_simple_action_button(scenegraph_id, size, button_text, frame_name, background_texture, icon_name)
	background_texture = background_texture or "menu_frame_bg_06"
	local background_texture_settings = UIAtlasHelper.get_atlas_settings_by_texture_name(background_texture)
	local frame_settings = frame_name and UIFrameSettings[frame_name] or UIFrameSettings["menu_frame_02"]
	local frame_width = frame_settings.texture_sizes.corner[1]

    local animate_button = function(content, style, hotspot, dt)
		local hover_progress = hotspot.hover_progress or 0
		local press_progress = hotspot.press_progress or 1
        if style.color then
            style.color[1] = 255*hover_progress 
            if hotspot.is_hover then
                style.color[1] = 255*press_progress
            end
        elseif style.text_color then
            style.text_color[1] = 255*hover_progress 
            if hotspot.is_hover then
                style.text_color[1] = 255*press_progress
            end
        end
	end

	return {
		element = {
			passes = {
				{ pass_type = "hotspot",          style_id = "button_hotspot",             content_id = "button_hotspot",
                content_change_function = function(content, style, _, dt)
                    local parent = content.parent
                    local hover_progress = content.hover_progress or 0
                    local hover_speed = 15
                    
                    if content.is_hover or (parent.is_gamepad_active and content.is_selected) then
                        hover_progress = math.min(hover_progress+(dt*hover_speed), 1)
                    else
                        hover_progress = math.max(hover_progress-(dt*hover_speed), 0)
                    end
                    content.hover_progress = hover_progress
                    
                    local press_progress = content.press_progress or 1
                    local press_speed = 25
                    if content.is_held then
                        press_progress = math.max(press_progress-(dt*press_speed), 0.5)
                    else
                        press_progress = math.min(press_progress+(dt*press_speed), 1)
                    end
                    content.press_progress = press_progress
                end},
				{ pass_type = "texture_frame",    style_id = "frame",             texture_id = "frame",},
				{ pass_type = "texture_uv",       style_id = "background",        content_id = "background",},
				{ pass_type = "texture",          style_id = "background_fade",   texture_id = "background_fade",},
				{ pass_type = "texture",          style_id = "glass_top",         texture_id = "glass_top",},
				{ pass_type = "texture",          style_id = "glass_bottom",      texture_id = "glass_bottom",},
				{ pass_type = "texture",          style_id = "texture_hover",     texture_id = "texture_hover",
                  content_change_function = function(content, style, _, dt)
                        local hotspot = content.button_hotspot
                        animate_button(content, style, hotspot, dt)
                  end },
                { pass_type = "text", text_id = "button_text", style_id = "button_text",
                  content_check_function = function(content)
                      local button_hotspot = content.button_hotspot
                      return not button_hotspot.disable_button and( (not button_hotspot.is_selected) or (not button_hotspot.is_hover))
                  end,},
                { pass_type = "text", text_id = "button_text", style_id = "button_text_hovered",
                content_change_function = function(content, style, _, dt)
                    local hotspot = content.button_hotspot
                    animate_button(content, style, hotspot, dt)
                end },
			},
		},
		content = {
			texture_hover = "button_state_default",
			background_fade = "button_bg_fade",

			glass_top = "tabs_glass_top",
			glass_bottom = "tabs_glass_bottom",
			button_hotspot = {
                allow_multi_hover = true,
            },
			frame = frame_settings.texture,
			background = {
				uvs = { { 0, 0 }, { 1, size[2]/background_texture_settings.size[2] } },
				texture_id = background_texture,
			},
            button_text = button_text or "n/a",
		},
		style = {
            button_hotspot = {
                size = size,
                offset = {0,0,1},
            },
			background = {
				color = {255,150,150,150},
				offset = {0,0,0},
                size = size,
                texture_size = size,
			},
			background_fade = {
				color = {200,255,255,255},
				offset = { 0, 0, 1 },
				texture_size = size,
			},
			frame = {
                size = {size[1]-4, size[2]-4},
                vertical_alignment = "center",
				horizontal_alignment = "center",
				frame_margins = {-4,-4},
				texture_size = frame_settings.texture_size,
				texture_sizes = frame_settings.texture_sizes,
				offset = {0,2,10},
				color = Colors.get_color_table_with_alpha("white", 255),
			},
			texture_hover = {
				color = {0,255,255,255},
				default_color = {0,255,255,255},
				hover_color = {255,255,255,255},
				offset = { 0, 0, 3 },
				size = { size[1], math.min(size[2] - 5, 80) },
			},
			glass_top = {
				color = {255,255,255,255},
				offset = { 0, size[2]-3, 5 },
				size = { size[1], 3 },
			},
			glass_bottom = {
				color = {255,255,255,255},
				offset = { 0, 0, 5 },
				size = { size[1], 3 },
			},
            button_text = {
                size = size,
                use_shadow = true,
                dynamic_font_size = true,
                word_wrap = false,
                area_size = size,
                font_size = 28,
                upper_case = false,
                localize = true,
                font_type = "hell_shark_header",
                vertical_alignment = "center",
                horizontal_alignment = "center",
                text_color = Colors.get_color_table_with_alpha("font_button_normal", 255),
                offset = {0,0,2}
            },
            button_text_hovered = {
                size = size,
                use_shadow = true,
                dynamic_font_size = true,
                word_wrap = false,
                area_size = size,
                font_size = 28,
                upper_case = false,
                localize = true,
                font_type = "hell_shark_header",
                vertical_alignment = "center",
                horizontal_alignment = "center",
                text_color = Colors.get_color_table_with_alpha("white", 255),
                offset = {0,0,3}
            }
		},
		scenegraph_id = scenegraph_id,
		offset = {0,0,0},
	}
end


local animation_definitions = {
	on_enter = {
		{
			name = "fade_in",
			start_progress = 0.0,
			end_progress = 0.5,
			init = function (ui_scenegraph, scenegraph_definition, widgets, params)
				params.render_settings.alpha_multiplier = 0
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				params.render_settings.alpha_multiplier = math.easeOutCubic(progress)
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)
			end,
		}
	},
	on_exit = {
		{
			name = "fade_out",
			start_progress = 0.0,
			end_progress = 0.15,
			init = function (ui_scenegraph, scenegraph_definition, widgets, params)
				
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				params.render_settings.alpha_multiplier = 1 - math.easeOutCubic(progress)
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)
                if params.on_exit_func then
                    params.on_exit_func()
                end
			end,
		}
	}
}

local generic_input_actions = {
	default = {
		{
			priority = 1,
			input_action = "d_vertical",
			ignore_keybinding = true,
			description_text = "input_description_navigate",
		},
		{
			priority = 2,
			input_action = "confirm",
			description_text = "input_description_select",
		},
		{
			priority = 3,
			input_action = "back",
			description = "button_ok",
		},
	},
}

return {
	scenegraph_definition = scenegraph_definition,
	widget_definitions = widget_definitions,
	animation_definitions = animation_definitions,
	generic_input_actions = generic_input_actions,
    create_simple_action_button = create_simple_action_button,
}
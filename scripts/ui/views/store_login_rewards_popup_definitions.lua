



local WIN_X, WIN_Y = 1550, 700 
local DAY_X, DAY_Y = 150, 350
local DAY_PAD = 20
local DAYS = 8
local DISABLE_WITH_GAMEPAD = true

local scenegraph_definition = {
	
	screen              = { scale="fit", horizontal_alignment="center", vertical_alignment="center", size = {1920,1080}, position={0,0,700} },
	window              = { parent="screen", horizontal_alignment="center", vertical_alignment="center", size = {WIN_X,WIN_Y}, position={0,0,1} },
	
	claim_overlay_divider = { parent="window", horizontal_alignment="center", vertical_alignment="center", size={314,33}, position={0,20,40} },
	loading_icon          = { parent="screen", horizontal_alignment="center", vertical_alignment="center", size={150,150}, position={0,0,5} },
	
	window_inner        = { parent="window", horizontal_alignment="center", vertical_alignment="center", size={WIN_X-42*2,WIN_Y-42*2}, position={0,0,0} },
	background_edge_top    = { parent="window", horizontal_alignment="center", vertical_alignment="top", size={WIN_X-42,42}, position={0,0,4} },
	background_edge_bottom = { parent="window", horizontal_alignment="center", vertical_alignment="bottom", size={WIN_X-42,42}, position={0,0,4} },
	background_edge_left   = { parent="window", horizontal_alignment="left", vertical_alignment="center", size={42,WIN_Y-42}, position={0,0,4} },
	background_edge_right  = { parent="window", horizontal_alignment="right", vertical_alignment="center", size={42,WIN_Y-42}, position={0,0,4} },
	corner_bottom_left  = { parent="window", horizontal_alignment="left", vertical_alignment="bottom", size={151,151}, position={-6,-6,5} },
	corner_bottom_right = { parent="window", horizontal_alignment="right", vertical_alignment="bottom", size={151, 151}, position={6,-6,5} },
	corner_top_left     = { parent="window", horizontal_alignment="left", vertical_alignment="top", size={151,151}, position={-6,6,5} },
	corner_top_right    = { parent="window", horizontal_alignment="right", vertical_alignment="top", size={151, 151}, position={6,6,5} },
	
	timer               = { parent="window_inner", horizontal_alignment="left", vertical_alignment="bottom", size={WIN_X-42*2-75*2,42}, position={75,5,5} },
	backdrop            = { parent="window_inner", horizontal_alignment="center", vertical_alignment="top", size={380,40}, position={0,-20,5} },
	title               = { parent="backdrop", horizontal_alignment="center", vertical_alignment="center", size={WIN_X,30}, position={0,0,3} },
	description         = { parent="backdrop", horizontal_alignment="center", vertical_alignment="bottom", size={1050,100}, position={0,-110,3} },
	calendar            = { parent="window_inner", horizontal_alignment="center", vertical_alignment="center", size={(DAY_X+DAY_PAD)*DAYS,DAY_Y}, position={0,-40,1} },
	day_pivot           = { parent="calendar", horizontal_alignment="left", vertical_alignment="bottom", size={DAY_X,DAY_Y}, position={0,0,1} },
	claim_button        = { parent="day_pivot", horizontal_alignment="center", vertical_alignment="bottom", size={DAY_X-8,42}, position={0,-15,10} },
	reward_pivot        = { parent="day_pivot", horizontal_alignment="center", vertical_alignment="bottom", size={80,80}, position={0,130,10} },
	close_button        = { parent="window", horizontal_alignment="center", vertical_alignment="bottom", size={260,42}, position={0,-42-40,10} },
}

local title_text_style = {
	localize = true,
	font_size = 42,
	word_wrap = true,
	use_shadow = true,
	font_type = "hell_shark_header",
	vertical_alignment = "center",
	horizontal_alignment = "center",
	text_color = Colors.get_color_table_with_alpha("exotic", 255), 
	offset = {0,0,2},
}
local body_text_style = {
	localize = true,
	font_size = 24,
	word_wrap = true,
	font_type = "hell_shark",
	vertical_alignment = "top",
	horizontal_alignment = "center",
	text_color = Colors.get_color_table_with_alpha("font_default", 255),
	use_shadow = true,
	offset = {0,0,2},
}
local timer_text_style = {
	localize = false,
	font_size = 32,
	word_wrap = true,
	font_type = "hell_shark",
	vertical_alignment = "top",
	horizontal_alignment = "left",
	text_color = {255,230,230,230},
	use_shadow = true,
	offset = {0,0,2},
}

local function create_reward_item_widget(day_index, reward_index)
	local cursor_frame_settings = UIFrameSettings["frame_outer_glow_04_big"]
	local shadow_settings = UIFrameSettings["frame_outer_glow_01"]
	local shadow_width = shadow_settings.texture_sizes.vertical[1]
	local texture_size = {80,80}
	local widget = {
		scenegraph_id = "reward_pivot",
		offset = { (day_index-1) * (DAY_X+DAY_PAD) + 0.5*DAY_PAD, (reward_index-1)*(-80-5), 0 },
		element = {
			passes = {
				{	pass_type = "texture_frame", style_id = "shadow", texture_id = "shadow" },
				{	pass_type = "texture", style_id = "item_rarity", texture_id = "item_rarity" },
				{	pass_type = "texture", style_id = "item_icon", texture_id = "item_icon" },
				{	pass_type = "texture", style_id = "item_illusion", texture_id = "item_illusion",
					content_check_function = function(content)
						return content.is_illusion
					end,
				},
				{	pass_type = "hover", style_id = "item_tooltip" },
				{	pass_type = "item_tooltip",
					item_id = "item",
					style_id = "item_tooltip",
					content_check_function = function(content)
						local gamepad_active = Managers.input:is_device_active("gamepad")

						return (content.is_hover or gamepad_active and content.is_selected and content.show_tooltips)
					end,
				},
				{
					pass_type = "texture_frame",
					texture_id = "cursor",
					style_id = "cursor",
					content_check_function = function(content)
						local gamepad_active = Managers.input:is_device_active("gamepad")
						if gamepad_active then
							return content.is_selected
						else
							return content.is_hover
						end
					end,
				},
			},
		},
		content = {
			is_hover = false,
			no_equipped_item = true, 
			is_illusion = false,
			item = nil,
			shadow = shadow_settings.texture,
			item_illusion = "item_frame_illusion",
			item_rarity = "icons_placeholder",
			item_icon = "icons_placeholder",
			cursor = cursor_frame_settings.texture,
			show_tooltips = false,
		},
		style = {
			shadow = {
				offset = {0,0,0},
				frame_margins = {-shadow_width,-shadow_width},
				texture_size = shadow_settings.texture_size,
				texture_sizes = shadow_settings.texture_sizes,
				color = {255,50,50,50}, 
			},
			
			item_rarity = {
				offset = {0,0,1},
				texture_size = texture_size,
			},
			item_icon = {
				offset = {0,0,2},
				texture_size = texture_size,
			},
			item_illusion = {
				offset = {0,0,3},
				texture_size = texture_size,
			},
			item_tooltip = {
				offset = {0,0,5},
				size = texture_size,
				max_width = 500,
				font_size = 18,
				localize = true,
				font_type = "hell_shark",
				text_color = Colors.get_color_table_with_alpha("white", 255),
				line_colors = {
					Colors.get_color_table_with_alpha("font_title", 255),
					Colors.get_color_table_with_alpha("white", 255),
				},
			},
			cursor = {
				size = texture_size,
				texture_size = cursor_frame_settings.texture_size,
				texture_sizes = cursor_frame_settings.texture_sizes,
				frame_margins = {-22,-22},
				offset = {0,0,4},
				color = {255,255,255,255},
			},
		},
	}

	UIWidgets.append_item_frame_pass("item_frame", widget.element.passes, widget.content, widget.style, texture_size, {0, 0, 4}, false, nil, nil, nil, nil)

	return widget
end

local function create_day_widget(day_index)
	local frame_settings = UIFrameSettings["button_frame_01_gold"]
	local corner_settings = UIFrameSettings["frame_corner_detail_01_gold"]
	local glow_settings = UIFrameSettings["frame_outer_glow_04_big"]
	local glow_width = glow_settings.texture_sizes.horizontal[2]
	local selection_frame_settings = UIFrameSettings["frame_outer_glow_01_white"]
	local selection_frame_width = selection_frame_settings.texture_sizes.vertical[1]

	return {
		scenegraph_id = "day_pivot",
		offset = { (day_index-1) * (DAY_X+DAY_PAD) + 0.5*DAY_PAD, 0, 0 },
		element = {
			passes = {
				{	pass_type = "hotspot", content_id = "hotspot", style_id = "hotspot" },
				{	pass_type = "texture", texture_id = "bg", style_id = "bg" },
				{	pass_type = "texture_frame", texture_id = "frame", style_id = "frame" },
				{	pass_type = "texture_frame", texture_id = "corner", style_id = "corner" },
				{	
					pass_type = "texture_frame", 
					texture_id = "selection_frame", 
					style_id = "selection_frame" ,
					content_check_function = function(content, style)
						local gamepad_active = Managers.input:is_device_active("gamepad")
						return gamepad_active and content.selection_index == content.day_index
					end,
				},
				{	pass_type = "texture", texture_id = "inset", style_id = "inset" },
				{	pass_type = "texture_frame", texture_id = "glow", style_id = "glow",
					content_check_function = function(content)
						return content.is_today
					end,
				},
				{	pass_type = "texture_uv", style_id = "bottom_glow", content_id = "bottom_glow",
					content_check_function = function(content)
						return content.parent.is_today
					end,
				},
				{	pass_type = "text", style_id = "day_text", text_id = "day_text",
					content_check_function = function(content)
						return content.calendar_type == "personal_time_strike"
					end
				},
				{	pass_type = "text", style_id = "day_text_shadow", text_id = "day_text",
					content_check_function = function(content)
						return content.calendar_type == "personal_time_strike"
					end
				},
				{	pass_type = "text", style_id = "day_number", text_id = "day_number",
					content_check_function = function(content)
						return not content.is_today
					end,
				},
				{	pass_type = "text", style_id = "day_number_shadow", text_id = "day_number",
					content_check_function = function(content)
						return not content.is_today
					end,
				},
				{	pass_type = "texture", style_id = "day_number_texture", texture_id = "day_number_texture",
					content_check_function = function(content)
						return content.is_today
					end,
				},
				{	pass_type = "texture", style_id = "claimed", texture_id = "claimed",
					content_check_function = function(content)
						return content.is_claimed
					end,
				},
				{
					pass_type = "rect", style_id = "unclaimed_tint",
					content_check_function = function(content)
						return content.calendar_type == "calendar" and (not content.is_claimed and content.day_index <= content.current_day and not content.is_loop)
					end,
					content_change_function = function(content, style)
						if content.calendar_type == "calendar" and (not content.is_claimed and content.day_index <= content.current_day and not content.is_loop) then
							style.color[1] = 120
						end
					end
				}
			},
		},
		content = {
			hotspot = {},
			bg = "menu_frame_bg_09",
			frame = frame_settings.texture,
			corner = corner_settings.texture,
			glow = glow_settings.texture,
			selection_frame = selection_frame_settings.texture,
			inset = "options_window_fade_01",
			bottom_glow = {
				visible = false, 
				texture_id = "login_rewards_embers",
				uvs = {{0,1},{1,0}},
			},
			day_text = "imperial_day_"..tostring(day_index),
			day_number = tostring(day_index),
			day_number_texture = "numeric_icon_orange_medium_"..day_index,
			claimed = "store_owned_sigil",
			is_claimed = false,
			is_today = false,
			selection_index = nil,
			day_index = day_index,
			calendar_type = "personal_time_strike",
			current_day = 0,
		},
		style = {
			hotspot = {},
			bg = {
				offset = {0,0,1},
				
				color = {255,255,255,255},
			},
			frame = {
				offset = {0,0,4},
				texture_size = frame_settings.texture_size,
				texture_sizes = frame_settings.texture_sizes,
				color = {255,255,255,255},
			},
			corner = {
				offset = {0,0,5},
				texture_size = corner_settings.texture_size,
				texture_sizes = corner_settings.texture_sizes,
				color = {255,255,255,255},
			},
			glow = {
				offset = {0,0,3},
				frame_margins = { -glow_width, -glow_width },
				texture_size = glow_settings.texture_size,
				texture_sizes = glow_settings.texture_sizes,
				color = {255,255,255,255},
			},
			selection_frame = {
				offset = {0,0,6},
				frame_margins = { -selection_frame_width, -selection_frame_width },
				texture_size = selection_frame_settings.texture_size,
				texture_sizes = selection_frame_settings.texture_sizes,
				color = {255,255,255,255},
			},
			inset = {
				offset = {0,0,2},
				color = {220,255,255,255},
			},
			bottom_glow = {
				offset = {0,0,3},
				texture_size = {DAY_X,DAY_Y},
				horizontal_alignment = "left",
				vertical_alignment = "bottom",
				color = {255,255,115,10},
			},
			day_text = {
				localize = true,
				
				font_size = 22,
				upper_case = true,
				font_type = "hell_shark_header",
				vertical_alignment = "top",
				horizontal_alignment = "center",
				text_color = {255,50,20,20},
				area_size = {100,-1},
				offset = {0,-40,10},
			},
			day_text_shadow = {
				localize = true,
				
				font_size = 22,
				upper_case = true,
				font_type = "hell_shark_header",
				vertical_alignment = "top",
				horizontal_alignment = "center",
				text_color = {255,164,130,82},
				area_size = {100,-1},
				offset = {0+1.5,-40-1.5,9},
			},
			day_number = {
				offset = {0,-70-5,4},
				localize = false,
				font_size = 52,
				font_type = "hell_shark",
				vertical_alignment = "top",
				horizontal_alignment = "center",
				text_color = {255,50,20,20},
			},
			day_number_shadow = {
				offset = {0+2,-70-5-2,3},
				localize = false,
				font_size = 52,
				font_type = "hell_shark",
				vertical_alignment = "top",
				horizontal_alignment = "center",
				text_color = {255,164,130,82},
			},
			day_number_texture = {
				offset = {0,-70,4},
				texture_size = {64,64},
				horizontal_alignment = "center",
				vertical_alignment = "top",
			},
			claimed = {
				color = {255,255,255,255},
				texture_size = {75,75}, 
				horizontal_alignment = "center",
				vertical_alignment = "bottom",
				offset = {0,-75/2,20},
			},
			unclaimed_tint = {
				color = {0,0,0,0},
				offset = {0,0,20},
			},
		},
	}
end

local background_shines_definition = {
	scenegraph_id = "window",
	element = {
		passes = {
			{	pass_type = "texture", style_id = "top" },
			{	pass_type = "texture_uv", style_id = "bottom" },
		},
	},
	content = {
		uvs = {{0,1},{1,0}},
		texture_id = "morris_gaze_glow",
	},
	style = {
		top = {
			vertical_alignment = "top",
			horizontal_alignment = "center",
			offset = {0,100,0},
			texture_size = {WIN_X,100},
			color = Colors.get_color_table_with_alpha("exotic", 200),
		},
		bottom = {
			vertical_alignment = "bottom",
			horizontal_alignment = "center",
			offset = {0,-100,0},
			texture_size = {WIN_X,100},
			color = Colors.get_color_table_with_alpha("exotic", 200),
		},
	},
}

local loading_icon_widget = {
	scenegraph_id = "loading_icon",
	element = {
		passes = {
			{	pass_type = "rotated_texture",
				style_id = "loading_icon",
				texture_id = "loading_icon",
				content_change_function = function(content, style, _, dt)
					local progress = style.progress or 0
					progress = (progress + dt) % 1
					local angle = math.pow(2, math.smoothstep(progress, 0, 1))*(math.pi*2)

					style.angle = angle
					style.progress = progress
				end,
			},
		},
	},
	content = {
		loading_icon = "loot_loading",
	},
	style = {
		loading_icon = {
			angle = 0,
			pivot = {75,75},
			color = {255,255,255,255},
			texture_size = {150,150},
		},
	},
}

local glow_settings = UIFrameSettings["frame_outer_glow_01"]
local glow_width = glow_settings.texture_sizes.horizontal[2]
local claim_button_glow_definition = {
	scenegraph_id = "claim_button",
	element = {
		passes = {
			{	pass_type = "texture_frame", texture_id = "outer_glow", style_id = "outer_glow",
				content_change_function = function(content, style)
					style.color[1] = 150 + 105*math.sin(5*Managers.time:time("ui"))
				end,
			},
		},
	},
	content = {
		outer_glow = glow_settings.texture,
		disable_with_gamepad = DISABLE_WITH_GAMEPAD, 
	},
	style = {
		outer_glow = {
			frame_margins = {-glow_width, -glow_width},
			texture_size = glow_settings.texture_size,
			texture_sizes = glow_settings.texture_sizes,
			offset = {0,0,0},
			color = {255,255,255,255},
		},
	},
}

local loading_widgets_definitions = {
	background_overlay = UIWidgets.create_simple_rect("screen", {220,12,12,12}),
	loading_icon = loading_icon_widget,
}

local overlay_widgets_definitions = {
	overlay = UIWidgets.create_simple_rect("screen", {220,12,12,12}, 36),
	
	loading_glow = UIWidgets.create_simple_texture("loading_title_divider", "claim_overlay_divider", nil, nil, nil, 1),
	loading_frame = UIWidgets.create_simple_texture("loading_title_divider_background", "claim_overlay_divider"),
}

local widget_definitions = {
	screen = UIWidgets.create_simple_rect("screen", {220,12,12,12}),
	
	
	
	background_glows = background_shines_definition,
	
	window_background = UIWidgets.create_tiled_texture("window_inner", "menu_frame_bg_03", { 256, 256 }, nil, nil, {255,150,150,150} ),
	
	background_edge_top = UIWidgets.create_tiled_texture("background_edge_top", "store_frame_small_side_01", { 128, 42 } ),
	background_edge_bottom = UIWidgets.create_tiled_texture("background_edge_bottom", "store_frame_small_side_03", { 128, 42 } ),
	background_edge_left = UIWidgets.create_tiled_texture("background_edge_left", "store_frame_small_side_04", { 42, 128 } ),
	background_edge_right = UIWidgets.create_tiled_texture("background_edge_right", "store_frame_small_side_02", { 42, 128 } ),
	corner_bottom_left = UIWidgets.create_simple_rotated_texture("store_frame_small_corner", 0, { 151/2, 151/2 }, "corner_bottom_left"),
	corner_bottom_right = UIWidgets.create_simple_rotated_texture("store_frame_small_corner", -math.pi/2, { 151/2, 151/2 }, "corner_bottom_right"),
	corner_top_left = UIWidgets.create_simple_rotated_texture("store_frame_small_corner", math.pi/2, { 151/2, 151/2 }, "corner_top_left"),
	corner_top_right = UIWidgets.create_simple_rotated_texture("store_frame_small_corner", math.pi, { 151/2, 151/2 }, "corner_top_right"),
	
	backdrop = UIWidgets.create_simple_texture("store_preview_info_text_backdrop", "backdrop"),
	title = UIWidgets.create_simple_text("store_login_rewards_title", "title", nil, nil, title_text_style),
	description = UIWidgets.create_simple_text("store_login_rewards_desc", "description", nil, nil, body_text_style),
	timer = UIWidgets.create_simple_text(Localize("available_now"), "timer", nil, nil, timer_text_style),
	
	claim_button = UIWidgets.create_default_button("claim_button", scenegraph_definition.claim_button.size, "button_frame_01_gold", "menu_frame_bg_06", Localize("welcome_currency_popup_button_claim"), 28, nil, "button_detail_03_gold", nil ),
	close_button = UIWidgets.create_default_button("close_button", scenegraph_definition.close_button.size, "button_frame_01_gold", "menu_frame_bg_06", Localize("interaction_action_close"), 28, nil, "button_detail_03_gold", nil, DISABLE_WITH_GAMEPAD),
	claim_button_glow = claim_button_glow_definition,
}

local day_widget_definitions = Script.new_array(DAYS)
for i=1, DAYS do
	day_widget_definitions[i] = create_day_widget(i)
end

local animation_definitions = {
	on_enter = {
		{
			name = "fade_in",
			duration = 0.3,
			init = function(ui_scenegraph, _scenegraph_definition, widgets, params)
				params.alpha_multiplier = 0
			end,
			update = function(ui_scenegraph, _scenegraph_definition, widgets, progress, params)
				params.alpha_multiplier = math.easeOutCubic(progress)
			end,
			on_complete = NOP,
		},
		{
			name = "slide_in",
			duration = 0.8,
			init = function(ui_scenegraph, _scenegraph_definition, widgets, params)
				ui_scenegraph["window"].local_position[2] = 1080*0.4
			end,
			update = function(ui_scenegraph, _scenegraph_definition, widgets, progress, params)
				ui_scenegraph["window"].local_position[2] = math.round(1080*0.4*(1 - math.ease_out_elastic(progress)))
			end,
			on_complete = NOP,
		},
		{
			name = "fade_in_glows",
			delay = 0.5,
			duration = 0.8,
			init = function(ui_scenegraph, _scenegraph_definition, widgets, params)
				widgets["background_glows"].content.alpha_multiplier = 0
			end,
			update = function(ui_scenegraph, _scenegraph_definition, widgets, progress, params)
				widgets["background_glows"].content.alpha_multiplier = math.easeOutCubic(progress)
			end,
			on_complete = NOP,
		},
	},
	on_exit = {
		{
			name = "fade_out",
			duration = 0.3,
			init = function(ui_scenegraph, _scenegraph_definition, widgets, params)
				params.alpha_multiplier = 1
			end,
			update = function(ui_scenegraph, _scenegraph_definition, widgets, progress, params)
				params.alpha_multiplier = 1 - math.easeOutCubic(progress)
			end,
			on_complete = NOP,
		},
	},
	on_claim = {
		{
			name = "sigil",
			duration = 0.25,
			init = function(ui_scenegraph, _scenegraph_definition, widget, params)
				local claimed_style = widget.style.claimed
				params.og_size_x = claimed_style.texture_size[1]
				params.og_size_y = claimed_style.texture_size[2]
				claimed_style.color[1] = 0
			end,
			update = function(ui_scenegraph, _scenegraph_definition, widget, progress, params)
				local t = math.easeInCubic(progress)
				local claimed_style = widget.style.claimed
				claimed_style.texture_size[1] = (3 - 2*t)*params.og_size_x
				claimed_style.texture_size[2] = (3 - 2*t)*params.og_size_y
				claimed_style.color[1] = 255*t
			end,
			on_complete = NOP,
		},
		{
			name = "fade_in_glow",
			delay = 0.5,
			duration = 0.5,
			init = function(ui_scenegraph, _scenegraph_definition, widget, params)
				widget.style.glow.color[1] = 0
			end,
			update = function(ui_scenegraph, _scenegraph_definition, widget, progress, params)
				widget.style.glow.color[1] = 255*(progress)
			end,
			on_complete = NOP,
		},
		{
			name = "fade_in_bottom_glow",
			delay = 0.5,
			duration = 0.5,
			init = function(ui_scenegraph, _scenegraph_definition, widget, params)
				widget.style.bottom_glow.color[1] = 0
			end,
			update = function(ui_scenegraph, _scenegraph_definition, widget, progress, params)
				widget.style.bottom_glow.color[1] = 255*(progress)
			end,
			on_complete = NOP,
		},
		{
			name = "delay",
			delay = 0,
			duration = 1.5,
			init = NOP,
			update = NOP,
			on_complete = NOP,
		},
	},
}

local generic_input_actions = {
	default = {
		{
			priority = 1,
			input_action = "d_pad",
			ignore_keybinding = true,
			description_text = "input_description_navigate",
		},
		{
			priority = 2,
			input_action = "right_stick_press", 
			description_text = "input_description_tooltip",
		},
		{
			priority = 3,
			input_action = "back",
			description_text = "input_description_back",
		},
	},

	claim_available = {
		{
			priority = 1,
			input_action = "confirm",
			description_text = "welcome_currency_popup_button_claim",
		},
		{
			priority = 2,
			input_action = "d_pad",
			ignore_keybinding = true,
			description_text = "input_description_navigate",
		},
		{
			priority = 3,
			input_action = "right_stick_press", 
			description_text = "input_description_tooltip",
		},
		{
			priority = 4,
			input_action = "back",
			description_text = "input_description_back",
		},
	},
}

return {
	scenegraph_definition = scenegraph_definition,
	loading_widgets_definitions = loading_widgets_definitions,
	overlay_widgets_definitions = overlay_widgets_definitions,
	widget_definitions = widget_definitions,
	day_widget_definitions = day_widget_definitions,
	animation_definitions = animation_definitions,
	generic_input_actions = generic_input_actions,
	create_reward_item_widget = create_reward_item_widget,
	day_count = DAYS,
}

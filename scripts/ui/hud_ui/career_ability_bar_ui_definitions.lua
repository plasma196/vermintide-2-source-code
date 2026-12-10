local ability_bar_size = { 250, 16 }

local scenegraph_definition = {
	screen = {
		position = { 0, 0, UILayer.hud_inventory },
		size = { 1920, 1080 },
		scale = "fit",
	},
	screen = {
		position = {0,0,UILayer.hud_inventory},
		size = {1920, 1080},
		scale = "fit",
	},
	screen_bottom_pivot = {
		position = {0,0,1},
		size = {0, 0},
		parent = "screen",
	},
	ability_bar = {
		parent = "screen_bottom_pivot",
		size = ability_bar_size,
		horizontal_alignment = "center",
		vertical_alignment = "center",
		position = { 0, -200, 1 },
	},
}

local frame_settings = UIFrameSettings.frame_outer_glow_01
local frame_corner = frame_settings.texture_sizes.corner
local frame_width = frame_corner[1]

local widget_definitions = {
	ability_bar = {
		element = {
			passes = {
				{	pass_type = "texture_frame",
					texture_id = "frame",
					style_id = "frame",
				},
				{	pass_type = "texture",
					texture_id = "icon",
					style_id = "icon",
					content_check_function = function(content, style)
						content.gamepad_active = Managers.input:is_device_active("gamepad")
						return content.gamepad_active
					end,
				},
				{	pass_type = "texture",
					texture_id = "icon",
					style_id = "icon_shadow",
				},
				{	pass_type = "texture",
					texture_id = "bar_fg",
					style_id = "bar_fg",
				},
				{	pass_type = "rect",
					style_id = "bar_bg",
				},
				{	pass_type = "gradient_mask_texture",
					texture_id = "bar_1",
					style_id = "bar_1",
				},
				{ 	pass_type = "texture_uv",
					content_id = "ability_bar_highlight",
					style_id = "ability_bar_highlight",
				},
				{ 	pass_type = "text",
					text_id = "input_text",
					style_id = "input_text",
					content_check_function = function(content)
						return not content.gamepad_active
					end,
					content_change_function = function(content, style)
						local input_service = Managers.input:get_service("Player")

						local keymap_binding = input_service:get_keymapping("weapon_reload", "win32")

						if not keymap_binding then
							content.input_text = ""
							return
						end

						local device_type = keymap_binding[1]
						local key_index = keymap_binding[2]
						
						local input_text = ""
						
						if key_index ~= UNASSIGNED_KEY then
							local device = (device_type == "mouse") and Mouse or Keyboard
							input_text = device.button_locale_name(key_index) or device.button_name(key_index) or Localize("lb_unknown")
							input_text = Utf8.upper(input_text)
						end

						content.input_text = input_text
					end,
				},
				{ 	pass_type = "text",
					text_id = "input_text",
					style_id = "input_text_shadow",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content)
						return not content.gamepad_active
					end,
				},
			},
		},
		content = {
			icon = "xbone_button_icon_x",
			bar_1 = "active_ability_bar",
			ability_bar_highlight = {
				texture_id = "hud_player_ability_skill_bar_glow",
				uvs = {
					{0,0},
					{1,1},
				},
			},			
			bar_fg = "overcharge_frame",
			size = {ability_bar_size[1]-6, ability_bar_size[2]},
			frame = frame_settings.texture,
			input_text = "",
		},
		style = {
			input_text = {
				localize = false,
				font_size = 24,
				word_wrap = false,
				font_type = "hell_shark",
				vertical_alignment = "center",
				horizontal_alignment = "right",
				text_color = Colors.get_color_table_with_alpha("white", 255),
				size = { 275, 18 },
				offset = { 0, -3, 105 },
			},
			input_text_shadow = {
				localize = false,
				font_size = 24,
				word_wrap = false,
				font_type = "hell_shark",
				vertical_alignment = "center",
				horizontal_alignment = "right",
				text_color = Colors.get_color_table_with_alpha("black", 255),
				size = { 275, 18 },
				offset = { -2 + 0, -3 - 2, 104 },
			},
			frame = {
				frame_margins = { -(frame_width - 1), -(frame_width - 1) },
				texture_size = frame_settings.texture_size,
				texture_sizes = frame_settings.texture_sizes,
				color = {255,255,255,255},
				offset = {0,0,0},
				size = ability_bar_size,
			},
			bar_1 = {
				gradient_threshold = 0,
				color = {255,255,255,255},
				offset = {3,3,3},
				size = { ability_bar_size[1] - 6, ability_bar_size[2] - 6 },
			},
			icon = {
				texture_size = { 34, 34 },
				offset = {ability_bar_size[1] + 5,ability_bar_size[2]/2 - 34/2,5},
				color = {100,0,0,1},
			},
			icon_shadow = {
				texture_size = { 34, 34 },
				offset = {ability_bar_size[1] + 2, (ability_bar_size[2]/2 - 34/2) - 2 , 5},
				color = {0,0,0,0},
			},
			bar_fg = {
				offset = {0,0,5},
				color = {255*0.8,255,255,255},
			},
			bar_bg = {
				size = { ability_bar_size[1] - 6, ability_bar_size[2] - 6 },
				offset = {3,3,0},
				color = {100,0,0,0},
			},
			ability_bar_highlight = {
				horizontal_alignment = "left",
				vertical_alignment = "bottom",
				texture_size = { 265, 50},
				color = {128,255,255,255},
				offset = { 0, 0, 3 },
			},
		},
		offset = { 0, 0, 0 },
		scenegraph_id = "ability_bar",
	},
}

return {
	scenegraph_definition = scenegraph_definition,
	widget_definitions = widget_definitions,
}
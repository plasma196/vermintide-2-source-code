local SIZE_X = 1920
local SIZE_Y = 1080

local scenegraph_definition = {
	root = {
		position = {0, 0, UILayer.hud},
		size = {SIZE_X, SIZE_Y},
		is_root = true,
	},
	screen = {
		scale = "fit",
		position = {0, 0, UILayer.hud},
		size = {SIZE_X, SIZE_Y},
	},
	root_screen = {
		scale = "fit",
		position = {0, 0, UILayer.hud},
		size = {SIZE_X, SIZE_Y},
	},
	pivot_console = {
		parent = "screen",		
		size = {0, 0},
		position = {0, 110, 0 },
		vertical_alignment = "center",
		horizontal_alignment = "center",
	},
	pivot = {
		parent = "screen",		
		size = {0, 0},
		position = {0, 0, 0 },
		vertical_alignment = "center",
		horizontal_alignment = "center",
	},
	social_event_text = {
		parent = "screen",		
		size = {0, 0},
		position = {0, 100, 0},
		vertical_alignment = "center",
		horizontal_alignment = "right",
	},
	icon = {
		parent = "root_screen",		
		size = {128, 128},
		position = {0, 0, 0},
		vertical_alignment = "bottom",
		horizontal_alignment = "left",
	},
	next_page_input = {
		parent = "screen",	
		size = {300, 50},
		position = {450, 300, 0},
		vertical_alignment = "center",
		horizontal_alignment = "center",
	},
}

if not IS_WINDOWS then
	scenegraph_definition.screen.scale = "hud_fit"
end

local function create_social_widget(settings, widget_angle, category_settings, get_active_context_func, page_idx)
	local size = category_settings.size
	local dir = Vector3(math.cos(widget_angle), math.sin(widget_angle), 0)
	local num_wedges = page_idx and #category_settings[page_idx] or #category_settings
	local divider_angle = widget_angle + 2*math.pi*(1/num_wedges)*0.5
	local divider_dir = Vector3(math.cos(divider_angle), math.sin(divider_angle), 0)
	local wedge_size = (((1/num_wedges)*360) / 90)*category_settings.wedge_adjustment
	local scale = 3
	local localize = true
	if settings.localize == false then
		localize = false
	end

	local aspect_ratio = size[1]/size[2]
	return {
		element = {
			passes = {
				{	
				pass_type = "rotated_texture",
					texture_id = "divider_id",
					style_id = "divider",
					content_change_function = function(content, style)
						if content.activated then
							style.color[1] = 0
						else
							style.texture_size[2] = style.base_texture_size[2]*content.size_multiplier
							style.pivot[2] = style.base_texture_size[2]*content.size_multiplier*0.5
							style.color[1] = math.clamp(255*content.size_multiplier, 0, 255)
						end

						local settings = content.settings
						local is_valid_func = settings.is_valid_func
						local active_context = get_active_context_func()
						if is_valid_func and active_context then
							content.is_valid = is_valid_func(settings.data, active_context, content, style)
						end
					end,
					
					content_check_function = function( content, style )
						return not category_settings.individual_bg
					end,
				},
				{	
					pass_type = "rotated_texture",
					texture_id = "fade_texture_id",
					style_id = "fade",
					content_check_function = function(content, style)
						return content.selected and content.is_valid and not category_settings.individual_bg
					end,
				},
				{		
					pass_type = "texture",
					texture_id = "icon_bg_id",
					style_id = "icon_bg",
					content_check_function = function(content, style)
						return category_settings.individual_bg and content.is_valid
					end
				},
				{		
					pass_type = "texture",
					texture_id = "icon_id",
					style_id = "icon",
					content_change_function = function(content, style)
						if content.activated then
							style.color[2] = style.activated_color[2]
							style.color[3] = style.activated_color[3]
							style.color[4] = style.activated_color[4]
						elseif content.selected and content.is_valid then
							style.color[1] = 255
							style.color[2] = 255
							style.color[3] = 255
							style.color[4] = 255
						else
							style.color[1] = 96
							style.color[2] = 255
							style.color[3] = 255
							style.color[4] = 255
						end
					end,
				},
				{		
					pass_type = "texture",
					texture_id = "icon_id",
					style_id = "icon_shadow",
					content_change_function = function(content, style)
						if not content.activated then
							if content.selected and content.is_valid then
								style.color[1] = 255
							else
								style.color[1] = 96
							end
						end
					end,
				},
				{
					pass_type = "texture",
					texture_id = "icon_unavailable_id",
					style_id = "icon_unavailable",
					content_check_function = function(content, style)
						return not content.is_valid
					end
				},
				{		
					pass_type = "texture",
					texture_id = "icon_glow_id",
					style_id = "icon_glow",
					content_check_function = function(content, style)
						return content.selected and not content.activated
					end,
				},
				{	
					pass_type = "texture",
					texture_id = "fade_bg",
					style_id = "bg_top_right",
					content_check_function = function(content, style)
						return not category_settings.individual_bg
					end,
				},
				{
					pass_type = "text",
					text_id = "text_id",
					style_id = "text",
					content_check_function = function(content, style)
						if content.selected then
							style.text_color = style.selected_color
						else
							style.text_color = style.base_color
						end
						return IS_WINDOWS or settings.disable_input_text 
					end,
				},
				{
					pass_type = "text",
					text_id = "text_id",
					style_id = "text_shadow",
					content_check_function = function(content, style)
						if content.selected then
							style.text_color = style.selected_color
						else
							style.text_color = style.base_color
						end
						return IS_WINDOWS or settings.disable_input_text 
					end,
				},
			},
		},
		content = {
			icon_id = settings.icon or "radial_chat_icon_boss",
			icon_bg_id = "radial_chat_icon_bg",
			icon_glow_id = settings.icon and (settings.icon_glow or settings.icon .. "_glow") or "radial_chat_icon_boss_glow",
			fade_texture_id = "radial_chat_wedge",
			fade_bg = "radial_chat_bg",
			divider_id = "radial_chat_bg_line",
			icon_unavailable_id = "radial_chat_icon_unavailable",
			settings = settings,
			category_settings = category_settings,
			text_id = settings.text,
			dir = Vector3Box(dir),
			selected = false,
			is_valid = true,
			final_offset = size,
			final_size_multiplier = 1,
			size_multiplier = 0,
		},
		style = {
			icon = {
				horizontal_alignment = "center",
				vertical_alignment = "center",
				base_texture_size = category_settings.icon_size or {128, 128},
				texture_size = category_settings.icon_size or {128, 128},
				activated_color = Colors.get_color_table_with_alpha("font_title", 255),
				color = Colors.get_color_table_with_alpha("white", 255),
				offset = {0,0,10},
			},
			icon_shadow = {
				horizontal_alignment = "center",
				vertical_alignment = "center",
				base_texture_size = category_settings.icon_size or {128, 128},
				texture_size = category_settings.icon_size or {128, 128},
				activated_color = Colors.get_color_table_with_alpha("black", 255),
				color = Colors.get_color_table_with_alpha("black", 255),
				offset = {2,-2,9},
			},
			icon_bg = {
				horizontal_alignment = "center",
				vertical_alignment = "center",
				base_texture_size = category_settings.icon_size or {128, 128},
				texture_size = category_settings.icon_size or {128, 128},
				color = Colors.get_color_table_with_alpha("black", 125),
				offset = {0,0,8},
			},
			icon_glow = {
				horizontal_alignment = "center",
				vertical_alignment = "center",
				base_texture_size = category_settings.icon_size or {128, 128},
				texture_size = category_settings.icon_size or {128, 128},
				color = { 255, 232, 86, 14},
				offset = {0,0,11},
			},
			icon_unavailable = {
				horizontal_alignment = "center",
				vertical_alignment = "center",
				base_texture_size = category_settings.icon_size or {128, 128},
				texture_size = category_settings.icon_size or {128, 128},
				color = { 255, 128, 60, 60},
				offset = {0,0,12},
			},
			divider = {
				base_texture_size = { 4, 250 },
				texture_size = { 4, 250 },
				pivot = { 2, 125 },
				angle = 2*math.pi - divider_angle + math.pi * 0.5,
				vertical_alignment = "center",
				horizontal_alignment = "center",
				color = Colors.get_color_table_with_alpha("black", 255),
				offset = {-dir[1]*size[1] + divider_dir[1] * (125 + 204 * 0.5), -dir[2]*size[2] + divider_dir[2] * (125 + 204 * 0.5), 1},
			},
			fade = {
				texture_size = { 389 * wedge_size * scale, 195 * scale },
				pivot = { 389 * wedge_size * 0.5 * scale, 195 * 0.5 * scale},
				angle = 2*math.pi - widget_angle + math.pi * 0.5,
				vertical_alignment = "center",
				horizontal_alignment = "center",
				color = Colors.get_color_table_with_alpha("white", 30),
				offset = {-dir[1]*size[1] + dir[1]*195 * 0.5*scale, -dir[2]*size[2] + dir[2]*195 * 0.5*scale, 10},
			},
			text = {
				font_size = 32,
				word_wrap = false,
				dynamic_font = true,
				pixel_perfect = true,
				localize = localize,
				font_type = "hell_shark_header",
				vertical_alignment = "center",
				horizontal_alignment = "center",
				selected_color = Colors.get_color_table_with_alpha("font_title", 255),
				base_color = Colors.get_color_table_with_alpha("white", 128),
				text_color = Colors.get_color_table_with_alpha("white", 255),
				offset = {0, -80, 2},
			},
			text_shadow = {
				font_size = 32,
				word_wrap = false,
				dynamic_font = true,
				pixel_perfect = true,
				localize = localize,
				font_type = "hell_shark_header",
				vertical_alignment = "center",
				horizontal_alignment = "center",
				selected_color = Colors.get_color_table_with_alpha("black", 255),
				base_color = Colors.get_color_table_with_alpha("black", 128),
				text_color = Colors.get_color_table_with_alpha("black", 255),
				offset = {2, -82, 1},
			},
			bg_top_right = {},
		},
		offset = {dir[1]*size[1], dir[2]*size[2], 1},
		scenegraph_id = IS_WINDOWS and "pivot" or "pivot_console",
	}
end


local function create_bg_widget()
	return {
		element = {
			passes = {
				{	pass_type = "texture",
					texture_id = "fade_bg",
					style_id = "bg_top_right",
					content_change_function = function( content, style)
						style.texture_size[1] = style.base_texture_size[1] * content.size_multiplier
						style.texture_size[2] = style.base_texture_size[2] * content.size_multiplier
					end,
				},
				{	pass_type = "rotated_texture",
					texture_id = "fade_bg",
					style_id = "bg_top_left",
					content_change_function = function( content, style)
						style.texture_size[1] = style.base_texture_size[1] * content.size_multiplier
						style.texture_size[2] = style.base_texture_size[2] * content.size_multiplier
					end,
				},
				{	pass_type = "rotated_texture",
					texture_id = "fade_bg",
					style_id = "bg_bottom_right",
					content_change_function = function( content, style)
						style.texture_size[1] = style.base_texture_size[1] * content.size_multiplier
						style.texture_size[2] = style.base_texture_size[2] * content.size_multiplier
					end,
				},
				{	pass_type = "rotated_texture",
					texture_id = "fade_bg",
					style_id = "bg_bottom_left",
					content_change_function = function( content, style)
						style.texture_size[1] = style.base_texture_size[1] * content.size_multiplier
						style.texture_size[2] = style.base_texture_size[2] * content.size_multiplier
					end,
				},
				{	pass_type = "texture",
					texture_id = "fade_bg",
					style_id = "bg_top_right_masked",
					content_change_function = function( content, style)
						style.texture_size[1] = style.base_texture_size[1] * content.size_multiplier
						style.texture_size[2] = style.base_texture_size[2] * content.size_multiplier
					end,
				},
				{	pass_type = "rotated_texture",
					texture_id = "fade_bg",
					style_id = "bg_top_left_masked",content_change_function = function( content, style)
						style.texture_size[1] = style.base_texture_size[1] * content.size_multiplier
						style.texture_size[2] = style.base_texture_size[2] * content.size_multiplier
					end,
				},
				{	pass_type = "rotated_texture",
					texture_id = "fade_bg",
					style_id = "bg_bottom_right_masked",
					content_change_function = function( content, style)
						style.texture_size[1] = style.base_texture_size[1] * content.size_multiplier
						style.texture_size[2] = style.base_texture_size[2] * content.size_multiplier
					end,
				},
				{	pass_type = "rotated_texture",
					texture_id = "fade_bg",
					style_id = "bg_bottom_left_masked",
					content_change_function = function( content, style)
						style.texture_size[1] = style.base_texture_size[1] * content.size_multiplier
						style.texture_size[2] = style.base_texture_size[2] * content.size_multiplier
					end,
				},
				{	pass_type = "texture",
					texture_id = "circle_id",
					style_id = "circle",
					content_change_function = function( content, style)
						style.texture_size[1] = style.base_texture_size[1] * content.size_multiplier
						style.texture_size[2] = style.base_texture_size[2] * content.size_multiplier
					end,
				},
				{ 
					pass_type = "text",
					text_id = "text_id",
					style_id = "text",
				},
				{ 
					pass_type = "text",
					text_id = "text_id",
					style_id = "text_shadow",
				},
			},
		},
		content = {
			fade_bg = "radial_chat_bg",			
			circle_id = "radial_chat_bg_ring",
			size_multiplier = 0,
			final_size_multiplier = 1,
			text_id = Localize("tutorial_no_text"),
		},
		style = {
			bg_top_right = {
				base_texture_size = { 389, 389 },
				texture_size = { 389, 389 },
				horizontal_alignment = "left",
				vertical_alignment = "bottom",
				color = Colors.get_color_table_with_alpha("black", 60),
			},
			bg_top_left = {
				base_texture_size = { 389, 389 },
				texture_size = { 389, 389 },
				pivot = { 0,0 },
				angle = 2*math.pi * 0.75,
				horizontal_alignment = "left",
				vertical_alignment = "bottom",
				color = Colors.get_color_table_with_alpha("black", 60),
			},
			bg_bottom_right = {
				base_texture_size = { 389, 389 },
				texture_size = { 389, 389 },
				pivot = { 0,0 },
				angle = 2*math.pi * 0.25,
				horizontal_alignment = "left",
				vertical_alignment = "bottom",
				color = Colors.get_color_table_with_alpha("black", 60),
			},
			bg_bottom_left = {
				base_texture_size = { 389, 389 },
				texture_size = { 389, 389 },
				pivot = { 0,0 },
				angle = 2*math.pi * 0.5,
				horizontal_alignment = "left",
				vertical_alignment = "bottom",
				color = Colors.get_color_table_with_alpha("black", 60),
			},
			bg_top_right_masked = {
				masked = true,
				base_texture_size = { 389, 389 },
				texture_size = { 389, 389 },
				horizontal_alignment = "left",
				vertical_alignment = "bottom",
				color = Colors.get_color_table_with_alpha("white", 60),
				offset = {0,0,1},
			},
			bg_top_left_masked = {
				masked = true,
				base_texture_size = { 389, 389 },
				texture_size = { 389, 389 },
				pivot = { 0,0 },
				angle = 2*math.pi * 0.75,
				horizontal_alignment = "left",
				vertical_alignment = "bottom",
				color = Colors.get_color_table_with_alpha("white", 60),
				offset = {0,0,1},
			},
			bg_bottom_right_masked = {
				masked = true,
				base_texture_size = { 389, 389 },
				texture_size = { 389, 389 },
				pivot = { 0,0 },
				angle = 2*math.pi * 0.25,
				horizontal_alignment = "left",
				vertical_alignment = "bottom",
				color = Colors.get_color_table_with_alpha("white", 60),
				offset = {0,0,1},
			},
			bg_bottom_left_masked = {
				masked = true,
				base_texture_size = { 389, 389 },
				texture_size = { 389, 389 },
				pivot = { 0,0 },
				angle = 2*math.pi * 0.5,
				horizontal_alignment = "left",
				vertical_alignment = "bottom",
				color = Colors.get_color_table_with_alpha("white", 60),
				offset = {0,0,1},
			},
			circle = {
				base_texture_size = { 205, 205 },
				texture_size = { 205, 205 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				color = Colors.get_color_table_with_alpha("black", 255),
				offset = {0,0,2},
			},
			text = {
				font_size = 56,
				word_wrap = false,
				dynamic_font = true,
				pixel_perfect = true,
				localize = false,
				font_type = "hell_shark_header",
				vertical_alignment = "center",
				horizontal_alignment = "center",
				text_color = Colors.get_color_table_with_alpha("white", 255),
				offset = {0, -385, 2},
			},
			text_shadow = {
				font_size = 56,
				word_wrap = false,
				dynamic_font = true,
				pixel_perfect = true,
				localize = false,
				font_type = "hell_shark_header",
				vertical_alignment = "center",
				horizontal_alignment = "center",
				text_color = Colors.get_color_table_with_alpha("black", 128),
				offset = {2, -387, 1},
			},
		},
		offset = {0,0,0},
		scenegraph_id = IS_WINDOWS and "pivot" or "pivot_console",
	}
end

local function create_arrow_widget()
	return {
		element = {
			passes = {
				{
					pass_type = "rotated_texture",
					texture_id = "texture_id",
					style_id = "arrow",
				},
				{	pass_type = "texture",
					texture_id = "dot_texture_id",
					style_id = "cursor"
				}
			},
		},
		content = {
			pointing_point = Vector3Box(0,0,0),
			texture_id = "radial_chat_cursor_arrow",
			dot_texture_id = "crosshair_01_center"
		},
		style = {
			cursor = {
				vertical_alignment = "center",
				horizontal_alignment = "center",
				color = {0, 255, 255, 255},
				offset = {0, 0, 0},
				pivot = {8/2, 8/2},
				texture_size = {8, 8},
			},
			arrow = {
				angle = 0,
				pivot = {(57*0.5)/2, (108 * 0.5)/2},
				vertical_alignment = "center",
				horizontal_alignment = "center",
				texture_size = {57*0.5, 108*0.5},
				color = {192, 255, 255, 255},
				offset = {0, 0, 0},
			},
		},
		offset = {0, 0, 10},
		scenegraph_id = IS_WINDOWS and "pivot" or "pivot_console",
	}
end


local function create_page_input_widget()
	return {
		element = {
			passes = {
				{ 
					pass_type = "text",
					text_id = "text_id",
					style_id = "text",
				},
				{ 
					pass_type = "text",
					text_id = "text_id",
					style_id = "text_shadow",
				},
				{ 
					pass_type = "texture",
					style_id = "background",
					texture_id = "background",
				},
			},
		},
		content = {
			text_id =  Localize("input_description_next_page")..": $KEY;Player__social_wheel_page:",
			background = "hud_brushstroke",
		},
		style = {
			text = {
				font_size = 32,
				word_wrap = false,
				dynamic_font_size = true,
				pixel_perfect = true,
				localize = false,
				font_type = "hell_shark_header",
				vertical_alignment = "center",
				horizontal_alignment = "center",
				text_color = Colors.get_color_table_with_alpha("white", 255),
				offset = {0, 0, 2},
			},
			text_shadow = {
				font_size = 32,
				word_wrap = false,
				dynamic_font_size = true,
				pixel_perfect = true,
				localize = false,
				skip_button_rendering = true,
				font_type = "hell_shark_header",
				vertical_alignment = "center",
				horizontal_alignment = "center",
				text_color = Colors.get_color_table_with_alpha("black", 128),
				offset = {2, -2, 1},
			},
			background = {
				color = {150,100,100,100},
				offset = { -20, 0, 0 },
				horizontal_alignment = "center",
				vertical_alignment = "center",			
			}
		},
		offset = {0, 0, 0},
		scenegraph_id = "next_page_input",
	}
end


local function create_social_text_event(social_event_setting, texture, text, is_local_player)
	local color
	if is_local_player then
		color = Colors.get_color_table_with_alpha("medium_purple", 255)
	else
		color = Colors.get_color_table_with_alpha("light_sky_blue", 255)
	end

	color[2] = color[2]*0.75
	color[3] = color[3]*0.75
	color[4] = color[4]*0.75

	return {
		element = {
			passes = {
				{ 
					pass_type = "text",
					text_id = "text_id",
					style_id = "text",
				},
				{ 
					pass_type = "texture",
					texture_id = "texture_id",
					style_id = "texture",
				},
			},
		},
		content = {
			text_id = text,
			texture_id = texture,
			spacing = 60,
			is_local_player = is_local_player,
		},
		style = {
			text = {
				font_size = 32,
				word_wrap = false,
				dynamic_font = true,
				pixel_perfect = true,
				localize = false,
				font_type = "hell_shark_header",
				vertical_alignment = "center",
				horizontal_alignment = "right",
				text_color = color,
				offset = {0, 0, 2},
			},
			texture = {
				horizontal_alignment = "left", 
				vertical_alignment = "center",
				texture_size = {60*0.75, 70*0.75},
				color = {255, 255, 255, 255},
				offset = {10, 0, 1},
			},
		},
		offset = {0, 0, 0},
		scenegraph_id = "social_event_text",
	}
end

local function create_social_icon(social_event_setting, peer_id, camera, world, end_time, fade_time)
	return {
		element = {
			passes = {
				{ 
					pass_type = "texture",
					texture_id = "icon_id",
					style_id = "texture",
					content_check_function = function(content, style)
						local player = Managers.player:player_from_peer_id(content.peer_id)
					 	local player_unit = player and player.player_unit
					 	if not Unit.alive(player_unit) then
					 		content.is_visible = false
					 		return false
					 	end

					 	local camera_pose = Camera.world_pose(content.camera)
						local camera_pos = Matrix4x4.translation(camera_pose)
						local player_pos = Unit.world_position(player_unit, 0)
						local dir = player_pos - camera_pos
						local flat_dir = Vector3.normalize(Vector3.flat(dir))
						local forward = Matrix4x4.forward(camera_pose)
						local flat_forward = Vector3.normalize(Vector3.flat(forward))
						if Vector3.dot( flat_forward, flat_dir) <= 0 then
							content.is_visible = false
							return false
						end

						content.is_visible = true
						return true
					end,
					content_change_function = function(content, style)
					 	local player = Managers.player:player_from_peer_id(content.peer_id)
					 	local player_unit = player and player.player_unit
					 	if Unit.alive(player_unit) then
					 		if Unit.has_node(player_unit, "j_head") then
					 			local camera_pos = Camera.world_position(content.camera)
								local inv_scale = RESOLUTION_LOOKUP["inv_scale"]
					 			local node = Unit.node(player_unit, "j_head")
								local player_pos = Unit.world_position(player_unit, node)

								local distance_sq = Vector3.distance_squared(camera_pos, player_pos)
								local distance_scale = math.lerp(1, 0.5, math.clamp(distance_sq / (7 * 7), 0, 1))
								local position = player_pos + Vector3(0,0,0.5) + Vector3(0,0,0.5) * (1 - distance_scale)
								local pos = Camera.world_to_screen(content.camera, position)
								local time = Managers.time:time("game")
								local scale = math.sin( time * 15) * 0.1
								style.texture_size[1] = style.base_texture_size[1] * distance_scale + style.base_texture_size[1] * distance_scale * scale
								style.texture_size[2] = style.base_texture_size[2] * distance_scale + style.base_texture_size[2] * distance_scale * scale 
								style.offset[1] = pos[1] * inv_scale - style.texture_size[1] * 0.5
								style.offset[2] = pos[2] * inv_scale - style.texture_size[1] * 0.5 
								content.offset = style.offset
								content.distance_scale = distance_scale
								content.scale = scale
								if time > (content.end_time - content.fade_time) then
									local value = content.end_time - time
									content.alpha = math.lerp(0, 255, math.clamp(value/content.fade_time, 0, 1))
									style.color[1] = content.alpha
								end								
					 		end
					 	end
					end,
				},
				{ 
					pass_type = "texture",
					texture_id = "icon_glow_id", 
					style_id = "texture_glow",
					content_check_function = function(content, style)
						return content.is_visible
					end,
					content_change_function = function(content, style)
						local offset = content.offset
						local distance_scale = content.distance_scale
						local scale = content.scale
						local alpha = content.alpha

						style.offset[1] = offset[1]
						style.offset[2] = offset[2]

						style.texture_size[1] = style.base_texture_size[1] * distance_scale + style.base_texture_size[1] * distance_scale * scale
						style.texture_size[2] = style.base_texture_size[2] * distance_scale + style.base_texture_size[2] * distance_scale * scale

						style.color[1] = alpha
					end
				},
				{ 
					pass_type = "texture",
					texture_id = "icon_id", 
					style_id = "texture_shadow",
					content_check_function = function(content, style)
						return content.is_visible
					end,
					content_change_function = function(content, style)
						local offset = content.offset
						local distance_scale = content.distance_scale
						local scale = content.scale
						local alpha = content.alpha

						style.offset[1] = offset[1] + 2
						style.offset[2] = offset[2] - 2

						style.texture_size[1] = style.base_texture_size[1] * distance_scale + style.base_texture_size[1] * distance_scale * scale
						style.texture_size[2] = style.base_texture_size[2] * distance_scale + style.base_texture_size[2] * distance_scale * scale

						style.color[1] = alpha
					end
				},
			},
		},
		content = {
			icon_id = social_event_setting.icon or "radial_chat_icon_boss",
			icon_bg_id = "radial_chat_icon_bg",
			icon_glow_id = social_event_setting.icon and (social_event_setting.icon .. "_glow") or "radial_chat_icon_boss_glow",

			peer_id = peer_id,
			camera = camera, 
			world = world,		
			end_time = end_time or (Managers.time:time("game") + 5),
			fade_time = fade_time or 0.5,
			alpha = 255,
		},
		style = {
			texture = {
				horizontal_alignment = "left", 
				vertical_alignment = "bottom",
				base_texture_size = {128,128},
				texture_size = {128,128},
				color = {255, 255, 255, 255},
				offset = {0, 0, 10},
			},
			texture_glow = {
				horizontal_alignment = "left", 
				vertical_alignment = "bottom",
				texture_size = {128,128},
				base_texture_size = {128,128},
				color = Colors.get_color_table_with_alpha("font_title", 255), 
				offset = {0, 0, 10},
			},
			texture_shadow = {
				horizontal_alignment = "left",
				vertical_alignment = "bottom",
				base_texture_size = {128, 128},
				texture_size = {128, 128},
				color = Colors.get_color_table_with_alpha("black", 255),
				offset = {2,-2,0},
			},
		},
		offset = {0, 0, 0},
		scenegraph_id = "icon",
	}
end

return {
	scenegraph_definition = scenegraph_definition,
	create_social_widget = create_social_widget,
	arrow_widget = create_arrow_widget(),
	create_social_text_event = create_social_text_event,
	create_social_icon = create_social_icon,
	create_bg_widget = create_bg_widget,
	page_input_widget = create_page_input_widget(),
}
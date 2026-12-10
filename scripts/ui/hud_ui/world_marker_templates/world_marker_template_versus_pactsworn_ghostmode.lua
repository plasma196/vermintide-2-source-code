

WorldMarkerTemplates = WorldMarkerTemplates or {}

local template = WorldMarkerTemplates.versus_pactsworn_ghostmode
if not template then
	template = {}
	WorldMarkerTemplates.versus_pactsworn_ghostmode = template
end


template.position_offset = { 0, 0, 2 } 
template.max_distance = 50
template.screen_clamp = true
template.only_when_clamped = false
template.draw_behind = true
template.screen_margins = { up = 200, down = 150, left = 150, right = 150 }


template.create_widget_definition = function(scenegraph_id)
	local icon_scale = 1
	local arrow_offset = 60 * icon_scale
	return {
		element = {
			passes = {
				{	pass_type = "texture",
					texture_id = "icon",
					style_id = "icon",
					content_check_function = function(content)
						return content.is_clamped
					end,
				},
				{	pass_type = "text",
					text_id = "ally_name",
					style_id = "ally_name",
				},
				{	pass_type = "text",
					text_id = "ally_name",
					style_id = "ally_name_shadow",
				},
				{	pass_type = "rotated_texture",
					texture_id = "arrow",
					style_id = "arrow",
					content_check_function = function(content)
						return content.is_clamped
					end,
				},
				{
					pass_type = "texture",
					texture_id = "checkmark",
					style_id = "checkmark",
					content_check_function = function(content)
						return content.countdown_over
					end
				}
			},
		},
		content = {
			icon = "versus_hud_marker_objective",
			arrow = "versus_world_marker_objective_arrow",
			ally_name = "ally_name",
			player_name = "player_name",
			checkmark = "matchmaking_checkbox",
		},
		style = {
			icon = {
				texture_size = { 70 * icon_scale, 90 * icon_scale },
				default_size = { 70 * icon_scale, 90 * icon_scale },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				color = {255, 255, 255, 255},
				offset = { 0, 0, 3 },
			},
			arrow = {
				angle = 0,
				pivot = { 44/2, 23/2 - arrow_offset },
				texture_size = { 44, 23 },
				default_size = { 44, 23 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				color = {255, 255, 255, 255},
				offset = { 0, arrow_offset, 0 },
			},
			ally_name = {
				size = {200, 30},
				area_size = {200, 30},
				localize = false,
				font_size = 18,
				upper_case = false,
				font_type = "hell_shark",
				vertical_alignment = "center",
				horizontal_alignment = "center",
				text_color 	= Colors.get_color_table_with_alpha("local_player_team", 255),
				offset = {-200/2, (50) + 10, 3},
			},
			ally_name_shadow = {
				size = {200, 30},
				area_size = {200, 30},
				localize = false,
				font_size = 18,
				upper_case = false,
				font_type = "hell_shark",
				vertical_alignment = "center",
				horizontal_alignment = "center",
				text_color 	= {255,30,30,30},
				offset = {-200/2 +1, (50) + 10-1, 2},
			},
			checkmark = {
				size = {12*2.5, 10*2.5},
				offset = {0,5,3},
				color = {255, 255, 255, 255},
				horizontal_alignment = "left",
				vertical_alignment = "center",
			}
		},
		offset = { 0, 0, 0 },
		scenegraph_id = scenegraph_id,
	}
end


template.on_enter = function(widget)
	local content = widget.content
	content.just_entered = true
	content.t = 0
end


template.update_function = function(ui_renderer, widget, marker, settings, dt, t)
	local content = widget.content
	local style = widget.style
	local allow_name = Application.user_setting("toggle_pactsworn_overhead_name_ui")
	if content.just_entered then
		content.just_entered = false
		content.enter_timer = t
		
		local player_name_text_width = UIUtils.get_text_width( ui_renderer, style.ally_name, content.ally_name )
		style.checkmark.offset[1] = allow_name and -(player_name_text_width/2) - (12*2.5) - 10 or 0
	end

	
	local am = math.clamp(0.5 + (1 - content.forward_dot_dir)*(0.5/(1 - 0.999)), 0, 1)
	local timer_delta = t - content.enter_timer
	
	local alpha = 255*math.easeOutCubic(math.min(timer_delta, 1))*am
	local fade_in_alpha = alpha*0.7
	style.icon.color[1] = fade_in_alpha
	style.arrow.color[1] = fade_in_alpha

	
	style.arrow.angle = content.angle

	
	local ally_name_offset_y = content.is_clamped and 50+10 or 0
	style.ally_name.offset[2] = ally_name_offset_y
	style.ally_name_shadow.offset[2] = ally_name_offset_y

	
	local ally_name = allow_name and content.player_name or ""
	local ally_name_length = Utf8.length(ally_name)
	if ally_name_length > 18 then
		ally_name = string.sub(ally_name, 1, 18).."..."
	end

	if content.respawn_timer and (not content.countdown_over) then
		local respawn_delta = content.respawn_timer - Managers.time:time("game")
		local countdown_over = respawn_delta <= 0
		ally_name = countdown_over and ally_name or string.format("{#size(20);color(255,255,255)}%d{#reset()}  %s", math.abs(respawn_delta), ally_name)
		content.countdown_over = countdown_over
	end
	
	if content.allow_name ~= allow_name then
		local player_name_text_width = UIUtils.get_text_width( ui_renderer, style.ally_name, ally_name )
		style.checkmark.offset[1] = allow_name and -(player_name_text_width/2) - (12*2.5) - 10 or 0
		content.allow_name = allow_name
	end

	content.ally_name = ally_name
	return true 
end
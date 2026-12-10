

WorldMarkerTemplates = WorldMarkerTemplates or {}

local template = WorldMarkerTemplates.versus_objective
if not template then
	template = {}
	WorldMarkerTemplates.versus_objective = template
end


template.position_offset = { 0, 0, 2 } 
template.max_distance = nil
template.screen_clamp = true
template.screen_margins = { up = 200, down = 150, left = 150, right = 150 }


template.create_widget_definition = function(scenegraph_id)
	local icon_scale = 0.5
	local arrow_offset = 60*icon_scale
	return {
		element = {
			passes = {
				{	pass_type = "texture",
					texture_id = "icon",
					style_id = "icon",
				},
				
				
				
				
				{	pass_type = "texture",
					texture_id = "background",
					style_id = "background_pulse_1",
				},
				{	pass_type = "texture",
					texture_id = "background",
					style_id = "background_pulse_2",
				},
				{	pass_type = "rotated_texture",
					texture_id = "arrow",
					style_id = "arrow",
					content_check_function = function(content)
						return content.is_clamped
					end,
				},
				{	pass_type = "text",
					text_id = "text",
					style_id = "text",
					content_check_function = function(content)
						return content.is_clamped or content.distance > 5
					end,
				},
				{	pass_type = "text",
					text_id = "text",
					style_id = "text_shadow",
					content_check_function = function(content)
						return content.is_clamped or content.distance > 5
					end,
				},
				
				
				
				
				
				
				
				
			},
		},
		content = {
			value = "2",
			text = "",
			icon = "versus_hud_marker_objective",
			background = "versus_world_marker_objective_border",
			arrow = "versus_world_marker_objective_arrow",
		},
		style = {
			icon = {
				texture_size = { 80*icon_scale, 80*icon_scale },
				default_size = { 80*icon_scale, 80*icon_scale },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				color = {255, 255, 255, 255},
				offset = { 0, 0, 3 },
			},
			background = {
				texture_size = { 100*icon_scale, 100*icon_scale },
				default_size = { 100*icon_scale, 100*icon_scale },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				color = {255, 255, 255, 255},
				offset = { 0, 0, 1 },
			},
			background_pulse_1 = {
				texture_size = { 100*icon_scale, 100*icon_scale },
				default_size = { 100*icon_scale, 100*icon_scale },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				color = {200, 255, 255, 255},
				offset = { 0, 0, 1 },
			},
			background_pulse_2 = {
				texture_size = { 100*icon_scale, 100*icon_scale },
				default_size = { 100*icon_scale, 100*icon_scale },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				color = {200, 255, 255, 255},
				offset = { 0, 0, 0 },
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
			text = {
				size = { 100, 50 },
				localize = false,
				font_size = 20,
				word_wrap = true,
				font_type = "hell_shark",
				vertical_alignment = "center",
				horizontal_alignment = "center",
				text_color 	= {255, 170, 170, 170},
				offset = {-50,-55,3},
			},
			text_shadow = {
				size = { 100, 50 },
				localize = false,
				font_size = 20,
				word_wrap = true,
				font_type = "hell_shark",
				vertical_alignment = "center",
				horizontal_alignment = "center",
				text_color 	= {255, 0, 0, 0},
				offset = {-50 + 1,-(55 + 1),2},
			},
			






















 
		},
		offset = { 0, 0, 0 },
		scenegraph_id = scenegraph_id,
	}
end


template.on_enter = function(widget)
	local content = widget.content
	local objective_system = Managers.state.entity:system("objective_system")
	widget.content.icon = objective_system:current_objective_icon()
	content.just_entered = true
	content.t = 0
end


template.update_function = function(ui_renderer, widget, marker, settings, dt, t)
	local content = widget.content
	local style = widget.style

	if content.just_entered then
		content.just_entered = false
		content.enter_timer = t
	end

	
	local am = math.clamp(0.5 + (1 - content.forward_dot_dir)*(0.5/(1 - 0.999)), 0, 1)
	local timer_delta = t - content.enter_timer
	
	local alpha = 255*math.easeOutCubic(math.min(timer_delta, 1))*am
	local fade_in_alpha = alpha*0.7
	style.icon.color[1] = fade_in_alpha
	style.background.color[1] = fade_in_alpha
	style.arrow.color[1] = fade_in_alpha
	style.text.text_color[1] = alpha
	style.text_shadow.text_color[1] = alpha

	
	style.arrow.angle = content.angle

	local distance = content.distance

	
	content.text = distance > 1 and UIUtils.comma_value(math.floor(distance)).."m" or ""

	
	local df = math.min(1, 15/distance)
	local ct = content.t + dt*df
	content.t = ct

	

	
	for i = 1, 2 do
		local pulse_progress = (1 - (1 - (ct + 0.5*i)%1)^2)
		local bg_pulse_style = style["background_pulse_"..i]
		
		local bg_pulse_size = bg_pulse_style.texture_size
		local bg_pulse_size_base = bg_pulse_style.default_size
		bg_pulse_size[1] = bg_pulse_size_base[1]*(1 + pulse_progress)
		bg_pulse_size[2] = bg_pulse_size_base[2]*(1 + pulse_progress)
		
		bg_pulse_style.color[1] = 255*(1 - pulse_progress)*df*am
		
		
		
	end

	return true 
end
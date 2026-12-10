WorldMarkerTemplates = WorldMarkerTemplates or {}
local NAME = "ping"
local template = WorldMarkerTemplates[NAME] or {}
WorldMarkerTemplates[NAME] = template


template.max_distance = 200
template.screen_clamp = true
template.life_time = 15 
template.position_offset = {0, 0, 0.5}
template.screen_margins = {
	up = 150,
	down = 150,
	left = 150,
	right = 150,
}







local WORLD_MARKER_CONTENT_LOOKUP = {
	"world_marker_response_1",
	"world_marker_response_2",
	"world_marker_response_3",
}

local WORLD_MARKER_ICON_LOOKUP = {
	"world_marker_icon_response_1",
	"world_marker_icon_response_2",
	"world_marker_icon_response_3",
}

template.create_widget_definition = function(scenegraph_id)
	local arrow_offset = 25
	return {
		element = {
			passes = {
				
				{
					pass_type = "texture",
					texture_id = "icon",
					style_id = "icon_bg",
				},
				{
					pass_type = "texture",
					texture_id = "icon",
					style_id = "icon",
				},

				
				{
					pass_type = "texture",
					texture_id = "world_marker_icon_response_1",
					style_id = "world_marker_icon_response_1",
					content_check_function = function(content)
						return content.world_marker_response_1.show
					end,
				},
				{
					pass_type = "texture",
					texture_id = "world_marker_icon_response_2",
					style_id = "world_marker_icon_response_2",
					content_check_function = function(content)
						return content.world_marker_response_2.show
					end,
				},
				{
					pass_type = "texture",
					texture_id = "world_marker_icon_response_3",
					style_id = "world_marker_icon_response_3",
					content_check_function = function(content)
						return content.world_marker_response_3.show
					end,
				},

				
				{
					pass_type = "texture",
					texture_id = "icon_pulse",
					style_id = "icon_spawn_pulse",
				},

				
				{
					pass_type = "rotated_texture",
					texture_id = "arrow",
					style_id = "arrow",
					content_check_function = function(content)
						return content.is_clamped
					end,
				},

				
				{
					pass_type = "text",
					text_id = "text",
					style_id = "text",
					content_check_function = function(content)
						return Managers.mechanism:current_mechanism_name() ~= "versus"
					end
				},
				{
					pass_type = "text",
					text_id = "distance_text",
					style_id = "distance_text",
				},
			},
		},
		content = {
			text = "",
			distance_text = "",
			icon = "ping_friendly",
			icon_pulse = "ping_friendly",
			world_marker_icon_response_1 = "world_marker_ping_response_1",
			world_marker_icon_response_2 = "world_marker_ping_response_2",
			world_marker_icon_response_3 = "world_marker_ping_response_3",
			arrow = "console_consumable_icon_arrow_02",
		},
		style = {
			icon_bg = {
				texture_size = { 40 + 1, 40 + 1 },
				default_size = { 40 + 1, 40 + 1 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				color = {255,0,0,0},
				offset = { 0, 0, 1 },
			},
			icon = {
				texture_size = { 40, 40 },
				default_size = { 40, 40 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				color = {255,255,255,255},
				offset = { 0, 0, 2 },
			},
			icon_spawn_pulse = {
				texture_size = { 40, 40 },
				default_size = { 40, 40 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				color = {255, 255, 255, 255},
				default_color = {255, 255, 255, 255},
				offset = { 0, 0, 3 },
			},
			world_marker_icon_response_1 = {
				texture_size = { 28, 36 },
				default_size = { 28, 36 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				color = {255, 255, 255, 255},
				default_color = {255, 255, 255, 255},
				offset = { -14, 18, 0 },
				default_offset = { -14, 18, 0 },
			},
			world_marker_icon_response_2 = {
				texture_size = { 28, 36 },
				default_size = { 28, 36 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				color = {255, 255, 255, 255},
				default_color = {255, 255, 255, 255},
				offset = { 14, 18, 0 },
				default_offset = { 14, 18, 0 },
			},
			world_marker_icon_response_3 = {
				texture_size = { 56, 36 },
				default_size = { 56, 36 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				color = {255, 255, 255, 255},
				default_color = {255, 255, 255, 255},
				offset = { 0, -18, 0 },
				default_offset = { 0, -18, 0 },
			},
			arrow = {
				angle = 0,
				pivot = { 14/2 + arrow_offset, 30/2 },
				texture_size = { 14, 30 },
				default_size = { 14, 30 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				color = {255, 160, 160, 160},
				offset = { -arrow_offset, 0, 0 },
			},
			text = {
				size = { 150, 75 },
				localize = false,
				font_size = 20,
				word_wrap = false,
				font_type = "hell_shark",
				vertical_alignment = "center",
				horizontal_alignment = "center",
				text_color 	= {255, 255, 255, 255},
				offset = {-75, -75, 2},
			},
			distance_text = {
				size = { 150, 150 },
				localize = false,
				font_size = 20,
				word_wrap = false,
				font_type = "hell_shark",
				vertical_alignment = "center",
				horizontal_alignment = "center",
				text_color 	= {255,216,216,216},
				offset = {-75, -102, 2},
			},
		},
		offset = { 0, 0, 0 },
		scenegraph_id = scenegraph_id,
	}
end
template.on_enter = function(widget)
	local content = widget.content
	content.spawn_progress_timer = 0
	content.world_marker_response_1 = {}
	content.world_marker_response_2 = {}
	content.world_marker_response_3 = {}
end

local update_spawn_pulse_animation = function(progress_timer, dt, style)
	progress_timer = progress_timer + dt
	local progress = math.min(progress_timer / 1, 1)
	local anim_progress = math.easeOutCubic(progress)

	local color = style.color
	local default_color = style.default_color
	local size = style.texture_size
	local default_size = style.default_size

	size[1] = default_size[1] + default_size[1] * anim_progress
	size[2] = default_size[2] + default_size[2] * anim_progress
	color[1] = default_color[1] - default_color[1] * anim_progress

	return progress, progress ~= 1
end

local update_response_animation = function(progress_timer, dt, style)
	progress_timer = progress_timer + dt * 10
	local progress = math.min(progress_timer / 1, 1)
	local anim_progress =  1 - math.easeOutCubic(progress)

	local color = style.color
	local default_color = style.default_color
	local size = style.texture_size
	local default_size = style.default_size
	local offset = style.offset
	local default_offset = style.default_offset

	offset[1] = default_offset[1] + default_offset[1] * 100 * anim_progress
	offset[2] = default_offset[2] + default_offset[2] * 100 * anim_progress

	size[1] = default_size[1] + default_size[1] * 2 * anim_progress
	size[2] = default_size[2] + default_size[2] * 2 * anim_progress

	color[1] = default_color[1] - default_color[1] * anim_progress

	return progress, progress ~= 1
end

template.update_function = function(ui_renderer, widget, marker, settings, dt, t)
	local content = widget.content
	local style = widget.style

	local is_inside_frustum = content.is_inside_frustum
	local is_under = content.is_under
	local distance = content.distance
	local angle = content.angle

	if content.spawn_progress_timer then
		local progress, in_progress = update_spawn_pulse_animation(content.spawn_progress_timer, dt, style.icon_spawn_pulse)
		content.spawn_progress_timer = in_progress and progress or nil
	end

	for i = 1, 3 do
		local id = WORLD_MARKER_CONTENT_LOOKUP[i]
		local response = content[id]
		if response.timer then
			local icon_id = WORLD_MARKER_ICON_LOOKUP[i]
			local progress, in_progress = update_response_animation(response.timer, dt, style[icon_id])
			content[id].timer = in_progress and progress or nil
		end
	end

	local arrow_style = style.arrow
	arrow_style.angle = angle + math.pi*0.5

	content.distance_text = distance > 1 and tostring(UIUtils.comma_value(math.floor(distance))) .. "m" or ""
	
	local am = math.clamp(0.3 + (1 - content.forward_dot_dir)*(0.5/(1 - 0.999)), 0, 1)
	if am ~= 1 then
		local alpha = 255*am
		style.icon.color[1] = alpha
		style.icon_bg.color[1] = alpha
		style.arrow.color[1] = alpha
		style.text.text_color[1] = alpha
	end
	
	return true
end
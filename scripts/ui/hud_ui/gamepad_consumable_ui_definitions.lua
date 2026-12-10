local SIZE_X, SIZE_Y = 1920, 1080
local RETAINED_MODE_ENABLED = true

local scenegraph_definition = {
	root = {
		position = { 0, 0, UILayer.hud },
		size = { SIZE_X, SIZE_Y },
		is_root = true,
	},
	pivot = {
		parent = "root",
		position = { -310, 80, 1 },
		size = { 0, 0 },
		vertical_alignment = "bottom",
		horizontal_alignment = "right",
	},
	selection = {
		parent = "pivot",
		position = { -9, -8, 1 },
		size = { 82, 80 },
	},
	selection_input_icon = {
		parent = "selection_input_bg",
		position = { 0, -1, 5 },
		size = { 26, 26 },
		vertical_alignment = "top",
		horizontal_alignment = "center",
	},
	selection_input_bg = {
		parent = "selection",
		position = { 0, 18, -1 },
		size = { 45, 39 },
		vertical_alignment = "top",
		horizontal_alignment = "center",
	},
	background = {
		parent = "pivot",
		position = { -4, -4, 0 },
		size = { 198, 72 },
	},
}

local function create_consumable_widget(angle, icon_offset, ammo_offset)
	return {
		element = {
			passes = {
				{	pass_type = "texture",
					style_id = "texture_bg",
					texture_id = "texture_bg",
					retained_mode = true,
				},
				{	pass_type = "texture",
					style_id = "texture_icon",
					texture_id = "texture_icon",
					retained_mode = true,
				},
				{	pass_type = "texture",
					style_id = "texture_icon_lit",
					texture_id = "texture_icon_lit",
					retained_mode = true,
					content_check_function = function(content)
						return content.has_data and content.wielded
					end,
				},
				{	pass_type = "text",
					style_id = "text_ammo",
					text_id = "text_ammo",
					retained_mode = true,
					content_check_function = function(content)
						return content.has_data and content.show_ammo
					end,
				},
			},
		},
		content = {
			wielded = nil,
			has_data = false,
			text_ammo = "x2",
			total_ammo = 0,
			texture_bg = "consumables_frame_bg_lit",
			texture_highlight = "consumables_frame_lit",
			texture_icon = "default_heal_ally_icon",
			texture_icon_lit = "default_heal_ally_icon_lit",
		},
		style = {
			text_ammo = {
				text_color = {255,255,255,255},
				font_type = "hell_shark",
				font_size = 20,
				horizontal_alignment = "center",
				vertical_alignment = "center",
				offset = ammo_offset,
			},
			texture_bg = {
				size = {64,64},
				offset = {0,0,0},
				color = {100,255,255,255},
			},
			texture_highlight = {
				size = {64,64},
				offset = {0,0,3},
				color = {0,255,255,255},
			},
			texture_icon = {
				size = {64,64},
				offset = {0,0,1},
				color = {50,255,255,255},
			},
			texture_icon_lit = {
				size = {64,64},
				offset = {0,0,2},
				color = {255,255,255,255},
			},
		},
		offset = {0,0,0},
		scenegraph_id = "pivot",
	}
end

local degrees_to_radians = math.degrees_to_radians
local widget_definitions = {
	slot_potion = 		create_consumable_widget(degrees_to_radians(0)	, {-36,-30,2}, {20,-20,3}),
	slot_grenade = 		create_consumable_widget(degrees_to_radians(180), {-26,-30,2}, {20,-20,3}),
	slot_healthkit = 	create_consumable_widget(degrees_to_radians(90)	, {-32,-26,2}, {20,-20,3}),

	selection = UIWidgets.create_gamepad_selection("selection", true),
	
	
	background = UIWidgets.create_simple_texture("player_consumable_bg", "background"),
	
}

local animations = {
	pickup = {
		{
			name = "fade_in",
			start_progress = 0.0,
			end_progress = 1,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_fraction = math.easeInCubic(progress)

				local widget = widgets[1]
				local highlight_color = widget.style.texture_highlight.color

				local alpha = 255*anim_fraction
				highlight_color[1] = alpha
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)
			end,
		},	
	},
}

return {
	scenegraph_definition = scenegraph_definition,
	widget_definitions = widget_definitions,
	animations = animations,
}
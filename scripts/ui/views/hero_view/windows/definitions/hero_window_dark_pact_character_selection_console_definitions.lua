local SCREEN_SIZE = { 1920, 1080 }

local scenegraph_definition = {
    screen = 					{ scale = "fit",		        size = SCREEN_SIZE,	        position = { 0, 0, UILayer.default + 100 } },
	bottom_panel = 				{ scale = "fit_width",	        size = { 1920, 79 },	    position = { 0, 0, UILayer.default + 101  },    vertical_alignment = "bottom", },
	left_side_root =			{ parent = "screen",		    size = { 0, 1080 },	        position = { 0, 0, 1 },                         horizontal_alignment = "left",		vertical_alignment = "top",	},
    selection_anchor =          { parent = "left_side_root",    size = { 0, 0 },	        position = { -40, -140, 2 },                    horizontal_alignment = "left",		vertical_alignment = "top",	},
	select_button = 			{ parent = "screen",			size = { 370,  70 },	    position = { 0, 25, 3 },                        horizontal_alignment = "center",	vertical_alignment = "bottom", },

    pactsworn_name =            { parent = "left_side_root",    size = {1920*0.4, 50},      position = {110,0,1},                           horizontal_alignment = "left",    	vertical_alignment = "center"},
    pactsworn_stat_1 =          { parent = "pactsworn_name",    size = {1920*0.4, 50},      position = {50,-85,2},                           horizontal_alignment = "left",    	vertical_alignment = "center"},
	pactsworn_stat_1_icon =     { parent = "pactsworn_stat_1",  size = {32, 32},     	 	position = {-42,10,2},                           horizontal_alignment = "left",    	vertical_alignment = "center"},
    pactsworn_stat_2 =          { parent = "pactsworn_name",    size = {1920*0.4, 50},      position = {50,-115,2},                           horizontal_alignment = "left",    	vertical_alignment = "center"},
    pactsworn_stat_2_icon =     { parent = "pactsworn_stat_2",  size = {32, 32},     	 	position = {-42,10,2},                           horizontal_alignment = "left",    	vertical_alignment = "center"},
	pactsworn_description =     { parent = "pactsworn_name",    size = {1920*0.3, 80},     	position = {0,-175,2},                           horizontal_alignment = "left",    	vertical_alignment = "center"},
	equipment_skin = 			{ parent = "left_side_root", 	size = {0,0}, 				position = {160, -280, 2 }, 					horizontal_alignment = "left",    	vertical_alignment = "center"},
	weapon_tooltip = 			{ parent = "equipment_skin",  								position = {0,0,15}, 						horizontal_alignment = "center", 	vertical_alignment = "center"},
}

local pacstworn_name_text_style = {
    dynamic_font_size = true,
	use_shadow = true,
	upper_case = true,
	localize = false,
	font_size = 52,
	word_wrap = true,
	font_type = "hell_shark_header",
	vertical_alignment = "center",
	horizontal_alignment = "left",
	text_color 	= Colors.get_color_table_with_alpha("font_button_normal", 255),
	offset = {0,0,10},
}

local equipment_icon_size = { 185 * 0.30,182 * 0.30 }
local equipment_frame_size = { 185 * 0.8, 182 * 0.8 }
local slot_size = { 414 * 0.8, 118 *0.8 }

local function create_loadout_equipment(scenegraph_id, offset, slot_name)
	local widget_def = { element = {}}
	local passes = {}
	local content = {}
	local style = {}
	local offset = offset or {0,0,0}

	
	passes[#passes+1] = {
		pass_type = "hotspot",
		style_id = slot_name .. "_hotspot",
		content_id = slot_name,
		content_check_function = function(content)		
			return true
		end,
	}

	passes[#passes+1] = {
		pass_type = "texture",
		style_id = slot_name .. "_frame",
		texture_id = "weapon_frame",
	}

	passes[#passes+1] = {
		pass_type = "texture",
		style_id = slot_name .. "_frame",
		texture_id = "equipment_hover_frame",
		content_check_function = function(content, style)
			local hotspot = content[slot_name]
			return hotspot.highlight or hotspot.is_hover
		end,
	}

	passes[#passes+1] =	{	
		pass_type = "texture",
		style_id = slot_name .. "_icon",
		content_id = slot_name,
		texture_id = "icon",
		content_check_function = function(content)
			return content.item and content.icon
		end,
	}

	passes[#passes+1] =	{	
		pass_type = "texture",
		style_id = slot_name .. "_mask", 
		texture_id = "mask",
	}
	passes[#passes+1] =	{	
		pass_type = "texture",
		style_id = slot_name .. "_mask", 
		content_id = slot_name,
		texture_id = "rarity",
	}

	passes[#passes+1] = {	
		pass_type = "item_tooltip",
		scenegraph_id = "weapon_tooltip",
		style_id = "weapon_tooltip",
		content_id = slot_name,
		item_id = "item",
		content_check_function = function(content)
			return content.item and (content.is_hover or content.is_selected)
		end,
	}
	local title_bg_name = "title_bg" .. slot_name
	passes[#passes+1] = {
		pass_type = "texture_uv",
		content_id = title_bg_name,
		style_id = title_bg_name,
	}

	local title_bg_effect_name = "title_bg_effect" .. slot_name
	passes[#passes+1] = {
		pass_type = "texture",
		texture_id = title_bg_effect_name,
		style_id = title_bg_effect_name,
		content_check_function = function(content)
			local hotspot = content[slot_name]
			return hotspot.highlight or hotspot.is_hover
		end,
	}

	local title_text_name = "title_text" .. slot_name
	passes[#passes+1] = {
		pass_type = "text",
		
		text_id = title_text_name,
		style_id = title_text_name,
		content_check_function = function(content)
			local hotspot = content[slot_name]
			return hotspot.item and not ( hotspot.highlight or hotspot.is_hover )
		end,
		content_change_function = function(content, style)
			local item = content[slot_name].item
			local item_data = item.data
			local item_type = item_data.item_type
			content[title_text_name] = content.is_dark_pact and "dark_pact_"..item_type or item_type
		end,
	}

	local title_text_selected_name = "title_text_selected" .. slot_name
	passes[#passes+1] = {
		pass_type = "text",
		
		text_id = title_text_name,
		style_id = title_text_selected_name,
		content_check_function = function(content)
			local hotspot = content[slot_name]
			return hotspot.item and ( hotspot.highlight or hotspot.is_hover )
		end,
		content_change_function = function(content, style)
			local item = content[slot_name].item
			local item_data = item.data
			local item_type = item_data.item_type
			content[title_text_name] = content.is_dark_pact and "dark_pact_"..item_type or item_type
		end,
	}

	local title_shadow_text_name = "title_shadow_text" .. slot_name
	passes[#passes+1] = {
		pass_type = "text",
		
		text_id = title_text_name,
		style_id = title_shadow_text_name,
		content_check_function = function(content)
			return content[slot_name].item
		end,
	}

	local sub_title_text_name = "sub_title_text" .. slot_name
	passes[#passes+1] = {
		pass_type = "text",
		
		text_id = sub_title_text_name,
		style_id = sub_title_text_name,
		content_check_function = function(content)
			return content[slot_name].item
		end,
		content_change_function = function(content, style)
			local item = content[slot_name].item
			local _, display_name = UIUtils.get_ui_information_from_item( item )
			content[sub_title_text_name] = display_name
		end,
	}

	local sub_title_shadow_text_name = "sub_title_shadow_text" .. slot_name
	passes[#passes+1] = {
		pass_type = "text",
		
		text_id = sub_title_text_name,
		style_id = sub_title_shadow_text_name,
		content_check_function = function(content)
			return content[slot_name].item
		end,
	}
	
	content[slot_name] = { is_selected=false, no_equipped_item = true, rarity = "icon_bg_default"}
	content[title_bg_name] = {
		texture_id = "item_slot_side_fade",
		uvs = { 
			{ 0, 0 }, 
			{ 1, 1 } 
		},
	}
	content[title_bg_effect_name] = "item_slot_side_effect"
	content[title_text_name] = Localize("not_assigned")
	content[sub_title_text_name] = Localize("not_assigned")
	content.slot_name = slot_name
	
	
	style[slot_name] = {
		area_size = equipment_icon_size,
		texture_size = equipment_icon_size,
		offset = {0,0,0},
		horizontal_alignment = "center",
		vertical_alignment = "center",
	}

	style[slot_name .. "_hotspot"] = {
		area_size = { equipment_frame_size[1] * 0.7, equipment_frame_size[2] * 0.7 },
		offset = {0,0,10},
		horizontal_alignment = "center",
		vertical_alignment = "center",
	}
	
	style[slot_name .. "_icon"] = {
		masked = true,
		area_size = { 54, 54},
		texture_size = { 54, 54},
		offset = {0,0,2},
		horizontal_alignment = "center",
		vertical_alignment = "center",
	}

	style[slot_name .. "_mask"] = {
		area_size = equipment_icon_size,
		texture_size = equipment_icon_size,
		offset = {0,0,1},
		horizontal_alignment = "center",
		vertical_alignment = "center",
	}

	style[slot_name .. "_frame"] = {
		texture_size = equipment_frame_size,
		offset = {0,0,1},
		horizontal_alignment = "center",
		vertical_alignment = "center",
	}

	style[slot_name .. "_hover_frame"] = {
		texture_size = equipment_frame_size,
		offset = {0,0,10},
		horizontal_alignment = "center",
		vertical_alignment = "center",
	}

	style[title_bg_name] = {
		size = slot_size,
		texture_size = slot_size,
		horizontal_alignment = "left",
		vertical_alignment = "center",
		color = {255,0,0,0},
		offset = {0, -slot_size[2]/2, -5},
	}

	style[title_bg_effect_name] = {
		size = slot_size,
		texture_size = slot_size,
		horizontal_alignment = "left",
		vertical_alignment = "center",
		color = Colors.get_color_table_with_alpha("font_title", 255),
		offset = {0, -slot_size[2]/2, -4},
	}

	style[title_text_name] = {
		size = slot_size,
		font_size = 30,
		localize = true,
		upper_case = true,
		font_type = "hell_shark_header",
		vertical_alignment = "top",
		horizontal_alignment = "left",
		text_color = Colors.get_color_table_with_alpha("font_title", 255),
		offset = {equipment_frame_size[1]*0.5-14, -slot_size[2]*0.5-16, 5},
	}

	style[title_text_selected_name] = {
		size = slot_size,
		font_size = 30,
		localize = true,
		upper_case = true,
		font_type = "hell_shark_header",
		vertical_alignment = "top",
		horizontal_alignment = "left",
		text_color = Colors.get_color_table_with_alpha("white", 255),
		offset = {equipment_frame_size[1]*0.5-14, -slot_size[2]*0.5-16, 5},
	}

	style[title_shadow_text_name] = {
		size = slot_size,
		font_size = 30,
		localize = true,
		upper_case = true,
		font_type = "hell_shark_header",
		vertical_alignment = "top",
		horizontal_alignment = "left",
		text_color = Colors.get_color_table_with_alpha("black", 255),
		offset = { (equipment_frame_size[1]*0.5-14)+2, -slot_size[2]*0.5-16-2, 4},
	}

	style[sub_title_text_name] = {
		size = slot_size,
		font_size = 20,
		localize = true,
		font_type = "hell_shark",
		vertical_alignment = "top",
		horizontal_alignment = "left",
		text_color = Colors.get_color_table_with_alpha("font_default", 255),
		offset = {equipment_frame_size[1]*0.5-14, -slot_size[2]*0.5-50, 5},
	}

	style[sub_title_shadow_text_name] = {
		size = slot_size,
		font_size = 20,
		localize = true,
		font_type = "hell_shark",
		vertical_alignment = "top",
		horizontal_alignment = "left",
		text_color = Colors.get_color_table_with_alpha("black", 255),
		offset = { equipment_frame_size[1]*0.5-14 + 2, -slot_size[2]*0.5- 52, 4},
	}

	content.equipment_hover_frame = "loadout_item_slot_glow_console"
	content.background = "icon_bg_default"
	content.mask = "mask_rect"
	content.weapon_frame = "loadout_item_slot_console"
	style.weapon_tooltip = {
		draw_downwards = false,
	}

	widget_def.element.passes = passes
	widget_def.content =		content
	widget_def.style = 			style
	widget_def.scenegraph_id = 	scenegraph_id 
	widget_def.offset = 		offset	

	return widget_def
end

local stat_text_style = {
    dynamic_font_size = false,
	use_shadow = false,
	upper_case = false,
	localize = false,
	font_size = 24,
	word_wrap = false,
	font_type = "hell_shark",
	vertical_alignment = "top",
	horizontal_alignment = "left",
	text_color 	= Colors.get_color_table_with_alpha("light_gray", 255),
	offset = {0,0,10},
}

local stat_text_style_shadow = table.clone(stat_text_style )
stat_text_style_shadow.offset = {2,-2,9}
stat_text_style_shadow.text_color = Colors.get_color_table_with_alpha("black", 255)


local description_text_style = table.clone(stat_text_style )
description_text_style.dynamic_font_size_word_wrap = true
description_text_style.word_wrap = true
description_text_style.use_shadow = true

local disable_with_gamepad = true
local widget_definitions = {
    pactsworn_name = UIWidgets.create_simple_text("PACTSWORN NAME", "pactsworn_name", nil, nil, pacstworn_name_text_style),
    name_separator = UIWidgets.create_simple_uv_texture("radial_chat_bg_line_horz", {{1,0},{0,1}} ,"pactsworn_name", nil, nil, Colors.get_color_table_with_alpha("font_button_normal", 255),{0,-14,2}, nil,{scenegraph_definition.pactsworn_name.size[1], 4} ),
	equipment_skin = create_loadout_equipment("equipment_skin", nil, "slot_skin"),

	
	
	pactsworn_stat_1 = UIWidgets.create_simple_text("stat_1", "pactsworn_stat_1", nil, nil, stat_text_style),
	pactsworn_stat_shadow_1 = UIWidgets.create_simple_text("stat_1", "pactsworn_stat_1", nil, nil, stat_text_style_shadow),
	pactsworn_stat_1_icon = UIWidgets.create_simple_texture("icons_placeholder", "pactsworn_stat_1_icon"),
	
	pactsworn_stat_2 = UIWidgets.create_simple_text("stat_2", "pactsworn_stat_2", nil, nil, stat_text_style),
	pactsworn_stat_shadow_2 = UIWidgets.create_simple_text("stat_2", "pactsworn_stat_2", nil, nil, stat_text_style_shadow),
	pactsworn_stat_2_icon = UIWidgets.create_simple_texture("icons_placeholder", "pactsworn_stat_2_icon"),
	
	pactsworn_description = UIWidgets.create_simple_text("pactsworn_description", "pactsworn_description", nil, nil, description_text_style),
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
			input_action = "confirm",
			description_text = "input_description_select_pactsworn",
		},
		{
			priority = 3,
			input_action = "back",
			description_text = "input_description_close",
		},
	},
	select_inventory = {
		
		
		
		
		
		
		{
			priority = 2,
			input_action = "confirm",
			description_text = "input_description_select_inventory",
		},
		{
			priority = 3,
			input_action = "back",
			description_text = "input_description_back",
		},
	},
	hero_unavailable = {
		{
			priority = 1,
			input_action = "d_pad",
			ignore_keybinding = true,
			description_text = "input_description_navigate",
		},
		{
			priority = 2,
			input_action = "back",
			description_text = "input_description_close",
		},	
	},
	dlc_unavailable = {
		{
			priority = 1,
			input_action = "d_pad",
			ignore_keybinding = true,
			description_text = "input_description_navigate",
		},
		{
			priority = 2,
			input_action = "confirm",
			description_text = "menu_store_purchase_button_unlock",
		},
		{
			priority = 3,
			input_action = "back",
			description_text = "input_description_back",
		},	
	}
}

local animation_definitions = {
	on_enter = {
		{
			name = "fade_in",
			start_progress = 0.0,
			end_progress = 0.3,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
				params.render_settings.alpha_multiplier = 0
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_progress = math.easeOutCubic(progress)
				params.render_settings.alpha_multiplier = anim_progress

				ui_scenegraph.left_side_root.local_position[1] = scenegraph_definition.left_side_root.position[1] + (-100 * (1 - anim_progress))

			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)

			end,
		},
	},
	on_exit = {
		{
			name = "fade_out",
			start_progress = 0.0,
			end_progress = 1.0,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
				params.render_settings.alpha_multiplier = 1
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_progress = math.easeOutCubic(progress)
				params.render_settings.alpha_multiplier = (1 - anim_progress)

				ui_scenegraph.left_side_root.local_position[1] = scenegraph_definition.left_side_root.position[1] + (-100 * anim_progress)
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)

			end,
		},
	},
}

return {
    scenegraph_definition = scenegraph_definition,
    widget_definitions = widget_definitions,
    generic_input_actions = generic_input_actions,
    animation_definitions = animation_definitions,
}
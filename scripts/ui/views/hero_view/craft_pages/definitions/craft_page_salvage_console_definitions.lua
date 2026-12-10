local NUM_CRAFT_SLOTS_X = 3
local NUM_CRAFT_SLOTS_Y = 3
local NUM_CRAFT_SLOTS = NUM_CRAFT_SLOTS_X*NUM_CRAFT_SLOTS_Y

local console_menu_scenegraphs = UISettings.console_menu_scenegraphs

local auto_fill_button_size = { 80, 80 }
local auto_fill_button_offset = auto_fill_button_size[2] + 16

local scenegraph_definition = {
	screen = 				console_menu_scenegraphs.screen,
	area = 					console_menu_scenegraphs.area,
	area_left = 			console_menu_scenegraphs.area_left,
	area_right = 			console_menu_scenegraphs.area_right,
	area_divider = 			console_menu_scenegraphs.area_divider,
	craft_bg_root = 		console_menu_scenegraphs.craft_bg_root,
	craft_button = 			console_menu_scenegraphs.craft_button,

	counter_text_root = 	{ parent = "craft_bg_root",		horizontal_alignment = "center",	vertical_alignment = "center",		size = { 0, 0 },		position = { 0, 0, 6 } },
	counter_text = 			{ parent = "counter_text_root",	horizontal_alignment = "center",	vertical_alignment = "center",		size = { 200, 200 },	position = { -16, 0, 1 } },
	max_counter_text = 		{ parent = "counter_text_root",	horizontal_alignment = "left",		vertical_alignment = "center",		size = { 200, 200 },	position = { 0, 58, 1 } },

	material_holder = 		{ parent = "craft_bg_root",		horizontal_alignment = "center",	vertical_alignment = "center",		size = { 251, 277 },	position = { 0, 4, 4 } },
	material_circle = 		{ parent = "material_holder",	horizontal_alignment = "center",	vertical_alignment = "center",		size = { 136, 136 },	position = { 0, 0, 1 } },
	material_cross = 		{ parent = "material_holder",	horizontal_alignment = "center",	vertical_alignment = "center",		size = { 108, 108 },	position = { 0, 0, 1 } },
	
	material_text_1 = 		{ parent = "material_holder",	horizontal_alignment = "center",	vertical_alignment = "center",		size = { 60, 100 },		position = { -90, 30, 2 } },
	material_text_2 = 		{ parent = "material_holder",	horizontal_alignment = "center",	vertical_alignment = "center",		size = { 60, 100 },		position = { -38, 75, 2 } },
	material_text_3 = 		{ parent = "material_holder",	horizontal_alignment = "center",	vertical_alignment = "center",		size = { 60, 100 },		position = { 38, 75, 2 } },
	material_text_4 = 		{ parent = "material_holder",	horizontal_alignment = "center",	vertical_alignment = "center",		size = { 60, 100 },		position = { 90, 30, 2 } },
	material_text_5 = 		{ parent = "material_holder",	horizontal_alignment = "center",	vertical_alignment = "center",		size = { 60, 100 },		position = { 70, -80, 2 } },
	material_text_6 = 		{ parent = "material_holder",	horizontal_alignment = "center",	vertical_alignment = "center",		size = { 60, 100 },		position = { 0, -105, 2 } },
	material_text_7 = 		{ parent = "material_holder",	horizontal_alignment = "center",	vertical_alignment = "center",		size = { 60, 100 },		position = { -70, -80, 2 } },

	auto_fill_area = 		{ parent = "area_left", position = {0,0,0}, size = {0,0} },
	auto_fill_buttons = 	{ parent = "auto_fill_area",			horizontal_alignment = "left",	vertical_alignment = "bottom",	size = auto_fill_button_size,		position = { -42, 74+19, 6 } },
	auto_fill_plentiful = 	{ parent = "auto_fill_buttons",			horizontal_alignment = "left",	vertical_alignment = "top",		size = auto_fill_button_size,		position = { 80 + auto_fill_button_offset * 0, -125, 1 } },
	auto_fill_common = 		{ parent = "auto_fill_buttons",			horizontal_alignment = "left",	vertical_alignment = "top",		size = auto_fill_button_size,		position = { 80 + auto_fill_button_offset * 1, -125, 1 } },
	auto_fill_rare = 		{ parent = "auto_fill_buttons",			horizontal_alignment = "left",	vertical_alignment = "top",		size = auto_fill_button_size,		position = { 80 + auto_fill_button_offset * 2, -125, 1 } },
	auto_fill_exotic = 		{ parent = "auto_fill_buttons",			horizontal_alignment = "left",	vertical_alignment = "top",		size = auto_fill_button_size,		position = { 80 + auto_fill_button_offset * 3, -125, 1 } },
	auto_fill_clear = 		{ parent = "auto_fill_buttons",			horizontal_alignment = "left",	vertical_alignment = "top",		size = auto_fill_button_size,		position = { 80 + auto_fill_button_offset * 4, -125, 1 } },
}

local counter_text_style = {
	
	upper_case = true,
	use_shadow = true,
	localize = false,
	font_size = 72,
	word_wrap = true,
	font_type = "hell_shark_header",
	vertical_alignment = "center",
	horizontal_alignment = "center",
	text_color 	= Colors.get_color_table_with_alpha("font_title", 255),
	offset = {0,0,2},
}
local max_counter_text_style = {
	
	upper_case = true,
	use_shadow = true,
	localize = false,
	font_size = 42,
	word_wrap = true,
	font_type = "hell_shark_header",
	vertical_alignment = "bottom",
	horizontal_alignment = "left",
	text_color 	= Colors.get_color_table_with_alpha("font_title", 255),
	offset = {0,0,2},
}

local function create_craft_material_widget(scenegraph_id)
	return {
		element = {
			passes = {
				{	pass_type = "hotspot",
					content_id = "button_hotspot",
				},
				{	pass_type = "texture",
					texture_id = "icon",
					style_id = "icon",
				},
				{ 	pass_type = "rotated_texture",
					texture_id = "effect",
					style_id = "effect",
				},
				{ 	pass_type = "text",
					text_id = "text",
					style_id = "text",
					content_check_function = function(content)
						return not content.warning
					end,
				},
				{ 	pass_type = "text",
					text_id = "text",
					style_id = "text_warning",
					content_check_function = function(content)
						return content.warning
					end,
				},
				{ 	pass_type = "text",
					text_id = "text",
					style_id = "text_shadow",
				},
				{ 	pass_type = "item_tooltip",
					item_id = "item",
					content_check_function = function(content)
						return content.button_hotspot.is_hover and content.item
					end,
				},
			},
		},
		content = {
			button_hotspot = {},
			icon = "icon_crafting_dust_01_small",
			effect = "sparkle_effect",
			text = "0",
			warning = false,
		},
		style = {
			icon = {
				texture_size = { 50, 50 },
				horizontal_alignment = "center",
				vertical_alignment = "top",
				color = { 255, 255, 255, 255 },
				offset = { 0, 0, 3 },
			},
			effect = {
				angle = 0,
				offset = { 110, 120, 4 },
				pivot = { 256/2, 256/2 },
				texture_size = { 256, 256 },
				vertical_alignment = "top",
				horizontal_alignment = "right",
				color = Colors.get_color_table_with_alpha("white", 0),
			},
			text = {
				localize = false,
				font_size = 24,
				word_wrap = true,
				font_type = "hell_shark",
				vertical_alignment = "bottom",
				horizontal_alignment = "center",
				text_color 	= Colors.get_color_table_with_alpha("font_default", 255),
				offset = {0,26,3},
			},
			text_warning = {
				localize = false,
				font_size = 24,
				word_wrap = true,
				font_type = "hell_shark",
				vertical_alignment = "bottom",
				horizontal_alignment = "center",
				text_color 	= Colors.get_color_table_with_alpha("red", 255),
				offset = {0,26,3},
			},
			text_shadow = {
				localize = false,
				font_size = 24,
				word_wrap = true,
				font_type = "hell_shark",
				vertical_alignment = "bottom",
				horizontal_alignment = "center",
				text_color 	= Colors.get_color_table_with_alpha("black", 255),
				offset = {2,26-2,2},
			},
		},
		scenegraph_id = scenegraph_id,
		offset = { 0, 0, 0 },
	}
end

local function create_auto_fill_button(scenegraph_id, icon_name, hover_color, hover_texture, disable_with_gamepad)
	
	local size = auto_fill_button_size
	local background_texture = "menu_frame_bg_04"

	local frame_width = 7
	local bg_texture = UIAtlasHelper.get_atlas_settings_by_texture_name(background_texture)
	return {
		element = {
			passes = {
				{ pass_type = "hotspot", style_id = "frame", content_id = "button_hotspot" }, 
				{ pass_type = "texture_uv", style_id = "border", content_id = "border" }, 
				{ pass_type = "texture_uv", style_id = "background", content_id = "background" }, 
				{ pass_type = "texture", style_id = "background_fade", texture_id = "background_fade" }, 
				{ pass_type = "texture", style_id = "texture_hover", texture_id = "texture_hover", }, 
				{ pass_type = "texture_uv", style_id = "texture_icon", content_id = "texture_icon" }, 
			},
		},
		content = {
			button_hotspot = {},
			border = {
				uvs = { { 7/78, 9/98 }, { 90/98, 90/98 } }, 
				texture_id = "crafting_bg_03",
			},
			background = {
				uvs = { { 0, 0 }, { size[1]/bg_texture.size[1], size[2]/bg_texture.size[2] } },
				texture_id = background_texture,
			},
			background_fade = "button_bg_fade",
			texture_hover = hover_texture or "crafting_icon_hover",
			texture_icon = {
				uvs = { { 1, 0 }, { 0, 1 } },
				texture_id = icon_name,
			},
			disable_with_gamepad = disable_with_gamepad,
		},
		style = {
			frame = {},
			border = {
				offset = { 0, 0, 6 },
			},
			background = {
				color = {255,150,150,150},
				offset = {0,0,0},
			},
			background_fade = {
				color = {200,255,255,255},
				offset = { frame_width, frame_width - 2, 1 },
				size = { size[1] - frame_width*2, size[2] - frame_width*2 },
			},
			texture_hover = {
				color = {0,0,0,0}, 
				default_color = {127,hover_color[2],hover_color[3],hover_color[4]},
				hover_color = hover_color,
				offset = { 0, frame_width - 2, 3 },
			},
			texture_icon = {
				horizontal_alignment = "center",
				vertical_alignment = "center",
				color = {0,0,0,0}, 
				default_color = {200,255,255,255},
				hover_color = {255,255,255,255},
				offset = { 0, 0, 4 },
			},
		},
		scenegraph_id = scenegraph_id,
		offset = {0,0,0},
	}
end

local disable_with_gamepad = true
local widgets = {
	craft_button = UIWidgets.create_console_craft_button("craft_button", "console_crafting_recipe_icon_salvage"),

	counter_text = UIWidgets.create_simple_text("", "counter_text", nil, nil, counter_text_style),
	max_counter_text = UIWidgets.create_simple_text("", "max_counter_text", nil, nil, max_counter_text_style),
	material_holder = UIWidgets.create_simple_texture("console_crafting_salvage_bg", "material_holder"),
	material_circle = UIWidgets.create_simple_texture("console_crafting_salvage_ring", "material_circle"),
	material_cross = UIWidgets.create_simple_texture("console_crafting_salvage_cross", "material_cross"),

	material_text_1 = create_craft_material_widget("material_text_1"),
	material_text_2 = create_craft_material_widget("material_text_2"),
	material_text_3 = create_craft_material_widget("material_text_3"),
	material_text_4 = create_craft_material_widget("material_text_4"),
	material_text_5 = create_craft_material_widget("material_text_5"),
	material_text_6 = create_craft_material_widget("material_text_6"),
	material_text_7 = create_craft_material_widget("material_text_7"),

	auto_fill_plentiful = create_auto_fill_button("auto_fill_plentiful", "store_tag_icon_weapon_plentiful", Colors.get_table("plentiful"), nil, disable_with_gamepad),
	auto_fill_common = create_auto_fill_button("auto_fill_common", "store_tag_icon_weapon_common", Colors.get_table("common"), nil, disable_with_gamepad),
	auto_fill_rare = create_auto_fill_button("auto_fill_rare", "store_tag_icon_weapon_rare", Colors.get_table("rare"), nil, disable_with_gamepad),
	auto_fill_exotic = create_auto_fill_button("auto_fill_exotic", "store_tag_icon_weapon_exotic", Colors.get_table("exotic"), nil, disable_with_gamepad),
	auto_fill_clear = create_auto_fill_button("auto_fill_clear", "layout_button_back", {100,255,100,100}, "button_state_default", disable_with_gamepad),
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

				ui_scenegraph.auto_fill_area.local_position[1] = scenegraph_definition.auto_fill_area.position[1] + (-100 * (1 - anim_progress))
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)

			end,
		},
	},
	on_exit = {
		{
			name = "fade_out",
			start_progress = 0.0,
			end_progress = 0.3,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
				params.render_settings.alpha_multiplier = 1
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_progress = math.easeOutCubic(progress)
				params.render_settings.alpha_multiplier = (1 - anim_progress)
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)

			end,
		},
	},
}

return {
	widgets = widgets,
	scenegraph_definition = scenegraph_definition,
	animation_definitions = animation_definitions,
	NUM_CRAFT_SLOTS = NUM_CRAFT_SLOTS,
}
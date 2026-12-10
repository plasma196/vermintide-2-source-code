local window_default_settings = UISettings.game_start_windows
local window_size = window_default_settings.size
local window_spacing = window_default_settings.spacing

local large_window_size = { window_size[1]*3 + window_spacing*2, window_size[2] }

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

local grid_settings = { 5, 3 }

local scenegraph_definition = {
	root = 					{ is_root = true,																		size = { 1920, 1080 },		position = { 0, 0, 0 } },
	root_fit = 				{ scale = "fit",																		size = { 1920, 1080 },		position = { 0, 0, 0  } },
	background =			{ scale = "fit",																		size = { 1920, 1080 },		position = { 0, 0, 2  } },
	video = 				{ scale = "fit",																		size = { 1920, 1080 },		position = { 0, 0, 1  } },
	menu_root = 			{ parent = "root",					horizontal_alignment = "center",	vertical_alignment = "center",	size = { 1920, 1080 },		position = { 0, 0, 0 } },

	window = 				{ parent = "menu_root",				horizontal_alignment = "center",	vertical_alignment = "center",	size = { 1960, 1080 },		position = { 0, 0, 1 } },
	foreground = 			{ parent = "window", 				position = {0,0,2}},
	area_root = 			{ parent = "window",				horizontal_alignment = "center",	vertical_alignment = "center",		size = { 180, 180 },	position = { 0, 220, 2 } },
	title_divider = 		{ parent = "area_root",				horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { 264, 32 },		position = { 0, -160 , 1 } },
	area_title = 			{ parent = "menu_root",				horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { 1920, 1080 },	position = { 135, 150, 10 } },
	description_text = 		{ parent = "menu_root",				horizontal_alignment = "left",	vertical_alignment = "bottom",		size = { 1200, 150 },	position = { 135, 190, 2 } },

	campaign_text = 		{ parent = "menu_root", vertical_alignment = "top", horizontal_alignment = "left", position = { 256, -440, 5}, size = { 0,0} },
	side_quests_text = 		{ parent = "campaign_text", vertical_alignment = "top", horizontal_alignment = "left", position = { 206, 0, 1}, size = { 0,0} },
	
	not_owned_text = 		{ parent = "window",				horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { 800, 50 },		position = { 0, 150, 12 } },
	requirements_not_met_text = { parent = "window",		horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { 800, 50 },					position = { 0, 200, 12 } },
}

local requirements_not_met_text_style = {
	upper_case = true,
	use_shadow = true,
	localize = true,
	font_size = 28,
	word_wrap = true,
	font_type = "hell_shark",
	vertical_alignment = "center",
	horizontal_alignment = "center",
	text_color = Colors.get_color_table_with_alpha("red", 255),
	offset = {0,0,3},
}
local not_owned_text_style = {
	upper_case = true,
	use_shadow = true,
	localize = true,
	font_size = 32,
	word_wrap = true,
	font_type = "hell_shark",
	vertical_alignment = "center",
	horizontal_alignment = "center",
	text_color = Colors.get_color_table_with_alpha("red", 255),
	offset = {0,0,3},
}
local description_text_style = {
	draw_text_rect = true,
	localize = false,
	font_size = 32,
	word_wrap = true,
	font_type = "hell_shark",
	vertical_alignment = "center",
	horizontal_alignment = "center",
	text_color = Colors.get_color_table_with_alpha("font_default", 255),
	rect_color = Colors.get_color_table_with_alpha("black", 150),
	offset = {0,0,3},
}
local level_text_style = {
	use_shadow = true,
	localize = false,
	font_size = 72,
	word_wrap = false,
	upper_case = true,
	font_type = "hell_shark_header",
	vertical_alignment = "bottom",
	horizontal_alignment = "left",
	text_color 	= Colors.get_color_table_with_alpha("font_title", 255),
	offset = {0,0,2},
}

local campaign_text_style = {
	use_shadow = true,
	localize = false,
	font_size = 32,
	word_wrap = false,
	upper_case = true,
	font_type = "hell_shark_header",
	vertical_alignment = "top",
	horizontal_alignment = "center",
	text_color 	= Colors.get_color_table_with_alpha("font_title", 255),
	offset = {0,0,2},
}

local side_quests_text_style = {
	use_shadow = true,
	localize = false,
	font_size = 32,
	word_wrap = false,
	upper_case = true,
	font_type = "hell_shark_header",
	vertical_alignment = "top",
	horizontal_alignment = "left",
	text_color 	= Colors.get_color_table_with_alpha("font_default", 255),
	offset = {0,0,2},
}

local area_desc_style = {
	use_shadow = true,
	localize = true,
	font_size = 28,
	word_wrap = true,
	upper_case = false,
	font_type = "hell_shark",
	vertical_alignment = "bottom",
	horizontal_alignment = "left",
	text_color 	= Colors.get_color_table_with_alpha("white", 255),
	area_size = { 1200, 1080},
	offset = {0,0,2},
}

local function create_campaign_widget()
	local size = { 250, 250 }
	local scenegraph_id = "area_root_main_campaign"
	scenegraph_definition[scenegraph_id] = {
		parent = "area_root",
		horizontal_alignment = "center",
		vertical_alignment = "center",
		size = size,
		position = { 0, 100, 1 }
	}

	local widget = { element = {} }
	local passes = {
		{	pass_type = "hotspot",
			style_id = "icon",
			content_id = "button_hotspot",
		},
		{	pass_type = "texture",
			texture_id = "icon_glow",
			style_id = "icon_glow",
		},
		{	pass_type = "texture",
			texture_id = "icon",
			style_id = "icon",
		},
		{	pass_type = "texture",
			texture_id = "lock",
			style_id = "lock",
			content_check_function = function(content)
				return content.locked
			end,
		},
		{	pass_type = "texture",
			texture_id = "frame",
			style_id = "frame",
		},
		
		
		
		

		
		
		
		
		
		
		
		
	}
	local content = {
		button_hotspot = {},
		locked = true,
		frame = "map_frame_04",
		lock = "hero_icon_locked_gold",
		icon = "level_icon_01",
		icon_glow = "map_frame_glow_02",
		divider = { texture_id="menu_divider", uvs = {{0,1}, {1, 0} } },
	}
	local style = {
		frame = {
			horizontal_alignment = "center",
			vertical_alignment = "center",
			texture_size = size,
			offset = {0,0,6},
			color = { 255, 255, 255, 255},
		},
		lock = {
			horizontal_alignment = "center",
			vertical_alignment = "center",
			texture_size = {76, 87},
			offset = {64,-58,9},
			color = { 255, 255, 255, 255},
		},
		icon = {
			horizontal_alignment = "center",
			vertical_alignment = "center",
			texture_size = { size[1] * 168/180, size[2] * 168/180 },
			color = { 255, 255, 255, 255},
			offset = {0,0,0},
		},
		icon_glow = {
			horizontal_alignment = "center",
			vertical_alignment = "center",
			texture_size = { size[1] * 270/180, size[2] * 270/180 },
			offset = {0,0,3},
			color = { 0, 255, 255, 255},
		},
		divider = {
			horizontal_alignment = "right",
			vertical_alignment = "center",
			texture_size = { 2, 100},
			offset = { size[1] * 0.15, 0, 0},
			color = { 192, 255, 255, 255 },
		},
		divider_top = {
			horizontal_alignment = "right",
			vertical_alignment = "center",
			texture_size = { 2, size[2]},
			offset = { size[1] * 0.15, size[2] * 0.5, 0},
			color = { 192, 255, 255, 255 },
		},
		divider_bottom = {
			horizontal_alignment = "right",
			vertical_alignment = "center",
			texture_size = { 2, size[2]},
			offset = { size[1] * 0.15, -size[2] * 0.5, 0},
			color = { 192, 255, 255, 255 },
		},
	}
	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,0,0}
	widget.scenegraph_id = scenegraph_id

	return widget
end

local function create_area_widget(i, specific_scenegraph_id)
	local scenegraph_id = specific_scenegraph_id
	local size = { 150, 150 }
	if not scenegraph_id then
		scenegraph_id = "area_root_" .. i
		scenegraph_definition[scenegraph_id] = {
			parent = "area_root",
			horizontal_alignment = "center",
			vertical_alignment = "center",
			size = size,
			position = { 0, 100, 1 }
		}
	end

	local widget = { element = {} }
	local passes = {
		{	pass_type = "hotspot",
			style_id = "icon",
			content_id = "button_hotspot",
		},
		{	pass_type = "texture",
			texture_id = "icon_glow",
			style_id = "icon_glow",
		},
		{	pass_type = "texture",
			texture_id = "icon",
			style_id = "icon",
		},
		{	pass_type = "texture",
			texture_id = "lock",
			style_id = "lock",
			content_check_function = function(content)
				return content.locked
			end,
		},
		{	pass_type = "texture",
			texture_id = "frame",
			style_id = "frame",
		},
	}
	local content = {
		button_hotspot = {},
		locked = true,
		frame = "map_frame_04",
		lock = "hero_icon_locked_gold",
		icon = "level_icon_01",
		icon_glow = "map_frame_glow_02",
	}
	local style = {
		frame = {
			horizontal_alignment = "center",
			vertical_alignment = "center",
			texture_size = size,
			offset = {0,0,6},
			color = { 255, 255, 255, 255},
		},
		lock = {
			horizontal_alignment = "center",
			vertical_alignment = "center",
			texture_size = {76, 87},
			offset = {64,-58,9},
			color = { 255, 255, 255, 255},
		},
		icon = {
			horizontal_alignment = "center",
			vertical_alignment = "center",
			texture_size = { size[1] * 168/180, size[2] * 168/180 },
			color = { 255, 255, 255, 255},
			offset = {0,0,0},
		},
		icon_glow = {
			horizontal_alignment = "center",
			vertical_alignment = "center",
			texture_size = { size[1] * 270/180, size[2] * 270/180 },
			offset = {0,0,3},
			color = { 0, 255, 255, 255},
		},
	}
	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,0,0}
	widget.scenegraph_id = scenegraph_id

	return widget
end

local function create_left_fade()
	local size = { 420, 1080 }
	local scenegraph_id = "left_fade"
	scenegraph_definition[scenegraph_id] = {
		parent = "menu_root",
		horizontal_alignment = "center",
		vertical_alignment = "center",
		size = size,
		position = { 0, 0, 3 }
	}

	local widget = { element = {} }
	local passes = {
		{	pass_type = "texture_uv",
			style_id = "left_fade",
			content_id = "left_fade",
		},
	}
	local content = {
		left_fade = { texture_id = "gradient", uvs = {{0,0}, {1,1}} },
	}
	local style = {
		left_fade = {
			horizontal_alignment = "left",
			vertical_alignment = "center",
			texture_size = {size[1], 1080},
			color = { 255, 255, 255, 255},
			offset = {-1920 * 0.5 + size[1] * 0.5, 0}
		},
	}
	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,0,0}
	widget.scenegraph_id = scenegraph_id

	return widget
end

local function create_level_image(level_image, level_completed)
	local frame_settings = level_completed and UIFrameSettings["button_frame_01_gold"] or UIFrameSettings["button_frame_01"]
	level_image = UIAtlasHelper.has_atlas_settings_by_texture_name(level_image) and level_image or "any_small_image"
	local widget = { element = {} }
	local passes = {
		{	pass_type = "texture",
			style_id = "level_image",
			texture_id = "level_image",
		},
		{ 	pass_type = "texture_frame",
			style_id = "frame",
			texture_id = "frame",
		},
		{	pass_type = "texture",
			style_id = "sigil",
			texture_id = "sigil",
			content_check_function = function(content, style)
				return content.completed
			end,
		},
		{	pass_type = "texture",
			style_id = "sigil_shadow",
			texture_id = "sigil",
			content_check_function = function(content, style)
				return content.completed
			end,
		},
		{	pass_type = "texture",
			style_id = "sigil_ribbon",
			texture_id = "sigil_ribbon",
			content_check_function = function(content, style)
				return content.completed
			end,
		},
		{	pass_type = "texture",
			style_id = "sigil_ribbon_shadow",
			texture_id = "sigil_ribbon",
			content_check_function = function(content, style)
				return content.completed
			end,
		},
		{	pass_type = "texture",
			style_id = "boss_icon",
			texture_id = "boss_icon",
			content_check_function = function(content, style)
				return content.boss_level
			end,
		},
	}
	local content = {
		level_image = level_image,
		sigil = "store_owned_sigil",
		sigil_ribbon = "store_owned_ribbon",
		boss_icon = "boss_icon",
		frame = frame_settings.texture,
		completed = false,
		boss_level = true,
	}
	local style = {
		level_image = {
			horizontal_alignment = "left",
			vertical_alignment = "bottom",
			texture_size = {97, 58},
			color = { 255, 255, 255, 255},
			locked_color = { 255, 96, 96, 96},
			unlocked_color = { 255, 255, 255, 255},
			offset = {0,0,0},
			saturated = true,
		},
		sigil = {
			horizontal_alignment = "left",
			vertical_alignment = "bottom",
			texture_size = {53 * 0.75, 53 * 0.75},
			color = { 255, 255, 255, 255},
			offset = {97 * 0.5 - 53 * 0.75 * 0.5 + 3 - 30,58 * 0.5 - 53 * 0.75 * 0.5 - 20,4},
		},
		sigil_shadow = {
			horizontal_alignment = "left",
			vertical_alignment = "bottom",
			texture_size = {53 * 0.75, 53 * 0.75},
			color = { 255, 0, 0, 0},
			offset = {97 * 0.5 - 53 * 0.75 * 0.5 + 3 - 30 + 2,58 * 0.5 - 53 * 0.75 * 0.5 - 2 - 20,3},
		},
		sigil_ribbon = {
			horizontal_alignment = "left",
			vertical_alignment = "bottom",
			texture_size = {34 * 0.75, 50 * 0.75},
			color = { 255, 255, 255, 255},
			offset = {97 * 0.5 - 34 * 0.75 * 0.5 + 3 - 30,58 * 0.5 - 50 * 0.75 * 0.5 - 40,2},
		},
		sigil_ribbon_shadow = {
			horizontal_alignment = "left",
			vertical_alignment = "bottom",
			texture_size = {34 * 0.75, 50 * 0.75},
			color = { 255, 0, 0, 0},
			offset = {97 * 0.5 - 34 * 0.75 * 0.5 + 3 - 30 + 2,58 * 0.75 * 0.5 - 50 *0.5 - 2 - 40,1},
		},
		boss_icon = {
			horizontal_alignment = "left",
			vertical_alignment = "bottom",
			texture_size = {68 * 0.5, 68 * 0.5},
			color = { 255, 255, 255, 255},
			offset = {97 - 68 * 0.4,-68 * 0.1,3},
		},
		frame = {
			horizontal_alignment = "left",
			vertical_alignment = "bottom",
			area_size = {97, 58},
			texture_size = frame_settings.texture_size,
			texture_sizes = frame_settings.texture_sizes,
			color = { 255, 255, 255, 255},
			offset = {0,0,1},
		},
	}
	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,-58 - 10,0}
	widget.scenegraph_id = "area_title"

	return widget
end

local function create_area_type()
	local widget = { element = {} }
	local passes = {
		{	pass_type = "text",
			style_id = "text",
			text_id = "text",
			content_change_function = function(content, style)
				style.offset[1] = (content.locked or content.dlc) and (80 * 0.45) or 0
			end
		},
		{	pass_type = "text",
			style_id = "text_shadow",
			text_id = "text",
			content_change_function = function(content, style)
				style.offset[1] = (content.locked or content.dlc) and (82 * 0.45) or 0
			end
		},
		{	pass_type = "texture",
			style_id = "lock",
			texture_id = "lock",
			content_check_function = function(content, style)
				return content.locked and not content.dlc
			end
		},
		{	pass_type = "texture",
			style_id = "lock",
			texture_id = "lock_dlc",
			content_check_function = function(content, style)
				return content.locked and content.dlc_locked
			end
		},
	}
	local content = {
		text = "area_selection_campaign",
		lock = "hero_icon_locked",
		lock_dlc = "hero_icon_locked_gold",
		locked = true,
		dlc_locked = true,
	}
	local style = {
		text = {
			localize = true,
			font_size = 28,
			word_wrap = false,
			upper_case = false,
			font_type = "hell_shark",
			vertical_alignment = "bottom",
			horizontal_alignment = "left",
			text_color 	= Colors.get_color_table_with_alpha("font_default", 255),
			offset = {0,80,2},
		},
		text_shadow = {
			localize = true,
			font_size = 28,
			word_wrap = false,
			upper_case = false,
			font_type = "hell_shark",
			vertical_alignment = "bottom",
			horizontal_alignment = "left",
			text_color 	= Colors.get_color_table_with_alpha("black", 255),
			offset = {2,80 - 2,1},
		},
		lock = {
			horizontal_alignment = "left",
			vertical_alignment = "bottom",
			texture_size = {76 * 0.45, 87 * 0.45},
			color = { 255, 255, 255, 255},
			offset = {0,82,0}
		},
	}
	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,0,0}
	widget.scenegraph_id = "area_title"

	return widget
end

local widgets = {
	background = UIWidgets.create_simple_rect("background", { 255,0,0,0 }),
	foreground = UIWidgets.create_simple_rect("foreground", { 255,0,0,0 }),
	window_fade = UIWidgets.create_simple_texture("options_window_fade_01", "video", nil, nil, nil, 2),

	left_fade = create_left_fade(),
	campaign = UIWidgets.create_simple_text(Localize("area_selection_campaign"), "campaign_text", nil, nil, campaign_text_style),
	
	area_title = UIWidgets.create_simple_text("area_title", "area_title", nil, nil, level_text_style),
	area_desc = UIWidgets.create_simple_text("Lorem ipsum dolor sit amet, consectetur adipiscing elit. Ut fringilla in nulla eu rutrum. Etiam non dapibus orci, sit amet tempus tortor. Mauris porttitor finibus quam eget tempor. Cras sed dui bibendum, gravida quam a, sodales justo. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Ut fringilla in nulla eu rutrum. Etiam non dapibus orci, sit amet tempus tortor. Mauris porttitor finibus quam eget tempor. Cras sed dui bibendum, gravida quam a, sodales justo. ", "description_text", nil, nil, area_desc_style),
	area_type = create_area_type(),
	title_divider = UIWidgets.create_simple_texture("edge_divider_04_horizontal", "area_title", nil, nil, nil, nil, { area_desc_style.area_size[1] * 0.9, 8}),
}

local area_widgets = {}
for i=1, 20 do
	area_widgets[i] = create_area_widget(i)
end

return {
	widgets = widgets,
	area_widgets = area_widgets,
	create_level_image_func = create_level_image,
	main_campaign_widget = create_campaign_widget(),
	map_size = large_window_size,
	scenegraph_definition = scenegraph_definition,
	animation_definitions = animation_definitions,
	grid_settings = grid_settings,
}
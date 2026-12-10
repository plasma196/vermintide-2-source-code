local window_size = { 500, 800 }
local game_option_size = { window_size[1], 100 }

local console_menu_scenegraphs = UISettings.console_menu_scenegraphs
local scenegraph_definition = {
	item_preview = 			{ scale = "fit",					size = { 1920, 1080 },		position = { 0, 0, UILayer.default + 1  } },
	screen = 				console_menu_scenegraphs.screen,
	area = 					console_menu_scenegraphs.area,
	window = 				{ parent = "area",				horizontal_alignment = "left",		vertical_alignment = "top",		size = window_size,					position = { 25, 0, 1 } },
	info_window = 			{ parent = "screen",				horizontal_alignment = "right",		vertical_alignment = "top",		size = window_size,					position = { -75, -120, 1 } },

	option_1 = 				{ parent = "window",				horizontal_alignment = "left",		vertical_alignment = "top",		size = { window_size[1], 150 },		position = { 0,0, 1 } },
	option_2 = 				{ parent = "option_1",				horizontal_alignment = "left",		vertical_alignment = "bottom",	size = { window_size[1], 140 },		position = { 0, -140, 0 } },
	option_3 = 				{ parent = "option_2",				horizontal_alignment = "left",		vertical_alignment = "bottom",	size = { window_size[1], 140 },		position = { 0, 0, 0 } },
	option_4 = 				{ parent = "window",				horizontal_alignment = "left",		vertical_alignment = "bottom",	size = { window_size[1], 110 },		position = { 0, 0, 1 } },
	
	sword_left = 			{ parent = "window",				horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { 161, 47 },					position = { -162/2, -21, 15 } },
	sword_right = 			{ parent = "window",				horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { 161, 47 },					position = { 162/2, -21, 15 } },
	rarity_display = 		{ parent = "window",				horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { 37, 50 },					position = { -(37*4)/2, -23, 16 } },

	info_title = 			{ parent = "info_window",			horizontal_alignment = "left",		vertical_alignment = "top",		size = { window_size[1], 40 },		position = { 0, -10, 3 } },
	item_feature = 			{ parent = "info_title",			horizontal_alignment = "left",		vertical_alignment = "bottom",	size = { window_size[1]/3, 100 },	position = { 0, -110, 2 } },
	weapon_stats_diagram = 	{ parent = "item_feature",			horizontal_alignment = "left",		vertical_alignment = "bottom",	size = { window_size[1], 360 },		position = { 0, -370, 1 } },

	keyword_divider_top = 	{ parent = "weapon_stats_diagram",	horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { 264, 21 },					position = { 0, -20, 2 } },
	info_keyword_text = 	{ parent = "keyword_divider_top",	horizontal_alignment = "center",	vertical_alignment = "top",		size = { window_size[1] - 20, 300 },position = { 0, -20, 2 } },
	keyword_divider_bottom ={ parent = "info_keyword_text",		horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { 264, 21 },					position = { 0, -10, 2 } },
	info_description_text = { parent = "keyword_divider_bottom",horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { window_size[1] - 20, 300 },position = { 0, 0, 2 } },
	

	info_description_text_2 = { parent = "info_title",			horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { window_size[1] - 20, 300 },position = { 0, 0, 1 } },
	description_2_divider =	{ parent = "info_description_text_2",horizontal_alignment = "center",	vertical_alignment = "bottom",	size = { 264, 21 },					position = { 0, -30, 2 } },

	upgrade_icons = 		{ parent = "info_description_text_2",horizontal_alignment = "center",vertical_alignment = "bottom",	size = { 650, 217 },	position = { 0, -(50 + 217), 1 } },
	upgrade_title = 		{ parent = "upgrade_icons",			horizontal_alignment = "center",vertical_alignment = "bottom",	size = { 100, 40 },	position = { 0, -50, 1 } },
	upgrade_rarity_name = 	{ parent = "upgrade_title",			horizontal_alignment = "center",vertical_alignment = "bottom",	size = { 100, 40 },	position = { 0, -40, 1 } },
	upgrade_description_text = { parent = "upgrade_rarity_name",horizontal_alignment = "center",vertical_alignment = "top",		size = { window_size[1] - 20, 300 },	position = { 0, -110, 1 } },

	property_options_title ={ parent = "info_description_text_2",horizontal_alignment = "left",	vertical_alignment = "bottom", 	size = { window_size[1] - 20, 20 }, 	position = { 0, -80, 1 }},
	property_options = 		{ parent = "scroll_root",			horizontal_alignment = "left",	vertical_alignment = "bottom", 	size = { 0, 0 }, 						position = { 10, 0, 1 }},

	scroll_root = 			{ parent = "property_options_title",horizontal_alignment = "left",	vertical_alignment = "top", 	size = { 0, 0 }, 						position = { 0, 0, 0 }},
	scroll_area = 			{ parent = "property_options_title",horizontal_alignment = "left",	vertical_alignment = "top", 	size = { window_size[1], 300 },		 	position = { -10, -20, 0 }},
	scrollbar = 			{ parent = "scroll_area",			horizontal_alignment = "right",	vertical_alignment = "top", 	size = { 6, 610 }, 						position = { -16, 0, 1 }},

	trait_options = 		{ parent = "scroll_root",			horizontal_alignment = "left",	vertical_alignment = "bottom", 	size = { 0, 0 }, 			position = { 25, 0, 1 }},
	craft_button_anchor = 	{ parent = "screen",				horizontal_alignment = "center",vertical_alignment = "bottom",	size = {400,  72},			position = { 0, 100, 5 } },
	craft_button = 			{ parent = "craft_button_anchor",	horizontal_alignment = "center",vertical_alignment = "bottom",	size = {400,  72},			position = { 0, 0, 0 } },
	button_top_edge = 		{ parent = "craft_button",			horizontal_alignment = "center",vertical_alignment = "top",	size = {55,  28},				position = { 0, 24, -1 } },
	button_top_edge_glow = 	{ parent = "craft_button",			horizontal_alignment = "center",vertical_alignment = "top",	size = {55,  28},				position = { 0, 24, -2 } },

	experience_bar = 		{ parent = "craft_button",			horizontal_alignment = "left",		vertical_alignment = "bottom",		size = { 400, 72 },	position = { 0, 0, 3 } },
	experience_bar_edge = 	{ parent = "experience_bar",		horizontal_alignment = "right",		vertical_alignment = "center",		size = { 8, 72 },	position = { 8, 0, 3 } },

	material_root = 		{ parent = "craft_button",			horizontal_alignment = "center",vertical_alignment = "top",	size = { 60, 100 },				position = { 0, 100, 1 } },

	illusions_divider = 	{ parent = "screen",				horizontal_alignment = "center",vertical_alignment = "bottom",	size = { 700, 21 },			position = { 0, 176 - 15 + 75, 2 } },
	illusions_title = 		{ parent = "illusions_divider",		horizontal_alignment = "center",vertical_alignment = "bottom",	size = { 700 - 50, 40 },	position = { 0, 0, 2 } },
	illusions_name = 		{ parent = "illusions_divider",		horizontal_alignment = "center",vertical_alignment = "bottom",	size = { 700 - 50, 40 },	position = { 0, -90, 2 } },
	illusions_root = 		{ parent = "illusions_divider",		horizontal_alignment = "center",vertical_alignment = "bottom",	size = { 51, 45 },			position = { 0, -50, 2 } },

	loading_icon = 			{ parent = "screen",				horizontal_alignment = "center",	vertical_alignment = "bottom",		size = { 150, 150 },	position = { 0, 200, 10 } },
}

local upgrade_rarity_name_style = {
	localize = false,
	font_size = 42,
	use_shadow = true,
	upper_case = true,
	font_type = "hell_shark_header",
	vertical_alignment = "top",
	horizontal_alignment = "center",
	text_color 	= Colors.get_color_table_with_alpha("white", 255),
	offset = {0,0,2},
}
local upgrade_title_style = {
	localize = false,
	font_size = 28,
	use_shadow = true,
	upper_case = false,
	font_type = "hell_shark_header",
	vertical_alignment = "bottom",
	horizontal_alignment = "center",
	text_color 	= Colors.get_color_table_with_alpha("font_default", 255),
	offset = {0,0,2},
}
local illusion_title_style = {
	localize = false,
	font_size = 28,
	use_shadow = true,
	upper_case = true,
	font_type = "hell_shark_header",
	vertical_alignment = "center",
	horizontal_alignment = "left",
	text_color 	= Colors.get_color_table_with_alpha("font_button_normal", 255),
	offset = {0,0,2},
}
local illusion_counter_style = {
	localize = false,
	font_size = 28,
	use_shadow = true,
	upper_case = false,
	font_type = "hell_shark_header",
	vertical_alignment = "center",
	horizontal_alignment = "right",
	text_color 	= Colors.get_color_table_with_alpha("font_button_normal", 255),
	offset = {0,0,2},
}
local illusion_name_style = {
	localize = false,
	font_size = 32,
	use_shadow = true,
	upper_case = false,
	font_type = "hell_shark_header",
	vertical_alignment = "center",
	horizontal_alignment = "center",
	text_color 	= Colors.get_color_table_with_alpha("font_default", 255),
	offset = {0,0,2},
}
local property_options_title_style = {
	localize = false,
	font_size = 28,
	use_shadow = true,
	upper_case = false,
	font_type = "hell_shark",
	vertical_alignment = "center",
	horizontal_alignment = "center",
	text_color 	= Colors.get_color_table_with_alpha("white", 255),
	offset = {0,0,2},
}
local description_text_style = {
	localize = false,
	font_size = 20,
	word_wrap = true,
	use_shadow = true,
	font_type = "hell_shark",
	vertical_alignment = "top",
	horizontal_alignment = "left",
	text_color 	= Colors.get_color_table_with_alpha("font_default", 255),
	offset = {0,0,2},
}

local function create_illusion_button()
	return {
		element = {
			passes = {
				{	pass_type = "hotspot",
					content_id = "button_hotspot",
					style_id = "hotspot",
				},
				{	pass_type = "texture",
					texture_id = "icon_texture",
					style_id = "icon_texture",
				},
				{	pass_type = "texture",
					texture_id = "hover_texture",
					style_id = "hover_texture",
					content_check_function = function( content )
						local hotspot = content.button_hotspot
						return (hotspot.is_hover or hotspot.is_selected) and not content.equipped
					end,
				},
				{	pass_type = "texture",
					texture_id = "equipped_texture",
					style_id = "equipped_texture",
					content_check_function = function( content )
						return content.equipped
					end,
				},
				
				{	pass_type = "texture",
					texture_id = "swirl",
					style_id = "swirl",

					content_check_function = function(content, runtime_style, new_value)
						local rarity = content.rarity
						return (rarity == "unique" and not content.locked)
					end,
					content_change_function = function(content, runtime_style, new_value)
						local skin = WeaponSkins.skins[content.skin_key]
						local material_settings_name = skin and skin.material_settings_name
						local material_settings = MaterialSettingsTemplates[material_settings_name]
						local color = material_settings and (material_settings.rune_emissive_color or material_settings.color_glow_high) or Colors.get_table("promo", true)
						local max = math.max(color.x or color[1], color.y or color[2], color.z or color[3])
						local style_color = runtime_style.color
						style_color[1] = 255
						style_color[2] = 255*(color.x or color[1])/max
						style_color[3] = 255*(color.y or color[2])/max
						style_color[4] = 255*(color.z or color[3])/max
					end,
				},
				
			},
		},
		content = {
			locked = false,
			lock_texture = "hero_icon_locked",
			icon_texture = "icons_placeholder",
			background_texture = "icons_placeholder",
			hover_texture = "button_illusion_glow_white",
			selection_texture = "button_illusion_glow",
			equipped_texture = "button_illusion_glow",
			swirl = "item_applied_illusion_icon", 
			button_hotspot = {},
		},
		style = {
			hotspot = {
				size = {41, 45 },
				offset = {0,0,0},
			},
			background_texture = {
				texture_size = { 80, 80 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				color = { 255, 255, 255, 255 },
				offset = {0,0,0},
			},
			icon_texture = {
				color = { 255, 255, 255, 255 },
				offset = {0,0,1},
			},
			equipped_texture = {
				texture_size = { 63, 57 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				color = { 255, 255, 255, 255 },
				offset = {0,0,5},
			},
			lock_texture = {
				texture_size = { 76*0.7, 87*0.7 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				color = { 255, 255, 255, 255 },
				offset = {0,0,4},
			},
			hover_texture = {
				texture_size = { 63, 57 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				color = { 255, 255, 255, 255 },
				offset = {0,0,5},
			},
			
			swirl = {
				texture_size = { 16, 16 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				color = { 255, 255, 0, 255 },
				offset = {-1,0,10},
			},
			
		},
		offset = {0,0,0},
		scenegraph_id = "illusions_root",
	}
end

local function create_property_option(scenegraph_id, text)
	local masked = true

	return {
		element = {
			passes = {
				{	pass_type = "texture",
					texture_id = "texture_id",
					style_id = "texture_id",
				},
				{	pass_type = "text",
					text_id = "text",
					style_id = "text",
				},
				{	pass_type = "text",
					text_id = "text",
					style_id = "text_shadow",
				},
			},
		},
		content = {
			text = text,
			texture_id = "icon_list_dot",
		},
		style = {
			texture_id = {
				masked = masked,
				texture_size = { 13, 13 },
				horizontal_alignment = "left",
				vertical_alignment = "center",
				color = Colors.get_color_table_with_alpha("corn_flower_blue", 255),
				offset = {0,0,1},
			},
			text = {
				size = { 450, 50 },
				localize = false,
				font_size = 20,
				word_wrap = true,
				upper_case = true,
				dynamic_font_size = true,
				font_type = masked and "hell_shark_masked" or "hell_shark",
				vertical_alignment = "center",
				horizontal_alignment = "left",
				text_color 	= Colors.get_color_table_with_alpha("corn_flower_blue", 255),
				color_override = {},
				color_override_table = { start_index = 0, end_index = 0, color = Colors.get_color_table_with_alpha("font_default", 255) },
				offset = { 15, -23, 3 },
			},
			text_shadow = {
				size = { 450, 50 },
				localize = false,
				font_size = 20,
				word_wrap = true,
				upper_case = true,
				dynamic_font_size = true,
				font_type = masked and "hell_shark_masked" or "hell_shark",
				vertical_alignment = "center",
				horizontal_alignment = "left",
				text_color 	= Colors.get_color_table_with_alpha("black", 255),
				offset = { 16, -24, 2 },
			},
		},
		offset = {0,0,0},
		scenegraph_id = scenegraph_id,
	}
end

local function create_trait_option( scenegraph_id, title_text, description_text, icon )
	local masked = true

	return {
		element = {
			passes = {
				{	pass_type = "texture",
					texture_id = "texture_id",
					style_id = "texture_id",
				},
				{	pass_type = "text",
					text_id = "title_text",
					style_id = "title_text",
				},
				{	pass_type = "text",
					text_id = "title_text",
					style_id = "title_text_shadow",
				},
				{	pass_type = "text",
					text_id = "description_text",
					style_id = "description_text",
				},
				{	pass_type = "text",
					text_id = "description_text",
					style_id = "description_text_shadow",
				},
			},
		},
		content = {
			title_text = title_text,
			description_text = description_text,
			texture_id = icon,
		},
		style = {
			texture_id = {
				masked = masked,
				texture_size = { 40, 40 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				color = { 255, 255, 255, 255 },
				offset = {0,0,1},
			},
			title_text = {
				size = { 400, 50 },
				localize = false,
				font_size = 20,
				word_wrap = true,
				upper_case = true,
				dynamic_font_size = true,
				font_type = masked and "hell_shark_masked" or "hell_shark",
				vertical_alignment = "bottom",
				horizontal_alignment = "left",
				text_color 	= Colors.get_color_table_with_alpha("font_title", 255),
				offset = { 30, -5, 3 },
			},
			title_text_shadow = {
				size = { 400, 50 },
				localize = false,
				font_size = 20,
				word_wrap = true,
				upper_case = true,
				dynamic_font_size = true,
				font_type = masked and "hell_shark_masked" or "hell_shark",
				vertical_alignment = "bottom",
				horizontal_alignment = "left",
				text_color 	= Colors.get_color_table_with_alpha("black", 255),
				offset = { 31, -6, 2 },
			},
			description_text = {
				size = { 400, 50 },
				localize = false,
				font_size = 20,
				word_wrap = true,
				upper_case = false,
				dynamic_font_size = false,
				font_type = masked and "hell_shark_masked" or "hell_shark",
				vertical_alignment = "top",
				horizontal_alignment = "left",
				text_color 	= Colors.get_color_table_with_alpha("font_default", 255),
				offset = { 30, -47, 3 },
			},
			description_text_shadow = {
				size = { 400, 50 },
				localize = false,
				font_size = 20,
				word_wrap = true,
				upper_case = false,
				dynamic_font_size = false,
				font_type = masked and "hell_shark_masked" or "hell_shark",
				vertical_alignment = "top",
				horizontal_alignment = "left",
				text_color 	= Colors.get_color_table_with_alpha("black", 255),
				offset = { 31, -48, 2 },
			},
		},
		offset = {0,0,0},
		scenegraph_id = scenegraph_id,
	}
end

local function create_scroll_mask(scenegraph_id, size)
	local edge_height = 10

	local element = {
		passes = {
			{	pass_type = "texture",
				texture_id = "mask_texture",
				style_id = "mask",
			},
			{	pass_type = "texture",
				texture_id = "mask_edge",
				style_id = "mask_top",
			},
			{	pass_type = "rotated_texture",
				texture_id = "mask_edge",
				style_id = "mask_bottom",
			},
		},
	}

	local content = {
		mask_texture = "mask_rect",
		mask_edge = "mask_rect_edge_fade",
	}

	local style = {
		mask = {
			horizontal_alignment = "center",
			vertical_alignment = "center",
			size = {size[1], size[2] - edge_height*2},
			color = {255, 255, 255, 255},
			offset = {0,0,0},
		},
		mask_top = {
			horizontal_alignment = "center",
			vertical_alignment = "top",
			texture_size = {size[1], edge_height},
			color = {255, 255, 255, 255},
			offset = {0, 0, 0},
		},
		mask_bottom = {
			horizontal_alignment = "center",
			vertical_alignment = "bottom",
			texture_size = {size[1], edge_height},

			color = {255, 255, 255, 255},
			offset = {0, 0, 0},
			angle = math.pi,
			pivot = { size[1]/2, edge_height/2 },
		},
	}

	local widget = {}
	widget.element = element
	widget.content = content
	widget.style = style
	widget.offset = {0,0,0}
	widget.scenegraph_id = scenegraph_id

	return widget
end

local function create_simple_centered_textures(textures, texture_size, scenegraph_id, spacing)
	local texture_colors = {}
	for i = 1, #textures do
		texture_colors[i] = {255,255,255,255}
	end
	return  {
		element = {
			passes = {
				{	pass_type = "centered_texture_amount",
					texture_id = "texture_id",
					style_id = "texture_id",
				},
			},
		},
		content = {
			texture_id = textures,
		},
		style = {
			texture_id = {
				spacing = spacing or 8,
				texture_size = texture_size,
				texture_axis = 1,
				texture_amount = #textures,


				color = {255,255,255,255},
				texture_colors = texture_colors,
				offset = {0,0,0},
			},
		},
		offset = {0,0,0},
		scenegraph_id = scenegraph_id
	}
end

local function create_title_widget(scenegraph_id, title_text)
	local size = scenegraph_definition[scenegraph_id].size
	local text_spacing = 10

	local passes = {
		{	pass_type = "text",
			text_id = "title_text",
			style_id = "title_text",
		},
		{	pass_type = "text",
			text_id = "title_text",
			style_id = "title_text_shadow",
		},
	}
	local content = {
		default_title_text = title_text,
		title_text = title_text,
		size = size,
		text_spacing = text_spacing,
	}
	local style = {
		title_text = {
			upper_case = true,
			font_size = 34,
			font_type = "hell_shark_header",
			vertical_alignment = "center",
			horizontal_alignment = "left",
			text_color = Colors.get_color_table_with_alpha("font_title", 255),
			offset = {text_spacing, -3, 2},
			size = { size[1] - text_spacing, size[2] },
		},
		title_text_shadow = {
			upper_case = true,
			font_size = 34,
			font_type = "hell_shark_header",
			vertical_alignment = "center",
			horizontal_alignment = "left",
			text_color = Colors.get_color_table_with_alpha("black", 255),
			offset = {text_spacing+2, -5, 1},
			size = { size[1] - text_spacing, size[2] },
		},
	}

	local widget = {}
	local element = {}
	element.passes = passes
	widget.element = element
	widget.content = content
	widget.style = style
	widget.offset = {0,0,0}
	widget.scenegraph_id = scenegraph_id

	return widget
end

local preview_widgets = {
	mission_setting_preview = UIWidgets.create_game_option_mission_preview("info_window", scenegraph_definition["info_window"].size),
}

local rarity_display_textures = {}
local rarity_display_sizes = {}
for i = 1, 5 do
	rarity_display_textures[i] = "item_tier_empty"
	rarity_display_sizes[i] = { 37, 50 }
end

local widgets = {
	window = UIWidgets.create_game_option_window("window", scenegraph_definition["window"].size, { 128,0,0,0}),
	info_window = UIWidgets.create_game_option_window("info_window", scenegraph_definition["info_window"].size, { 128,0,0,0}),
	info_title_background = UIWidgets.create_simple_texture("headline_bg_40", "info_title", nil, nil, {120, 10, 10, 10}),
	
	item_setting = UIWidgets.create_item_option_overview("option_1", scenegraph_definition["option_1"].size),
	item_properties = UIWidgets.create_item_option_properties("option_2", scenegraph_definition["option_2"].size),
	item_trait = UIWidgets.create_item_option_trait("option_3", scenegraph_definition["option_3"].size),
	item_upgrade = UIWidgets.create_item_option_upgrade("option_4", scenegraph_definition["option_4"].size),

	scroll_area = create_scroll_mask("scroll_area", scenegraph_definition.scroll_area.size),
	scrollbar = UIWidgets.create_scrollbar("scrollbar", scenegraph_definition.scrollbar.size, "scroll_area"),

	rarity_display = UIWidgets.create_simple_multi_texture(rarity_display_textures, rarity_display_sizes, 1, 1, {0,0}, "rarity_display"),
	sword_left = UIWidgets.create_simple_texture("frame_detail_sword", "sword_left"),
	sword_right = UIWidgets.create_simple_uv_texture("frame_detail_sword", { {1,0}, {0, 1} }, "sword_right"),

	loading_icon = {
		element = {
			passes = {
				{	pass_type = "rotated_texture",
					style_id = "texture_id",
					texture_id = "texture_id",
					content_check_function = function(content, style)
						return content.active
					end,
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
			texture_id = "loot_loading",
			active = false,
		},
		style = {
			texture_id = {
				angle = 0,
				pivot = { 75, 75 },
				color = {255,255,255,255},
				offset = {0,0,0},
			},
		},
		offset = { 0, 0, 0 },
		scenegraph_id = "loading_icon",
	},
}

function create_button(scenegraph_id, size, frame_name, background_texture, text, font_size, optional_color_name, optional_detail_texture, optional_detail_offset, disable_with_gamepad, skip_side_detail)
	background_texture = background_texture or "button_bg_01"
	local background_texture_settings = UIAtlasHelper.get_atlas_settings_by_texture_name(background_texture)

	local frame_settings = frame_name and UIFrameSettings[frame_name] or UIFrameSettings.button_frame_01
	local frame_width = frame_settings.texture_sizes.corner[1]

	local side_detail_texture = optional_detail_texture or "button_detail_01"
	local side_detail_texture_settings = UIAtlasHelper.get_atlas_settings_by_texture_name(side_detail_texture)
	local side_detail_texture_size = side_detail_texture_settings.size

	local extra_detail_offset_x = nil
	local extra_detail_offset_y = nil

	if optional_detail_offset then
		if type(optional_detail_offset) == "table" then
			extra_detail_offset_x = optional_detail_offset[1]
			extra_detail_offset_y = optional_detail_offset[2]
		else
			extra_detail_offset_x = optional_detail_offset
		end
	end


	return  {
		element = {
			passes = {
				{	pass_type = "hotspot",
					content_id = "button_hotspot",
					style_id = "frame",
				},
				{	pass_type = "texture_frame",
					style_id = "frame",
					texture_id = "frame",
					content_check_function = function(content)
						return content.draw_frame
					end,
				},
				{	pass_type = "texture_uv",
					style_id = "background",
					content_id = "background",
				},
				{	pass_type = "texture",
					style_id = "background_fade",
					texture_id = "background_fade",
				},
				{	pass_type = "texture",
					style_id = "hover_glow",
					texture_id = "hover_glow",
				},
				{	pass_type = "rect",
					style_id = "disabled_rect",
					content_check_function = function(content)
						local button_hotspot = content.button_hotspot
						return button_hotspot.disable_button
					end,
				},
				{	pass_type = "texture_uv",
					style_id = "side_detail_right",
					content_id = "side_detail",
					content_check_function = function(content)
						return not content.skip_side_detail
					end,
				},
				{	pass_type = "texture",
					style_id = "side_detail_left",
					content_id = "side_detail",
					texture_id = "texture_id",
					content_check_function = function(content)
						return not content.skip_side_detail
					end,
				},
				{	pass_type = "text",
					text_id = "title_text",
					style_id = "title_text",
					content_check_function = function(content)
						local button_hotspot = content.button_hotspot
						return not button_hotspot.disable_button 
					end,
				},
				{	pass_type = "text",
					text_id = "title_text",
					style_id = "title_text_disabled",
					content_check_function = function(content)
						local button_hotspot = content.button_hotspot
						return button_hotspot.disable_button 
					end,
				},
				{	pass_type = "text",
					text_id = "title_text",
					style_id = "title_text_shadow",
				},
				{	pass_type = "texture",
					style_id = "glass_top",
					texture_id = "glass",
				},
				{	pass_type = "texture",
					style_id = "glass_bottom",
					texture_id = "glass",
				},
			},
		},
		content = {
			side_detail = {
				uvs = { {1,0}, {0,1} },
				texture_id = side_detail_texture,
				skip_side_detail = skip_side_detail,
			},
			glass = "button_glass_02",
			button_hotspot = {},
			title_text = text or "n/a",
			frame = frame_settings.texture,
			draw_frame = true,

			hover_glow = "button_state_default",
			background_fade = "button_bg_fade",
			background = {
				uvs = { 
					{ 0, 1 - (size[2]/background_texture_settings.size[2]) }, 
					{ size[1]/background_texture_settings.size[1], 1 } 
				},
				texture_id = background_texture,
			},
			disable_with_gamepad = disable_with_gamepad,
		},
		style = {
			background = {
				color = {255,150,150,150},
				offset = {0,0,0},
			},
			background_fade = {
				color = {200,255,255,255},
				offset = { frame_width, frame_width - 2, 2 },
				size = { size[1] - frame_width*2, size[2] - frame_width*2 },
			},
			hover_glow = {
				color = {0,255,255,255},
				offset = { 0, frame_width - 2, 3 },
				size = { size[1], math.min(size[2] - 5, 80) },
			},
			clicked_rect = {
				color = {0,0,0,0},
				offset = {0,0,7},
			},
			disabled_rect = {
				color = {150,20,20,20},
				offset = {0,0,1},
			},
			title_text = {
				dynamic_font_size = true,
				upper_case = true,
				word_wrap = true,
				font_size = font_size or 24,
				font_type = "hell_shark",
				vertical_alignment = "center",
				horizontal_alignment = "center",
				text_color = Colors.get_color_table_with_alpha("font_button_normal", 255),
				default_text_color = Colors.get_color_table_with_alpha("font_button_normal", 255),
				select_text_color = Colors.get_color_table_with_alpha("white", 255),
				size = { size[1] - 40, size[2] },
				offset = {20,0,6},
			},
			title_text_disabled = {
				dynamic_font_size = true,
				upper_case = true,
				word_wrap = true,
				font_size = font_size or 24,
				font_type = "hell_shark",
				vertical_alignment = "center",
				horizontal_alignment = "center",
				text_color = Colors.get_color_table_with_alpha("gray", 255),
				default_text_color = Colors.get_color_table_with_alpha("gray", 255),
				size = { size[1] - 40, size[2] },
				offset = {20,0,6},
			},
			title_text_shadow = {
				dynamic_font_size = true,
				upper_case = true,
				word_wrap = true,
				font_size = font_size or 24,
				font_type = "hell_shark",
				vertical_alignment = "center",
				horizontal_alignment = "center",
				text_color = Colors.get_color_table_with_alpha("black", 255),
				default_text_color = Colors.get_color_table_with_alpha("black", 255),
				size = { size[1] - 40, size[2] },
				offset = {22,-2,5},
			},
			frame = {
				texture_size = frame_settings.texture_size,
				texture_sizes = frame_settings.texture_sizes,
				color = {255,255,255,255},
				offset = { 0, 0, 8},
			},
			glass_top = {
				color = {255,255,255,255},
				offset = { 0, size[2] - (frame_width + 11), 4 },
				size = { size[1], 11 },
			},
			glass_bottom = {
				color = {100,255,255,255},
				offset = { 0, (frame_width - 9), 4 },
				size = { size[1], 11 },
			},
			side_detail_left = {
				color = {255,255,255,255},
				offset = { (extra_detail_offset_x and -extra_detail_offset_x or -9), (size[2]/2) - side_detail_texture_size[2]/2 + (extra_detail_offset_y or 0), 9 },
				size = { side_detail_texture_size[1], side_detail_texture_size[2] },
			},
			side_detail_right = {
				color = {255,255,255,255},
				offset = { (size[1] - side_detail_texture_size[1]) + (extra_detail_offset_x or 9), (size[2]/2) - side_detail_texture_size[2]/2  + (extra_detail_offset_y or 0), 9 },
				size = { side_detail_texture_size[1], side_detail_texture_size[2] },
			},
		},
		scenegraph_id = scenegraph_id,
		offset = {0,0,0},
	}
end

local disable_with_gamepad = false

local crafting_widgets = {
	craft_button =	create_button("craft_button", scenegraph_definition.craft_button.size, nil, nil, "n/a", 32, nil, nil, nil, disable_with_gamepad),
	button_top_edge_left = UIWidgets.create_simple_uv_texture("frame_detail_04", { {0,1}, {1, 0} }, "button_top_edge", nil, nil, nil, nil, disable_with_gamepad),
	button_top_edge_right = UIWidgets.create_simple_uv_texture("frame_detail_04", { {0,1}, {1, 0} }, "button_top_edge", nil, nil, nil, nil, disable_with_gamepad),
	button_top_edge_glow = UIWidgets.create_simple_uv_texture("hero_panel_selection_glow", { {0,1}, {1, 0} }, "button_top_edge_glow", nil, nil, nil, nil, disable_with_gamepad),

	experience_bar_edge = 	UIWidgets.create_simple_texture( "experience_bar_edge_glow", "experience_bar_edge" ),
	experience_bar = 		UIWidgets.create_simple_uv_texture( "experience_bar_fill", { {0,0}, {1,1} }, "experience_bar" ),
}

local info_widgets = {
	info_title = create_title_widget( "info_title", Localize("input_description_information")),
	keyword_divider_top = UIWidgets.create_simple_texture("divider_01_bottom", "keyword_divider_top"),
	keyword_divider_bottom = UIWidgets.create_simple_texture("divider_01_bottom", "keyword_divider_bottom"),
}

local weapon_illusion_base_widgets = {
	illusions_divider = UIWidgets.create_simple_texture("divider_01_bottom", "illusions_divider"),
	illusions_title = UIWidgets.create_simple_text(Localize("inventory_screen_weapon_skins_title"), "illusions_title", nil, nil, illusion_title_style),
	illusions_counter = UIWidgets.create_simple_text(Localize("inventory_screen_weapon_skins_title"), "illusions_title", nil, nil, illusion_counter_style),
	illusions_name = UIWidgets.create_simple_text("", "illusions_name", nil, nil, illusion_name_style),
}

local property_reroll_widgets = {
	info_title = create_title_widget( "info_title", Localize("hero_view_crafting_properties")),
	description_2_divider = UIWidgets.create_simple_texture("divider_01_bottom", "description_2_divider"),
	property_options_title = UIWidgets.create_simple_text( Localize("available_properties"), "property_options_title", nil, nil, property_options_title_style),
}

local trait_reroll_widgets = {	
	info_title = create_title_widget( "info_title", Localize("crafting_recipe_weapon_reroll_traits")),
	description_2_divider = UIWidgets.create_simple_texture("divider_01_bottom", "description_2_divider"),
	property_options_title = UIWidgets.create_simple_text( Localize("avilable_traits"), "property_options_title", nil, nil, property_options_title_style),
}

local upgrade_widgets = {
	info_title = create_title_widget( "info_title", Localize("crafting_recipe_upgrade_item_rarity_common")),

	upgrade_title = UIWidgets.create_simple_text( Localize("next_upgrade_tier"), "upgrade_title", nil, nil, upgrade_title_style),
	upgrade_rarity_name = UIWidgets.create_simple_text(Localize("difficulty_veteran"), "upgrade_rarity_name", nil, nil, upgrade_rarity_name_style),
	upgrade_description_text = UIWidgets.create_simple_text(Localize("description_crafting_upgrade_item_rarity_common"), "upgrade_description_text", nil, nil, description_text_style),
	upgrade_icons = create_simple_centered_textures({"icon_add_property", "icon_add_property"}, {217,217}, "upgrade_icons", 1),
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

				ui_scenegraph.window.local_position[1] = scenegraph_definition.window.position[1] + math.floor(-100 * (1 - anim_progress))
				ui_scenegraph.info_window.local_position[1] = scenegraph_definition.info_window.position[1] + math.floor(100 * (1 - anim_progress))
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
	on_crafting_enter = {
		{
			name = "crafting_fade_out",
			start_progress = 0.0,
			end_progress = 0.3,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
				params.state_render_settings.alpha_multiplier = 1
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_progress = math.easeOutCubic(progress)
				params.state_render_settings.alpha_multiplier = (1 - anim_progress)
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)

			end,
		},	
	},
	on_crafting_exit = {
		{
			name = "crafting_fade_in",
			start_progress = 0.0,
			end_progress = 0.3,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
				params.state_render_settings.alpha_multiplier = 0
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_progress = math.easeOutCubic(progress)
				params.state_render_settings.alpha_multiplier = anim_progress
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)

			end,
		},
	}
}

local generic_input_actions = {
	default = {
		{
			priority = 1,
			input_action = "d_vertical",
			ignore_keybinding = true,
			description_text = "input_description_navigate",
		},
		{
			priority = 2,
			input_action = "d_horizontal",
			ignore_keybinding = true,
			description_text = "input_description_select",
		},
		{
			priority = 3,
			input_action = IS_PS4 and "l2" or "left_trigger",
			ignore_keybinding = true,
			description_text = "input_description_information",
		},
		{
			priority = 4,
			input_action = "back",
			description_text = "input_description_close",
		},
	},
	item_setting = {
		{
			priority = 1,
			input_action = "d_vertical",
			ignore_keybinding = true,
			description_text = "input_description_navigate",
		},
		{
			priority = 2,
			input_action = "d_horizontal",
			ignore_keybinding = true,
			description_text = "input_description_select",
		},
		{
			priority = 3,
			input_action = "refresh",
			description_text = "crafting_recipe_apply_weapon_skin",
		},
		{
			priority = 4,
			input_action = IS_PS4 and "l2" or "left_trigger",
			ignore_keybinding = true,
			description_text = "input_description_information",
		},
		{
			priority = 5,
			input_action = "back",
			description_text = "input_description_close",
		},
	},
	item_properties = {
		{
			priority = 1,
			input_action = "d_vertical",
			ignore_keybinding = true,
			description_text = "input_description_navigate",
		},
		{
			priority = 2,
			input_action = "refresh",
			description_text = "crafting_recipe_weapon_reroll_properties",
		},
		{
			priority = 3,
			input_action = "back",
			description_text = "input_description_close",
		},
	},
	item_trait = {
		{
			priority = 1,
			input_action = "d_vertical",
			ignore_keybinding = true,
			description_text = "input_description_navigate",
		},
		{
			priority = 2,
			input_action = "right_stick",
			ignore_keybinding = true,
			description_text = "input_description_scroll_details",
		},
		{
			priority = 3,
			input_action = "refresh",
			description_text = "crafting_recipe_weapon_reroll_traits",
		},
		{
			priority = 4,
			input_action = "back",
			description_text = "input_description_close",
		},
	},
	item_upgrade = {
		{
			priority = 1,
			input_action = "d_vertical",
			ignore_keybinding = true,
			description_text = "input_description_navigate",
		},
		{
			priority = 2,
			input_action = "refresh",
			description_text = "hero_view_crafting_upgrade",
		},
		{
			priority = 3,
			input_action = "back",
			description_text = "input_description_close",
		},
	},
}

return {
	crafting_widgets = crafting_widgets,
	widgets = widgets,
	preview_widgets = preview_widgets,
	info_widgets = info_widgets,
	weapon_illusion_base_widgets = weapon_illusion_base_widgets,
	trait_reroll_widgets = trait_reroll_widgets,
	property_reroll_widgets = property_reroll_widgets,
	upgrade_widgets = upgrade_widgets,
	scenegraph_definition = scenegraph_definition,
	animation_definitions = animation_definitions,
	create_property_option = create_property_option,
	create_trait_option = create_trait_option,
	create_illusion_button = create_illusion_button,
	background_rect = UIWidgets.create_simple_rect( "screen", { 150, 0, 0, 0 } ),
	generic_input_actions = generic_input_actions,
}
local PLAYER_LIST_SIZE = {620, 160}
local POPUP_ELEMENT_SIZE = {500, 36}
local MUTATOR_SUMMARY_SIZE  = {450, 0}
local BANNER_LEFT_SIZE = { 660, 1080 }
local BANNER_RIGHT_SIZE = { 660, 1080 }
local INPUT_DESCRIPTION_POSITION_X = (BANNER_LEFT_SIZE[1] - BANNER_RIGHT_SIZE[1]) / 2
local banner_color = { 200, 10, 10, 10 }

local scenegraph_definition = {
	root = {
		position = {0,0,UILayer.ingame_player_list},
		size = {1920, 1080},
		is_root = true,
	},
	console_cursor = {
		position = {0,0,-10},
		size = {1920,1080},
		horizontal_alignment = "center",
		vertical_alignment = "center",
		parent = "root",
	},
	screen = {
		position = {0,0,UILayer.ingame_player_list},
		size = {100, 100},
		scale = "fit",
	},
	background = {
		parent = "root",
		position = {0,0,1},
		size = {1920, 1080},
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},
	banner_left = {
		scale = "fit_height",
		position = {0,0,1},
		size = BANNER_LEFT_SIZE,
		horizontal_alignment = "left",
	},
	banner_left_edge = {
		scale = "fit_height",
		position = {BANNER_LEFT_SIZE[1],0,1},
		size = {5,BANNER_LEFT_SIZE[2]},
		horizontal_alignment = "left",
	},
	banner_right = {
		scale = "fit_height",
		position = {0,0,1},
		size = BANNER_RIGHT_SIZE,
		horizontal_alignment = "right",
	},
	banner_right_edge = {
		scale = "fit_height",
		position = {-BANNER_LEFT_SIZE[1],0,1},
		size = {5,BANNER_LEFT_SIZE[2]},
		horizontal_alignment = "right",
	},
	player_list_input_description = {
		parent = "screen",
		position = {INPUT_DESCRIPTION_POSITION_X,50,-1},
		size = {564, 30},
		horizontal_alignment = "center",
		vertical_alignment = "bottom",
	},
	node_info = {
		parent = "banner_right",
		position = {20,-200,1},
		horizontal_alignment = "left",
		vertical_alignment = "top",
		offset = {0,0,0},
	},
	reward_item = {
		parent = "banner_right",
		position = {122,-750,1},
		horizontal_alignment = "left",
		vertical_alignment = "top",
		offset = {0,0,0},
	},
	reward_divider = {
		parent = "banner_right",
		position = {20,-700,1},
		size = {264, 32},
		horizontal_alignment = "left",
		vertical_alignment = "top",
		offset = {0,0,0},	
	},
	loot_objective = {
		parent = "banner_right",
		position = {20,-990,1},
		size = {200, 90},
		horizontal_alignment = "left",
		vertical_alignment = "top",
	},
	player_portrait = {
		parent = "banner_left",
		position = {100 + UISettings.INSIGNIA_OFFSET,-100,10}, 

		size = {0, 0},
		horizontal_alignment = "left",
		vertical_alignment = "top",
	},
	
	player_insignia = {
		parent = "banner_left",
		position = {UISettings.INSIGNIA_OFFSET,-100,10},
		size = {0, 0},
		horizontal_alignment = "left",
		vertical_alignment = "top",
	},
	
	player_career_name = {
		parent = "player_portrait",
		position = {80,-11,1},
		size = {400, 0},
		horizontal_alignment = "left",
		vertical_alignment = "center",
	},
	player_name_divider = {
		parent = "player_portrait",
		position = {80,-5,1},
		size = {450, 4},
		horizontal_alignment = "left",
		vertical_alignment = "center",
	},
	mechanism_type_name = {
		parent = "banner_right",
		position = {20,-140,1},
		horizontal_alignment = "left",
		vertical_alignment = "top",
	},
	mission_type_name = {
		parent = "mechanism_type_name",
		position = {0,-30,1},
		horizontal_alignment = "left",
		vertical_alignment = "top",
	},
	mission_details_divider = {
		parent = "mission_type_name",
		position = {0,-30,1},
		size = {450, 4},
		horizontal_alignment = "left",
		vertical_alignment = "top",
	},
	level_description = {
		parent = "mission_details_divider",
		position = {0,-30,1},
		size = {540, 400},
		horizontal_alignment = "left",
		vertical_alignment = "top",	
	},
	collectibles_name = {
		parent = "banner_right",
		position = {20,-850,1},
		horizontal_alignment = "left",
		vertical_alignment = "top",
	},
	collectibles_divider = {
		parent = "collectibles_name",
		position = {0,-35,1},
		size = {450, 4},
		horizontal_alignment = "left",
		vertical_alignment = "top",
	},
	player_hero_name = {
		parent = "player_portrait",
		position = {80,-7,1},
		size = {500, 0},
		horizontal_alignment = "left",
		vertical_alignment = "center",
	},
	player_passive_icon = {
		parent = "banner_left",
		position = {350,-20 - 170,1},
		size = {50, 50},
		horizontal_alignment = "left",
		vertical_alignment = "top",
	},
	player_passive_name = {
		parent = "player_passive_icon",
		position = {60,0,1},
		size = {500, 30},
		horizontal_alignment = "left",
		vertical_alignment = "top",
	},
	player_passive_title = {
		parent = "player_passive_name",
		position = {0,-30,1},
		size = {500, 30},
		horizontal_alignment = "left",
		vertical_alignment = "top",
	},
	player_passive_description = {
		parent = "player_passive_icon",
		position = {0,-60,1},
		size = {300, 100},
		horizontal_alignment = "left",
		vertical_alignment = "top",
	},
	player_ability_icon = {
		parent = "banner_left",
		position = {20,-20 - 170,1},
		size = {50, 50},
		horizontal_alignment = "left",
		vertical_alignment = "top",
	},
	player_ability_name = {
		parent = "player_ability_icon",
		position = {60,0,1},
		size = {500, 30},
		horizontal_alignment = "left",
		vertical_alignment = "top",
	},
	player_ability_title = {
		parent = "player_ability_name",
		position = {0,-30,1},
		size = {500, 30},
		horizontal_alignment = "left",
		vertical_alignment = "top",
	},
	player_ability_description = {
		parent = "player_ability_icon",
		position = {0,-60,1},
		size = {300, 100},
		horizontal_alignment = "left",
		vertical_alignment = "top",
	},
	game_level = {
		parent = "banner_right",
		position = {-25,-20,5},
		size = {500, 30},
		horizontal_alignment = "right",
		vertical_alignment = "top",
	},
	game_difficulty = {
		parent = "game_level",
		position = {0,-30,5},
		size = {500, 30},
		horizontal_alignment = "right",
		vertical_alignment = "top",
	},
	mutator_summary1 = {
		parent = "banner_right",
		position = { 20, -200, 1 },
		size = MUTATOR_SUMMARY_SIZE,
		horizontal_alignment = "left",
		vertical_alignment = "top",
	},
	mutator_summary2 = {
		parent = "mutator_summary1",
		position = { 0, -100, 1 },
		size = MUTATOR_SUMMARY_SIZE,
		horizontal_alignment = "left",
		vertical_alignment = "top",
	},
	mutator_summary3 = {
		parent = "mutator_summary2",
		position = { 0, -100, 1 },
		size = MUTATOR_SUMMARY_SIZE,
		horizontal_alignment = "left",
		vertical_alignment = "top",
	},
	mutator_summary4 = {
		parent = "mutator_summary3",
		position = { 0, -100, 1 },
		size = MUTATOR_SUMMARY_SIZE,
		horizontal_alignment = "left",
		vertical_alignment = "top",
	},
	mutator_summary5 = {
		parent = "mutator_summary4",
		position = { 0, -100, 1 },
		size = MUTATOR_SUMMARY_SIZE,
		horizontal_alignment = "left",
		vertical_alignment = "top",
	},
	mutator_summary6 = {
		parent = "mutator_summary5",
		position = { 0, -100, 1 },
		size = MUTATOR_SUMMARY_SIZE,
		horizontal_alignment = "left",
		vertical_alignment = "top",
	},
	weave_objective_header = {
		parent = "mutator_summary1",
		position = { 0, -200, 1 },
		size = MUTATOR_SUMMARY_SIZE,
		horizontal_alignment = "left",
		vertical_alignment = "top",
	},
	weave_objective_divider = {
		parent = "weave_objective_header",
		position = { 0, -35, 1 },
		size = {450, 4},
		horizontal_alignment = "left",
		vertical_alignment = "top",
	},
	weave_main_objective = {
		parent = "weave_objective_divider",
		position = { 0, -20, 1 },
		size = {450, 300},
		horizontal_alignment = "left",
		vertical_alignment = "top",	
	},
	weave_sub_objective = {
		parent = "weave_main_objective",
		position = { 0, -50, 1 },
		size = {450, 300},
		horizontal_alignment = "left",
		vertical_alignment = "top",		
	},
	player_list = {
		parent = "screen",
		position = { 0, -370, 1 },
		offset = { 20, 0, 0},
		size = { PLAYER_LIST_SIZE[1], PLAYER_LIST_SIZE[2] },
		horizontal_alignment = "left",
		vertical_alignment = "top",
	},
	player_list_portrait = {
		parent = "player_list",
		position = {80 + UISettings.INSIGNIA_OFFSET,-7,1}, 

		size = { 0, 0 },
		horizontal_alignment = "left",
		vertical_alignment = "center",
	},
	
	player_list_insignia = {
		parent = "player_list",
		position = { 35,-7,10},
		size = { 0, 0 },
		horizontal_alignment = "left",
		vertical_alignment = "center",
	},
	
	popup = {
		parent = "background",
		position = {0, -200, 10},
		size = {POPUP_ELEMENT_SIZE[1], POPUP_ELEMENT_SIZE[2]},
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},
	private_checkbox = {
		parent = "game_difficulty",
		horizontal_alignment = "right",
		vertical_alignment = "top",
		size = { 250, 40 },
		position = { 0, -35, 1 }
	},
	item_tooltip = {
		parent = "player_list",
		vertical_alignment = "bottom",
		horizontal_alignment = "right",
		position = { 450, 0, 1 },
		offset = {0, -5, 0},
		size = {400, 0},
	},
	reward_item_tooltip = {
		parent = "banner_right",
		vertical_alignment = "top",
		horizontal_alignment = "right",
		position = { 0, -780, 1 },
		offset = {-80, 0, 0},
		size = {400, 0},	
	},
	talent_tooltip = {
		parent = "player_list",
		vertical_alignment = "bottom",
		horizontal_alignment = "right",
		position = { 450, 0, 1 },
		offset = {0, -5, 0},
		size = {400, 0},
	},
}








local function create_vertical_edge_divider(scenegraph_id, size)
	local scenegraph_definition = scenegraph_definition[scenegraph_id]
	local horizontal_alignment = scenegraph_definition.horizontal_alignment == "right" and "left" or "right"
	local offset_multiplier = horizontal_alignment == "left" and -1 or 1

	local widget = {
		element = {
			passes = {
				{	pass_type = "tiled_texture",
					style_id = "edge",
					texture_id = "edge",
				},
				{	pass_type = "texture",
					style_id = "edge_holder_top",
					texture_id = "edge_holder_top",
				},
				{	pass_type = "texture",
					style_id = "edge_holder_bottom",
					texture_id = "edge_holder_bottom",
				},
			},
		},
		content = {
			edge_holder_top = "menu_frame_09_divider_top",
			edge_holder_bottom = "menu_frame_09_divider_bottom",
			edge = "menu_frame_09_divider_vertical",
		},
		style = {
			edge = {
				texture_size = { size[1], size[2] },
				color = {255,255,255,255},
				offset = { 5 * offset_multiplier, 0, 6 },
				texture_tiling_size = { 5, size[2] },
				horizontal_alignment = horizontal_alignment,
			},
			edge_holder_top = {
				color = {255,255,255,255},
				offset = { 11 * offset_multiplier, 0, 10 },
				texture_size = { 17, 9 },
				horizontal_alignment = horizontal_alignment,
				vertical_alignment = "top",
			},
			edge_holder_bottom = {
				color = {255,255,255,255},
				offset = { 11 * offset_multiplier, 0, 10 },
				texture_size = { 17, 9 },
				horizontal_alignment = horizontal_alignment,
				vertical_alignment = "bottom"
			},
		},
		scenegraph_id = scenegraph_id,
		offset = {0,0,0},
	}

	return widget
end

local function create_loot_widget(texture, text, scale)
	local texture_settings = UIAtlasHelper.get_atlas_settings_by_texture_name(texture)
	local texture_size = texture_settings.size
	scale = scale or 1

	return {
		element = {
			passes = {
				{	pass_type = "text",
					text_id = "text",
					style_id = "text",
				},
				{	pass_type = "text",
					text_id = "text",
					style_id = "text_shadow",
				},
				{	pass_type = "text",
					text_id = "counter_text",
					style_id = "counter_text",
					content_check_function = function(content)
						return content.amount > 0
					end,
				},
				{	pass_type = "text",
					text_id = "counter_text",
					style_id = "counter_text_disabled",
					content_check_function = function(content)
						return content.amount == 0
					end,
				},
				{	pass_type = "text",
					text_id = "counter_text",
					style_id = "counter_text_shadow",
				},
				{	pass_type = "texture",
					texture_id = "icon",
					style_id = "icon",
					content_check_function = function(content)
						return content.amount > 0
					end,
				},
				{	pass_type = "texture",
					texture_id = "icon", 
					style_id = "background_icon",
				},
				{	pass_type = "texture",
					texture_id = "glow_icon",
					style_id = "glow_icon",
				},
			},
		},
		content = {
			counter_text = "x9",
			text = text or "n/a",
			icon = texture,
			glow_icon = texture .. "_glow",
			amount = 0,
		},
		style = {
			text = {
				font_size = 32,
				font_type = "hell_shark_header",
				vertical_alignment = "bottom",
				horizontal_alignment = "left",
				text_color 	= Colors.get_table("font_title"),
				offset = {scale*texture_size[1],scale*texture_size[2]-50,1},
			},
			text_shadow = {
				font_size = 32,
				font_type = "hell_shark_header",
				vertical_alignment = "bottom",
				horizontal_alignment = "left",
				text_color 	= Colors.get_table("black"),
				offset = {scale*texture_size[1] + 1,scale*texture_size[2]-50 - 1,0},
			},
			counter_text = {
				font_size = 32,
				font_type = "hell_shark_header",
				vertical_alignment = "top",
				horizontal_alignment = "left",
				text_color 	= Colors.get_table("font_default"),
				offset = {scale*texture_size[1],-40,1},
			},
			counter_text_disabled = {
				font_size = 32,
				font_type = "hell_shark_header",
				vertical_alignment = "top",
				horizontal_alignment = "left",
				text_color 	= {255,130,130,130},
				offset = {scale*texture_size[1],-40,1},
			},
			counter_text_shadow = {
				font_size = 32,
				font_type = "hell_shark_header",
				vertical_alignment = "top",
				horizontal_alignment = "left",
				text_color 	= Colors.get_table("black"),
				offset = {scale*texture_size[1] + 1,-40 - 1,0},
			},
			icon = {
				color = {255,255,255,255},
				offset = {0,0,1},
				texture_size = {scale*texture_size[1], scale*texture_size[2]},
				horizontal_alignment = "left",
				vertical_alignment = "top",
			},
			background_icon = {
				color = {255,0,0,0},
				offset = {0,0,0},
				texture_size = {scale*texture_size[1], scale*texture_size[2]},
				horizontal_alignment = "left",
				vertical_alignment = "top",
			},
			glow_icon = {
				color = {255,255,255,255},
				offset = {0,0,2},
				texture_size = {scale*texture_size[1], scale*texture_size[2]},
				horizontal_alignment = "left",
				vertical_alignment = "top",
			},
		},
		scenegraph_id = "loot_objective",
		offset = { 0, 0, 0 },
	}
end

local function create_node_info_widget()
	return  {
		element = {
			passes = {
				{
					pass_type = "texture",
					style_id = "divider",
					texture_id = "divider_id",
				},
				{
					pass_type = "text",
					style_id = "text",
					text_id = "text_id",
				},
				{
					pass_type = "text",
					style_id = "text_shadow",
					text_id = "text_id",
				},
				{
					pass_type = "auto_layout",
					style_id = "node_info",
					content_id = "node_info",
					sub_passes = {
						{
							pass_type = "auto_layout",
							style_id = "curse_section",
							content_check_function = function(content)
								return content.curse_text ~= ""
							end,
							sub_passes = {
								{
									pass_type = "texture",
									style_id = "curse_icon",
									texture_id = "curse_icon",
								},
								{
									pass_type = "text",
									style_id = "curse_text",
									text_id = "curse_text",
								},
							}
						},
						{
							pass_type = "auto_layout",
							style_id = "breed_section",
							content_check_function = function(content)
								return content.breed_text ~= ""
							end,
							sub_passes = {
								{
									pass_type = "texture",
									style_id = "breed_icon",
									texture_id = "breed_icon",
								},
								{
									pass_type = "text",
									style_id = "breed_text",
									text_id = "breed_text",
								},
							}
						},
						{
							pass_type = "auto_layout",
							style_id = "minor_modifier_section",
							content_id = "minor_modifier_1_section",
							content_check_function = function(content)
								return content.text ~= ""
							end,
							sub_passes = {
								{
									pass_type = "texture",
									style_id = "icon",
									texture_id = "icon",
								},
								{
									pass_type = "text",
									style_id = "text",
									text_id = "text",
								},
							}
						},
						{
							pass_type = "auto_layout",
							style_id = "minor_modifier_section",
							content_id = "minor_modifier_2_section",
							content_check_function = function(content)
								return content.text ~= ""
							end,
							sub_passes = {
								{
									pass_type = "texture",
									style_id = "icon",
									texture_id = "icon",
								},
								{
									pass_type = "text",
									style_id = "text",
									text_id = "text",
								},
							}
						},
						{
							pass_type = "auto_layout",
							style_id = "minor_modifier_section",
							content_id = "minor_modifier_3_section",
							content_check_function = function(content)
								return content.text ~= ""
							end,
							sub_passes = {
								{
									pass_type = "texture",
									style_id = "icon",
									texture_id = "icon",
								},
								{
									pass_type = "text",
									style_id = "text",
									text_id = "text",
								},
							}
						},
						{
							pass_type = "auto_layout",
							style_id = "terror_event_power_up_section",
							content_check_function = function(content)
								return content.terror_event_power_up_text ~= ""
							end,
							sub_passes = {
								{
									pass_type = "texture",
									style_id = "terror_event_power_up_icon",
									texture_id = "terror_event_power_up_icon",
								},
								{
									pass_type = "text",
									style_id = "terror_event_power_up_text",
									text_id = "terror_event_power_up_text",
								},
							}
						},
					},
				},
			},
		},
		content = {
			text_id = Utf8.upper(Localize("hero_view_prestige_information")),
			divider_id = "infoslate_frame_02_horizontal",
			node_info = {
				curse_text = "curse_text",
				curse_icon = "deus_icons_map_khorne",
				minor_modifier_1_section = {
					text = "minor_modifier_text",
					icon = "trinket_increase_grenade_radius",
				},
				minor_modifier_2_section = {
					text = "minor_modifier_text",
					icon = "trinket_increase_grenade_radius",
				},
				minor_modifier_3_section = {
					text = "minor_modifier_text",
					icon = "trinket_increase_grenade_radius",
				},
				breed_text = "breed_text",
				breed_icon = "mutator_icon_elite_run",
				terror_event_power_up_text = "terror_event_power_up_text",
				terror_event_power_up_icon = "mutator_icon_elite_run",
			}
		},
		style = {
			divider = {
				texture_size = {450, 4},
				horizontal_alignment = "left",
				vertical_alignment = "top",
				offset = {0,-30,0},
			},
			text = {
				font_size = 26,
				font_type = "hell_shark_header",
				vertical_alignment = "top",
				horizontal_alignment = "left",
				text_color 	= Colors.get_color_table_with_alpha("font_title", 255),
				offset = {0,0,1},
			},
			text_shadow = {
				font_size = 26,
				font_type = "hell_shark_header",
				vertical_alignment = "top",
				horizontal_alignment = "left",
				text_color 	= Colors.get_color_table_with_alpha("black", 255),
				offset = {2,-2,0},
			},

			node_info = {
				layout_delta_x = 0,
				layout_delta_y = -1,
				vertical_alignment = "top",
				horizontal_alignment = "left",
				offset = {10, -50, 0},
				curse_section = {
					layout_delta_x = 1,
					layout_delta_y = 0,
					dynamic_size = true,
					curse_icon = {
						texture_size = { 40, 40 },
						vertical_alignment = "center",
						horizontal_alignment = "left",
						color = {255, 255, 255, 255},
						height_margin = 0,
						layout_left_padding = 4,
						layout_right_padding = 4,
						offset = {0,0,0},
						size = {40, 40}
					},
					curse_text = {
						dynamic_width = true,
						word_wrap = false,
						font_size = 20,
						localize = false,
						font_type = "hell_shark",
						vertical_alignment = "center",
						horizontal_alignment = "left",
						text_color = Colors.get_color_table_with_alpha("font_default", 255),
						offset = {0,0,0},
						size = {250, 30},
					},
				},
				minor_modifier_section = {
					layout_delta_x = 1,
					layout_delta_y = 0,
					dynamic_size = true,
					icon = {
						texture_size = { 40, 40 },
						vertical_alignment = "center",
						horizontal_alignment = "left",
						color = {255, 255, 255, 255},
						height_margin = 0,
						layout_left_padding = 4,
						layout_right_padding = 4,
						offset = {0,0,0},
						size = {40, 40}
					},
					text = {
						dynamic_width = true,
						word_wrap = false,
						font_size = 20,
						localize = false,
						font_type = "hell_shark",
						vertical_alignment = "center",
						horizontal_alignment = "left",
						text_color = Colors.get_color_table_with_alpha("font_default", 255),
						offset = {0,0,0},
						size = {250, 30},
					},
				},
				breed_section = {
					layout_delta_x = 1,
					layout_delta_y = 0,
					dynamic_size = true,
					breed_icon = {
						texture_size = { 40, 40 },
						vertical_alignment = "center",
						horizontal_alignment = "left",
						color = {255, 255, 255, 255},
						height_margin = 0,
						layout_left_padding = 4,
						layout_right_padding = 4,
						offset = {0,0,0},
						size = {40, 40}
					},
					breed_text = {
						dynamic_width = true,
						word_wrap = false,
						font_size = 20,
						localize = false,
						font_type = "hell_shark",
						vertical_alignment = "center",
						horizontal_alignment = "left",
						text_color = Colors.get_color_table_with_alpha("font_default", 255),
						offset = {0,0,0},
						size = {250, 30},
					},
				},
				terror_event_power_up_section = {
					layout_delta_x = 1,
					layout_delta_y = 0,
					dynamic_size = true,
					terror_event_power_up_icon = {
						texture_size = { 40, 40 },
						vertical_alignment = "center",
						horizontal_alignment = "left",
						color = {255, 255, 255, 255},
						height_margin = 0,
						layout_left_padding = 4,
						layout_right_padding = 4,
						offset = {0,0,0},
						size = {40, 40}
					},
					terror_event_power_up_text = {
						dynamic_width = true,
						word_wrap = false,
						font_size = 20,
						localize = false,
						font_type = "hell_shark",
						vertical_alignment = "center",
						horizontal_alignment = "left",
						text_color = Colors.get_color_table_with_alpha("font_default", 255),
						offset = {0,0,0},
						size = {250, 30},
					},
				},
			}
		},
		scenegraph_id = "node_info",
		offset = {0,0,0},
	}
end

local function create_weave_sub_objective_widget(scenegraph_id, size)
	return  {
		element = {
			passes = {
				{	pass_type = "texture",
					style_id = "background",
					texture_id = "background",
				},
				{	pass_type = "texture",
					style_id = "icon",
					texture_id = "icon",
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
			title_text = "title_text",
			text = "-",
			icon = "trial_gem",
			background = "chest_upgrade_fill_glow",
		},
		style = {
			background = {
				color = {0,255,255,255},
				offset = {0,0,0},
			},
			icon = {
				texture_size = { 49, 44 },
				horizontal_alignment = "left",
				vertical_alignment = "top",
				color = Colors.get_color_table_with_alpha("white", 255),
				default_offset = {-25,-2,1},
				offset = {0,0,1},
			},
			title_text = {
				dynamic_font_size = true,
				size = { size[1] - 50, size[2] },
				localize = true,
				font_size = 26,
				word_wrap = true,
				font_type = "hell_shark_header",
				vertical_alignment = "top",
				horizontal_alignment = "left",
				text_color = Colors.get_color_table_with_alpha("font_button_normal", 255),
				offset = {0, 0, 2 },
			},
			title_text_shadow = {
				dynamic_font_size = true,
				size = { size[1] - 50, size[2] },
				localize = true,
				font_size = 26,
				word_wrap = true,
				font_type = "hell_shark_header",
				vertical_alignment = "top",
				horizontal_alignment = "left",
				text_color = Colors.get_color_table_with_alpha("black", 255),
				offset = {2, -2, 1 },
			},
			text = {
				dynamic_font_size_word_wrap = true,
				localize = true,
				font_size = 26,
				word_wrap = true,
				font_type = "hell_shark_header",
				vertical_alignment = "top",
				horizontal_alignment = "left",
				text_color = Colors.get_color_table_with_alpha("font_default", 255),
				offset = {0, -30, 2 },
			},
			text_shadow = {
				dynamic_font_size_word_wrap = true,
				localize = true,
				font_size = 26,
				word_wrap = true,
				font_type = "hell_shark_header",
				vertical_alignment = "top",
				horizontal_alignment = "left",
				text_color = Colors.get_color_table_with_alpha("black", 255),
				offset = {2, -(30+2), 1 },
			},
		},
		offset = {50,0,0},
		scenegraph_id = scenegraph_id,
	}
end

local function create_description_text(text, scenegraph_id)
	local definition = {
		element = {
			passes = {
				{
					pass_type = "text",
					text_id = "description_text",
					style_id = "description_text",
					content_check_function = function(content)
						return content.text ~= ""
					end,
				},
				{
					pass_type = "text",
					text_id = "text",
					style_id = "level_description_text",
				},
				{
					pass_type = "text",
					text_id = "text",
					style_id = "level_description_text_shadow",
				}
			},
		},
		content = {
			text = text,
			description_text = Localize("lb_mission"),
		},
		style = {
			description_text = {
				font_size = 28,
				font_type = "hell_shark_header",
				vertical_alignment = "top",
				horizontal_alignment = "left",
				text_color 	= Colors.get_table("font_title"),
				offset = {0,0,1},
			},
			level_description_text = {
				word_wrap = true,
				dynamic_font_size_word_wrap = true,
				area_size = { 620, 220},
				font_size = 24,
				font_type = "hell_shark",
				vertical_alignment = "top",
				horizontal_alignment = "left",
				text_color 	= Colors.get_table("white"),
				offset = {0,-30,1},
			},
			level_description_text_shadow = {
				word_wrap = true,
				dynamic_font_size_word_wrap = true,
				area_size = { 620, 220},
				font_size = 24,
				font_type = "hell_shark",
				vertical_alignment = "top",
				horizontal_alignment = "left",
				text_color 	= Colors.get_table("black"),
				offset = {2,-30 - 2,0},
			},
		},
		scenegraph_id = scenegraph_id,
		offset = {0,0,0},
	}

	return definition
end

local function create_reward_item(offset_x, item)
	local icon_size = {60, 60}
	local definition = {
		element = {
			passes = {
				{
					pass_type = "hotspot",
					content_id = "hotspot",
					style_id = "icon",
				},
				{
					pass_type = "texture",
					style_id = "icon",
					texture_id = "icon_id",
				},
				{ 	pass_type = "item_tooltip",
					item_id = "item",
					scenegraph_id = "reward_item_tooltip",
					content_check_function = function(content)
						return content.hotspot.is_hover and content.item
					end,
				},
			},
		},
		content = {
			hotspot = {},
			icon_id = item.data.inventory_icon,
			item = item,
		},
		style = {
			icon = {
				texture_size = icon_size,
				area_size = icon_size,
				vertical_alignment = "top",
				horizontal_alignment = "left",
				offset = {0,0,0},
			},
		},
		offset = {offset_x,0,0},
		scenegraph_id = "reward_item",
	}

	UIWidgets.append_item_frame_pass("frame_id", definition.element.passes, definition.content, definition.style, icon_size, {0, 0, 1}, false, nil, {horizontal_alignment="left",vertical_alignment="top"}, nil, nil)

	return definition
end

local function player_widget_definition(index)
	local scenegraph_id = "player_list"
	local size = scenegraph_definition[scenegraph_id].size
	local frame_settings = UIFrameSettings.menu_frame_09

	local background_texture = "talent_tree_bg_01"
	local background_texture_settings = UIAtlasHelper.get_atlas_settings_by_texture_name(background_texture)

	local insignia_offset = 0
	insignia_offset = UISettings.INSIGNIA_OFFSET 

	local definition = {
		element = {
			passes = {
				{	pass_type = "texture_frame",
					texture_id = "frame",
					style_id = "frame",
				},
				{	pass_type = "texture_uv",
					content_id = "background",
					style_id = "background",
				},
				{	pass_type = "texture",
					texture_id = "host_texture",
					style_id = "host_texture",
					content_check_function = function(content)
						return content.show_host
					end,
				},
				
				
				
				
				
				
				
				
				
				
				
				
				
				{	pass_type = "texture",
					texture_id = "ping_texture",
					style_id = "ping_texture",
					content_check_function = function(content)
						return content.show_ping
					end,
				},
				{	pass_type = "text",
					text_id = "ping_text",
					style_id = "ping_text",
					content_check_function = function(content, style)
						return content.show_ping and Application.user_setting("show_numerical_latency")
					end,
				},

				
				{	pass_type = "text",
					text_id = "build_private_text",
					style_id = "build_private_text",
					content_check_function = function(content, style)
						return not content.is_build_visible
					end,
				},

				
				{	pass_type = "rect",
					texture_id = "chat_button_texture",
					style_id = "chat_button_background",
				},
				{	pass_type = "texture",
					style_id = "chat_button_frame",
					texture_id = "button_frame",
				},
				{	pass_type = "texture",
					texture_id = "chat_button_texture",
					style_id = "chat_button_hotspot",
					content_change_function = function(content, style)
						style.color[1] = content.show_chat_button and 255 or 60
					end
				},
				{	pass_type = "texture",
					texture_id = "disabled_texture",
					style_id = "chat_button_disabled",
					content_check_function = function(content)
						return content.show_chat_button and content.chat_button_hotspot.is_selected
					end,
				},
				{	pass_type = "hotspot",
					content_id = "chat_button_hotspot",
					style_id = "chat_button_hotspot",
					content_check_function = function(content)
						return not content.disable_button
					end,
				},
				{	pass_type = "tooltip_text",
					text_id = "chat_tooltip_text_mute",
					style_id = "tooltip_text",
					content_check_function = function(content)
						return content.show_chat_button and not content.chat_button_hotspot.is_selected and content.chat_button_hotspot.is_hover
					end,
				},
				{	pass_type = "tooltip_text",
					text_id = "chat_tooltip_text_unmute",
					style_id = "tooltip_text",
					content_check_function = function(content)
						return content.show_chat_button and content.chat_button_hotspot.is_selected and content.chat_button_hotspot.is_hover
					end,
				},
				
				
				{	pass_type = "rect",
					texture_id = "voice_button_texture",
					style_id = "voice_button_background",
				},
				{	pass_type = "texture",
					style_id = "voice_chat_button_frame",
					texture_id = "button_frame",
				},
				{	pass_type = "texture",
					texture_id = "voice_button_texture",
					style_id = "voice_button_hotspot",
					content_change_function = function(content, style)
						style.color[1] = content.show_voice_button and 255 or 60
					end,
				},
				{	pass_type = "texture",
					texture_id = "disabled_texture",
					style_id = "voice_button_disabled",
					content_check_function = function(content)
						return content.show_voice_button and content.voice_button_hotspot.is_selected
					end,
				},
				{	pass_type = "hotspot",
					content_id = "voice_button_hotspot",
					style_id = "voice_button_hotspot",
					content_check_function = function(content)
						return not content.disable_button
					end,
				},
				{	pass_type = "tooltip_text",
					text_id = "voice_tooltip_text_mute",
					style_id = "tooltip_text",
					content_check_function = function(content)
						return content.show_voice_button and not content.voice_button_hotspot.is_selected and content.voice_button_hotspot.is_hover
					end,
				},
				{	pass_type = "tooltip_text",
					text_id = "voice_tooltip_text_unmute",
					style_id = "tooltip_text",
					content_check_function = function(content)
						return content.show_voice_button and content.voice_button_hotspot.is_selected and content.voice_button_hotspot.is_hover
					end,
				},

				
				{	pass_type = "rect",
					texture_id = "kick_button_texture",
					style_id = "kick_button_background",
				},
				{	pass_type = "texture",
					style_id = "kick_button_frame",
					texture_id = "button_frame",
				},
				{	pass_type = "texture",
					texture_id = "kick_button_texture",
					style_id = "kick_button_hotspot",
					content_change_function = function(content, style)
						style.color[1] = content.show_kick_button and 255 or 60
					end,
				},
				{	pass_type = "hotspot",
					content_id = "kick_button_hotspot",
					style_id = "kick_button_hotspot",
					content_check_function = function(content)
						return not content.disable_button
					end,
				},
				{	pass_type = "tooltip_text",
					text_id = "kick_tooltip_text",
					style_id = "tooltip_text",
					content_check_function = function(content)
						return content.show_kick_button and content.kick_button_hotspot.is_hover
					end,
				},
				
				
				{	pass_type = "rect",
					texture_id = "profile_button_texture",
					style_id = "profile_button_background",
				},
				{	pass_type = "texture",
					style_id = "profile_button_frame",
					texture_id = "button_frame",
				},
				{	pass_type = "texture",
					texture_id = "profile_button_texture",
					style_id = "profile_button_hotspot",
					content_change_function = function(content, style)
						style.color[1] = content.show_profile_button and 255 or 60
					end,
				},
				{	pass_type = "hotspot",
					content_id = "profile_button_hotspot",
					style_id = "profile_button_hotspot",
					content_check_function = function(content)
						return not content.disable_button
					end,
				},
				{	pass_type = "tooltip_text",
					text_id = "profile_tooltip_text",
					style_id = "tooltip_text",
					content_check_function = function(content)
						return content.show_profile_button and content.profile_button_hotspot.is_hover
					end,
				},

				{	pass_type = "text",
					text_id = "name",
					style_id = "name",
					content_check_function = function(content, style)
						if content.button_hotspot.is_selected or content.controller_button_hotspot.is_hover then
							style.text_color = style.hover_color
						else
							style.text_color = style.color
						end
						return true
					end,
				},
				{	pass_type = "text",
					text_id = "name",
					style_id = "name_shadow",
				},
				{	pass_type = "text",
					text_id = "hero",
					style_id = "hero",
					content_check_function = function(content, style)
						if content.button_hotspot.is_selected or content.controller_button_hotspot.is_hover then
							style.text_color = style.hover_color
						else
							style.text_color = style.color
						end
						return true
					end,
				},
				{	pass_type = "text",
					text_id = "hero",
					style_id = "hero_shadow",
				},
				{	pass_type = "rect",
					style_id = "hp_bar_bg",
				},
				{	pass_type = "texture_uv",
					content_id = "hp_bar_fg_start",
					style_id = "hp_bar_fg_start",
				},
				{	pass_type = "texture_uv",
					content_id = "hp_bar_fg_middle",
					style_id = "hp_bar_fg_middle",
				},
				{	pass_type = "texture_uv",
					content_id = "hp_bar_fg_end",
					style_id = "hp_bar_fg_end",
				},
				{	pass_type = "gradient_mask_texture",
					texture_id = "texture_id",
					content_id = "health_bar",
					style_id = "health_bar",
				},
				{	pass_type = "gradient_mask_texture",
					texture_id = "texture_id",
					content_id = "total_health_bar",
					style_id = "total_health_bar",
				},
				{	pass_type = "texture_uv",
					content_id = "ability_bar",
					style_id = "ability_bar",
					content_change_function = function( content, style )
						local ability_progress = content.bar_value

						local size = style.texture_size
						local uvs = content.uvs

						local bar_length = style.full_size[1]

						uvs[2][2] = ability_progress
						size[1] = (bar_length*ability_progress)
					end,
				},

				{	pass_type = "texture_uv",
					content_id = "grimoire_bar",
					style_id = "grimoire_bar",
					content_change_function = function( content, style )
						style.texture_size[1] = (200 - insignia_offset) * style.grimoire_debuff
						content.uvs[1][1] = 1.0 - style.grimoire_debuff
					end,
				},
				{	pass_type = "texture",
					texture_id = "grimoire_debuff_divider",
					style_id = "grimoire_debuff_divider",
					content_change_function = function( content, style )
						local grimoire_debuff = style.grimoire_debuff
						local offset = style.offset
						offset[1] = style.base_offset[1] - (200 - insignia_offset) * grimoire_debuff
					end,
				},

				
				{	pass_type = "texture",
					style_id = "slot_melee",
					texture_id = "slot_melee",
					content_check_function = function(content)
						return content.slot_melee
					end
				},
				{	pass_type = "hotspot",
					style_id = "slot_melee",
					content_id = "slot_melee_hotspot",
					content_check_function = function(content)
						return content.parent.slot_melee
					end
				},
				{	pass_type = "texture",
					style_id = "slot_melee_frame",
					texture_id = "slot_melee_frame",
					content_check_function = function(content)
						return content.slot_melee
					end
				},
				{	pass_type = "texture",
					style_id = "slot_melee_rarity_texture",
					texture_id = "slot_melee_rarity_texture",
					content_check_function = function(content)
						return content.slot_melee
					end
				},

				
				{	pass_type = "texture",
					style_id = "slot_ranged",
					texture_id = "slot_ranged",
					content_check_function = function(content)
						return content.slot_ranged
					end
				},
				{	pass_type = "hotspot",
					style_id = "slot_ranged",
					content_id = "slot_ranged_hotspot",
					content_check_function = function(content)
						return content.parent.slot_ranged
					end
				},
				{	pass_type = "texture",
					style_id = "slot_ranged_frame",
					texture_id = "slot_ranged_frame",
					content_check_function = function(content)
						return content.slot_ranged
					end
				},
				{	pass_type = "texture",
					style_id = "slot_ranged_rarity_texture",
					texture_id = "slot_ranged_rarity_texture",
					content_check_function = function(content)
						return content.slot_ranged
					end
				},

				
				{	pass_type = "texture",
					style_id = "slot_necklace",
					texture_id = "slot_necklace",
					content_check_function = function(content)
						return content.slot_necklace
					end
				},
				{	pass_type = "hotspot",
					style_id = "slot_necklace",
					content_id = "slot_necklace_hotspot",
					content_check_function = function(content)
						return content.parent.slot_necklace
					end
				},
				{	pass_type = "texture",
					style_id = "slot_necklace_frame",
					texture_id = "slot_necklace_frame",
					content_check_function = function(content)
						return content.slot_necklace
					end
				},
				{	pass_type = "texture",
					style_id = "slot_necklace_rarity_texture",
					texture_id = "slot_necklace_rarity_texture",
					content_check_function = function(content)
						return content.slot_necklace
					end
				},

				
				{	pass_type = "texture",
					style_id = "slot_ring",
					texture_id = "slot_ring",
					content_check_function = function(content)
						return content.slot_ring
					end
				},
				{	pass_type = "hotspot",
					style_id = "slot_ring",
					content_id = "slot_ring_hotspot",
					content_check_function = function(content)
						return content.parent.slot_ring
					end
				},
				{	pass_type = "texture",
					style_id = "slot_ring_frame",
					texture_id = "slot_ring_frame",
					content_check_function = function(content)
						return content.slot_ring
					end
				},
				{	pass_type = "texture",
					style_id = "slot_ring_rarity_texture",
					texture_id = "slot_ring_rarity_texture",
					content_check_function = function(content)
						return content.slot_ring
					end
				},

				
				{	pass_type = "texture",
					style_id = "slot_trinket_1",
					texture_id = "slot_trinket_1",
					content_check_function = function(content)
						return content.slot_trinket_1
					end
				},
				{	pass_type = "hotspot",
					style_id = "slot_trinket_1",
					content_id = "slot_trinket_1_hotspot",
					content_check_function = function(content)
						return content.parent.slot_trinket_1
					end
				},
				{	pass_type = "texture",
					style_id = "slot_trinket_1_frame",
					texture_id = "slot_trinket_1_frame",
					content_check_function = function(content)
						return content.slot_trinket_1
					end
				},
				{	pass_type = "texture",
					style_id = "slot_trinket_1_rarity_texture",
					texture_id = "slot_trinket_1_rarity_texture",
					content_check_function = function(content)
						return content.slot_trinket_1
					end
				},

				
				
				
				
				
				
				
				
				
				
				
				
				
				

				
				{	pass_type = "texture",
					style_id = "talent_1_frame",
					texture_id = "talent_frame",
					content_check_function = function(content)
						return content.talent_1.talent
					end,
				},
				{	pass_type = "hotspot",
					style_id = "talent_1",
					content_id = "talent_1",
				},
				{	pass_type = "texture",
					style_id = "talent_1",
					content_id = "talent_1",
					texture_id = "icon",
					content_check_function = function(content)
						return content.talent
					end,
				},
				{	pass_type = "talent_tooltip",
					scenegraph_id = "talent_tooltip",
					style_id = "talent_tooltip",
					content_id = "talent_1",
					talent_id = "talent",
					content_check_function = function(content)
						return content.talent and content.is_hover
					end,
				},
				
				{	pass_type = "texture",
					style_id = "talent_2_frame",
					texture_id = "talent_frame",
					content_check_function = function(content)
						return content.talent_2.talent
					end,
				},
				{	pass_type = "hotspot",
					style_id = "talent_2",
					content_id = "talent_2",
				},
				{	pass_type = "texture",
					style_id = "talent_2",
					content_id = "talent_2",
					texture_id = "icon",
					content_check_function = function(content)
						return content.talent
					end,
				},
				{	pass_type = "talent_tooltip",
					scenegraph_id = "talent_tooltip",
					style_id = "talent_tooltip",
					content_id = "talent_2",
					talent_id = "talent",
					content_check_function = function(content)
						return content.talent and content.is_hover
					end,
				},
				
				{	pass_type = "texture",
					style_id = "talent_3_frame",
					texture_id = "talent_frame",
					content_check_function = function(content)
						return content.talent_3.talent
					end,
				},
				{	pass_type = "hotspot",
					style_id = "talent_3",
					content_id = "talent_3",
				},
				{	pass_type = "texture",
					style_id = "talent_3",
					content_id = "talent_3",
					texture_id = "icon",
					content_check_function = function(content)
						return content.talent
					end,
				},
				{	pass_type = "talent_tooltip",
					scenegraph_id = "talent_tooltip",
					style_id = "talent_tooltip",
					content_id = "talent_3",
					talent_id = "talent",
					content_check_function = function(content)
						return content.talent and content.is_hover
					end,
				},
				
				{	pass_type = "texture",
					style_id = "talent_4_frame",
					texture_id = "talent_frame",
					content_check_function = function(content)
						return content.talent_4.talent
					end,
				},
				{	pass_type = "hotspot",
					style_id = "talent_4",
					content_id = "talent_4",
				},
				{	pass_type = "texture",
					style_id = "talent_4",
					content_id = "talent_4",
					texture_id = "icon",
					content_check_function = function(content)
						return content.talent
					end,
				},
				{	pass_type = "talent_tooltip",
					scenegraph_id = "talent_tooltip",
					style_id = "talent_tooltip",
					content_id = "talent_4",
					talent_id = "talent",
					content_check_function = function(content)
						return content.talent and content.is_hover
					end,
				},
				
				{	pass_type = "texture",
					style_id = "talent_5_frame",
					texture_id = "talent_frame",
					content_check_function = function(content)
						return content.talent_5.talent
					end,
				},
				{	pass_type = "hotspot",
					style_id = "talent_5",
					content_id = "talent_5",
				},
				{	pass_type = "texture",
					style_id = "talent_5",
					content_id = "talent_5",
					texture_id = "icon",
					content_check_function = function(content)
						return content.talent
					end,
				},
				{	pass_type = "talent_tooltip",
					scenegraph_id = "talent_tooltip",
					style_id = "talent_tooltip",
					content_id = "talent_5",
					talent_id = "talent",
					content_check_function = function(content)
						return content.talent and content.is_hover
					end,
				},
				
				{	pass_type = "texture",
					style_id = "talent_6_frame",
					texture_id = "talent_frame",
					content_check_function = function(content)
						return content.talent_6.talent
					end,
				},
				{	pass_type = "hotspot",
					style_id = "talent_6",
					content_id = "talent_6",
				},
				{	pass_type = "texture",
					style_id = "talent_6",
					content_id = "talent_6",
					texture_id = "icon",
					content_check_function = function(content)
						return content.talent
					end,
				},
				{	pass_type = "talent_tooltip",
					scenegraph_id = "talent_tooltip",
					style_id = "talent_tooltip",
					content_id = "talent_6",
					talent_id = "talent",
					content_check_function = function(content)
						return content.talent and content.is_hover
					end,
				},
			},
		},
		content = {
			frame = frame_settings.texture,
			background = {
				uvs = { { 0, 0 }, { math.min(size[1]/background_texture_settings.size[1], 1), math.min((size[2]-50)/background_texture_settings.size[2], 1) } },
				texture_id = background_texture,
			},
			
			kick_tooltip_text = "input_description_vote_kick_player",
			profile_tooltip_text = "input_description_show_profile",

			voice_tooltip_text_mute = "input_description_mute_voice",
			voice_tooltip_text_unmute = "input_description_unmute_voice",

			chat_tooltip_text_mute = "input_description_mute_chat",
			chat_tooltip_text_unmute = "input_description_unmute_chat",

			button_hotspot = {allow_multi_hover = true},
			chat_button_hotspot = {},
			kick_button_hotspot = {},
			voice_button_hotspot = {},
			profile_button_hotspot = {},
			controller_button_hotspot = {},

			name = "n/a",
			hero = "wh_captain",
			ping_texture = "ping_icon_03",
			ping_text = "150",

			build_private_text = "visibility_private",

			chat_button_texture = "tab_menu_icon_02",
			voice_button_texture = "tab_menu_icon_01",
			kick_button_texture = "tab_menu_icon_04",
			profile_button_texture = "tab_menu_icon_05",
			disabled_texture = "tab_menu_icon_03",
			host_texture = "host_icon",

			show_chat_button = false,
			show_kick_button = false,
			show_voice_button = false,
			show_profile_button = false,
			show_ping = false,

			hp_bar_bg = "hud_teammate_hp_bar_bg", 
			hp_bar_fg_start = {
				texture_id = "hud_teammate_hp_bar_frame",
				uvs = {{ 0,0}, {0.2, 1}},
			},
			hp_bar_fg_middle = {
				texture_id = "hud_teammate_hp_bar_frame",
				uvs = {{ 0.2,0}, {0.8, 1}},
			},
			hp_bar_fg_end = {
				texture_id = "hud_teammate_hp_bar_frame",
				uvs = {{ 0.8,0}, {1, 1}},
			},
			health_bar = {
				texture_id = "teammate_hp_bar_color_tint_" .. math.min(index, 4),
				draw_health_bar = true,
				bar_value = 1,
				internal_bar_value = 0,
			},
			total_health_bar = {
				texture_id = "teammate_hp_bar_" .. math.min(index, 4),
				draw_health_bar = true,
				bar_value = 1,
				internal_bar_value = 0,
			},
			grimoire_bar = {
				texture_id = "hud_panel_hp_bar_bg_grimoire",
				uvs = { { 0, 0 }, { 1, 1 } },
			},
			ability_bar = {
				bar_value = 1,
				texture_id = "hud_teammate_ability_bar_fill",
				uvs = { { 0, 0 }, { 1, 1 } },
			},

			grimoire_debuff_divider = "hud_player_hp_bar_grim_divider",

			
			slot_melee = nil,
			slot_melee_frame = "reward_pop_up_item_frame",
			slot_melee_rarity_texture = "icon_bg_plentiful",
			slot_melee_hotspot = {},

			
			slot_ranged = nil,
			slot_ranged_frame = "reward_pop_up_item_frame",
			slot_ranged_rarity_texture = "icon_bg_plentiful",
			slot_ranged_hotspot = {},

			
			slot_necklace = nil,
			slot_necklace_frame = "reward_pop_up_item_frame",
			slot_necklace_rarity_texture = "icon_bg_plentiful",
			slot_necklace_hotspot = {},

			
			slot_ring = nil,
			slot_ring_frame = "reward_pop_up_item_frame",
			slot_ring_rarity_texture = "icon_bg_plentiful",
			slot_ring_hotspot = {},

			
			slot_trinket_1 = nil,
			slot_trinket_1_frame = "reward_pop_up_item_frame",
			slot_trinket_1_rarity_texture = "icon_bg_plentiful",
			slot_trinket_1_hotspot = {},

			
			talent_frame = "talent_frame",
			talent_1 = { is_selected=true },
			talent_2 = { is_selected=true },
			talent_3 = { is_selected=true },
			talent_4 = { is_selected=true },
			talent_5 = { is_selected=true },
			talent_6 = { is_selected=true },

			button_frame = "reward_pop_up_item_frame",

			health_text = nil,
		},
		style = {
			
			slot_melee = {
				texture_size = { 40, 40 },
				area_size = { 40, 40 },
				color = {255,255,255,255},
				offset = {-15 + 4 * -50 ,-10,1 },
				horizontal_alignment = "right",
				vertical_alignment = "top",
			},
			slot_melee_frame = {
				texture_size = { 40, 40 },
				color = {255,255,255,255},
				offset = {-15 + 4 * -50 ,-10,2 },
				horizontal_alignment = "right",
				vertical_alignment = "top",
			},
			slot_melee_rarity_texture = {
				texture_size = { 40, 40 },
				color = {255,255,255,255},
				offset = {-15 + 4 * -50 ,-10,0 },
				horizontal_alignment = "right",
				vertical_alignment = "top",
			},

			
			slot_ranged = {
				texture_size = { 40, 40 },
				area_size = { 40, 40 },
				color = {255,255,255,255},
				offset = {-15 + 3 * -50,-10,1 },
				horizontal_alignment = "right",
				vertical_alignment = "top",
			},
			slot_ranged_frame = {
				texture_size = { 40, 40 },
				color = {255,255,255,255},
				offset = {-15 + 3 * -50,-10,2 },
				horizontal_alignment = "right",
				vertical_alignment = "top",
			},
			slot_ranged_rarity_texture = {
				texture_size = { 40, 40 },
				color = {255,255,255,255},
				offset = {-15 + 3 * -50,-10,0 },
				horizontal_alignment = "right",
				vertical_alignment = "top",
			},

			
			slot_necklace = {
				texture_size = { 40, 40 },
				area_size = { 40, 40 },
				color = {255,255,255,255},
				offset = {-15 + 2 * -50,-10,1 },
				horizontal_alignment = "right",
				vertical_alignment = "top",
			},
			slot_necklace_frame = {
				texture_size = { 40, 40 },
				color = {255,255,255,255},
				offset = {-15 + 2 * -50,-10,2 },
				horizontal_alignment = "right",
				vertical_alignment = "top",
			},
			slot_necklace_rarity_texture = {
				texture_size = { 40, 40 },
				color = {255,255,255,255},
				offset = {-15 + 2 * -50,-10,0 },
				horizontal_alignment = "right",
				vertical_alignment = "top",
			},

			
			slot_ring = {
				texture_size = { 40, 40 },
				area_size = { 40, 40 },
				color = {255,255,255,255},
				offset = {-15 + 1 * -50,-10,1 },
				horizontal_alignment = "right",
				vertical_alignment = "top",
			},
			slot_ring_frame = {
				texture_size = { 40, 40 },
				color = {255,255,255,255},
				offset = {-15 + 1 * -50,-10,2 },
				horizontal_alignment = "right",
				vertical_alignment = "top",
			},
			slot_ring_rarity_texture = {
				texture_size = { 40, 40 },
				color = {255,255,255,255},
				offset = {-15 + 1 * -50,-10,0 },
				horizontal_alignment = "right",
				vertical_alignment = "top",
			},

			
			slot_trinket_1 = {
				texture_size = { 40, 40 },
				area_size = { 40, 40 },
				color = {255,255,255,255},
				offset = {-15 + 0 * -50,-10,1 },
				horizontal_alignment = "right",
				vertical_alignment = "top",
			},
			slot_trinket_1_frame = {
				texture_size = { 40, 40 },
				color = {255,255,255,255},
				offset = {-15 + 0 * -50,-10,2 },
				horizontal_alignment = "right",
				vertical_alignment = "top",
			},
			slot_trinket_1_rarity_texture = {
				texture_size = { 40, 40 },
				color = {255,255,255,255},
				offset = {-15 + 0 * -50,-10,0 },
				horizontal_alignment = "right",
				vertical_alignment = "top",
			},

			
			talent_tooltip = {
				draw_downwards = false,
			},
			talent_1 = {
				area_size = {40,40},
				texture_size = {40,40},
				offset = {-15 + 5 * -40,-60,0},
				horizontal_alignment = "right",
				vertical_alignment = "top",
				draw_right = true, draw_downwards = false,
			},
			talent_1_frame = {
				texture_size = {40,40},
				offset = {-15 + 5 * -40,-60,1},
				horizontal_alignment = "right",
				vertical_alignment = "top",
			},
			talent_2 = {
				area_size = {40,40},
				texture_size = {40,40},
				offset = {-15 + 4 * -40,-60,0},
				horizontal_alignment = "right",
				vertical_alignment = "top",
				draw_right = true, draw_downwards = false,
			},
			talent_2_frame = {
				texture_size = {40,40},
				offset = {-15 + 4 * -40,-60,1},
				horizontal_alignment = "right",
				vertical_alignment = "top",
			},
			talent_3 = {
				area_size = {40,40},
				texture_size = {40,40},
				offset = {-15 + 3 * -40,-60,0},
				horizontal_alignment = "right",
				vertical_alignment = "top",
				draw_right = true, draw_downwards = false,
			},
			talent_3_frame = {
				texture_size = {40,40},
				offset = {-15 + 3 * -40,-60,1},
				horizontal_alignment = "right",
				vertical_alignment = "top",
			},
			talent_4 = {
				area_size = {40,40},
				texture_size = {40,40},
				offset = {-15 + 2 * -40,-60,0},
				horizontal_alignment = "right",
				vertical_alignment = "top",
				draw_right = true, draw_downwards = false,
			},
			talent_4_frame = {
				texture_size = {40,40},
				offset = {-15 + 2 * -40,-60,1},
				horizontal_alignment = "right",
				vertical_alignment = "top",
			},
			talent_5 = {
				area_size = {40,40},
				texture_size = {40,40},
				offset = {-15 + 1 * -40,-60,0},
				horizontal_alignment = "right",
				vertical_alignment = "top",
				draw_right = true, draw_downwards = false,
			},
			talent_5_frame = {
				texture_size = {40,40},
				offset = {-15 + 1 * -40,-60,1},
				horizontal_alignment = "right",
				vertical_alignment = "top",
			},
			talent_6 = {
				area_size = {40,40},
				texture_size = {40,40},
				offset = {-15 + 0 * -40,-60,0},
				horizontal_alignment = "right",
				vertical_alignment = "top",
				draw_right = true, draw_downwards = false,
			},
			talent_6_frame = {
				texture_size = {40,40},
				offset = {-15 + 0 * -40,-60,1},
				horizontal_alignment = "right",
				vertical_alignment = "top",
			},

			
			health_bar = {
				texture_size = { 200 - insignia_offset, 18 },
				color = {255,0,255,0},
				offset = { 150 + insignia_offset, -82, 14},
				vertical_alignment = "top",
				horizontal_alignment = "left",
				gradient_threshold = 1,
			},
			total_health_bar = {
				texture_size = { 200 - insignia_offset, 18 },
				color = {255,255,255,255},
				offset = { 150 + insignia_offset, -82, 13},
				vertical_alignment = "top",
				horizontal_alignment = "left",
				gradient_threshold = 1,
			},
			ability_bar = {
				full_size = { 194 - insignia_offset, 10},
				texture_size = { 200 - insignia_offset, 12 },
				color = {255,255,255,255},
				offset = { 153 + insignia_offset, -100, 13},
				vertical_alignment = "top",
				horizontal_alignment = "left",
			},
			grimoire_bar = {
				texture_size = { 200 - insignia_offset, 18 },
				color = {255,255,255,255},
				offset = { -PLAYER_LIST_SIZE[1] + 150 + 200, -82, 13},
				vertical_alignment = "top",
				horizontal_alignment = "right",
				grimoire_debuff = 0,
			},
			grimoire_debuff_divider = {
				texture_size = { 5, 18 },
				color = {255,255,255,255},
				base_offset = { -PLAYER_LIST_SIZE[1] + 150 + 200 + 1.5, -84, 20},
				offset = { -PLAYER_LIST_SIZE[1] + 150 + 200, -82, 20},
				vertical_alignment = "top",
				horizontal_alignment = "right",
				grimoire_debuff = 0,
			},
			hp_bar_bg = {
				texture_tiling_size = {100,20},
				texture_size = { 200 - insignia_offset, 30 },
				tile_offset = { true, false },
				offset = { 150 + insignia_offset,-82,10},
				color = {255,30,30,30},
				vertical_alignment = "top",
				horizontal_alignment = "left",
			},
			hp_bar_fg_start = {
				texture_size = { 20, 35 },
				offset = { 150 + insignia_offset,-80,15},
				color = {255,255,255,255},
				vertical_alignment = "top",
				horizontal_alignment = "left",
			},
			hp_bar_fg_middle = {
				texture_size = { 160 - insignia_offset, 35 },
				offset = { 150 + 20 + insignia_offset,-80,15},
				color = {255,255,255,255},
				vertical_alignment = "top",
				horizontal_alignment = "left",
			},
			hp_bar_fg_end = {
				texture_size = { 20, 35 },
				offset = { 150 + 180,-80,15},
				color = {255,255,255,255},
				vertical_alignment = "top",
				horizontal_alignment = "left",
			},
			
			frame = {
				texture_size = frame_settings.texture_size,
				texture_sizes = frame_settings.texture_sizes,
				color = {255,255,255,255},
				offset = { 0, 0, 1 },
			},
			background = {
				size = { size[1], size[2] },
				color = {banner_color[1], 255, 255, 255},
				offset = { 0, 0, 0 },
			},
			tooltip_text = {
				max_width = 500,
				font_size = 18,
				localize = true,
				font_type = "hell_shark",
				vertical_alignment = "top",
				horizontal_alignment = "left",
				text_color = Colors.get_color_table_with_alpha("white", 255),
				offset = { 0, 0, 1 },
			},

			
			profile_button_background = {
				texture_size = {40,40},
				color = {255,0,0,0},
				offset = {-15 + 3 * -50,10,1 },
				horizontal_alignment = "right",
				vertical_alignment = "bottom",
			},
			profile_button_frame = {
				texture_size = {40,40},
				color = {255,128,128,128},
				offset = {-15 + 3 * -50,10,3 },
				horizontal_alignment = "right",
				vertical_alignment = "bottom",
			},
			profile_button_hotspot = {
				texture_size = {40,40},
				area_size = {40,40},
				color = {255,255,255,255},
				offset = {-15 + 3 * -50,10,2 },
				horizontal_alignment = "right",
				vertical_alignment = "bottom",
			},

			
			voice_button_background = {
				texture_size = {40,40},
				color = {255,0,0,0},
				offset = {-15 + 2 * -50,10,3 },
				horizontal_alignment = "right",
				vertical_alignment = "bottom",
			},
			voice_chat_button_frame = {
				texture_size = {40,40},
				color = {255,128,128,128},
				offset = {-15 + 2 * -50,10,6 },
				horizontal_alignment = "right",
				vertical_alignment = "bottom",
			},
			voice_button_hotspot = {
				texture_size = {40,40},
				area_size = {40,40},
				color = {255,255,255,255},
				offset = {-15 + 2 * -50,10,4 },
				horizontal_alignment = "right",
				vertical_alignment = "bottom",
			},
			voice_button_disabled = {
				texture_size = {40,40},
				color = {255,255,0,0},
				offset = {-15 + 2 * -50,10,5 },
				horizontal_alignment = "right",
				vertical_alignment = "bottom",
			},

			
			chat_button_background = {
				texture_size = {40,40},
				color = {255,0,0,0},
				offset = {-15 + 1 * -50,10,1 },
				horizontal_alignment = "right",
				vertical_alignment = "bottom",
			},
			chat_button_frame = {
				texture_size = {40,40},
				color = {255,128,128,128},
				offset = {-15 + 1 * -50,10,6 },
				horizontal_alignment = "right",
				vertical_alignment = "bottom",
			},
			chat_button_hotspot = {
				texture_size = { 40,40},
				area_size = {40,40},
				color = {255,255,255,255},
				offset = {-15 + 1 * -50,10,4 },
				horizontal_alignment = "right",
				vertical_alignment = "bottom",
			},
			chat_button_disabled = {
				texture_size = {40,40},
				color = {255,255,0,0},
				offset = {-15 + 1 * -50,10,5 },
				horizontal_alignment = "right",
				vertical_alignment = "bottom",
			},

			
			kick_button_background = {
				texture_size = {40,40},
				color = {255,0,0,0},
				offset = {-15 + 0 * -50,10,3 },
				horizontal_alignment = "right",
				vertical_alignment = "bottom",
			},
			kick_button_frame = {
				texture_size = {40,40},
				color = {255,128,128,128},
				offset = {-15 + 0 * -50,10,6 },
				horizontal_alignment = "right",
				vertical_alignment = "bottom",
			},
			kick_button_hotspot = {
				texture_size = {40,40},
				area_size = {40,40},
				color = {255,255,255,255},
				offset = {-15 + 0 * -50,10,4 },
				horizontal_alignment = "right",
				vertical_alignment = "bottom",
			},

			
			ping_texture = {
				texture_size = {54,50},
				color = {255,255,255,255},
				offset = {-5 + -5 + 4 * -50,5,5 },
				horizontal_alignment = "right",
				vertical_alignment = "bottom",
			},
			ping_text = {
				dynamic_font_size = true,
				
				offset = {-5 + -50 + 4 * -50, 13, 3},
				text_color = Colors.get_table("font_default"),
				high_ping_color = Colors.get_table("crimson"),
				medium_ping_color = Colors.get_table("gold"),
				low_ping_color = Colors.get_table("lime_green"),
				horizontal_alignment = "right",
				vertical_alignment = "bottom",
				font_type = "arial",
				font_size = 20,
			},

			build_private_text = {
				localize = true,
				upper_case = true,
				offset = {200,-20,1},
				text_color = {255,128,128,128},
				horizontal_alignment = "center",
				vertical_alignment = "top",
				font_type = "hell_shark_header",
				font_size = 24,
			},

			host_texture = {
				color = { 255, 255, 255, 255 },
				offset = {-5 + -10 + 4 * -50, 10, 3},
				texture_size = { 40, 40 },
				horizontal_alignment = "right",
				vertical_alignment = "bottom",
			},
			














 
			name = {
				dynamic_font_size = true,
				size = { 210 - insignia_offset, 30 },
				offset = { 150 + insignia_offset, 121, 3},
				color = Colors.get_table("font_default"),
				hover_color = Colors.get_table("font_default"),
				text_color = Colors.get_table("font_default"),
				vertical_alignment = "bottom",
				horizontal_alignment = "left",
				font_type = "arial",
				font_size = 20,
			},
			name_shadow = {
				dynamic_font_size = true,
				size = { 210 - insignia_offset, 30 },
				offset = { 150 + 2 + insignia_offset, 121 - 2, 2},
				text_color = Colors.get_table("black"),
				vertical_alignment = "bottom",
				horizontal_alignment = "left",
				font_type = "arial",
				font_size = 20,
			},
			hero = {
				dynamic_font_size = true,
				size = { 210 - insignia_offset, 30 },
				offset = {150 + insignia_offset, 90, 3},
				color = Colors.get_table("font_title"),
				hover_color = Colors.get_table("font_title"),
				text_color = Colors.get_table("font_title"),
				vertical_alignment = "top",
				horizontal_alignment = "left",
				font_type = "hell_shark_header",
				font_size = 28,
				localize = true,
				upper_case = true,
			},
			hero_shadow = {
				dynamic_font_size = true,
				size = { 210 - insignia_offset, 30 },
				offset = {150 + 2 + insignia_offset, 90 - 2, 2},
				text_color = Colors.get_table("black"),
				vertical_alignment = "top",
				horizontal_alignment = "left",
				font_type = "hell_shark_header",
				font_size = 28,
				localize = true,
				upper_case = true,
			},
		},
		scenegraph_id = scenegraph_id,
		offset = {0, 0, 0},
	}
	return definition
end

local popup_buttons = {
	{
		text = "player_list_kick_player",
		func_name = "kick_player",
		availability_func = "kick_player_available",
	},
	{
		text = "player_list_mute_player",
		func_name = "popup_test_func",
	},
}

local popup_widget_definition = {
	element = {
		passes = {
			{	pass_type = "list_pass",
				content_id = "list_content",
				style_id = "list_style",
				passes = {
					{ 	pass_type = "hotspot",
						content_id = "button_hotspot",
						content_check_function = function(content, style)
							return content.button_hotspot.disable_button ~= true
						end,
					},
					{ 	pass_type = "text",
						text_id = "button_text",
						style_id = "button_text",
						content_check_function = function(content, style)
							if content.button_hotspot.disable_button ~= true then
								if content.button_hotspot.is_hover then
									style.button_text.text_color = style.button_text.hover_color
								else
									style.button_text.text_color = style.button_text.base_color
								end
							end
							return true
						end,
					},
				},
			},
		},
	},
	content = {
		list_content = {allow_multi_hover = true},
	},
	style = {
		list_style = {
			start_index = 1,
			num_draws = 0,
			item_styles = {},
		},
	},
	scenegraph_id = "popup",
}

local popup_buttons_n = #popup_buttons
for i=1, popup_buttons_n do
	local popup_button = popup_buttons[i]

	local content = {
		button_hotspot = {},
		button_text = popup_button.text,
		button_func_name = popup_button.func_name,
		button_availability_func_name = popup_button.availability_func,
	}
	local style = {
		size = {POPUP_ELEMENT_SIZE[1], POPUP_ELEMENT_SIZE[2]},
		list_member_offset = {0, -POPUP_ELEMENT_SIZE[2], 0},
		vertical_alignment = "center",
		horizontal_alignment = "center",

		button_text = {
			base_color = Colors.get_table("dark_gray"),
			hover_color = Colors.get_table("white"),
			disabled_color = Colors.get_table("dim_gray"),

			text_color = Colors.get_table("dark_gray"),
			font_type = "hell_shark",
			font_size = 28,
			dynamic_font = true,
			horizontal_alignment = "center",
			localize = true,
		},
	}
	popup_widget_definition.content.list_content[i] = content
	popup_widget_definition.style.list_style.item_styles[i] = style
end

popup_widget_definition.style.list_style.num_draws = popup_buttons_n








local level_title_style = {
	use_shadow = true,
	localize = false,
	upper_case = true,
	dynamic_font_size = true,
	font_size = 32,
	font_type = "hell_shark_header",
	vertical_alignment = "top",
	horizontal_alignment = "right",
	text_color 	= Colors.get_table("font_title"),
	offset = {0,0,2},
}
local difficulty_text_style = {
	use_shadow = true,
	dynamic_font_size = true,
	font_size = 28,
	font_type = "hell_shark",
	vertical_alignment = "top",
	horizontal_alignment = "right",
	text_color 	= Colors.get_table("font_default"),
	offset = {0,0,2},
}
local player_career_name_style = {
	use_shadow = true,
	localize = false,
	upper_case = true,
	font_size = 36,
	dynamic_font_size = true,
	font_type = "hell_shark_header",
	vertical_alignment = "bottom",
	horizontal_alignment = "left",
	text_color 	= Colors.get_table("font_title"),
	offset = {0,0,0},
}
local player_hero_name_style = {
	use_shadow = true,
	localize = false,
	font_size = 24,
	font_type = "hell_shark",
	vertical_alignment = "top",
	horizontal_alignment = "left",
	text_color 	= Colors.get_table("font_default"),
	offset = {0,0,0},
}
local career_perks_title_style = {
	use_shadow = true,
	font_size = 18,
	font_type = "hell_shark",
	vertical_alignment = "top",
	horizontal_alignment = "left",
	text_color 	= Colors.get_table("font_default"),
	offset = {0,0,0},
}

local right_banner_header = {
	use_shadow = true,
	font_size = 28,
	font_type = "hell_shark_header",
	vertical_alignment = "top",
	horizontal_alignment = "left",
	text_color 	= Colors.get_table("font_title"),
	offset = {0,0,0},
}

local main_weave_objective_style = {
	use_shadow = true,
	font_size = 28,
	font_type = "hell_shark_header",
	vertical_alignment = "top",
	horizontal_alignment = "left",
	text_color 	= Colors.get_table("white"),
	offset = {0,0,0},	
}

local right_banner_sub_header = {
	use_shadow = true,
	font_size = 22,
	font_type = "hell_shark",
	vertical_alignment = "top",
	horizontal_alignment = "left",
	text_color 	= Colors.get_table("white"),
	offset = {0,0,0},
}

local rewards_title = {
	use_shadow = true,
	font_size = 22,
	font_type = "hell_shark",
	vertical_alignment = "top",
	horizontal_alignment = "center",
	text_color 	= Colors.get_table("font_title"),
	offset = {0,30,0},
}

local career_perks_name_style = {
	use_shadow = true,
	localize = false,
	dynamic_font_size = true,
	area_size = { 260, 100},
	font_size = 28,
	font_type = "hell_shark_header",
	vertical_alignment = "top",
	horizontal_alignment = "left",
	text_color 	= Colors.get_table("font_title"),
	offset = {0,0,0},
}
local career_perks_description_style = {
	use_shadow = true,
	word_wrap = true,
	localize = false,
	dynamic_font_size_word_wrap = true,
	area_size ={300, 100},
	font_size = 24,
	font_type = "hell_shark",
	vertical_alignment = "top",
	horizontal_alignment = "left",
	text_color 	= Colors.get_table("font_default"),
	offset = {0,0,0},
}

local input_description_style = {
	localize = true,
	use_shadow = true,
	upper_case = true,
	font_size = 24,
	font_type = "hell_shark",
	vertical_alignment = "center",
	horizontal_alignment = "center",
	text_color 	= Colors.get_table("white"),
	offset = {0,0,1},
}

local mutator_pass_styles = {
	mutators = {
		text = {
			word_wrap = true,
			dynamic_font_size_word_wrap = true,
			area_size = { 540, 90 },
			font_size = 26,
			font_type = "hell_shark",
			vertical_alignment = "top",
			horizontal_alignment = "left",
			text_color = Colors.get_color_table_with_alpha("font_default", 255),
			line_colors = { Colors.get_color_table_with_alpha("font_title", 255), Colors.get_color_table_with_alpha("font_default", 255) },
		},
		text_shadow = {
			word_wrap = true,
			font_size = 26,
			dynamic_font_size_word_wrap = true,
			area_size = { 540, 90 },
			font_type = "hell_shark",
			vertical_alignment = "top",
			horizontal_alignment = "left",
			text_color = Colors.get_color_table_with_alpha("black", 255),
			offset = {1,-1,-1}
		}
	}
}








local static_widget_definitions = {
	banner_left = UIWidgets.create_simple_rect( "banner_left", banner_color ),
	banner_right = UIWidgets.create_simple_rect( "banner_right", banner_color ),

	banner_left_edge = create_vertical_edge_divider("banner_left", { 5, scenegraph_definition.banner_left.size[2] } ),
	banner_right_edge = create_vertical_edge_divider("banner_right", { 5, scenegraph_definition.banner_right.size[2] } ),

	player_name_divider = UIWidgets.create_simple_texture("infoslate_frame_02_horizontal", "player_name_divider"),
	mission_details_divider = UIWidgets.create_simple_texture("infoslate_frame_02_horizontal", "mission_details_divider"),

	mechanism_type_name = UIWidgets.create_simple_text(string.upper(Localize("not_assigned")), "mechanism_type_name", 22, nil, right_banner_header),
	mission_type_name = UIWidgets.create_simple_text(string.upper(Localize("not_assigned")), "mission_type_name", 22, nil, right_banner_sub_header),

	player_ability_title = UIWidgets.create_simple_text(Localize("hero_view_activated_ability"), "player_ability_title", 22, nil, career_perks_title_style),
	player_passive_title = UIWidgets.create_simple_text(Localize("hero_view_passive_ability"), "player_passive_title", 22, nil, career_perks_title_style),
}

local private_checkbox_offset = 0
local widget_definitions = {
	player_ability_name = UIWidgets.create_simple_text("n/a", "player_ability_name", 22, nil, career_perks_name_style),
	player_ability_description = UIWidgets.create_simple_text("n/a", "player_ability_description", 22, nil, career_perks_description_style),
	player_ability_icon = UIWidgets.create_simple_texture("icons_placeholder", "player_ability_icon"),

	player_passive_name = UIWidgets.create_simple_text("n/a", "player_passive_name", 22, nil, career_perks_name_style),
	player_passive_description = UIWidgets.create_simple_text("n/a", "player_passive_description", 22, nil, career_perks_description_style),
	player_passive_icon = UIWidgets.create_simple_texture("icons_placeholder", "player_passive_icon"),

	game_level = UIWidgets.create_simple_text("n/a", "game_level", 22, nil, level_title_style),
	game_difficulty = UIWidgets.create_simple_text("n/a", "game_difficulty", 22, nil, difficulty_text_style),
	player_career_name = UIWidgets.create_simple_text("n/a", "player_career_name", 22, nil, player_career_name_style),
	player_hero_name = UIWidgets.create_simple_text("n/a", "player_hero_name", 22, nil, player_hero_name_style),

	mutator_summary1 = UIWidgets.create_simple_item_presentation("mutator_summary1", {"mutators"}, nil, mutator_pass_styles),
	mutator_summary2 = UIWidgets.create_simple_item_presentation("mutator_summary2", {"mutators"}, nil, mutator_pass_styles),
	mutator_summary3 = UIWidgets.create_simple_item_presentation("mutator_summary3", {"mutators"}, nil, mutator_pass_styles),

	mutator_summary4 = UIWidgets.create_simple_item_presentation("mutator_summary4", {"mutators"}, nil, mutator_pass_styles),
	mutator_summary5 = UIWidgets.create_simple_item_presentation("mutator_summary5", {"mutators"}, nil, mutator_pass_styles),
	mutator_summary6 = UIWidgets.create_simple_item_presentation("mutator_summary6", {"mutators"}, nil, mutator_pass_styles),
}

local weave_objective_widgets = {
	weave_objective_header = UIWidgets.create_simple_text(Utf8.upper(Localize("menu_weave_play_objective_title")), "weave_objective_header", 22, nil, right_banner_header),
	weave_objective_divider = UIWidgets.create_simple_texture("infoslate_frame_02_horizontal", "weave_objective_divider"),
	main_objective_text = UIWidgets.create_simple_text(Localize("menu_weave_play_objective_sub_title"), "weave_main_objective", 22, nil, main_weave_objective_style),
}

local specific_widget_definitions = {
	reward_header = UIWidgets.create_simple_text(Localize("deed_reward_title"), "reward_divider", 22, nil, rewards_title),
	reward_divider = UIWidgets.create_simple_texture("divider_01_top", "reward_divider"),
	collectibles_name = UIWidgets.create_simple_text(Utf8.upper(Localize("collectibles_name")), "collectibles_name", 22, nil, right_banner_header),
	collectibles_divider = UIWidgets.create_simple_texture("infoslate_frame_02_horizontal", "collectibles_divider"),
	level_description = create_description_text("", "level_description"),

	input_description_text = UIWidgets.create_simple_text("player_list_show_mouse_description", "player_list_input_description", nil, nil, input_description_style),
	private_checkbox = UIWidgets.create_checkbox_widget("start_game_window_private_game", "", "private_checkbox", private_checkbox_offset, nil),
}

local disable_unsupported = true
return {
	PLAYER_LIST_SIZE = PLAYER_LIST_SIZE,
	scenegraph_definition = scenegraph_definition,
	widget_definitions = widget_definitions,
	specific_widget_definitions = specific_widget_definitions,
	static_widget_definitions = static_widget_definitions,
	player_widget_definition = player_widget_definition,
	weave_objective_widgets = weave_objective_widgets,
	create_weave_sub_objective_widget = create_weave_sub_objective_widget,
	popup_widget_definition = popup_widget_definition,
	create_loot_widget = create_loot_widget,
	create_reward_item = create_reward_item,
	create_node_info_widget = create_node_info_widget,
	console_cursor_definition =	UIWidgets.create_console_cursor("console_cursor"),
	item_tooltip = UIWidgets.create_simple_item_presentation("item_tooltip", UISettings.console_tooltip_pass_definitions, nil, nil, disable_unsupported),
}
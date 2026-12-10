



require "scripts/ui/views/deus_menu/ui_widgets_deus"

local RETAINED_MODE_ENABLED = false
local ALLOW_BOON_REMOVAL = true

local portraits_pos = { UISettings.INSIGNIA_OFFSET + 20, -55, 1 } 
local insignias_pos = { -35, 0, 1} 

local frame_pos = { 0, 0, 2 }
local texts_pos = { 50 + UISettings.INSIGNIA_OFFSET + 20 + 10, 20, 0 } 


local full_size = { 1920, 1080 }

local scenegraph_definition = {
	root = {
		is_root = true,
		size = { 1920, 1080 },
		position = {0, 0, UILayer.default},
	},
	screen = {
		scale = "fit",
		size = {1920, 1080},
		position = {0, 0, UILayer.default},
	},
	top_info = {
		parent = "screen",
		horizontal_alignment = "center",
		vertical_alignment = "top",
		size = {1920, 64},
		position = {0, 0, 1},
	},
	general_info = {
		parent = "screen",
		horizontal_alignment = "center",
		vertical_alignment = "top",
		size = {700, 150},
		position = {0, -200, 1},
	},
	console_cursor = {
		parent = "screen",
		horizontal_alignment = "center",
		vertical_alignment = "center",
		size = {1920, 1080},
		position = {0, 0, 100},
	},
	node_info_pivot = {
		parent = "screen",
		horizontal_alignment = "left",
		vertical_alignment = "bottom",
		size = {0, 0},
		position = {0, -4000, 10},
	},
	node_info = {
		parent = "node_info_pivot",
		horizontal_alignment = "center",
		vertical_alignment = "center",
		size = {0, 0},
		position = {0, 0, 0},
	},
	window = {
		parent = "screen",
		
		
		
	},
	player_pivot = {
		parent = "window",
		horizontal_alignment = "left",
		vertical_alignment = "top",
		size = {0, 0},
		position = {75, -120, 1},
	},
	player_1          = { parent = "window", horizontal_alignment = "left", vertical_alignment = "bottom", size = {0, 0}, position = {75, 150, 5}, },
	player_1_portrait = { parent = "player_1", position = portraits_pos, size = { 0, 0 }, vertical_alignment = "center", horizontal_alignment = "center", },
	player_1_insignia = { parent = "player_1", position = insignias_pos, size = { 0, 0 }, vertical_alignment = "top", horizontal_alignment = "left", }, 
	player_1_texts    = { parent = "player_1", position = texts_pos, size = { 0, 0 }, vertical_alignment = "center", horizontal_alignment = "center", },
	player_1_frame    = { parent = "player_1", position = frame_pos, size = { 0, 0 }, vertical_alignment = "center", horizontal_alignment = "center", },
	player_2          = { parent = "player_pivot", horizontal_alignment = "left", vertical_alignment = "top", size = {0, 0}, position = {0, -220*0, 1}, },
	player_2_portrait = { parent = "player_2", position = portraits_pos, size = { 0, 0 }, vertical_alignment = "center", horizontal_alignment = "center", },
	player_2_insignia = { parent = "player_2", position = insignias_pos, size = { 0, 0 }, vertical_alignment = "top", horizontal_alignment = "left", }, 
	player_2_texts    = { parent = "player_2", position = texts_pos, size = { 0, 0 }, vertical_alignment = "center", horizontal_alignment = "center", },
	player_2_frame    = { parent = "player_2", position = { 0, 0, 0 }, size = { 0, 0 }, vertical_alignment = "center", horizontal_alignment = "center", },
	player_3          = { parent = "player_pivot", horizontal_alignment = "left", vertical_alignment = "top", size = {0, 0}, position = {0, -220*1, 1}, },
	player_3_portrait = { parent = "player_3", position = portraits_pos, size = { 0, 0 }, vertical_alignment = "center", horizontal_alignment = "center", },
	player_3_insignia = { parent = "player_3", position = insignias_pos, size = { 0, 0 }, vertical_alignment = "top", horizontal_alignment = "left", }, 
	player_3_texts    = { parent = "player_3", position = texts_pos, size = { 0, 0 }, vertical_alignment = "center", horizontal_alignment = "center", },
	player_3_frame    = { parent = "player_3", position = frame_pos, size = { 0, 0 }, vertical_alignment = "center", horizontal_alignment = "center", },
	player_4          = { parent = "player_pivot", horizontal_alignment = "left", vertical_alignment = "top", size = {0, 0}, position = {0, -220*2, 1}, },
	player_4_portrait = { parent = "player_4", position = portraits_pos, size = { 0, 0 }, vertical_alignment = "center", horizontal_alignment = "center", },
	player_4_insignia = { parent = "player_4", position = insignias_pos, size = { 0, 0 }, vertical_alignment = "top", horizontal_alignment = "left", }, 
	player_4_texts    = { parent = "player_4", position = texts_pos, size = { 0, 0 }, vertical_alignment = "center", horizontal_alignment = "center", },
	player_4_frame    = { parent = "player_4", position = frame_pos, size = { 0, 0 }, vertical_alignment = "center", horizontal_alignment = "center", },

	boon_root = { parent = "window", position = { -400, 0, 0}},

	options_background_mask_left = 	{ parent = "boon_root",			horizontal_alignment = "left",		vertical_alignment = "center",		size = {900 * 0.65, full_size[2]},			position = { -225, 0, 6 } },
	options_background_left = 		{ parent = "boon_root",			horizontal_alignment = "left",		vertical_alignment = "center",		size = {350, full_size[2]},			position = { 0, 0, 1 } },
	options_window_edge_left = 		{ parent = "options_background_left",horizontal_alignment = "left",		vertical_alignment = "center",		size = {0, full_size[2]},			position = { -225, 0, 6 } },
	options_background_edge_left = 	{ parent = "options_window_edge_left",horizontal_alignment = "left",	vertical_alignment = "center",		size = {126,full_size[2]},			position = { (410 + 33), 0, -5 } },
	top_options_background_left =	{ parent = "options_window_edge_left",horizontal_alignment = "left",	vertical_alignment = "top",			size = {576 - 225, 111},	position = { 225, 0, 10 } },
	boons_text = 					{ parent = "top_options_background_left",horizontal_alignment = "center",vertical_alignment = "center",			position = { 0, 0, 1 } },

	own_power_up_root = 			{ parent = "boon_root",			horizontal_alignment = "left",	vertical_alignment = "top",		size = {64, 64},					position = { 45, -90, 7 } },
	own_power_up_anchor = 			{ parent = "own_power_up_root", position = {0,0,0}},
	scrollbar_anchor = 				{ parent = "boon_root", 			horizontal_alignment = "left", vertical_alignment = "top", position = {50, -90, 7}, size = { 200, 735}},
	own_power_up_window = 			{ parent = "scrollbar_anchor", position = { -20, 0, 0 }},

	power_up_description_root =	{ size = {484, 194},				position = {0, 0, UILayer.end_screen + 200}, },

	input_helper_text = 	{ parent = "screen", horizontal_alignment = "center", vertical_alignment = "bottom"}
}

local boons_text_style = {
	dynamic_font_size = true,
	use_shadow = true,
	localize = true,
	font_size = 28,
	upper_case = true,
	font_type = "hell_shark_header",
	vertical_alignment = "center",
	horizontal_alignment = "left",
	text_color = Colors.get_color_table_with_alpha("font_button_normal", 255),
	offset = {80,15,2},
	area_size = { 576 - 250, 135 },
}

local input_help_text_style = {
	use_shadow = true,
	localize = true,
	font_size = 35,
	upper_case = true,
	font_type = "hell_shark_header",
	vertical_alignment = "bottom",
	horizontal_alignment = "center",
	text_color = Colors.get_color_table_with_alpha("white", 255),
	offset = {0,50,2},
}

local function create_general_info_widget(scenegraph_id)

	local frame_settings = UIFrameSettings["frame_outer_fade_02"]
	local edge_height = frame_settings.texture_sizes.horizontal[2]
	local size = scenegraph_definition[scenegraph_id].size

	return {
		element = {
			passes = {
				{	pass_type = "text",
					style_id = "time",
					text_id = "time",
					retained_mode = false,
				},
			},
		},
		content = {
			time = "00:00"
		},
		style = {
			time = {
				scenegraph_id = "screen",
				text_color = Colors.get_color_table_with_alpha("font_default", 255),
				font_type = "hell_shark_header",
				localize = false,
				font_size = 64,
				horizontal_alignment = "center",
				vertical_alignment = "top",
				offset = {0, -110, 1 },
			}
		},
		scenegraph_id = scenegraph_id,
	}
end

local function create_top_info_widget(scenegraph_id)
	local frame_settings = UIFrameSettings["frame_outer_fade_02"]
	local edge_height = frame_settings.texture_sizes.horizontal[2]
	local size = scenegraph_definition[scenegraph_id].size
	local frame_size = { size[1] + edge_height*2, size[2] + edge_height*2 }
	return {
		element = {
			passes = {
				{
					pass_type = "texture_frame",
					texture_id = "frame",
					style_id = "frame",
				},
				{
					pass_type = "rect",
					style_id = "rect",
				},
				{	pass_type = "text",
					style_id = "title",
					text_id = "title",
				},
				{	pass_type = "text",
					style_id = "journey_name_label",
					text_id = "journey_name_label",
				},
			},
		},
		content = {
			frame = frame_settings.texture,
			title = "deus_map_title",
			journey_name_label = "journey_cave_name",
		},
		style = {
			frame = {
				color = UISettings.console_menu_rect_color,
				size = frame_size,
				texture_size = frame_settings.texture_size,
				texture_sizes = frame_settings.texture_sizes,
				offset = {-edge_height, -edge_height, 0},
				only_corners = false,
			},
			rect = {
				color = UISettings.console_menu_rect_color,
				offset = { 0, 0, 0 },
			},
			title = {
				text_color = Colors.get_color_table_with_alpha("font_button_normal", 255),
				font_type = "hell_shark_header",
				localize = true,
				font_size = 32,
				horizontal_alignment = "center",
				vertical_alignment = "top",
				offset = {0, -4, 0 },
			},
			journey_name_label = {
				text_color = Colors.get_color_table_with_alpha("font_default", 255),
				font_type = "hell_shark_header",
				localize = true,
				font_size = 32,
				horizontal_alignment = "center",
				vertical_alignment = "top",
				offset = {0, -34, 1 },
			},
		},
		scenegraph_id = scenegraph_id,
	}
end

local coins_icon = {
	offset = {10, -30, 0},
	texture_size = {20,20},
}

local function create_player_texts_widget(scenegraph_id)
	local name_text = {
		dynamic_font_size = true,
		font_size = 24,
		font_type = "hell_shark",
		vertical_alignment = "center",
		horizontal_alignment = "left",
		text_color = Colors.get_color_table_with_alpha("font_default", 255),
		offset = {10, 0, 0},
		size = {180,24},
	}

	local name_text_shadow = table.clone(name_text)
	name_text_shadow.text_color = Colors.get_color_table_with_alpha("black", 255)
	name_text_shadow.offset = {name_text.offset[1] + 2, name_text.offset[2] - 2, name_text.offset[3] - 1}

	local coins_text = {
		dynamic_font_size = true,
		font_size = 26,
		font_type = "hell_shark",
		vertical_alignment = "center",
		horizontal_alignment = "left",
		text_color = Colors.get_color_table_with_alpha("font_default", 255),
		offset = {
			coins_icon.offset[1] + coins_icon.texture_size[1] + 5,
			coins_icon.offset[2] - 1,
			coins_icon.offset[3]
		},
		size = {100,20},
	}

	local coins_text_shadow = table.clone(coins_text)
	coins_text_shadow.text_color = Colors.get_color_table_with_alpha("black", 255)
	coins_text_shadow.offset = {coins_text.offset[1] + 2, coins_text.offset[2] - 2, coins_text.offset[3] - 1}

	return {
		element = {
			passes = {
				{
					pass_type = "text",
					text_id = "name_text",
					style_id = "name_text",
					content_check_function = function(content)
						return content.visible
					end,
				},
				{
					pass_type = "text",
					text_id = "name_text",
					style_id = "name_text_shadow",
					content_check_function = function(content)
						return content.visible
					end,
				},
				{
					pass_type = "text",
					text_id = "coins_text",
					style_id = "coins_text",
					content_check_function = function(content)
						return content.visible
					end,
				},
				{
					pass_type = "text",
					text_id = "coins_text",
					style_id = "coins_text_shadow",
					content_check_function = function(content)
						return content.visible
					end,
				},
				{
					pass_type = "texture",
					texture_id = "coins_icon",
					style_id = "coins_icon",
					content_check_function = function(content)
						return content.visible
					end,
				}
			},
		},
		content = {
			coins_icon = "deus_icons_coin",
			visible = true,

			name_text = "",
			coins_text = "0",
		},
		style = {
			name_text = name_text,
			name_text_shadow = name_text_shadow,
			coins_text = coins_text,
			coins_text_shadow = coins_text_shadow,
			coins_icon = coins_icon,
		},
		scenegraph_id = scenegraph_id,
	}
end

local function create_node_info_widget(scenegraph_id)
	return  {
		element = {
			passes = {
				{
					pass_type = "auto_layout",
					style_id = "node_info",
					content_id = "node_info",
					sub_passes = {
						{
							pass_type = "auto_layout",
							text_id = "none_modifier_info",
							style_id = "none_modifier_info",
							content_id = "none_modifier_info",
							sub_passes = {
								{
									pass_type = "text",
									text_id = "title",
									style_id = "title",
								},
								{
									pass_type = "text",
									text_id = "click_to_vote",
									style_id = "click_to_vote",
									content_check_function = function(content)
										return content.click_to_vote ~= ""
									end,
								},
								{
									pass_type = "texture",
									texture_id = "pre_description_divider",
									style_id = "pre_description_divider",
								},
								{
									pass_type = "text",
									text_id = "description",
									style_id = "description"
								},
								{
									pass_type = "texture",
									texture_id = "post_description_divider",
									style_id = "post_description_divider",
								},
							},
						},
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
					background_passes = {
						{
							pass_type = "texture_frame",
							style_id = "frame",
							texture_id = "frame",
							content_change_function = function(content, style)
								content.frame = UIFrameSettings[content.frame_settings_name].texture
								style.texture_size = UIFrameSettings[content.frame_settings_name].texture_size
								style.texture_sizes = UIFrameSettings[content.frame_settings_name].texture_sizes
							end
						},
						{
							pass_type = "rect",
							style_id = "bg",
						}
					}
				},
			},
		},
		content = {
			node_info = {
				none_modifier_info = {
					title = "title",
					click_to_vote = "click_to_vote",
					description = "description",
					pre_description_divider = "weave_forge_slot_divider_tooltip",
					post_description_divider = "weave_forge_slot_divider_tooltip",
				},
				frame_settings_name = "menu_frame_12",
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
			node_info = {
				layout_delta_x = 0,
				layout_delta_y = -1,
				vertical_alignment = "bottom",
				horizontal_alignment = "right",
				offset = {-50, 50, 0},
				screen_padding = {
					top = 50,
					right = 50,
					left = 50,
				},
				none_modifier_info = {
					layout_delta_x = 0,
					layout_delta_y = -1,
					vertical_alignment = "bottom",
					horizontal_alignment = "center",
					dynamic_size = true,
					title = {
						word_wrap = true,
						localize = false,
						font_size = 28,
						font_type = "hell_shark_header",
						vertical_alignment = "bottom",
						horizontal_alignment = "center",
						text_color = Colors.get_color_table_with_alpha("font_title", 255),
						offset = {0,0,0},
						size = {300, 0},
						dynamic_size = true
					},
					click_to_vote = {
						word_wrap = true,
						localize = true,
						font_size = 18,
						font_type = "hell_shark",
						vertical_alignment = "bottom",
						horizontal_alignment = "center",
						text_color = Colors.get_color_table_with_alpha("font_default", 255),
						offset = {0,0,0},
						size = {300, 0},
						dynamic_size = true
					},
					pre_description_divider = {
						texture_size = { 200, 3 },
						vertical_alignment = "bottom",
						horizontal_alignment = "center",
						layout_top_padding = 4,
						layout_bottom_padding = 4,
						color = {255, 255, 255, 255},
						height_margin = 5,
						offset = {0,0,0},
						size = {300, 3}
					},
					description = {
						word_wrap = true,
						localize = false,
						font_size = 18,
						font_type = "hell_shark",
						vertical_alignment = "center",
						horizontal_alignment = "center",
						text_color = {255, 120, 120, 120},
						offset = {0,0,0},
						size = {300, 0},
						dynamic_size = true
					},
					post_description_divider = {
						texture_size = { 200, 3 },
						vertical_alignment = "center",
						horizontal_alignment = "center",
						layout_top_padding = 4,
						layout_bottom_padding = 4,
						color = {255, 255, 255, 255},
						height_margin = 5,
						offset = {0,0,0},
						size = {300, 3}
					},
				},
				curse_section = {
					layout_delta_x = 1,
					layout_delta_y = 0,
					dynamic_size = true,
					curse_icon = {
						texture_size = { 30, 30 },
						vertical_alignment = "center",
						horizontal_alignment = "left",
						color = {255, 255, 255, 255},
						height_margin = 0,
						layout_left_padding = 4,
						layout_right_padding = 4,
						offset = {0,0,0},
						size = {30, 30}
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
						texture_size = { 30, 30 },
						vertical_alignment = "center",
						horizontal_alignment = "left",
						color = {255, 255, 255, 255},
						height_margin = 0,
						layout_left_padding = 4,
						layout_right_padding = 4,
						offset = {0,0,0},
						size = {30, 30}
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
						texture_size = { 30, 30 },
						vertical_alignment = "center",
						horizontal_alignment = "left",
						color = {255, 255, 255, 255},
						height_margin = 0,
						layout_left_padding = 4,
						layout_right_padding = 4,
						offset = {0,0,0},
						size = {30, 30}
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
						texture_size = { 30, 30 },
						vertical_alignment = "center",
						horizontal_alignment = "left",
						color = {255, 255, 255, 255},
						height_margin = 0,
						layout_left_padding = 4,
						layout_right_padding = 4,
						offset = {0,0,0},
						size = {30, 30}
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
				bg = {
					color = {255, 3, 3, 3 },
					layout_left_padding = 10,
					layout_right_padding = 10,
					layout_bottom_padding = 10,
					layout_top_padding = 10,
					offset = { 0, 0, -5 },
				},
				frame = {
					layout_left_padding = 10,
					layout_right_padding = 10,
					layout_bottom_padding = 10,
					layout_top_padding = 10,
					offset = { 0, 0, -3 },
				},
			}
		},
		scenegraph_id = scenegraph_id
	}
end

local animations_definitions = {
	switch_to_portraits = {
		{
			name = "animate_out",
			start_progress = 0.0,
			end_progress = 0.2,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params) end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_progress = math.easeOutCubic(progress)

				ui_scenegraph.boon_root.local_position[1] = math.lerp(ui_scenegraph.boon_root.local_position[1], scenegraph_definition.boon_root.position[1], anim_progress)
				
				
				
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)
			end,
		},
		{
			name = "animate_in",
			start_progress = 0.1,
			end_progress = 0.3,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params) end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_progress = math.easeOutCubic(progress)
				
				for i=2, 4 do
					local entry = "player_" .. i
					ui_scenegraph[entry].local_position[1] = math.lerp(ui_scenegraph[entry].local_position[1], scenegraph_definition[entry].position[1], anim_progress)
				end
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)
				local temp = 0
			end,
		},
	},
	switch_to_boons = {
		{
			name = "animate_out",
			start_progress = 0.0,
			end_progress = 0.2,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params) end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_progress = math.easeOutCubic(progress)
				
				for i=2, 4 do
					local entry = "player_" .. i
					ui_scenegraph[entry].local_position[1] = math.lerp(ui_scenegraph[entry].local_position[1], scenegraph_definition[entry].position[1] - 400, anim_progress)
				end
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)
				local temp = 0
			end,
		},
		{
			name = "animate_in",
			start_progress = 0.1,
			end_progress = 0.3,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params) end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_progress = math.easeOutCubic(progress)
				
				ui_scenegraph.boon_root.local_position[1] = math.lerp(ui_scenegraph.boon_root.local_position[1], scenegraph_definition.boon_root.position[1] + 400, anim_progress)
				
				
				
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)
				
			end,
		},
	},
}

local widget_definitions = {
	console_cursor = UIWidgets.create_console_cursor("console_cursor"),
	top_info = create_top_info_widget("top_info"),
	general_info = create_general_info_widget("general_info"),
	node_info = create_node_info_widget("node_info"),
	player_1_portrait = UIWidgets.create_deus_player_status_portrait("player_1_portrait", "default", "-"),
	player_1_texts = create_player_texts_widget("player_1_texts"),
	player_2_portrait = UIWidgets.create_deus_player_status_portrait("player_2_portrait", "default", "-"),
	player_2_texts = create_player_texts_widget("player_2_texts"),
	player_3_portrait = UIWidgets.create_deus_player_status_portrait("player_3_portrait", "default", "-"),
	player_3_texts = create_player_texts_widget("player_3_texts"),
	player_4_portrait = UIWidgets.create_deus_player_status_portrait("player_4_portrait", "default", "-"),
	player_4_texts = create_player_texts_widget("player_4_texts"),

	top_options_background_left = UIWidgets.create_simple_uv_texture("athanor_decoration_headline", {{1 - 225/576,0}, {0,1}}, "top_options_background_left", nil, nil, nil, nil, nil, scenegraph_definition.top_options_background_left.size),
	options_background_edge_left = UIWidgets.create_simple_uv_texture("shrine_sidebar_background", { {1,0}, {0,1} }, "options_background_edge_left"),
	options_background_left = UIWidgets.create_tiled_texture("options_background_left", "menu_frame_bg_01_mask2", { 960, 1080 }, nil, true, {255, 128, 128, 128} ),
	options_background_mask_left = UIWidgets.create_simple_uv_texture("shrine_sidebar_write_mask2", { {1,0}, {0.35,1} }, "options_background_mask_left"),
	power_up_mask = UIWidgets.create_simple_texture("mask_rect", "own_power_up_window"),
	boons_text = UIWidgets.create_simple_text( "menu_weave_forge_options_sub_title_properties_utility", "boons_text", nil, nil, boons_text_style),

	power_up_description = UIWidgets.create_power_up("power_up_description_root", scenegraph_definition.power_up_description_root.size, true, ALLOW_BOON_REMOVAL),

	portrait_input_helper_text = UIWidgets.create_simple_text("menu_description_show_team", "input_helper_text", nil, nil, input_help_text_style),
	boon_input_helper_text = UIWidgets.create_simple_text("menu_description_show_boons", "input_helper_text", nil, nil, input_help_text_style),
}

local power_up_widget_size = {64, 64}
local power_up_widget_spacing = {20, 10}

local round_power_up_widget_data = {
	width = power_up_widget_size[1],
	icon_size = {35, 35},
	icon_offset = {15.5, 14, 1},
	background_icon = "button_frame_01",
	background_icon_size = {65, 65},
	background_icon_offset = {0,0,-1},
}

local rectangular_power_up_widget_data = {
	width = power_up_widget_size[1],
	icon_size = {58, 58},
	icon_offset = {5, 5, 0},
	background_icon = "button_frame_01",
	background_icon_size = {65, 65},
	background_icon_offset = {0,0,1},
}

return {
	widget_definitions = widget_definitions,
	scenegraph_definition = scenegraph_definition,
	animations_definitions = animations_definitions,
	round_power_up_widget_data = round_power_up_widget_data,
	rectangular_power_up_widget_data = rectangular_power_up_widget_data,
	power_up_widget_size = power_up_widget_size,
	power_up_widget_spacing = power_up_widget_spacing,
	allow_boon_removal = ALLOW_BOON_REMOVAL,
}

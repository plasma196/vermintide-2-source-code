local SIZE_X, SIZE_Y = 1920, 1080
local RETAINED_MODE_ENABLED = true

local portrait_scale = 1

local settings = {
	hp_bar = { 
		x = -464/2,
		y = 10,
		z = -8,
	},
	ability_bar = { 
		x = -448/2,
		y = 29 + 4,
		z = -8,
	},
}

local portrait_area = { 86, 108 }

local scenegraph_definition = {
	root = {
		position = { 0, 0, UILayer.hud },
		size = { SIZE_X, SIZE_Y },
		scale = "hud_scale_fit",
	},
	pivot_parent = {
		parent = "root",
		position = { 50, 0, 5 },
		size = { 0, 0 },
		vertical_alignment = "bottom",
		horizontal_alignment = "center",
	},
	pivot = {
		parent = "pivot_parent",
		position = { 0, 0, 5 },
		size = { 0, 0 },
		vertical_alignment = "bottom",
		horizontal_alignment = "center",
	},
	player_status = {
		parent = "root",
		position = { 0 + UISettings.INSIGNIA_OFFSET, 0, 5 }, 

		size = { 86, 108 },
		vertical_alignment = "bottom",
		horizontal_alignment = "center",
	},
	equipment_root = {
		parent = "root",
		position = { 0 + UISettings.INSIGNIA_OFFSET, 0, 5 }, 

		size = { 86, 108 },
		vertical_alignment = "bottom",
		horizontal_alignment = "center",
	},
	
	insignia_pivot_parent = {
		parent = "root",
		position = { 0, 0, 10 },
		size = portrait_area,
		vertical_alignment = "bottom",
		horizontal_alignment = "left",
	},
	insignia_pivot = {
		parent = "insignia_pivot_parent",
		position = { 40, -25, 0 },
		size = { 0, 0 },
		vertical_alignment = "top",
		horizontal_alignment = "left",
	},
	
	portrait_pivot_parent = {
		parent = "root",
		position = { 80 + UISettings.INSIGNIA_OFFSET, 80, 10 }, 

		size = { 0, 0 },
		vertical_alignment = "bottom",
		horizontal_alignment = "left",
	},
	portrait_pivot = {
		parent = "portrait_pivot_parent",
		position = { 0, 0, 0 },
		size = { 0, 0 },
		vertical_alignment = "bottom",
		horizontal_alignment = "left",
	},
	portrait_pivot_dragger = {
		parent = "portrait_pivot",
		position = { 0, 0, 0 },
		size = { 86, 108 },
		vertical_alignment = "center",
		horizontal_alignment = "center",
	},
	respawn_countdown_pivot = {
		parent = "root",
		position = { 0, 30, 10 },
		size = { 0, 0 },
		vertical_alignment = "center",
		horizontal_alignment = "center",
	},	
}

local inventory_consumable_icons = {
	healthkit_first_aid_kit_01 = "hud_inventory_icon_heal_01",
	wpn_side_objective_tome_01 = "hud_inventory_icon_tome",
	potion_healing_draught_01 = "hud_inventory_icon_heal_02",
	potion_damage_boost_01 = "hud_inventory_icon_potion_strength",
	potion_speed_boost_01 = "hud_inventory_icon_potion_speed",
	potion_cooldown_reduction_01 = "hud_inventory_icon_potion_cooldown_reduction",
	wpn_grimoire_01 = "hud_inventory_icon_grimoire",
	grenade_frag_01 = "hud_inventory_icon_bomb",
	grenade_frag_02 = "hud_inventory_icon_bomb",
	grenade_smoke_01 = "hud_inventory_icon_bomb",
	grenade_smoke_02 = "hud_inventory_icon_bomb",
	grenade_fire_01 = "hud_inventory_icon_bomb",
	grenade_fire_02 = "hud_inventory_icon_bomb",
	grenade_engineer = "hud_inventory_icon_bomb",

	
	[1] = "hud_inventory_icon_heal_01",
	[2] = "hud_inventory_icon_bomb",
	[3] = "hud_inventory_icon_potion",
}

local inventory_index_by_slot = {
	slot_healthkit = 1,
	slot_grenade = 2,
	slot_potion = 3,
}

local weapon_slot_widget_settings = {
	ammo_fields = {
		slot_melee = "ammo_text_weapon_slot_1",
		slot_ranged = "ammo_text_weapon_slot_2",
	},
}



local function create_static_widget()
	return {
		element = {
			passes = {
				{	pass_type = "texture",
					texture_id = "character_portrait",
					style_id = "character_portrait",
					retained_mode = RETAINED_MODE_ENABLED,
				},
				{	pass_type = "text",
					style_id = "player_level",
					text_id = "player_level",
					retained_mode = RETAINED_MODE_ENABLED,
				},
				{	pass_type = "texture",
					texture_id = "host_icon",
					style_id = "host_icon",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content)
						return content.is_host
					end,
				},
			},
		},
		content = {
			is_host = false,
			character_portrait = "unit_frame_portrait_default",
			player_level = "",
			host_icon = "host_icon",
		},
		style = {
			character_portrait = {
				vertical_alignment = "center",
				horizontal_alignment = "center",
				texture_size = {86,108},
				offset = {0,0,1},
				color = {255,255,255,255},
			},
			host_icon = {
				size = {40, 40},
				offset = {-42 - 15,-56 - 12,50},
				color = {150,255,255,255},
			},
			player_level = {
				text_color = Colors.get_table("cheeseburger"),
				font_type = "hell_shark",
				font_size = 18,
				horizontal_alignment = "center",
				vertical_alignment = "center",
				offset = {0, -65,3},
			},
		},
		offset = {0,0,0},
		scenegraph_id = "portrait_pivot",
	}
end

local function create_respawn_countdown_widget()
	return {
		element = {	
			passes = {
				{	pass_type = "text",
					style_id = "respawn_info_text",
					text_id = "respawn_info_text",
					retained_mode = false,
				},
				{	pass_type = "text",
					style_id = "respawn_countdown_text",
					text_id = "respawn_countdown_text",
					retained_mode = false,
				},				
			},			
		},
		content = {			
			respawn_info_text = "",
			respawn_countdown_text = "",
			respawn_timer = 0,
			total_countdown_time = 0,
			last_counts = 4,
			state = "hidden",

			total_fadeout_time = 0.66,
		},
		style = {
			respawn_info_text = {
				text_color = {255,255,168,0},
				font_type = "hell_shark",
				font_size = 32,
				horizontal_alignment = "center",
				vertical_alignment = "center",
				offset = {0, -10, 3},				
			},		
			respawn_countdown_text = {
				text_color = {255,255,168,0},
				font_type = "hell_shark",
				font_size = 80,
				horizontal_alignment = "center",
				vertical_alignment = "center",
				offset = {0, -72,3},				
			},
		},
		offset = {0,0,0},
		scenegraph_id = "respawn_countdown_pivot",
	}
end

local function create_dynamic_portait_widget()
	return {
		element = {
			passes = {
				{	pass_type = "texture",
					texture_id = "portrait_icon",
					style_id = "portrait_icon",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content)
						return content.display_portrait_icon
					end,
				},
				{	pass_type = "texture",
					texture_id = "talk_indicator",
					style_id = "talk_indicator",
					retained_mode = RETAINED_MODE_ENABLED,
				},
				{	pass_type = "texture",
					texture_id = "talk_indicator_glow",
					style_id = "talk_indicator_glow",
					retained_mode = RETAINED_MODE_ENABLED,
				},
				{	pass_type = "texture",
					texture_id = "talk_indicator_highlight",
					style_id = "talk_indicator_highlight",
					retained_mode = RETAINED_MODE_ENABLED,
				},
				{	pass_type = "texture",
					texture_id = "talk_indicator_highlight_glow",
					style_id = "talk_indicator_highlight_glow",
					retained_mode = RETAINED_MODE_ENABLED,
				},
				{	pass_type = "rotated_texture",
					texture_id = "connecting_icon",
					style_id = "connecting_icon",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content)
						return content.connecting
					end,
				},
			},
		},
		content = {
			connecting = false,
			display_portrait_icon = false,
			display_portrait_overlay = false,
			
			portrait_icon = "status_icon_needs_assist",
			
			connecting_icon = "matchmaking_connecting_icon",

			talk_indicator = "voip_speaker",
			talk_indicator_glow = "voip_speaker_glow",

			talk_indicator_highlight = "voip_wave",
			talk_indicator_highlight_glow = "voip_wave_glow",
		},
		style = {
			talk_indicator = {
				size = { 64, 64 },
				offset = {60, 6,3},
				color = {0,255,255,255},
				scenegraph_id = "portrait_pivot",
			},
			talk_indicator_glow = {
				size = { 64, 64 },
				offset = {60, 6,2},
				color = {0,0,0,0},
				scenegraph_id = "portrait_pivot",
			},
			talk_indicator_highlight = {
				size = { 64, 64 },
				offset = {60, 6,3},
				color = {0,255,255,255},
				scenegraph_id = "portrait_pivot",
			},
			talk_indicator_highlight_glow = {
				size = { 64, 64 },
				offset = {60, 6,2},
				color = {0,0,0,0},
				scenegraph_id = "portrait_pivot",
			},
			connecting_icon = {
				angle = 0,
				pivot = { 53/2, 53/2 },
				vertical_alignment = "center",
				horizontal_alignment = "center",
				texture_size = {53,53},
				offset = {0,0,12},
				color = {255,255,255,255},
				scenegraph_id = "portrait_pivot",
			},
			portrait_icon = {
				vertical_alignment = "center",
				horizontal_alignment = "center",
				texture_size = {86,108},
				offset = {0,0,7},
				color = {150,255,255,255},
				scenegraph_id = "portrait_pivot",
			},
		},
		offset = {0,0,0},
		scenegraph_id = "pivot",
	}
end

local function create_dynamic_health_widget()
	return {
		element = {
			passes = {
				{	pass_type = "texture",
					texture_id = "hp_bar_highlight",
					style_id = "hp_bar_highlight",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content, style)
						return not content.has_shield
					end
				},
				{	pass_type = "texture",
					texture_id = "grimoire_debuff_divider",
					style_id = "grimoire_debuff_divider",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content)
						local hp_bar_content = content.hp_bar
						local internal_bar_value = hp_bar_content.internal_bar_value
						local actual_active_percentage = content.actual_active_percentage or 1
						local grim_progress = math.max(internal_bar_value, actual_active_percentage)

						return grim_progress < 1
					end,
					content_change_function = function( content, style )
						local hp_bar_content = content.hp_bar
						local internal_bar_value = hp_bar_content.internal_bar_value
						local actual_active_percentage = content.actual_active_percentage or 1
						local grim_progress = math.max(internal_bar_value, actual_active_percentage)

						local offset = style.offset
						offset[1] = (settings.hp_bar.x - 7) + (464*grim_progress)
					end,
				},
				{	pass_type = "gradient_mask_texture",
					texture_id = "texture_id",
					content_id = "hp_bar",
					style_id = "hp_bar",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content)
						return content.draw_health_bar and not content.hide
					end,
				},
				{	pass_type = "gradient_mask_texture",
					texture_id = "texture_id",
					content_id = "total_health_bar",
					style_id = "total_health_bar",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content)
						return content.draw_health_bar
					end,
				},
				{	pass_type = "texture_uv",
					content_id = "grimoire_bar",
					style_id = "grimoire_bar",
					retained_mode = RETAINED_MODE_ENABLED,
					content_change_function = function( content, style )
						local parent_content = content.parent
						local hp_bar_content = parent_content.hp_bar
						local internal_bar_value = hp_bar_content.internal_bar_value
						local actual_active_percentage = parent_content.actual_active_percentage or 1
						local grim_progress = math.max(internal_bar_value, actual_active_percentage)

						local size = style.size
						local uvs = content.uvs
						local offset = style.offset

						local bar_length = 464

						uvs[1][1] = grim_progress
						size[1] = (bar_length*(1 - grim_progress))
						offset[1] = 2 + settings.hp_bar.x + (bar_length*grim_progress)
					end,
				},
				{
					pass_type = "text",
					text_id = "numeric_health",
					style_id = "numeric_health",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function()
						return Application.user_setting("numeric_ui") 
					end, 
				},
				{
					pass_type = "text",
					text_id = "numeric_health",
					style_id = "numeric_health_shadow",
					retained_mode = RETAINED_MODE_ENABLED, 
					content_check_function = function()
						return Application.user_setting("numeric_ui") 
					end,
				},
			},
		},
		content = {
			grimoire_debuff_divider = "hud_player_hp_bar_grim_divider",
			bar_start_side = "left",
			hp_bar_highlight = "hud_player_hp_bar_highlight",
			hp_bar = {
				texture_id = "player_hp_bar_color_tint",
				draw_health_bar = true,
				bar_value = 1,
				internal_bar_value = 0,
				hide = false
			},
			total_health_bar = {
				texture_id = "player_hp_bar",
				draw_health_bar = true,
				bar_value = 1,
				internal_bar_value = 0,
			},
			grimoire_bar = {
				texture_id = "hud_panel_hp_bar_bg_grimoire",
				uvs = { { 0, 0 }, { 1, 1 } },
			},
			numeric_health = "-",
		},
		style = {
			total_health_bar = {
				size = { 464, 19 },
				color = {255,255,255,255},
				offset = { settings.hp_bar.x, settings.hp_bar.y, settings.hp_bar.z + 2 },
				gradient_threshold = 1,
			},
			hp_bar = {
				size = { 464, 19 },
				color = {255,255,255,255},
				offset = { settings.hp_bar.x, settings.hp_bar.y, settings.hp_bar.z + 3 },
				gradient_threshold = 1,
			},
			grimoire_bar = {
				size = { 464, 19 },
				color = {255,255,255,255},
				offset = { settings.hp_bar.x, settings.hp_bar.y, settings.hp_bar.z + 4 },
			},
			grimoire_debuff_divider = {
				size = { 21, 36 },
				color = {255,255,255,255},
				offset = { settings.hp_bar.x + 10, settings.hp_bar.y - 8, settings.hp_bar.z + 20 },
			},
			hp_bar_highlight = {
				size = { 464, 30 },
				offset = { settings.hp_bar.x, settings.hp_bar.y - 4, settings.hp_bar.z + 5 },
				color = {0,255,255,255},
			},
			numeric_health = {
				font_size = 22,
				font_type = "arial",
				vertical_alignment = "center",
				horizontal_alignment = "center",
				text_color = {255,250,250,250},
				offset = {-464/2, settings.hp_bar.y - 3 ,settings.hp_bar.z + 30},
				size = {464, 21},
			},
			numeric_health_shadow = {
				font_size = 22,
				font_type = "arial",
				vertical_alignment = "center",
				horizontal_alignment = "center",
				text_color = {255,0,0,0},
				offset = {-464/2 + 1 ,settings.hp_bar.y - 3 - 1 ,settings.hp_bar.z + 29},
				size = {464, 21},
			},
		},
		offset = {0,0,0},
		scenegraph_id = "equipment_root",
	}
end

local function create_dynamic_ability_widget()
	return {
		element = {
			passes = {
				{	pass_type = "texture_uv",
					content_id = "ability_bar",
					style_id = "ability_bar",
					retained_mode = RETAINED_MODE_ENABLED,
					content_change_function = function( content, style )
						local ability_progress = content.bar_value

						local size = style.size
						local uvs = content.uvs
						local offset = style.offset

						local bar_length = 448

						uvs[2][2] = ability_progress
						size[1] = (bar_length*ability_progress)
					end,
				},
			},
		},
		content = {
			bar_start_side = "left",
			ability_bar = {
				bar_value = 1,
				texture_id = "hud_player_ability_bar_fill",
				uvs = { { 0, 0 }, { 1, 1 } },
			},

		},
		style = {
			ability_bar = {
				size = { 448, 4 },
				color = {255,255,255,255},
				offset = { settings.ability_bar.x, settings.ability_bar.y, settings.ability_bar.z + 1 },
			},
		},
		offset = {0,0,0},
		scenegraph_id = "equipment_root",
	}
end

local widget_definitions = {
	portrait_static = UIWidgets.create_portrait_frame("portrait_pivot", "default", "-", portrait_scale, RETAINED_MODE_ENABLED),
	default_dynamic = create_dynamic_portait_widget(),
	default_static = create_static_widget(),
	health_dynamic = create_dynamic_health_widget(),
	ability_dynamic = create_dynamic_ability_widget(),	
	respawn_dynamic = create_respawn_countdown_widget(),
	versus_insignia_static = UIWidgets.create_small_insignia("insignia_pivot", 1, nil, nil, nil, RETAINED_MODE_ENABLED), 
}

local features_list = {
	equipment = false,
	weapons = false,
	ability = true,
	damage = false,
	respawn = true,
}

local widget_name_by_feature = {
	static = {
		
		portrait_frame = "portrait_static",
		default = "default_static",
		level = "default_static",
		versus_insignia = "versus_insignia_static", 
		
	},
	dynamic = {
		health = "health_dynamic",
		
		default = "default_dynamic",
		
		status_icon = "default_dynamic",
		ability = "ability_dynamic",
		damage = "damage_dynamic",
		respawn = "respawn_dynamic",
	},
}

return {
	weapon_slot_widget_settings = weapon_slot_widget_settings,
	inventory_index_by_slot = inventory_index_by_slot,
	inventory_consumable_icons = inventory_consumable_icons,
	features_list = features_list,
	widget_name_by_feature = widget_name_by_feature,
	scenegraph_definition = scenegraph_definition,
	widget_definitions = widget_definitions,
}
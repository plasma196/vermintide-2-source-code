local SIZE_X, SIZE_Y = 1920, 1080
local RETAINED_MODE_ENABLED = true

local portrait_scale = 1
local slot_scale = 1

local scenegraph_definition = {
	root = {
		position = { 0, 0, UILayer.hud },
		size = { SIZE_X, SIZE_Y },
		scale = "hud_scale_fit",
	},
	pivot_parent = {
		parent = "root",
		position = { 50, 0, 1 }, 

		size = { 0, 0 },
		vertical_alignment = "top",
		horizontal_alignment = "left",
	},
	pivot = {
		parent = "pivot_parent",
		position = { 0, 0, 1 },
		size = { 0, 0 },
		vertical_alignment = "top",
		horizontal_alignment = "left",
	},
	portrait_pivot = {
		parent = "pivot",
		position = { 0, 0, 0 },
		size = { 0, 0 },
		vertical_alignment = "center",
		horizontal_alignment = "center",
	},
	
	insignia_pivot_parent = {
		parent = "root",
		position = { -40, 0, 1 },
		size = { 0, 0 },
		vertical_alignment = "top",
		horizontal_alignment = "left",
	},
	insignia_pivot = {
		parent = "insignia_pivot_parent",
		position = { 0, 0, 0 },
		size = { 0, 0 },
		vertical_alignment = "top",
		horizontal_alignment = "left",
	},
	
}

local platform = PLATFORM

if platform ~= "win32" then
	scenegraph_definition.root.scale = "hud_fit"
	scenegraph_definition.root.is_root = nil
end

local inventory_consumable_icons = IS_WINDOWS and {
	healthkit_first_aid_kit_01 = "teammate_consumable_icon_medpack",
	wpn_side_objective_tome_01 = "teammate_consumable_icon_book",
	potion_healing_draught_01 = "teammate_consumable_icon_potion_01",
	potion_damage_boost_01 = "teammate_consumable_icon_strength",
	potion_speed_boost_01 = "teammate_consumable_icon_speed",
	potion_cooldown_reduction_01 = "teammate_consumable_icon_speed",
	wpn_grimoire_01 = "teammate_consumable_icon_grimoire",
	grenade_frag_01 = "teammate_consumable_icon_frag",
	grenade_frag_02 = "teammate_consumable_icon_frag",
	grenade_smoke_01 = "teammate_consumable_icon_smoke",
	grenade_smoke_02 = "teammate_consumable_icon_smoke",
	grenade_fire_01 = "teammate_consumable_icon_fire",
	grenade_fire_02 = "teammate_consumable_icon_fire",

	
	[1] = "teammate_consumable_icon_medpack_empty",
	[2] = "teammate_consumable_icon_potion_empty",
	[3] = "teammate_consumable_icon_grenade_empty",
} or {
	healthkit_first_aid_kit_01 = "consumables_medpack",
	wpn_side_objective_tome_01 = "consumables_book",
	potion_healing_draught_01 = "consumables_potion_01",
	potion_damage_boost_01 = "consumables_strength",
	potion_speed_boost_01 = "consumables_speed",
	potion_cooldown_reduction_01 = "consumables_speed",
	wpn_grimoire_01 = "consumables_grimoire",
	grenade_frag_01 = "consumables_frag",
	grenade_frag_02 = "consumables_frag",
	grenade_smoke_01 = "consumables_smoke",
	grenade_smoke_02 = "consumables_smoke",
	grenade_fire_01 = "consumables_fire",
	grenade_fire_02 = "consumables_fire",

	
	[1] = "default_heal_icon",
	[2] = "default_grenade_icon",
	[3] = "default_potion_icon",
}

local inventory_index_by_slot = IS_WINDOWS and {
	slot_healthkit = 1,
	slot_potion = 2,
	slot_grenade = 3,
} or {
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

local health_bar_size_fraction = 1
local health_bar_size = { health_bar_size_fraction*92, health_bar_size_fraction*9 }
local health_bar_offset = { -(health_bar_size[1]/2), -25*health_bar_size_fraction, 0 }


local function create_static_widget()
	return {
		element = {
			passes = {
				{	pass_type = "texture",
					texture_id = "character_portrait",
					style_id = "character_portrait",
					retained_mode = RETAINED_MODE_ENABLED,
					content_change_function = function(content, style)
						style.color = content.dim_portraits and Colors.get_color_table_with_alpha("dim_gray", 255) or Colors.get_color_table_with_alpha("white", 255)
					end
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
				{	pass_type = "text",
					style_id = "player_name",
					text_id = "player_name",
					retained_mode = RETAINED_MODE_ENABLED,
				},
				{	pass_type = "text",
					style_id = "player_name_shadow",
					text_id = "player_name",
					retained_mode = RETAINED_MODE_ENABLED,
				},

				{	pass_type = "texture",
					texture_id = "hp_bar_bg",
					style_id = "hp_bar_bg",
					retained_mode = RETAINED_MODE_ENABLED,
				},
				{	pass_type = "texture",
					texture_id = "hp_bar_fg",
					style_id = "hp_bar_fg",
					retained_mode = RETAINED_MODE_ENABLED,
				},
			},
		},
		content = {
			is_host = false,
			character_portrait = "unit_frame_portrait_default",
			player_level = "",
			player_name = "n/a",
			host_icon = "host_icon",

			hp_bar_bg = "hud_teammate_hp_bar_bg",
			hp_bar_fg = "hud_teammate_hp_bar_frame_dark_pact",
		},
		style = {
			character_portrait = {
				size = {86*portrait_scale,108*portrait_scale},
				offset = {-(86/2)*portrait_scale,-(108/2)*portrait_scale + 55*portrait_scale,0},
				color = {255,255,255,255},
			},
			host_icon = {
				size = {40, 40},
				offset = {-50 - 15,10 - 12,50},
				color = {150,255,255,255},
			},
			player_level = {
				text_color = Colors.get_table("cheeseburger"),
				font_type = "hell_shark",
				font_size = 14,
				horizontal_alignment = "center",
				vertical_alignment = "top",
				offset = { health_bar_offset[1], health_bar_offset[2] - 130, health_bar_offset[3] + 15 },
			},
			player_name = {
				text_color = Colors.get_table("white"),
				font_type = "arial",
				font_size = 18,
				horizontal_alignment = IS_PS4 and "left" or "center",
				vertical_alignment = "bottom",
				offset = { IS_PS4 and (-(86/2)*portrait_scale) or 0, 110*portrait_scale, health_bar_offset[3] + 15 },
			},
			player_name_shadow = {
				text_color = Colors.get_table("black"),
				font_type = "arial",
				font_size = 18,
				horizontal_alignment = IS_PS4 and "left" or "center",
				vertical_alignment = "bottom",
				offset = { (IS_PS4 and (-(86/2)*portrait_scale) or 0 ) + 2, (110*portrait_scale) - 2, health_bar_offset[3] + 14 },
			},
			hp_bar_bg = {
				size = { 100, 17 },
				offset = { (health_bar_offset[1] + health_bar_size[1]/2) - 100/2, ((health_bar_offset[2] + health_bar_size[2]/2) - 17/2), health_bar_offset[3] + 15},
				color = {255,255,255,255},
			},
			hp_bar_fg = {
				size = { 100, 24 },
				offset = { (health_bar_offset[1] + health_bar_size[1]/2) - 100/2, ((health_bar_offset[2] + health_bar_size[2]/2) - 17/2) - 7, health_bar_offset[3] + 20 },
				color = {255,255,255,255},
			},
		},
		offset = {0,-55*portrait_scale,0},
		scenegraph_id = "pivot",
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
					content_change_function = function(content, style)
						style.staturated = content.state == "countdown"
					end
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
				{	pass_type = "text",
					style_id = "respawn_countdown_text",
					text_id = "respawn_countdown_text",
					retained_mode = false,
					content_check_function = function(content)
						return content.state == "countdown" or content.state == "fadeout"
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

			bar_start_side = "left",

			
			respawn_countdown_text = "",
			respawn_timer = 0,
			total_countdown_time = 0,
			last_counts = 4,
			state = "hidden",
			total_fadeout_time = 0,

		},
		style = {
			talk_indicator = {
				size = { 64, 64 },
				offset = {60,30,3},
				color = {0,255,255,255},
			},
			talk_indicator_glow = {
				size = { 64, 64 },
				offset = {60,30,2},
				color = {0,0,0,0},
			},
			talk_indicator_highlight = {
				size = { 64, 64 },
				offset = {60,30,3},
				color = {0,255,255,255},
			},
			talk_indicator_highlight_glow = {
				size = { 64, 64 },
				offset = {60,30,2},
				color = {0,0,0,0},
			},
			connecting_icon = {
				size = { 53, 53 },
				offset = {-25,34,15},
				color = {255,255,255,255},
				angle = 0,
				pivot = { 27, 27 },
			},
			portrait_icon = {
				size = {86*portrait_scale, 108*portrait_scale},
				offset = {-(86*portrait_scale)/2,0,1},
				color = {150,255,255,255},
			},
			respawn_countdown_text = {
				size = {86*portrait_scale, 108*portrait_scale},
				text_color = {255,255,255,255},
				font_type = "hell_shark_header",
				font_size = 72,
				offset = {-(86*portrait_scale)/2, -(108*portrait_scale)/2, 50},
				horizontal_alignment = "center",
				vertical_alignment = "center",
				word_wrap = true,
				scenegraph_id = "portrait_pivot",
				use_shadow = true, 
				shadow_offset = {2,2,0},
			},
		},
		offset = {0,-55*portrait_scale,0},
		scenegraph_id = "pivot",
	}
end

local function create_static_loadout_widget()
	return {
		element = {
			passes = {
			},
		},
		content = {

		},
		style = {
		},
		offset = {50,-55,0},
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
						return content.hp_bar.draw_health_bar
					end,
					content_change_function = function( content, style )
						local hp_bar_content = content.hp_bar
						local internal_bar_value = hp_bar_content.internal_bar_value
						local actual_active_percentage = content.actual_active_percentage or 1
						local grim_progress = math.max(internal_bar_value, actual_active_percentage)
						local offset = style.offset
						offset[1] = health_bar_offset[1] + (health_bar_size[1]*grim_progress)
					end,
				},
				{	pass_type = "gradient_mask_texture",
					texture_id = "texture_id",
					content_id = "hp_bar",
					style_id = "hp_bar",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content)
						return content.draw_health_bar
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

						local bar_length = health_bar_size[1]

						uvs[1][1] = grim_progress
						size[1] = (bar_length*(1 - grim_progress))
						offset[1] = 2 + health_bar_offset[1] + (bar_length*grim_progress)
					end,
				},
				{	pass_type = "texture",
					texture_id = "hp_bar_mask",
					style_id = "hp_bar",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content)
						return content.hp_bar.draw_health_bar
					end,
				},
				{	pass_type = "texture",
					texture_id = "portrait_icon",
					style_id = "portrait_icon",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content)
						return content.display_portrait_icon
					end,
				},
			},
		},
		content = {
			grimoire_debuff_divider = "hud_teammate_hp_bar_grim_divider",
			bar_start_side = "left",
			hp_bar_highlight = "hud_teammate_hp_bar_highlight",
			hp_bar_mask = "teammate_hp_bar_mask",
			hp_bar = {
				texture_id = "teammate_hp_bar_color_tint_1",
				draw_health_bar = true,
				bar_value = 1,
				internal_bar_value = 0,
			},
			total_health_bar = {
				texture_id = "teammate_hp_bar_1",
				draw_health_bar = true,
				bar_value = 1,
				internal_bar_value = 0,
			},
			grimoire_bar = {
				texture_id = "hud_panel_hp_bar_bg_grimoire",
				uvs = { { 0, 0 }, { 1, 1 } },
			},
		},
		style = {
			total_health_bar = {
				size = { health_bar_size[1], health_bar_size[2] },
				color = {255,255,255,255},
				offset = { health_bar_offset[1], health_bar_offset[2], health_bar_offset[3] + 17 },
				gradient_threshold = 1,
			},
			hp_bar = {
				size = { health_bar_size[1], health_bar_size[2] },
				color = {255,255,255,255},
				offset = { health_bar_offset[1], health_bar_offset[2], health_bar_offset[3] + 18 },
				gradient_threshold = 1,
			},
			grimoire_bar = {
				size = { health_bar_size[1], health_bar_size[2] },
				color = {255,255,255,255},
				offset = { health_bar_offset[1], health_bar_offset[2], health_bar_offset[3] + 19 },
			},
			grimoire_debuff_divider = {
				masked = true,
				size = { 3, 28 },
				color = {255,255,255,255},
				offset = { health_bar_offset[1], health_bar_offset[2], 23 },
			},
			hp_bar_highlight = {
				size = { 100, 17 },
				offset = { (health_bar_offset[1] + health_bar_size[1]/2) - 100/2, health_bar_offset[2] - 7, health_bar_offset[3] + 20 },
				color = {0,255,255,255},
			},
		},
		offset = {0,-55*portrait_scale,0},
		scenegraph_id = "pivot",
	}
end

local widget_definitions = {
	
	

	portrait_static = UIWidgets.create_portrait_frame("portrait_pivot", "default", "-", portrait_scale, RETAINED_MODE_ENABLED),
	default_dynamic = create_dynamic_portait_widget(),
	default_static = create_static_widget(),

	health_dynamic = create_dynamic_health_widget(),
	versus_insignia_static = UIWidgets.create_small_insignia("insignia_pivot", 1, nil, nil, nil, RETAINED_MODE_ENABLED), 
	
}

local features_list = {
	equipment = false,
	ammo = false,
	ability = false,
	damage = true,
}

local widget_name_by_feature = {
	static = {
		
		default = "default_static",
		portrait_frame = "portrait_static",
		level = "default_static",
		versus_insignia = "versus_insignia_static", 
		
		player_name = "default_static",
	},
	dynamic = {
		health = "health_dynamic",
		default = "default_dynamic",
		
		
		status_icon = "default_dynamic",
		
		damage = "damage_dynamic",
	},
}

local damage_widget_definitions = UnitFramesUiUtils.create_damage_widget( "team", 4 )

return {
	weapon_slot_widget_settings = weapon_slot_widget_settings,
	inventory_index_by_slot = inventory_index_by_slot,
	inventory_consumable_icons = inventory_consumable_icons,
	features_list = features_list,
	widget_name_by_feature = widget_name_by_feature,
	scenegraph_definition = scenegraph_definition,
	widget_definitions = widget_definitions,

	damage_widget_definitions = damage_widget_definitions,
}
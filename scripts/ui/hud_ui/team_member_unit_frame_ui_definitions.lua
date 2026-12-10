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
	portrait_pivot_parent = {
		parent = "root",
		position = { 50, 0, 1 }, 

		size = { 0, 0 },
		vertical_alignment = "top",
		horizontal_alignment = "left",
	},
	
	player_status = {
		parent = "root",
		position = {0,0,0},
		size = {0,0},
		vertical_alignment = "top",
		horizontal_alignment = "left",
	},
	
	pivot = {
		parent = "portrait_pivot_parent",
		position = { 0, 0, 0 },
		size = { 0, 0 },
	},
	pivot_dragger = {
		parent = "pivot",
		position = { 0, 0, 0 },
		size = { 100, 200 },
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
				{	pass_type = "texture",
					texture_id = "ability_bar_bg",
					style_id = "ability_bar_bg",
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
			hp_bar_fg = "hud_teammate_hp_bar_frame",
			ability_bar_bg = "hud_teammate_ability_bar_bg",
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
			ability_bar_bg = {
				size = { 92, 5 },
				offset = { (health_bar_offset[1] + health_bar_size[1]/2) - 92/2, (health_bar_offset[2] - 9), health_bar_offset[3] + 15 },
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
				{	pass_type = "texture",
					texture_id = "ammo_indicator",
					style_id = "ammo_indicator",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content)
						local ammo_progress = content.ammo_percent
						return ammo_progress and (ammo_progress > 0 and ammo_progress <= 0.33)
					end,
				},
				{	pass_type = "texture",
					texture_id = "ammo_indicator_empty",
					style_id = "ammo_indicator",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content)
						local ammo_progress = content.ammo_percent
						return ammo_progress and ammo_progress <= 0
					end,
				},
				{	pass_type = "text",
					style_id = "respawn_countdown_text",
					text_id = "respawn_countdown_text",
					retained_mode = false,
					content_check_function = function(content)
						return true
					end,
				},
				{	
					pass_type = "texture",
					texture_id = "numeric_ui_ammo_indicator",
					style_id = "ammo_indicator",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content)
						local ammo_progress = content.ammo_percent
						local should_hide = ammo_progress and ((ammo_progress > 0 and ammo_progress <= 0.33) or ammo_progress <= 0 )
						return Application.user_setting("numeric_ui") and content.has_ranged_weapon and not should_hide
					end,
				},
				{	
					pass_type = "texture",
					texture_id = "ability_cooldown_indicator",
					style_id = "ability_cooldown_indicator",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content)
						return Application.user_setting("numeric_ui") and content.on_cooldown
					end,
				},
				{
					pass_type = "text",
					text_id = "ammo_count",
					style_id = "ammo_count",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content)
						return Application.user_setting("numeric_ui") and content.has_ranged_weapon
					end,

				},
				{
					pass_type = "text",
					text_id = "ammo_count",
					style_id = "ammo_count_shadow",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content)
						return Application.user_setting("numeric_ui") and content.has_ranged_weapon
					end,
				},
				{
					pass_type = "text",
					text_id = "ability_cooldown",
					style_id = "ability_cooldown",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content)
						return Application.user_setting("numeric_ui") and content.on_cooldown
					end,
				},
				{
					pass_type = "text",
					text_id = "ability_cooldown",
					style_id = "ability_cooldown_shadow",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content)
						return Application.user_setting("numeric_ui") and content.on_cooldown
					end,
				},
				{
					pass_type = "texture",
					texture_id = "brush_stroke",
					style_id = "brush_stroke",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content)
						return Application.user_setting("numeric_ui")
					end,
				},
			},
		},
		content = {
			ammo_indicator = "unit_frame_ammo_low",
			ammo_indicator_empty = "unit_frame_ammo_empty",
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
			ammo_bar = {
				bar_value = 1,
				texture_id = "hud_teammate_ammo_bar_fill",
				uvs = { { 0, 0 }, { 1, 1 } },
			},

			
			numeric_ui_ammo_indicator = "unit_frame_ammo",
			ability_cooldown_indicator = "numeric_ui_ultimatecd_icon",
			has_ranged_weapon = false,
			ammo_count = "",
			ability_cooldown = "",
			on_cooldown = false,
			can_use_ability = false,
			brush_stroke = "numeric_ui_brush_stroke",

			
			respawn_countdown_text = "",
			respawn_timer = 0,
			total_countdown_time = 0,
			last_counts = 4,
			state = "hidden",
			total_fadeout_time = 0.66,

		},
		style = {
			ammo_indicator = {
				size = { 32, 32 },
				offset = {60,-40,5},
				color = {255,255,255,255},
			},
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
				text_color = {255,255,168,0},
				font_type = "hell_shark",
				font_size = 64,
				offset = {0, 0, 16},
				horizontal_alignment = "center",
				vertical_alignment = "center",
				scenegraph_id = "portrait_pivot",
			},
			ability_cooldown_indicator = {
				size = { 32, 32 },
				offset = { 60 , 
					((health_bar_offset[2] + health_bar_size[2]/2) - 12/2)-1 + 1 -45 
					, 5 },
				color = {255,255,255,255},
			},
			ammo_count = {
				font_size = 18,
				font_type = "hell_shark_header",
				vertical_alignment = "center",
				horizontal_alignment = "left",
				text_color = {255,250,250,250},
				offset = { 
					(health_bar_offset[1] + health_bar_size[1] + 50),
					((health_bar_offset[2] + health_bar_size[2]/2) - 17/2)-1 + 1,
					health_bar_offset[3] + 22 
				},
				size = health_bar_size,
			},
			ammo_count_shadow = {
				font_size = 18,
				font_type = "hell_shark_header",
				vertical_alignment = "center",
				horizontal_alignment = "left",
				text_color = {255,0,0,0},
				offset = { 
					(health_bar_offset[1] + health_bar_size[1] + 50) + 1,
					((health_bar_offset[2] + health_bar_size[2]/2) - 17/2)-1 + 1,
					health_bar_offset[3] + 21 
				},
				size = health_bar_size,
			},
			ability_cooldown = {
				word_wrap = true,
				font_size = 18,
				font_type = "hell_shark_header",
				vertical_alignment = "center",
				horizontal_alignment = "left",
				text_color = {255,250,250,250},
				offset = { 
					(health_bar_offset[1] + health_bar_size[1] + 50),
					((health_bar_offset[2] + health_bar_size[2]/2) - 12/2)-1 + 1 -32,
					health_bar_offset[3] + 22 
				},
				size = health_bar_size,
			},
			ability_cooldown_shadow = {
				word_wrap = true,
				font_size = 18,
				font_type = "hell_shark_header",
				vertical_alignment = "center",
				horizontal_alignment = "left",
				text_color = {255,0,0,0},
				offset = { 
					(health_bar_offset[1] + health_bar_size[1] + 50) + 1,
					((health_bar_offset[2] + health_bar_size[2]/2) - 12/2)-1 + 1 - 32,
					health_bar_offset[3] + 21 
				},
				size = health_bar_size,
			},
			brush_stroke = {
				size = { 210, 74 },
				offset = {
					-60,
					-76,
					0
				},
				color = {255,0,0,0},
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

local function create_dynamic_loadout_widget()
	return {
		element = {
			passes = {
				{ 	pass_type = "texture",
					texture_id = "item_slot_1",
					style_id = "item_slot_1",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content)
						return content.draw_health_bar
					end,
				},
				{ 	pass_type = "texture",
					texture_id = "item_slot_bg_1",
					style_id = "item_slot_bg_1",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content)
						return content.draw_health_bar
					end,
				},
				{ 	pass_type = "texture",
					texture_id = "slot_frame",
					style_id = "item_slot_frame_1",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content)
						return content.draw_health_bar
					end,
				},
				{ 	pass_type = "texture",
					texture_id = "item_slot_highlight",
					style_id = "item_slot_highlight_1",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content)
						return content.draw_health_bar
					end,
				},
				{ 	pass_type = "texture",
					texture_id = "item_slot_2",
					style_id = "item_slot_2",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content)
						return content.draw_health_bar
					end,
				},
				{ 	pass_type = "texture",
					texture_id = "item_slot_bg_2",
					style_id = "item_slot_bg_2",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content)
						return content.draw_health_bar
					end,
				},
				{ 	pass_type = "texture",
					texture_id = "slot_frame",
					style_id = "item_slot_frame_2",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content)
						return content.draw_health_bar
					end,
				},
				{ 	pass_type = "texture",
					texture_id = "item_slot_highlight",
					style_id = "item_slot_highlight_2",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content)
						return content.draw_health_bar
					end,
				},
				{ 	pass_type = "texture",
					texture_id = "item_slot_3",
					style_id = "item_slot_3",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content)
						return content.draw_health_bar
					end,
				},
				{ 	pass_type = "texture",
					texture_id = "item_slot_bg_3",
					style_id = "item_slot_bg_3",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content)
						return content.draw_health_bar
					end,
				},
				{ 	pass_type = "texture",
					texture_id = "slot_frame",
					style_id = "item_slot_frame_3",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content)
						return content.draw_health_bar
					end,
				},
				{ 	pass_type = "texture",
					texture_id = "item_slot_highlight",
					style_id = "item_slot_highlight_3",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content)
						return content.draw_health_bar
					end,
				},
				{ pass_type = "text",
					text_id = "item_count_1",
					style_id = "item_count_1",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content, style)
						return content.draw_health_bar and content.item_count_1
					end,
				},
				{ pass_type = "text",
					text_id = "item_count_1",
					style_id = "item_count_shadow_1",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content, style)
						return content.draw_health_bar and content.item_count_1
					end,
				},
				{ pass_type = "text",
					text_id = "item_count_2",
					style_id = "item_count_2",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content, style)
						return content.draw_health_bar and content.item_count_2
					end,
				},
				{ pass_type = "text",
					text_id = "item_count_2",
					style_id = "item_count_shadow_2",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content, style)
						return content.draw_health_bar and content.item_count_2
					end,
				},
				{ pass_type = "text",
					text_id = "item_count_3",
					style_id = "item_count_3",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content, style)
						return content.draw_health_bar and content.item_count_3
					end,
				},
				{ pass_type = "text",
					text_id = "item_count_3",
					style_id = "item_count_shadow_3",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content, style)
						return content.draw_health_bar and content.item_count_3
					end,
				},
			},
		},
		content = {
			draw_health_bar = true,
			item_slot_1 = "icons_placeholder",
			item_slot_2 = "icons_placeholder",
			item_slot_3 = "icons_placeholder",
			item_slot_highlight = "hud_inventory_slot_small_pickup",
			item_slot_bg_1 = "hud_inventory_slot_bg_small_01",
			item_slot_bg_2 = "hud_inventory_slot_bg_small_01",
			item_slot_bg_3 = "hud_inventory_slot_bg_small_01",
			slot_frame = "hud_inventory_slot_small",
		},
		style = {
			item_slot_bg_1 = {
				size = { 29*slot_scale, 29*slot_scale },
				offset = { -35, 0, 7 },
				color = {255,255,255,255},
			},
			item_slot_frame_1 = {
				size = { 29*slot_scale, 29*slot_scale },
				offset = { -35, 0, 15 },
				color = {255,255,255,255},
			},
			item_slot_1 = {
				size = { 25, 25 },
				offset = { -35 + 2.5, 2, 8 },
				color = {255,255,255,255},
			},
			item_slot_highlight_1 = {
				size = { 29*slot_scale, 29*slot_scale },
				offset = { -35, 0, 10 },
				color = {0,255,255,255},
			},
			item_slot_bg_2 = {
				size = { 29*slot_scale, 29*slot_scale },
				offset = { 0, 0, 7 },
				color = {255,255,255,255},
			},
			item_slot_frame_2 = {
				size = { 29*slot_scale, 29*slot_scale },
				offset = { 0, 0, 15 },
				color = {255,255,255,255},
			},
			item_slot_2 = {
				size = { 25, 25 },
				offset = { 2.5, 2, 8 },
				color = {255,255,255,255},
			},
			item_slot_highlight_2 = {
				size = { 29*slot_scale, 29*slot_scale },
				offset = { 0, 0, 10 },
				color = {0,255,255,255},
			},
			item_slot_bg_3 = {
				size = { 29*slot_scale, 29*slot_scale },
				offset = { 35, 0, 7 },
				color = {255,255,255,255},
			},
			item_slot_frame_3 = {
				size = { 29*slot_scale, 29*slot_scale },
				offset = { 35, 0, 15 },
				color = {255,255,255,255},
			},
			item_slot_3 = {
				size = { 25, 25 },
				offset = { 35 + 2.5, 2, 8 },
				color = {255,255,255,255},
			},
			item_slot_highlight_3 = {
				size = { 29*slot_scale, 29*slot_scale },
				offset = { 35, 0, 10 },
				color = {0,255,255,255},
			},
			item_count_1 = {
				localize = false,
				font_size = 14,
				word_wrap = false,
				font_type = "hell_shark",
				vertical_alignment = "bottom",
				horizontal_alignment = "right",
				text_color = Colors.get_color_table_with_alpha("white", 255),
				offset = { 26 - 35, -1, 12 },
			},
			item_count_shadow_1 = {
				localize = false,
				font_size = 14,
				word_wrap = false,
				font_type = "hell_shark",
				vertical_alignment = "bottom",
				horizontal_alignment = "right",
				text_color = Colors.get_color_table_with_alpha("black", 255),
				offset = { 26 - 35 + 1, 0, 11 },
			},
			item_count_2 = {
				localize = false,
				font_size = 14,
				word_wrap = false,
				font_type = "hell_shark",
				vertical_alignment = "bottom",
				horizontal_alignment = "right",
				text_color = Colors.get_color_table_with_alpha("white", 255),
				offset = { 26, -1, 12 },
			},
			item_count_shadow_2 = {
				localize = false,
				font_size = 14,
				word_wrap = false,
				font_type = "hell_shark",
				vertical_alignment = "bottom",
				horizontal_alignment = "right",
				text_color = Colors.get_color_table_with_alpha("black", 255),
				offset = { 26 + 1, 0, 11 },
			},
			item_count_3 = {
				localize = false,
				font_size = 14,
				word_wrap = false,
				font_type = "hell_shark",
				vertical_alignment = "bottom",
				horizontal_alignment = "right",
				text_color = Colors.get_color_table_with_alpha("white", 255),
				offset = { 26 + 35, -1, 12 },
			},
			item_count_shadow_3 = {
				localize = false,
				font_size = 14,
				word_wrap = false,
				font_type = "hell_shark",
				vertical_alignment = "bottom",
				horizontal_alignment = "right",
				text_color = Colors.get_color_table_with_alpha("black", 255),
				offset = { 26 + 35 + 1, 0, 11 },
			},
		},
		offset = { -15, health_bar_offset[2] - 96, 0 },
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
					
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content)
						return content.display_portrait_icon
					end,
				},
				{
					pass_type = "text",
					text_id = "numeric_health",
					style_id = "numeric_health",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content)
						return Application.user_setting("numeric_ui") 
					end,
				},
				{
					pass_type = "text",
					text_id = "numeric_health",
					style_id = "numeric_health_shadow",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content)
						return Application.user_setting("numeric_ui")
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

			numeric_health = "-/-",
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
			numeric_health = {
				word_wrap = true,
				font_size = 12,
				font_type = "arial",
				vertical_alignment = "center",
				horizontal_alignment = "center",
				text_color = {255,250,250,250},
				offset = { 
					health_bar_offset[1] - 4,
					health_bar_offset[2] - 10 ,
					health_bar_offset[3] + 22 
				},
				size = {100,30},
			},
			numeric_health_shadow = {
				word_wrap = true,
				font_size = 12,
				font_type = "arial",
				vertical_alignment = "center",
				horizontal_alignment = "center",
				text_color = {255,0,0,0},
				offset = { 
					health_bar_offset[1] - 4 + 1,
					health_bar_offset[2] -10 + 1,
					health_bar_offset[3] + 21 
				},
				size = {100,30},
			},
		},
		offset = {0,-55*portrait_scale,0},
		scenegraph_id = "pivot",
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

						local bar_length = 92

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
				texture_id = "hud_teammate_ability_bar_fill",
				uvs = { { 0, 0 }, { 1, 1 } },
			},

		},
		style = {
			ability_bar = {
				size = { 92, 5 },
				color = {255,255,255,255},
				offset = { (health_bar_offset[1] + health_bar_size[1]/2) - 92/2, (health_bar_offset[2] - 9), health_bar_offset[3] + 18 },
			},
		},
		offset = {0,-55*portrait_scale,0},
		scenegraph_id = "pivot",
	}
end

local widget_definitions = {
	
	loadout_dynamic = create_dynamic_loadout_widget(),

	portrait_static = UIWidgets.create_portrait_frame("portrait_pivot", "default", "-", portrait_scale, RETAINED_MODE_ENABLED),
	default_dynamic = create_dynamic_portait_widget(),
	default_static = create_static_widget(),

	health_dynamic = create_dynamic_health_widget(),
	ability_dynamic = create_dynamic_ability_widget(),
	versus_insignia_static = UIWidgets.create_small_insignia("insignia_pivot", 0, nil, nil, nil, RETAINED_MODE_ENABLED), 
	
}

local features_list = {
	equipment = true,
	ammo = true,
	ability = true,
	damage = false,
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
		equipment = "loadout_dynamic",
		weapons = "loadout_dynamic",
		default = "default_dynamic",
		ammo = "default_dynamic",
		
		
		status_icon = "default_dynamic",
		
		ability = "ability_dynamic",
		damage = "damage_dynamic",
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
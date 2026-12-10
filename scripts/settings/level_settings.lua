require "scripts/settings/game_mode_settings"

WARM_CAMERA_BACKLIGHT = {
	color = Vector3Box(1, 0.8, 0.6),
	intensity = 0.0,
	start_falloff = 2, 
	end_falloff = 20,
	falloff_exponent = 1, 
}

COLD_CAMERA_BACKLIGHT = {
	color = Vector3Box(0.9, 0.7, 0.6),
	intensity = 0.015,
	start_falloff = 0, 
	end_falloff = 5,
	falloff_exponent = 1, 
}

LevelSettings = LevelSettings or {}

require "scripts/settings/dlc_settings"

DLCUtils.dofile("level_settings")

LevelSettingsDefaultStartLevel = Development.parameter("gdc") and "magnus" or "inn_level"


DummyAnyLevel = {
	display_name = "map_screen_quickplay_button",
	level_id = "any",
	level_image = "level_image_any",
	small_level_image = "any_small_image",
}


LevelSettings.editor_level = {
	display_name	= "level_editor",
	level_name		= "__level_editor_test",
	packages = {
		"resource_packages/levels/debug/whitebox",
	},
	level_particle_effects	= {},
	level_screen_effects = {},
	knocked_down_setting = "knocked_down",
	conflict_settings = "level_editor",
	player_aux_bus_name = "environment_reverb_outside",
	source_aux_bus_name = "environment_reverb_outside_source",
	environment_state = "exterior",
	ambient_sound_event = "silent_default_world_sound",
	locations = {},
	level_image = "level_image_any",
	loading_ui_package_name = "loading_screen_1",
	no_terror_events = true,
}


LevelSettings.inn_level = {
	display_name	= "level_name_keep",
	level_name		= "levels/inn/world",
	packages = {
		"resource_packages/levels/inn_dependencies",
		"resource_packages/levels/inn",
		"resource_packages/levels/tomes/inn_tome",
	},
	hub_level = true,
	use_keep_decorations = true,
	level_particle_effects	= {},
	level_screen_effects = {},
	knocked_down_setting = "knocked_down",
	conflict_settings = "inn_level",
	mechanism = "adventure",
	game_mode = "inn",

	skip_generate_spawns = true, 	
	preload_no_enemies = true,
	no_nav_mesh = false,
	no_bots_allowed = true,
	player_aux_bus_name = "environment_reverb_outside",
	source_aux_bus_name = "environment_reverb_outside_source",
	environment_state = "interior",
	ambient_sound_event = "silent_default_world_sound",
	level_image = "level_icon_inn_level",
	loading_ui_package_name = "loading_screen_15",
	locations = {
		"location_keep_armoury",
		"location_keep_bardins_room",
		"location_keep_waystone",
		"location_keep_courtyard",
		"location_keep_forge",
		"location_keep_kerillians_room",
		"location_keep_krubers_room",
		"location_keep_saltzpyres_room",
		"location_keep_siennas_room",
		"location_keep_trophy_room",
		"location_keep_lohners_room",
		"location_keep_study",
		"location_keep_mysterious_tower",
	},
	has_multiple_loading_images = true,
	loot_objectives = {
	},
	pickup_settings = {
		{ 
			primary = {
				grenades = 5,
				ammo = 2,
				level_events = {
					explosive_barrel = 4,
					lamp_oil = 4,
				},
			},
		},
	},
	no_terror_events = true,
}

LevelSettings.inn_level_celebrate = {
	display_name	= "level_name_keep",
	level_name		= "levels/inn/event_decoration/celebrate/world",
	packages = {
		"resource_packages/levels/inn_dependencies",
		"resource_packages/levels/inn",
		"resource_packages/levels/inn_celebrate",
		"resource_packages/levels/tomes/inn_celebrate_tome",
	},
	hub_level = true,
	use_keep_decorations = true,	
	level_particle_effects	= {},
	level_screen_effects = {},
	knocked_down_setting = "knocked_down",
	conflict_settings = "inn_level",
	mechanism = "adventure",
	game_mode = "inn",
	skip_generate_spawns = true, 	
	preload_no_enemies = true,
	no_nav_mesh = false,
	no_bots_allowed = true,
	player_aux_bus_name = "environment_reverb_outside",
	source_aux_bus_name = "environment_reverb_outside_source",
	environment_state = "interior",
	ambient_sound_event = "silent_default_world_sound",
	level_image = "level_icon_inn_level",
	loading_ui_package_name = "loading_screen_15",
	locations = {},
	has_multiple_loading_images = true,
	loot_objectives = {
	},
	pickup_settings = {
		{ 
			primary = {
				grenades = 5,
				ammo = 2,
				level_events = {
					explosive_barrel = 4,
					lamp_oil = 4,
				},
			},
		},
	},
	no_terror_events = true,
	small_level_image = "inn_level_small_image",
}

LevelSettings.inn_level_halloween = {
	display_name	= "level_name_keep",
	level_name		= "levels/inn/event_decoration/halloween/world",
	packages = {
		"resource_packages/levels/inn_dependencies",
		"resource_packages/levels/inn",
		"resource_packages/levels/inn_halloween",
		"resource_packages/levels/tomes/inn_halloween_tome",
	},
	hub_level = true,
	use_keep_decorations = true,	
	level_particle_effects	= {},
	level_screen_effects = {},
	knocked_down_setting = "knocked_down",
	conflict_settings = "inn_level",
	mechanism = "adventure",
	game_mode = "inn",
	skip_generate_spawns = true, 	
	preload_no_enemies = true,
	no_nav_mesh = false,
	no_bots_allowed = true,
	player_aux_bus_name = "environment_reverb_outside",
	source_aux_bus_name = "environment_reverb_outside_source",
	environment_state = "interior",
	ambient_sound_event = "silent_default_world_sound",
	level_image = "level_icon_inn_level",
	loading_ui_package_name = "loading_screen_15",
	locations = {},
	has_multiple_loading_images = true,
	loot_objectives = {},
	pickup_settings = {
		{ 
			primary = {
				grenades = 5,
				ammo = 2,
				level_events = {
					explosive_barrel = 4,
					lamp_oil = 4,
				},
			},
		},
	},
	no_terror_events = true,
	small_level_image = "inn_level_small_image",
}

LevelSettings.inn_level_skulls = {
	display_name	= "level_name_keep",
	level_name		= "levels/inn/event_decoration/skulls/world",
	packages = {
		"resource_packages/levels/inn_dependencies",
		"resource_packages/levels/inn",
		"resource_packages/levels/inn_skulls",
		"resource_packages/levels/tomes/inn_skulls_tome",
	},
	hub_level = true,
	use_keep_decorations = true,	
	level_particle_effects	= {},
	level_screen_effects = {},
	knocked_down_setting = "knocked_down",
	conflict_settings = "inn_level",
	mechanism = "adventure",
	game_mode = "inn",
	skip_generate_spawns = true, 	
	preload_no_enemies = true,
	no_nav_mesh = false,
	no_bots_allowed = true,
	player_aux_bus_name = "environment_reverb_outside",
	source_aux_bus_name = "environment_reverb_outside_source",
	environment_state = "interior",
	ambient_sound_event = "silent_default_world_sound",
	level_image = "level_icon_inn_level",
	loading_ui_package_name = "loading_screen_15",
	locations = {},
	has_multiple_loading_images = true,
	loot_objectives = {
	},
	pickup_settings = {
		{ 
			primary = {
				grenades = 5,
				ammo = 2,
				level_events = {
					explosive_barrel = 4,
					lamp_oil = 4,
				},
			},
		},
	},
	no_terror_events = true,
	debug_environment_level_flow_event = "keep_event_skulls",
	small_level_image = "inn_level_small_image",
}

LevelSettings.inn_level_sonnstill = {
	display_name	= "level_name_keep",
	level_name		= "levels/inn/event_decoration/sonnstill/world",
	packages = {
		"resource_packages/levels/inn_dependencies",
		"resource_packages/levels/inn",
		"resource_packages/levels/inn_sonnstill",
		"resource_packages/levels/tomes/inn_sonnstill_tome",
	},
	hub_level = true,
	use_keep_decorations = true,	
	level_particle_effects	= {},
	level_screen_effects = {},
	knocked_down_setting = "knocked_down",
	conflict_settings = "inn_level",
	mechanism = "adventure",
	game_mode = "inn",
	skip_generate_spawns = true, 	
	preload_no_enemies = true,
	no_nav_mesh = false,
	no_bots_allowed = true,
	player_aux_bus_name = "environment_reverb_outside",
	source_aux_bus_name = "environment_reverb_outside_source",
	environment_state = "interior",
	ambient_sound_event = "silent_default_world_sound",
	level_image = "level_icon_inn_level",
	loading_ui_package_name = "loading_screen_15",
	locations = {},
	has_multiple_loading_images = true,
	loot_objectives = {},
	pickup_settings = {
		{ 
			primary = {
				grenades = 5,
				ammo = 2,
				level_events = {
					explosive_barrel = 4,
					lamp_oil = 4,
				},
			},
		},
	},
	no_terror_events = true,
	debug_environment_level_flow_event = "keep_event_sonnstill",
	small_level_image = "inn_level_small_image",
}

LevelSettings.farmlands = {
	display_name	= "level_name_farmlands",
	description_text = "nik_loading_screen_farmland_01",
	level_name		= "levels/honduras/farmlands/world",
	packages = {
		"resource_packages/levels/honduras/farmlands_common",
		"resource_packages/levels/honduras/farmlands",
		"resource_packages/levels/honduras/farmlands_meta",
	},
	environment_variations = {
		"wv_dawn_rain_01",
	},
	level_particle_effects	= {},
	level_screen_effects = {},
	knocked_down_setting = "knocked_down",
	player_aux_bus_name = "environment_reverb_outside",
	source_aux_bus_name = "environment_reverb_outside_source",
	environment_state = "exterior",
	ambient_sound_event = "silent_default_world_sound",
	default_surface_material = "dirt",
	pickup_settings = {
		default = {
			primary = {
				healing = {
					first_aid_kit = 4,
					healing_draught = 3,
				},
				potions = 4,
				grenades = 4,
				ammo = 4,
				painting_scrap = 3,
				level_events = {
					explosive_barrel = 4,
					lamp_oil = 4,
				},
			},
			secondary = {
				healing = 3,
				potions = 6,
				grenades = 4,
				ammo = 3,
			},
		},
		normal = { 
			primary = {
				healing = {
					first_aid_kit = 8,
					healing_draught = 6,
				},
				potions = 8,
				grenades = 8,
				ammo = 8,
				painting_scrap = 3,
				level_events = {
					explosive_barrel = 4,
					lamp_oil = 4,
				},
			},
			secondary = {
				healing = 6,
				potions = 12,
				grenades = 8,
				ammo = 6,
			},
		},
	},
	loading_screen_wwise_events = {
		"nik_loading_screen_farmland_01", 
		"nik_loading_screen_farmland_02",
		dr_engineer = {"pdr_de_loading_screen_farmland_01", "pdr_de_loading_screen_farmland_02"},
		we_thornsister = {"pwe_st_loading_screen_farmland_01", "pwe_st_loading_screen_farmland_02"},
		es_questingknight = {"pes_gk_loading_screen_farmland_01", "pes_gk_loading_screen_farmland_02"},
		wh_priest = {"pwh_wp_loading_screen_farmland_01", "pwh_wp_loading_screen_farmland_02"},
		bw_necromancer = {"pbw_nm_loading_screen_farmland_01", "pbw_nm_loading_screen_farmland_02"},
	},
	locations = {
		"location_farmlands_farmlands",
		"location_farmlands_wet_field",
		"location_farmlands_oak_hill",
		"location_farmlands_farmstead_01",
		"location_farmlands_farmstead_02",
		"location_farmlands_farmstead_03",
	},
	level_image = "level_icon_09",
	loading_ui_package_name = "loading_screen_7",
	use_mini_patrols = false,
	boss_spawning_method = "hand_placed",
	act = "act_3",
	unlockable = true,
	act_presentation_order = 1,
	act_unlock_order = 0,
	main_game_level = true,
}

LevelSettings.catacombs = {
	display_name	= "level_name_catacombs",
	description_text = "nik_loading_screen_catacombs_02",
	level_name		= "levels/honduras/catacombs/world",
	packages = {
		"resource_packages/levels/honduras/catacombs_common",
		"resource_packages/levels/honduras/catacombs",
	},
	level_particle_effects	= {},
	level_screen_effects = {},
	knocked_down_setting = "knocked_down",
	player_aux_bus_name = "environment_reverb_outside",
	source_aux_bus_name = "environment_reverb_outside_source",
	environment_state = "exterior",
	ambient_sound_event = "silent_default_world_sound",
	boss_spawning_method = "hand_placed",
	default_surface_material = "stone",
	pickup_settings = {
		default = {
			primary = {
				healing = {
					first_aid_kit = 3,
					healing_draught = 5,
				},
				potions = 4,
				grenades = 4,
				ammo = 7,
				painting_scrap = 3,
				
				level_events = {
					explosive_barrel = 4,
					lamp_oil = 4,
				},
			},
			secondary = {
				healing = 2,
				potions = 2,
				grenades = 2,
				ammo = 2,
			},
		},
		normal = { 
			primary = {
				healing = {
					first_aid_kit = 6,
					healing_draught = 10,
				},
				potions = 8,
				grenades = 8,
				ammo = 14,
				painting_scrap = 3,
				level_events = {
					explosive_barrel = 4,
					lamp_oil = 4,
				},
			},
			secondary = {
				healing = 6,
				potions = 12,
				grenades = 8,
				ammo = 6,
			},
		},
	},
	loading_screen_wwise_events = {
		"nik_loading_screen_catacombs_01", 
		"nik_loading_screen_catacombs_02",
		dr_engineer = {"pdr_de_loading_screen_catacombs_01", "pdr_de_loading_screen_catacombs_02"},
		we_thornsister = {"pwe_st_loading_screen_catacombs_01", "pwe_st_loading_screen_catacombs_02"},
		es_questingknight = {"pes_gk_loading_screen_catacombs_01", "pes_gk_loading_screen_catacombs_02"},
		wh_priest = {"pwh_wp_loading_screen_catacombs_01", "pwh_wp_loading_screen_catacombs_02"},
		bw_necromancer = {"pbw_nm_loading_screen_catacombs_01", "pbw_nm_loading_screen_catacombs_02"},
	},
	locations = {
		"location_catacombs_temple",
		"location_catacombs_hospice",
		"location_catacombs_library",
		"location_catacombs_sanitarium",
		"location_catacombs_helmgart_sewers",
		"location_catacombs_large_sewer_tunnel",
		"location_catacombs_puzzle_elevator",
		"location_catacombs_puzzle_room",
		"location_catacombs_nurgle_sewers_01",
		"location_catacombs_nurgle_sewers_02",
		"location_catacombs_nurgle_plaza",
		"location_catacombs_catacombs_start",
		"location_catacombs_large_staircase",
		"location_catacombs_large_cave_catacombs",
		"location_catacombs_cave_road_to_ritual",
		"location_catacombs_ritual_room",
	},
	level_image = "level_icon_03",
	loading_ui_package_name = "loading_screen_4",
	use_mini_patrols = false,
	act = "act_1",
	unlockable = true,
	act_presentation_order = 2,
	act_unlock_order = 1,
	main_game_level = true,
}

LevelSettings.elven_ruins = {
	display_name	= "level_name_elven_ruins",
	description_text = "nik_loading_screen_elven_ruins_02",
	level_name		= "levels/honduras/elven_ruins/world",
	packages = {
		"resource_packages/levels/honduras/elven_ruins_common",
		"resource_packages/levels/honduras/elven_ruins",
	},
	environment_variations = {
		"wv_dawn_rain_01",
	},
	level_particle_effects	= {},
	level_screen_effects = {},
	knocked_down_setting = "knocked_down",
	player_aux_bus_name = "environment_reverb_outside",
	source_aux_bus_name = "environment_reverb_outside_source",
	environment_state = "exterior",
	ambient_sound_event = "silent_default_world_sound",
	boss_spawning_method = "hand_placed",
	default_surface_material = "forest_grass",
	pickup_settings = {
		default = {
			primary = {
				healing = {
					first_aid_kit = 3,
					healing_draught = 4,
				},
				potions = 3,
				grenades = 3,
				ammo = 3,
				painting_scrap = 3,
				level_events = {
					explosive_barrel = 3,
					lamp_oil = 3,
				},
			},
			secondary = {
				healing = 6,
				potions = 5,
				grenades =5,
				ammo = 4,
			},
		},
		normal = { 
			primary = {
				healing = {
					first_aid_kit = 6,
					healing_draught = 8,
				},
				potions = 6,
				grenades = 6,
				ammo = 6,
				painting_scrap = 3,
				level_events = {
					explosive_barrel = 3,
					lamp_oil = 3,
				},
			},
			secondary = {
				healing = 12,
				potions = 10,
				grenades = 10,
				ammo = 8,
			},
		},
	},
	loading_screen_wwise_events = {
		"nik_loading_screen_elven_ruins_01", 
		"nik_loading_screen_elven_ruins_02",
		dr_engineer = {"pdr_de_loading_screen_elven_ruins_01", "pdr_de_loading_screen_elven_ruins_02"},
		we_thornsister = {"pwe_st_loading_screen_elven_ruins_01", "pwe_st_loading_screen_elven_ruins_02"},
		es_questingknight = {"pes_gk_loading_screen_elven_ruins_01", "pes_gk_loading_screen_elven_ruins_02"},
		wh_priest = {"pwh_wp_loading_screen_elven_ruins_01", "pwh_wp_loading_screen_elven_ruins_02"},
		bw_necromancer = {"pbw_nm_loading_screen_elven_ruins_01", "pbw_nm_loading_screen_elven_ruins_02"},
	},
	level_image = "level_icon_05",
	loading_ui_package_name = "loading_screen_6",
	locations = {
		"location_elven_forest",
		"location_elven_maze",
		"location_elven_riverbed",
		"location_elven_ruins",
		"location_elven_start",
		"location_elven_puzzle",
		"location_elven_cave",
	},
	act = "act_2",
	unlockable = true,
	act_presentation_order = 1,
	act_unlock_order = 0,
	main_game_level = true,
}

LevelSettings.mines = {
	display_name	= "level_name_mines",
	description_text = "nik_loading_screen_mines_01",
	level_name		= "levels/honduras/mines/world",
	packages = {
		"resource_packages/levels/honduras/mines_common",
		"resource_packages/levels/honduras/mines",
	},
	level_particle_effects	= {},
	level_screen_effects = {},
	knocked_down_setting = "knocked_down",
	player_aux_bus_name = "environment_reverb_outside",
	source_aux_bus_name = "environment_reverb_outside_source",
	environment_state = "exterior",
	camera_backlight = COLD_CAMERA_BACKLIGHT,
	ambient_sound_event = "silent_default_world_sound",
	default_surface_material = "stone",
	boss_spawning_method = "hand_placed",
	
	
	boss_events = {
		max_events_of_this_kind = { event_boss = 1 },
	},
	darkness_settings = {
		disable_screen_fx = true,
		volumes = {
			"environment_darkness_01",
		},
		player_light_intensity = 0.15,
	},
	pickup_settings = {
		default = {
			primary = {
				healing = {
					first_aid_kit = 3,
					healing_draught = 5,
				},
				potions = 4,
				grenades = 4,
				ammo = 5,
				painting_scrap = 3,
				level_events = {
					explosive_barrel = 4,
					lamp_oil = 4,
				},
			},
			secondary = {
				healing = 2,
				potions = 2,
				grenades = 3,
				ammo = 2,
			},
		},
		normal = { 
			primary = {
				healing = {
					first_aid_kit = 6,
					healing_draught = 10,
				},
				potions = 8,
				grenades = 8,
				ammo = 10,
				painting_scrap = 3,
				level_events = {
					explosive_barrel = 4,
					lamp_oil = 4,
				},
			},
			secondary = {
				healing = 4,
				potions = 4,
				grenades = 6,
				ammo = 4,
			},
		},
	},
	loading_screen_wwise_events = {
		"nik_loading_screen_mines_01", 
		"nik_loading_screen_mines_02",
		dr_engineer = {"pdr_de_loading_screen_mines_01", "pdr_de_loading_screen_mines_02"},
		we_thornsister = {"pwe_st_loading_screen_mines_01", "pwe_st_loading_screen_mines_02"},
		es_questingknight = {"pes_gk_loading_screen_mines_01", "pes_gk_loading_screen_mines_02"},
		wh_priest = {"pwh_wp_loading_screen_mines_01", "pwh_wp_loading_screen_mines_02"},
		bw_necromancer = {"pbw_nm_loading_screen_mines_01", "pbw_nm_loading_screen_mines_02"},
	},
	locations = {
		"location_mines_mine",
		"location_mines_tilted_room",
		"location_mines_loading_dock",
		"location_mines_double_tracks",
		"location_mines_middle_troll_cave",
		"location_mines_middle_mine_cave",
		"location_mines_tunnel_crossing",
		"location_mines_dark_payload",
		"location_mines_dark_payload_loop",
		"location_mines_dark_payload_bridge",
		"location_mines_troll_pantry",
		"location_mines_large_troll_cave",
		"location_mines_end_event_cave",
	},
	level_image = "level_icon_02",
	loading_ui_package_name = "loading_screen_2",
	use_mini_patrols = false,
	act = "act_1",
	unlockable = true,
	act_presentation_order = 3,
	act_unlock_order = 2,
	main_game_level = true,
}

LevelSettings.ground_zero = {
	display_name	= "level_name_ground_zero",
	description_text = "nik_loading_screen_ground_zero_01",
	level_name		= "levels/honduras/ground_zero/world",
	packages = {
		"resource_packages/levels/honduras/ground_zero_common",
		"resource_packages/levels/honduras/ground_zero",
	},
	environment_variations = {
		"wv_dusk_snow_01",
	},
	level_particle_effects	= {},
	level_screen_effects = {},
	knocked_down_setting = "knocked_down",
	player_aux_bus_name = "environment_reverb_outside",
	source_aux_bus_name = "environment_reverb_outside_source",
	environment_state = "exterior",
	ambient_sound_event = "silent_default_world_sound",
	boss_spawning_method = "hand_placed",
	default_surface_material = "dirt",
	pickup_settings = {
		default = {
			primary = {
				healing = {
					first_aid_kit = 2,
					healing_draught = 3,
				},
				potions = 3,
				grenades = 3,
				ammo = 4,
				painting_scrap = 3,
				level_events = {
					explosive_barrel = 3,
					lamp_oil = 3,
				},
			},
			secondary = {
				healing = 5,
				potions = 5,
				grenades = 5,
				ammo = 4,
			},
		},
		normal = { 
			primary = {
				healing = {
					first_aid_kit = 4,
					healing_draught = 6,
				},
				potions = 6,
				grenades = 6,
				ammo = 8,
				painting_scrap = 3,
				level_events = {
					explosive_barrel = 3,
					lamp_oil = 3,
				},
			},
			secondary = {
				healing = 10,
				potions = 10,
				grenades = 10,
				ammo = 8,
			},
		},
	},
	loading_screen_wwise_events = {
		"nik_loading_screen_ground_zero_01", 
		"nik_loading_screen_ground_zero_02",
		dr_engineer = {"pdr_de_loading_screen_ground_zero_01", "pdr_de_loading_screen_ground_zero_02"},
		we_thornsister = {"pwe_st_loading_screen_ground_zero_01", "pwe_st_loading_screen_ground_zero_02"},
		es_questingknight = {"pes_gk_loading_screen_ground_zero_01", "pes_gk_loading_screen_ground_zero_02"},
		wh_priest = {"pwh_wp_loading_screen_ground_zero_01", "pwh_wp_loading_screen_ground_zero_02"},
		bw_necromancer = {"pbw_nm_loading_screen_ground_zero_01", "pbw_nm_loading_screen_ground_zero_02"},
	},
	locations = {
		"location_ground_zero_upper_terrace",
		"location_ground_zero_lower_terrace",
		"location_ground_zero_canals",
		"location_ground_zero_hole",
		"location_ground_zero_center",
		"location_ground_zero_center_2",
		"location_ground_zero_boss",
		"location_ground_zero_end",
	},
	level_image = "level_icon_04",
	loading_ui_package_name = "loading_screen_10",
	act = "act_1",
	unlockable = true,
	act_presentation_order = 4,
	act_unlock_order = 3,
	boss_level = true,
	main_game_level = true,
}

LevelSettings.fort = {
	display_name = "level_name_forest_fort", 
	description_text = "nik_loading_screen_fort_01",
	level_name = "levels/honduras/fort/world", 
	packages = {
		"resource_packages/levels/honduras/fort_common",
		"resource_packages/levels/honduras/fort",
		"resource_packages/levels/honduras/fort_meta",
	},
	environment_variations = {
		"wv_dawn_snow_01",
	},
	level_particle_effects = {}, 
	level_screen_effects = {}, 
	knocked_down_setting = "knocked_down", 
	player_aux_bus_name = "environment_reverb_outside", 
	source_aux_bus_name = "environment_reverb_outside_source", 
	environment_state = "exterior", 
	ambient_sound_event = "silent_default_world_sound", 
	locations = {
		"location_fort_river_road",
		"location_fort_south_bridge",
		"location_fort_river_bank",
		"location_fort_river_crossing",
		"location_fort_rocky_path",
		"location_fort_muddy_path",
		"location_fort_hidden_entrance",
		"location_fort_inner_yard",
		"location_fort_north_yard",
		"location_fort_north_bridge",
	},
	boss_spawning_method = "hand_placed",
	level_image = "level_icon_06", 
	loading_ui_package_name = "loading_screen_8", 
	default_surface_material = "stone_wet",

	pickup_settings = {
		default = {
			primary = {
				healing = {
					first_aid_kit = 6,
					healing_draught = 6,
				},
				potions = 5,
				grenades = 6,
				ammo = 5,
				painting_scrap = 3,
				level_events = {
					explosive_barrel = 2,
					lamp_oil = 2,
				},
			},
			secondary = {
				healing = 5,
				potions = 4,
				grenades = 4,
				ammo = 5,
			},
		},
		normal = { 
			primary = {
				healing = {
					first_aid_kit = 12,
					healing_draught = 12,
				},
				potions = 10,
				grenades = 12,
				ammo = 10,
				painting_scrap = 3,
				level_events = {
					explosive_barrel = 4,
					lamp_oil = 4,
				},
			},
			secondary = {
				healing = 10,
				potions = 8,
				grenades = 8,
				ammo = 10,
			},
		},
	},

	loading_screen_wwise_events = {
		"nik_loading_screen_fort_01", 
		"nik_loading_screen_fort_02",
		dr_engineer = {"pdr_de_loading_screen_fort_01", "pdr_de_loading_screen_fort_02"},
		we_thornsister = {"pwe_st_loading_screen_fort_01", "pwe_st_loading_screen_fort_02"},
		es_questingknight = {"pes_gk_loading_screen_fort_01", "pes_gk_loading_screen_fort_02"},
		wh_priest = {"pwh_wp_loading_screen_fort_01", "pwh_wp_loading_screen_fort_02"},
		bw_necromancer = {"pbw_nm_loading_screen_fort_01", "pbw_nm_loading_screen_fort_02"},
	},
	act = "act_2",
	unlockable = true,
	act_presentation_order = 3,
	act_unlock_order = 2,
	main_game_level = true,
}

 LevelSettings.ussingen = {
	display_name	= "level_name_ussingen",
	description_text = "nik_loading_screen_ussingen_02",
	level_name		= "levels/honduras/ussingen/world",
	packages = {
		"resource_packages/levels/honduras/ussingen_common",
		"resource_packages/levels/honduras/ussingen",
	},
	environment_variations = {
		"wv_midnight_fog_01",
	},
	level_particle_effects	= {},
	level_screen_effects = {},
	knocked_down_setting = "knocked_down",
	player_aux_bus_name = "environment_reverb_outside",
	source_aux_bus_name = "environment_reverb_outside_source",
	environment_state = "exterior",
	climate_type = "",
	default_surface_material = "dirt",
	ambient_sound_event = "silent_default_world_sound",
	locations = {
		"location_ussingen_outside_town",
		"location_ussingen_town",
		"location_ussingen_cellar_01",
		"location_ussingen_burnt_down_block",
		"location_ussingen_big_house",
		"location_ussingen_burning_corpses",
		"location_ussingen_cellar_02",
		"location_ussingen_before_mansion",
		"location_ussingen_mansion",
		"location_ussingen_after_mansion",
		"location_ussingen_leaving_town",
	},
	boss_spawning_method = "hand_placed",
	pickup_settings = {
		default = {
			primary = {
				healing = {
					first_aid_kit = 2,
					healing_draught = 3,
				},
				potions = 3,
				grenades = 3,
				ammo = 4,
				painting_scrap = 3,
				level_events = {
					explosive_barrel = 3,
					lamp_oil = 3,
				},
			},
			secondary = {
				healing = 5,
				potions = 5,
				grenades = 5,
				ammo = 3,
			},
		},
		normal = { 
			primary = {
				healing = {
					first_aid_kit = 4,
					healing_draught = 6,
				},
				potions = 6,
				grenades = 6,
				ammo = 8,
				painting_scrap = 3,
				level_events = {
					explosive_barrel = 3,
					lamp_oil = 3,
				},
			},
			secondary = {
				healing = 10,
				potions = 10,
				grenades = 10,
				ammo = 6,
			},
		},
	},
	loading_screen_wwise_events = {
		"nik_loading_screen_ussingen_01", 
		"nik_loading_screen_ussingen_02",
		dr_engineer = {"pdr_de_loading_screen_ussingen_01", "pdr_de_loading_screen_ussingen_02"},
		we_thornsister = {"pwe_st_loading_screen_ussingen_01", "pwe_st_loading_screen_ussingen_02"},
		es_questingknight = {"pes_gk_loading_screen_ussingen_01", "pes_gk_loading_screen_ussingen_02"},
		wh_priest = {"pwh_wp_loading_screen_ussingen_01", "pwh_wp_loading_screen_ussingen_02"},
		bw_necromancer = {"pbw_nm_loading_screen_ussingen_01", "pbw_nm_loading_screen_ussingen_02"},
	},
	level_image = "level_icon_10",
	loading_ui_package_name = "loading_screen_11",
	use_mini_patrols = true, 
	act = "act_3",
	unlockable = true,
	act_presentation_order = 2,
	act_unlock_order = 1,
	main_game_level = true,
}

LevelSettings.ussingen_demo = {
	 display_name	= "level_name_ussingen",
	 level_name		= "levels/debug/ussingen_demo/world",
	 packages = {
		"resource_packages/levels/debug/ussingen_demo",
	},
	 level_particle_effects	= {},
	 level_screen_effects = {},
	 mechanism = "adventure",
	 game_mode = "demo",
	 knocked_down_setting = "knocked_down",
	 player_aux_bus_name = "environment_reverb_outside",
	 source_aux_bus_name = "environment_reverb_outside_source",
	 environment_state = "exterior",
	 climate_type = "",
	 default_surface_material = "dirt",
	 ambient_sound_event = "silent_default_world_sound",
	 locations = {
	 
	 
	 
	 
	 
	 
	 
	 
	 
	 
	 
	 },
	 boss_spawning_method = "hand_placed",
	 conflict_settings = "demo",
	 pickup_settings = {
	 














 
		 { 
			 healing = 12,
			 potions = 8,
			 grenades = 7,
			 ammo = 12,
			 level_events = {
						 explosive_barrel = 2,
						 lamp_oil = 3,
						},
		 },
		 { 
			 healing = 13,
			 potions = 8,
			 grenades = 7,
			 ammo = 12,
			 level_events = {
						 explosive_barrel = 2,
						 lamp_oil = 3,
						},
		 },
		 { 
			 healing = 8,
			 potions = 8,
			 grenades = 7,
			 ammo = 12,
			 level_events = {
						 explosive_barrel = 2,
						 lamp_oil = 3,
						},
		 },
		 { 
			 healing = 8,
			 potions = 8,
			 grenades = 7,
			 ammo = 12,
			 level_events = {
						 explosive_barrel = 2,
						 lamp_oil = 3,
						},
		 },
		 { 
			 healing = 8,
			 potions = 8,
			 grenades = 7,
			 ammo = 12,
			 level_events = {
						 explosive_barrel = 2,
						 lamp_oil = 3,
						},
		 },
	 },
	 level_image = "level_icon_10",
	 loading_ui_package_name = "loading_screen_how_to_play",
	 use_mini_patrols = true, 
	 act = "act_3",
	 unlockable = true,
	 act_unlock_order = 1,
	 no_terror_events = true,
}

LevelSettings.skaven_stronghold = {
	display_name	= "level_name_skaven_stronghold",
	description_text = "nik_loading_screen_skaven_stronghold_01",
	level_name		= "levels/honduras/skaven_stronghold/world",
	packages = {
		"resource_packages/levels/honduras/skaven_stronghold_common",
		"resource_packages/levels/honduras/skaven_stronghold",
	},
	level_particle_effects	= {},
	level_screen_effects = {},
	knocked_down_setting = "knocked_down",
	player_aux_bus_name = "environment_reverb_outside",
	source_aux_bus_name = "environment_reverb_outside_source",
	environment_state = "exterior",
	ambient_sound_event = "silent_default_world_sound",
	locations = {
		"location_stronghold_mountains",
		"location_stronghold_dwarf_entrance_hall",
		"location_stronghold_dwarf_interiors",
		"location_stronghold_dwarf_rail_tracks",
		"location_stronghold_dwarf_water_wheels",
		"location_stronghold_dwarf_foundry",
		"location_stronghold_skaven_city",
		"location_stronghold_skaven_transport_area",
		"location_stronghold_dwarf_aqueducts",
		"location_stronghold_warlord_nest",
	},
	boss_spawning_method = "hand_placed",
	default_surface_material = "stone",
	pickup_settings = {
		default = {
			primary = {
				healing = {
					first_aid_kit = 5,
					healing_draught = 5,
				},
				potions = 4,
				grenades = 4,
				ammo = 4,
				painting_scrap = 3,
				level_events = {
					explosive_barrel = 4,
					lamp_oil = 4,
				},
			},
			secondary = {
				healing = 4,
				potions = 4,
				grenades = 4,
				ammo = 4,
			},
		},
		normal = { 
			primary = {
				healing = {
					first_aid_kit = 10,
					healing_draught = 10,
				},
				potions = 8,
				grenades = 8,
				ammo = 8,
				painting_scrap = 3,
				level_events = {
					explosive_barrel = 4,
					lamp_oil = 4,
				},
			},
			secondary = {
				healing = 8,
				potions = 8,
				grenades = 8,
				ammo = 8,
			},
		},
	},
	loading_screen_wwise_events = {
		"nik_loading_screen_skaven_stronghold_01", 
		"nik_loading_screen_skaven_stronghold_02",
		dr_engineer = {"pdr_de_loading_screen_skaven_stronghold_01", "pdr_de_loading_screen_skaven_stronghold_02"},
		we_thornsister = {"pwe_st_loading_screen_skaven_stronghold_01", "pwe_st_loading_screen_skaven_stronghold_02"},
		es_questingknight = {"pes_gk_loading_screen_skaven_stronghold_01", "pes_gk_loading_screen_skaven_stronghold_02"},
		wh_priest = {"pwh_wp_loading_screen_skaven_stronghold_01", "pwh_wp_loading_screen_skaven_stronghold_02"},
		bw_necromancer = {"pbw_nm_loading_screen_skaven_stronghold_01", "pbw_nm_loading_screen_skaven_stronghold_02"},
	},
	level_image = "level_icon_08",
	loading_ui_package_name = "loading_screen_3",
	conflict_settings = "skaven",
	act = "act_2",
	unlockable = true,
	act_presentation_order = 4,
	act_unlock_order = 3,
	boss_level = true,
	main_game_level = true,
}
LevelSettings.military = {
	display_name	= "level_name_military",
	description_text = "nik_loading_screen_helmgart_military_01",
	level_name		= "levels/honduras/military/world",
	packages = {
		"resource_packages/levels/honduras/military_common",
		"resource_packages/levels/honduras/military",
		"resource_packages/levels/honduras/military_meta",
	},
	environment_variations = {
		"wv_midnight_storm_01",
	},
	level_particle_effects	= {},
	level_screen_effects = {},
	knocked_down_setting = "knocked_down",
	player_aux_bus_name = "environment_reverb_outside",
	source_aux_bus_name = "environment_reverb_outside_source",
	environment_state = "exterior",
	ambient_sound_event = "silent_default_world_sound",
	boss_spawning_method = "hand_placed",
	default_surface_material = "stone",
	pickup_settings = {
		default = {
			primary = {
				healing = {
					first_aid_kit = 3,
					healing_draught = 5,
				},
				potions = 4,
				grenades = 4,
				ammo = 4,
				painting_scrap = 3,
				level_events = {
					explosive_barrel = 4,
					lamp_oil = 4,
				},
			},
			secondary = {
				healing = 2,
				potions = 2,
				grenades = 2,
				ammo = 3,
			},
		},
		normal = { 
			primary = {
				healing = {
					first_aid_kit = 6,
					healing_draught = 10,
				},
				potions = 8,
				grenades = 8,
				ammo = 4,
				painting_scrap = 3,
				level_events = {
					explosive_barrel = 4,
					lamp_oil = 4,
				},
			},
			secondary = {
				healing = 6,
				potions = 12,
				grenades = 8,
				ammo = 6,
			},
		},
	},
	loading_screen_wwise_events = {
		"nik_loading_screen_helmgart_military_01", 
		"nik_loading_screen_helmgart_military_02",
		dr_engineer = {"pdr_de_loading_screen_helmgart_military_01", "pdr_de_loading_screen_helmgart_military_02"},
		we_thornsister = {"pwe_st_loading_screen_helmgart_military_01", "pwe_st_loading_screen_helmgart_military_02"},
		es_questingknight = {"pes_gk_loading_screen_helmgart_military_01", "pes_gk_loading_screen_helmgart_military_02"},
		wh_priest = {"pwh_wp_loading_screen_helmgart_military_01", "pwh_wp_loading_screen_helmgart_military_02"},
		bw_necromancer = {"pbw_nm_loading_screen_helmgart_military_01", "pbw_nm_loading_screen_helmgart_military_02"},
	}, 
	locations = {
		"location_military_streets_01",
		"location_military_streets_02",
		"location_military_streets_03",
		"location_military_streets_04",
		"location_military_fort",
		"location_military_tower",
		"location_military_interior",
		"location_military_wall_01",
		"location_military_wall_event",
		"location_military_wall_02",
		"location_military_wall_03",
		"location_military_road_to_temple",
		"location_military_temple",
	},
	level_image = "level_icon_01",
	loading_ui_package_name = "loading_screen_13",
	use_mini_patrols = false, 
	act = "act_1",
	unlockable = true,
	act_presentation_order = 1,
	act_unlock_order = 0,
	main_game_level = true,
}

LevelSettings.prologue = {
	display_name	= "level_name_prologue",
	level_image 	= "level_icon_00",
	level_name		= "levels/honduras/prologue/world",
	packages = {
		"resource_packages/levels/honduras/prologue",
	},
	level_particle_effects	= {},
	level_screen_effects = {},
	knocked_down_setting = "knocked_down",
	player_aux_bus_name = "environment_reverb_outside",
	source_aux_bus_name = "environment_reverb_outside_source",
	environment_state = "exterior",
	ambient_sound_event = "silent_default_world_sound",
	default_surface_material = "stone_wet",
	pickup_settings = {
		{ 
			healing = 8,
			potions = 4,
			grenades = 4,
			ammo = 4,
		},
	},
	rare_events = {
		disabled = true,
	},
	locations = {},
	loading_ui_package_name = "loading_screen_9",
	use_mini_patrols = false, 
	boss_spawning_method = "hand_placed",
	conflict_settings = "tutorial",
	mechanism = "adventure",
	game_mode = "tutorial",
	act = "prologue",
	unlockable = true,
	main_game_level = true,
	loot_objectives = {},
	tutorial_level = true,
}

LevelSettings.skittergate = {
	display_name	= "level_name_skittergate",
	description_text = "nik_loading_screen_skittergate_01",
	level_name		= "levels/honduras/skittergate/world",
	packages = {
		"resource_packages/levels/honduras/skittergate_common",
		"resource_packages/levels/honduras/skittergate",
	},
	environment_variations = {
		"wv_midnight_snow_01",
	},
	level_particle_effects	= {},
	level_screen_effects = {},
	knocked_down_setting = "knocked_down",
	player_aux_bus_name = "environment_reverb_outside",
	source_aux_bus_name = "environment_reverb_outside_source",
	environment_state = "exterior",
	ambient_sound_event = "silent_default_world_sound",
	default_surface_material = "dirt",
	pickup_settings = {
		default = {
			primary = {
				healing = {
					first_aid_kit = 8,
					healing_draught = 8,
				},
				potions = 7,
				grenades = 7,
				ammo = 8,
				painting_scrap = 3,
				level_events = {
					explosive_barrel = 4,
					lamp_oil = 4,
				},
			},
			secondary = {
				healing = 5,
				potions = 4,
				grenades = 4,
				ammo = 5,
			},
		},
		normal = { 
			primary = {
				healing = {
					first_aid_kit = 16,
					healing_draught = 16,
				},
				potions = 14,
				grenades = 14,
				ammo = 16,
				painting_scrap = 3,
				level_events = {
					explosive_barrel = 4,
					lamp_oil = 4,
				},
			},
			secondary = {
				healing = 10,
				potions = 8,
				grenades = 8,
				ammo = 10,
			},
		},
	},
	loading_screen_wwise_events = {
		"nik_loading_screen_skittergate_01", 
		"nik_loading_screen_skittergate_02",
		dr_engineer = {"pdr_de_loading_screen_skittergate_01", "pdr_de_loading_screen_skittergate_02"},
		we_thornsister = {"pwe_st_loading_screen_skittergate_01", "pwe_st_loading_screen_skittergate_02"},
		es_questingknight = {"pes_gk_loading_screen_skittergate_01", "pes_gk_loading_screen_skittergate_02"},
		wh_priest = {"pwh_wp_loading_screen_skittergate_01", "pwh_wp_loading_screen_skittergate_02"},
		bw_necromancer = {"pbw_nm_loading_screen_skittergate_01", "pbw_nm_loading_screen_skittergate_02"},
	},
	locations = {
		"location_skittergate_helmgart",
		"location_skittergate_helmgart_sinkhole",
		"location_skittergate_helmgart_skittergate",
		"location_skittergate_norsca_skittergate",
		"location_skittergate_norsca_crater",
		"location_skittergate_norsca_sea",
		"location_skittergate_rotblood_docks",
		"location_skittergate_rotblood_camp",
	},
	level_image = "level_icon_13",
	loading_ui_package_name = "loading_screen_14",
	use_mini_patrols = false, 
	boss_spawning_method = "hand_placed",
	act = "act_4",
	unlockable = true,
	act_presentation_order = 1,
	act_unlock_order = 0,
	required_acts = { "act_1", "act_2", "act_3" },
	boss_level = true,
	main_game_level = true,
}

LevelSettings.bell = {
	display_name	= "level_name_bell",
	description_text = "nik_loading_screen_bell_01",
	level_name		= "levels/honduras/bell/world",
	packages = {
		"resource_packages/levels/honduras/bell_common",
		"resource_packages/levels/honduras/bell",
		"resource_packages/levels/honduras/bell_meta",
	},
	environment_variations = {
		"wv_dusk_snow_01",
	},
	level_particle_effects	= {},
	level_screen_effects = {},
	knocked_down_setting = "knocked_down",
	player_aux_bus_name = "environment_reverb_outside",
	source_aux_bus_name = "environment_reverb_outside_source",
	environment_state = "exterior",
	ambient_sound_event = "silent_default_world_sound",
	default_surface_material = "stone_wet",
	pickup_settings = {
		default = {
			primary = {
				healing = {
					first_aid_kit = 5,
					healing_draught = 5,
				},
				potions = 6,
				grenades = 6,
				ammo = 6,
				painting_scrap = 3,
				level_events = {
					explosive_barrel = 4,
					lamp_oil = 4,
				},
			},
			secondary = {
				healing = 5,
				potions = 5,
				grenades = 5,
				ammo = 6,
			},
		},
		normal = { 
			primary = {
				healing = {
					first_aid_kit = 10,
					healing_draught = 10,
				},
				potions = 12,
				grenades = 12,
				ammo = 12,
				painting_scrap = 3,
				level_events = {
					explosive_barrel = 4,
					lamp_oil = 4,
				},
			},
			secondary = {
				healing = 10,
				potions = 10,
				grenades = 10,
				ammo = 12,
			},
		},
	},
	loading_screen_wwise_events = {
		"nik_loading_screen_bell_01", 
		"nik_loading_screen_bell_02",
		dr_engineer = {"pdr_de_loading_screen_bell_01", "pdr_de_loading_screen_bell_02"},
		we_thornsister = {"pwe_st_loading_screen_bell_01", "pwe_st_loading_screen_bell_02"},
		es_questingknight = {"pes_gk_loading_screen_bell_01", "pes_gk_loading_screen_bell_02"},
		wh_priest = {"pwh_wp_loading_screen_bell_01", "pwh_wp_loading_screen_bell_02"},
		bw_necromancer = {"pbw_nm_loading_screen_bell_01", "pbw_nm_loading_screen_bell_02"},
	},
	locations = {
		"location_bell_winery",
		"location_bell_boulevard",
		"location_bell_south",
		"location_bell_slums",
		"location_bell_market_alley",
		"location_bell_market",
		"location_bell_hill_street",
		"location_bell_hill_street_junction",
		"location_bell_hill_park",
		"location_bell_serpentine",
		"location_bell_mountain",
		"location_bell_northside",
		"location_bell_platz",
	},
	level_image = "level_icon_07",
	loading_ui_package_name = "loading_screen_1",
	use_mini_patrols = false,
	boss_spawning_method = "hand_placed",
	act = "act_2",
	unlockable = true,
	act_presentation_order = 2,
	act_unlock_order = 1,
	main_game_level = true,
}

LevelSettings.nurgle = {
	display_name	= "level_name_nurgle", 
	description_text = "nik_loading_screen_nurgle_01",
	level_name		= "levels/honduras/nurgle/world",
	packages = {
		"resource_packages/levels/honduras/nurgle",
	},
	environment_variations = {
		"wv_midnight_storm_01",
	},
	level_particle_effects	= {},
	level_screen_effects = {},
	knocked_down_setting = "knocked_down",
	player_aux_bus_name = "environment_reverb_outside",
	source_aux_bus_name = "environment_reverb_outside_source",
	environment_state = "exterior",
	ambient_sound_event = "silent_default_world_sound",
	default_surface_material = "mud",
	pickup_settings = {
		default = {
			primary = {
				healing = {
					first_aid_kit = 3,
					healing_draught = 3,
				},
				potions = 4,
				grenades = 4,
				ammo = 5,
				painting_scrap = 3,
				level_events = {
					explosive_barrel = 4,
					lamp_oil = 4,
				},
			},
			secondary = {
				healing = 4,
				potions = 2,
				grenades = 2,
				ammo = 4,
			},
		},
		normal = { 
			primary = {
				healing = {
					first_aid_kit = 6,
					healing_draught = 6,
				},
				potions = 8,
				grenades = 8,
				ammo = 10,
				painting_scrap = 3,
				level_events = {
					explosive_barrel = 4,
					lamp_oil = 4,
				},
			},
			secondary = {
				healing = 8,
				potions = 4,
				grenades = 4,
				ammo = 8,
			},
		},
	},
	loading_screen_wwise_events = {
		"nik_loading_screen_nurgle_01_short", 
		"nik_loading_screen_nurgle_02_short",
		dr_engineer = {"pdr_de_loading_screen_nurgle_01", "pdr_de_loading_screen_nurgle_02"},
		we_thornsister = {"pwe_st_loading_screen_nurgle_01", "pwe_st_loading_screen_nurgle_02"},
		es_questingknight = {"pes_gk_loading_screen_nurgle_01", "pes_gk_loading_screen_nurgle_02"},
		wh_priest = {"pwh_wp_loading_screen_nurgle_01", "pwh_wp_loading_screen_nurgle_02"},
		bw_necromancer = {"pbw_nm_loading_screen_nurgle_01", "pbw_nm_loading_screen_nurgle_02"},
	},
	locations = {
		"location_nurgle_start_area",
		"location_nurgle_bandit_hideout_01",
		"location_nurgle_twin_bridge_canyon",
		"location_nurgle_big_cave",
		"location_nurgle_bandit_hideout_02",
		"location_nurgle_loading_dock",
		"location_nurgle_river",
		"location_nurgle_skaven_cave",
		"location_nurgle_nurgle_canyon_01",
		"location_nurgle_nurgle_canyon_02",
		"location_nurgle_small_plaza",
		"location_nurgle_vines_corridor",
		"location_nurgle_ruins",
		"location_nurgle_swamp",
		"location_nurgle_end_event",
	},
	level_image = "level_icon_11",
	loading_ui_package_name = "loading_screen_5",
	use_mini_patrols = false,
	boss_spawning_method = "hand_placed",

	darkness_settings = {
		volumes = {
			"environment_darkness",
		},
		player_light_intensity = 0.1,
	},
	act = "act_3",
	unlockable = true,
	act_presentation_order = 3,
	act_unlock_order = 2,
	main_game_level = true,
}

LevelSettings.warcamp = {
	display_name	= "level_name_warcamp", 
	description_text = "nik_loading_screen_chaos_war_camp_01",
	level_name		= "levels/honduras/warcamp/world",
	packages = {
		"resource_packages/levels/honduras/warcamp_common",
		"resource_packages/levels/honduras/warcamp",
	},
	environment_variations = {
		"wv_midnight_fog_01",
	},
	level_particle_effects	= {},
	level_screen_effects = {},
	knocked_down_setting = "knocked_down",
	player_aux_bus_name = "environment_reverb_outside",
	source_aux_bus_name = "environment_reverb_outside_source",
	environment_state = "exterior",
	ambient_sound_event = "silent_default_world_sound",
	default_surface_material = "mud",
	pickup_settings = {
		default = {
			primary = {
				healing = {
					first_aid_kit = 3,
					healing_draught = 5,
				},
				potions = 4,
				grenades = 4,
				ammo = 5,
				painting_scrap = 3,
				level_events = {
					explosive_barrel = 2,
					lamp_oil = 2,
				},
			},
			secondary = {
				healing = 3,
				potions = 2,
				grenades = 3,
				ammo = 4,
			},
		},
		normal = { 
			primary = {
				healing = {
					first_aid_kit = 6,
					healing_draught = 10,
				},
				potions = 8,
				grenades = 8,
				ammo = 10,
				painting_scrap = 3,
				level_events = {
					explosive_barrel = 2,
					lamp_oil = 3,
				},
			},
			secondary = {
				healing = 6,
				potions = 4,
				grenades = 6,
				ammo = 8,
			},
		},
	},
	loading_screen_wwise_events = {
		"nik_loading_screen_chaos_war_camp_01", 
		"nik_loading_screen_chaos_war_camp_02",
		dr_engineer = {"pdr_de_loading_screen_chaos_war_camp_01", "pdr_de_loading_screen_chaos_war_camp_02"},
		we_thornsister = {"pwe_st_loading_screen_chaos_war_camp_01", "pwe_st_loading_screen_chaos_war_camp_02"},
		es_questingknight = {"pes_gk_loading_screen_chaos_war_camp_01", "pes_gk_loading_screen_chaos_war_camp_02"},
		wh_priest = {"pwh_wp_loading_screen_chaos_war_camp_01", "pwh_wp_loading_screen_chaos_war_camp_02"},
		bw_necromancer = {"pbw_nm_loading_screen_chaos_war_camp_01", "pbw_nm_loading_screen_chaos_war_camp_02"},
	},
	level_image = "level_icon_12",
	loading_ui_package_name = "loading_screen_12",
	use_mini_patrols = false,
	boss_spawning_method = "hand_placed",
	locations = {
		"location_warcamp_intro",
		"location_warcamp_ravine",
		"location_warcamp_hermit",
		"location_warcamp_village",
		"location_warcamp_jagged_rocks",
		"location_warcamp_hanging_tree",
		"location_warcamp_supply_area",
		"location_warcamp_lower",
		"location_warcamp_middle",
		"location_warcamp_upper",
		"location_warcamp_arena",
	},
	act = "act_3",
	unlockable = true,
	act_presentation_order = 4,
	act_unlock_order = 3,
	boss_level = true,
	main_game_level = true,
}

for level_key, level_data in pairs(LevelSettings) do
	if level_data.display_name then
		level_data.level_id = level_key

		level_data.mechanism = level_data.mechanism or "adventure"
		level_data.act_unlock_order = level_data.act_unlock_order or 0

		if level_data.mechanism == "adventure" then
			level_data.loot_objectives = level_data.loot_objectives or {
				grimoire = 2,
				tome = 3,
				loot_die = 0,
				painting_scrap = 0
			}
		end
	end
end



local level_settings = LevelSettings
for _, dlc in pairs(DLCSettings) do
	local extra_level_packages = dlc.extra_level_packages
	if extra_level_packages then
		for level_key, extra_packages in pairs(extra_level_packages) do
			local settings = level_settings[level_key]
			
			
			if settings  then
				local packages = settings.packages
				table.append(packages, extra_packages)
			end
		end
	end
end










dofile "scripts/settings/level_unlock_settings"
LevelSettings.whitebox_empty = {
	display_name	= "level_whitebox_empty",
	level_name		= "levels/debug/whitebox_empty/world",
	packages = {
		"resource_packages/levels/debug/whitebox_empty",
	},
	level_particle_effects	= {},
	level_screen_effects = {},
	knocked_down_setting = "knocked_down",
	player_aux_bus_name = "environment_reverb_outside",
	source_aux_bus_name = "environment_reverb_outside_source",
	environment_state = "exterior",
	ambient_sound_event = "silent_default_world_sound",
	locations = {},
	level_image = "level_image_any",
	loading_ui_package_name = "loading_screen_1",
	no_terror_events = true,
}

LevelSettings.whitebox_gameplay = {
	display_name = "whitebox_gameplay",
	level_name = "levels/debug/whitebox_gameplay/world",
	packages = {
		"resource_packages/levels/debug/whitebox_gameplay",
		"resource_packages/levels/inn_dependencies",
		"resource_packages/levels/ui_keep_menu"
	},
	level_particle_effects	= {},
	level_screen_effects = {},
	knocked_down_setting = "knocked_down",
	player_aux_bus_name = "environment_reverb_outside",
	source_aux_bus_name = "environment_reverb_outside_source",
	environment_state = "exterior",
	ambient_sound_event = "silent_default_world_sound",
	locations = {
		"location_debug_interactibles",
		"location_debug_enemies",
		"location_debug_pickups",
		"location_debug_ladders",
	},
	level_image = "level_image_any",
	loading_ui_package_name = "loading_screen_2",
	
	hub_level = true,
	no_terror_events = true,
	boss_spawning_method = nil, 
	pickup_settings = {
		default = {
			primary = {
				healing = {
					first_aid_kit = 5,
					healing_draught = 2,
				},
				potions = 2,
				grenades = 2,
				ammo = 2,
				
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
	},
}

LevelSettings.whitebox_bosses = {
	display_name	= "level_whitebox_bosses",
	level_name		= "levels/debug/whitebox_bosses/world",
	map_sorting 	= 0,
	packages = {
		"resource_packages/levels/debug/whitebox_bosses",
	},
	level_particle_effects	= {},
	level_screen_effects = {},
	knocked_down_setting = "knocked_down",
	music_won_state = "won_boat",
	player_aux_bus_name = "environment_reverb_outside",
	source_aux_bus_name = "environment_reverb_outside_source",
	environment_state = "exterior",
	ambient_sound_event = "silent_default_world_sound",
	pickup_settings = {
		{ 
			healing = 14,
			potions = 10,
			grenades = 9,
			ammo = 8,
			lorebook_pages = 0,
		},
		{ 
			healing = 15,
			potions = 10,
			grenades = 9,
			ammo = 8,
			lorebook_pages = 0,
		},
		{ 
			healing = 10,
			potions = 10,
			grenades = 9,
			ammo = 8,
			lorebook_pages = 0,
		},
		{ 
			healing = 10,
			potions = 10,
			grenades = 9,
			ammo = 8,
			lorebook_pages = 0,
		},
		{ 
			healing = 10,
			potions = 10,
			grenades = 9,
			ammo = 8,
			lorebook_pages = 0,
		},
	},
	locations = {
		"Greyseer_stormfiend_boss",
		"Warcamp_exalted_champion",
		"Chaos_exalted_sorcerer",
		"Catacombs_end_event",
		"Skaven_warlord"
	},
	level_image = "level_image_any",
	loading_ui_package_name = "loading_screen_1",
	boss_spawning_method = nil, 
	use_mini_patrols = true,
	no_terror_events = true,
}

LevelSettings.tutorial_basics = {
	display_name	= "tutorial_basics",
	level_name		= "levels/debug/tutorial_basics/world",
	packages = {
		"resource_packages/levels/debug/tutorial_basics",
	},
	level_particle_effects	= {},
	level_screen_effects = {},
	knocked_down_setting = "knocked_down",
	player_aux_bus_name = "environment_reverb_outside",
	source_aux_bus_name = "environment_reverb_outside_source",
	environment_state = "exterior",
	ambient_sound_event = "silent_default_world_sound",
	locations = {},
	level_image = "level_image_any",
	loading_ui_package_name = "loading_screen_1",
	no_terror_events = false,
	conflict_settings = "disabled",
}

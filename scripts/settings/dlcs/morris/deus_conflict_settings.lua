IntensitySettings.deus_default = {
	disabled = false,
	max_intensity = 25 * 4,				
	decay_per_second = 2,				
	decay_delay = 3,					

	
	intensity_add_per_percent_dmg_taken = 0.5 * 2,
	intensity_add_knockdown = 25 * 2,
	intensity_add_pounced_down = 5 * 2,
	intensity_add_nearby_kill = 0.5 * 2,		

	
	difficulty_overrides = {
		hard = {
			intensity_add_per_percent_dmg_taken = 0.75*2,
			decay_per_second = 3,
		},
		harder = {
			intensity_add_per_percent_dmg_taken = 0.5*2,
			decay_per_second = 3,
		},
		hardest = {
			intensity_add_per_percent_dmg_taken = 0.25*2,
			decay_per_second = 4,
		},
		cataclysm = {
			intensity_add_per_percent_dmg_taken = 0.10*2,
			decay_per_second = 6,
		},
		cataclysm_2 = {
			intensity_add_per_percent_dmg_taken = 0.10*2,
			decay_per_second = 6,
		},
		cataclysm_3 = {
			intensity_add_per_percent_dmg_taken = 0.10*2,
			decay_per_second = 6,
		},
	},
}

PacingSettings.deus_default = {
	disabled = false,
	peak_intensity_threshold = 45,			
	sustain_peak_duration = { 3, 5 },		
	peak_fade_threshold = 32.5,				
	relax_duration = { 50, 70 },			

	horde_frequency = { 70, 120 },			
	multiple_hordes = 3,					
	multiple_horde_frequency = { 10,15 },
	max_delay_until_next_horde = {160,200},	
	horde_startup_time = { 70, 120 },		
	horde = HordeSettings.deus_default,		
	horde_delay = {0,0},					

	delay_horde_threat_value = { easy = 40, normal = 40, hard = 50, harder = 60, hardest = 60, cataclysm = 80, cataclysm_2 = 100, cataclysm_3 = 100 },
	delay_mini_patrol_threat_value = { easy = 35, normal = 35, hard = 40, harder = 50, cataclysm = 80, cataclysm_2 = 100, cataclysm_3 = 100 },
	delay_specials_threat_value = { easy = 40, normal = 40, hard = 50, harder = 60, hardest = 60, cataclysm = 1000, cataclysm_2 = 1000, cataclysm_3 = 1000 },

	leave_relax_if_zero_intensity = true,	
	leave_relax_if_rushing = true,			
	horde_in_relax_if_rushing = false,		
	relax_rushing_distance = 70,			

	mini_patrol = {
		frequency = { 15,20 },				
		override_timer = 20,				
		only_spawn_below_intensity = 15,	
		only_spawn_above_intensity = 1,	
											
	},

	
	difficulty_overrides = {
		hard = {
			peak_intensity_threshold = 50,
			horde_frequency = { 60, 110 },
			multiple_hordes = 3,
			multiple_horde_frequency = { 8,13 },
			relax_duration = { 35, 45 },
		},
		harder = {
			peak_intensity_threshold = 55,
			horde_frequency = { 50, 100 },
			multiple_hordes = 3,
			multiple_horde_frequency = { 8,12 },
			relax_duration = { 35, 45 },
		},
		hardest = {
			peak_intensity_threshold = 70,
			horde_frequency = { 50, 100 },
			multiple_hordes = 3,
			multiple_horde_frequency = { 7,10 },
			relax_duration = { 25, 35 },
		},
		cataclysm = {
			peak_intensity_threshold = 80,
			horde_frequency = { 50, 100 },
			multiple_hordes = 3,
			multiple_horde_frequency = { 7,10 },
			relax_duration = { 25, 35 },
		},
		cataclysm_2 = {
			peak_intensity_threshold = 90,
			horde_frequency = { 50, 100 },
			multiple_hordes = 3,
			multiple_horde_frequency = { 7,10 },
			relax_duration = { 25, 35 },
		},
		cataclysm_3 = {
			peak_intensity_threshold = 90,
			horde_frequency = { 50, 100 },
			multiple_hordes = 3,
			multiple_horde_frequency = { 7,10 },
			relax_duration = { 25, 35 },
		},
	},
}

PacingSettings.deus_chaos = {
	disabled = false,
	peak_intensity_threshold = 45,			
	sustain_peak_duration = { 3, 5 },		
	peak_fade_threshold = 32.5,				
	relax_duration = { 50, 70 },			

	horde_frequency = { 70, 120 },			
	horde_startup_time = { 70, 120 },		
	multiple_hordes = 2,					
	multiple_horde_frequency = { 10,15 },
	max_delay_until_next_horde = {180,210}, 
	horde = HordeSettings.deus_chaos,			
	horde_delay = {0,0},					

	delay_horde_threat_value = { easy = 40, normal = 40, hard = 50, harder = 60, hardest = 60, cataclysm = 80, cataclysm_2 = 100, cataclysm_3 = 100 },
	delay_mini_patrol_threat_value = { easy = 35, normal = 35, hard = 40, harder = 50, cataclysm = 80, cataclysm_2 = 100, cataclysm_3 = 100 },
	delay_specials_threat_value = { easy = 40, normal = 40, hard = 50, harder = 60, hardest = 60, cataclysm = 1000, cataclysm_2 = 1000, cataclysm_3 = 1000 },

	leave_relax_if_zero_intensity = true,	
	leave_relax_if_rushing = true,			
	horde_in_relax_if_rushing = false,		
	relax_rushing_distance = 70,			

	mini_patrol = {
		frequency = { 15,20 },				
		override_timer = 20,				
		only_spawn_below_intensity = 15,	
		only_spawn_above_intensity = 1,	
											
	},

	
	difficulty_overrides = {
		hard = {
			peak_intensity_threshold = 50,
			horde_frequency = { 60, 110 },
			multiple_hordes = 3,
			multiple_horde_frequency = { 8,13 },
			relax_duration = { 35, 45 },
		},
		harder = {
			peak_intensity_threshold = 55,
			horde_frequency = { 50, 100 },
			multiple_hordes = 3,
			multiple_horde_frequency = { 8,12 },
			relax_duration = { 35, 45 },
		},
		hardest = {
			peak_intensity_threshold = 70,
			horde_frequency = { 50, 100 },
			multiple_hordes = 3,
			multiple_horde_frequency = { 7,10 },
			relax_duration = { 35, 45 },
		},
		cataclysm = {
			peak_intensity_threshold = 80,
			horde_frequency = { 50, 100 },
			multiple_hordes = 3,
			multiple_horde_frequency = { 7,10 },
			relax_duration = { 35, 45 },
		},
		cataclysm_2 = {
			peak_intensity_threshold = 90,
			horde_frequency = { 50, 100 },
			multiple_hordes = 3,
			multiple_horde_frequency = { 7,10 },
			relax_duration = { 35, 45 },
		},
		cataclysm_3 = {
			peak_intensity_threshold = 90,
			horde_frequency = { 50, 100 },
			multiple_hordes = 3,
			multiple_horde_frequency = { 7,10 },
			relax_duration = { 35, 45 },
		},
	},
}

PacingSettings.deus_beastmen = {
	disabled = false,
	peak_intensity_threshold = 45,			
	sustain_peak_duration = { 3, 5 },		
	peak_fade_threshold = 32.5,				
	relax_duration = { 50, 70 },			

	horde_frequency = { 70, 120 },			
	horde_startup_time = { 70, 120 },		
	multiple_hordes = 2,					
	multiple_horde_frequency = { 10,15 },
	max_delay_until_next_horde = {180,210}, 
	horde = HordeSettings.deus_beastmen,			
	horde_delay = {0,0},					

	delay_horde_threat_value = { easy = 40, normal = 40, hard = 50, harder = 60, hardest = 60, cataclysm = 80, cataclysm_2 = 100, cataclysm_3 = 100 },
	delay_mini_patrol_threat_value = { easy = 35, normal = 35, hard = 40, harder = 50, cataclysm = 80, cataclysm_2 = 100, cataclysm_3 = 100 },
	delay_specials_threat_value = { easy = 40, normal = 40, hard = 50, harder = 60, hardest = 60, cataclysm = 1000, cataclysm_2 = 1000, cataclysm_3 = 1000 },

	leave_relax_if_zero_intensity = true,	
	leave_relax_if_rushing = true,			
	horde_in_relax_if_rushing = false,		
	relax_rushing_distance = 70,			

	mini_patrol = {
		frequency = { 15,20 },				
		override_timer = 20,				
		only_spawn_below_intensity = 15,	
		only_spawn_above_intensity = 1,	
											
	},

	
	difficulty_overrides = {
		hard = {
			peak_intensity_threshold = 50,
			horde_frequency = { 60, 110 },
			multiple_hordes = 3,
			multiple_horde_frequency = { 8,13 },
			relax_duration = { 35, 45 },
		},
		harder = {
			peak_intensity_threshold = 55,
			horde_frequency = { 50, 100 },
			multiple_hordes = 3,
			multiple_horde_frequency = { 8,12 },
			relax_duration = { 35, 45 },
		},
		hardest = {
			peak_intensity_threshold = 70,
			horde_frequency = { 50, 100 },
			multiple_hordes = 3,
			multiple_horde_frequency = { 7,10 },
			relax_duration = { 35, 45 },
		},
		cataclysm = {
			peak_intensity_threshold = 80,
			horde_frequency = { 50, 100 },
			multiple_hordes = 3,
			multiple_horde_frequency = { 10,12 },
			relax_duration = { 30, 40 },
		},
		cataclysm_2 = {
			peak_intensity_threshold = 90,
			horde_frequency = { 50, 100 },
			multiple_hordes = 3,
			multiple_horde_frequency = { 10,12 },
			relax_duration = { 30, 40 },
		},
		cataclysm_3 = {
			peak_intensity_threshold = 90,
			horde_frequency = { 50, 100 },
			multiple_hordes = 3,
			multiple_horde_frequency = { 10,12 },
			relax_duration = { 30, 40 },
		},
	},
}

BossSettings.deus_default = {
	disabled = false,

	boss_events = {
		name = "boss_events",
		events = { "event_boss", "event_patrol", "nothing" },
		event_lookup = { 	event_boss = { "boss_event_chaos_troll", "boss_event_chaos_spawn", "boss_event_storm_fiend", "boss_event_rat_ogre" },
							event_patrol = { "boss_event_spline_patrol" } },

		chance_of_encampment = 0.0,						

		
		debug_color = "deep_sky_blue",
		terror_events_using_packs = false				
	},
	rare_events = {
		name = "rare_events",
		events = { "event_boss" },
		event_lookup = { event_boss = { "rare_event_loot_rat" } },

		debug_color = "deep_pink",
	},
}

BossSettings.deus_skaven = {
	disabled = false,

	boss_events = {
		name = "boss_events",
		events = { "event_boss", "event_patrol", "nothing" },
		event_lookup = { 	event_boss = { "boss_event_storm_fiend", "boss_event_rat_ogre" },
							event_patrol = { "boss_event_skaven_spline_patrol" } },

		chance_of_encampment = 0.0,						

		
		debug_color = "deep_sky_blue",
		terror_events_using_packs = false				
	},
	rare_events = {
		name = "rare_events",
		events = { "event_boss" },
		event_lookup = { event_boss = { "rare_event_loot_rat" } },

		debug_color = "deep_pink",
	},
}

BossSettings.deus_chaos = {
	disabled = false,

	boss_events = {
		name = "boss_events",
		events = { "event_boss", "event_patrol", "nothing" },
		event_lookup = { 	event_boss = { "boss_event_chaos_troll", "boss_event_chaos_spawn" },
							event_patrol = { "boss_event_chaos_spline_patrol" } },

		chance_of_encampment = 0.0,						

		
		debug_color = "deep_sky_blue",
		terror_events_using_packs = false				
	},
	rare_events = {
		name = "rare_events",
		events = { "event_boss" },
		event_lookup = { event_boss = { "rare_event_loot_rat" } },

		debug_color = "deep_pink",
	},
}

BossSettings.deus_beastmen = {
	disabled = false,

	boss_events = {
		name = "boss_events",
		events = { "event_boss", "event_patrol", "nothing" },
		event_lookup = { 	event_boss = { "boss_event_minotaur", "boss_event_chaos_spawn" },
							event_patrol = { "boss_event_beastmen_spline_patrol" } },

		chance_of_encampment = 0.0,						

		
		debug_color = "deep_sky_blue",
		terror_events_using_packs = false				
	},
	rare_events = {
		name = "rare_events",
		events = { "event_boss" },
		event_lookup = { event_boss = { "rare_event_loot_rat" } },

		debug_color = "deep_pink",
	},
}

BossSettings.deus_skaven_beastmen = {
	disabled = false,

	boss_events = {
		name = "boss_events",
		events = { "event_boss", "event_patrol", "nothing" },
		event_lookup = { 	event_boss = { "boss_event_minotaur", "boss_event_chaos_spawn", "boss_event_storm_fiend"},
							event_patrol = { "boss_event_skaven_beastmen_spline_patrol" } },

		chance_of_encampment = 0.0,						

		
		debug_color = "deep_sky_blue",
		terror_events_using_packs = false				
	},
	rare_events = {
		name = "rare_events",
		events = { "event_boss" },
		event_lookup = { event_boss = { "rare_event_loot_rat" } },

		debug_color = "deep_pink",
	},
}

BossSettings.deus_chaos_beastmen = {
	disabled = false,

	boss_events = {
		name = "boss_events",
		events = { "event_boss", "event_patrol", "nothing" },
		event_lookup = { 	event_boss = { "boss_event_minotaur", "boss_event_chaos_spawn", "boss_event_chaos_troll"},
							event_patrol = { "boss_event_chaos_beastmen_spline_patrol" } },

		chance_of_encampment = 0.0,						

		
		debug_color = "deep_sky_blue",
		terror_events_using_packs = false				
	},
	rare_events = {
		name = "rare_events",
		events = { "event_boss" },
		event_lookup = { event_boss = { "rare_event_loot_rat" } },

		debug_color = "deep_pink",
	},
}

local SpecialDifficultyOverrides = {
	hard = {
		max_specials = 3,						
		breeds = { 	"skaven_gutter_runner", 
					
					"skaven_pack_master",
					
					"skaven_ratling_gunner",
					
					"skaven_poison_wind_globadier",
					"chaos_vortex_sorcerer",
					"chaos_corruptor_sorcerer",
					
					"skaven_warpfire_thrower"},
		methods = {
			specials_by_slots = {
				select_next_breed = "get_random_breed", 
				max_of_same	= 2,
				after_safe_zone_delay = { 30, 60 }, 	
				spawn_cooldown = { 60, 100 },
				chance_of_coordinated_attack = 0,		
			},
		},
	},
	harder = {
		max_specials = 3,						
		breeds = { 	"skaven_gutter_runner", 
					
					"skaven_pack_master",
					
					"skaven_ratling_gunner",
					
					"skaven_poison_wind_globadier",
					"chaos_vortex_sorcerer",
					"chaos_corruptor_sorcerer",
					
					"skaven_warpfire_thrower"},
		methods = {
			specials_by_slots = {
				select_next_breed = "get_random_breed", 
				max_of_same	= 2,
				after_safe_zone_delay = { 30, 60 }, 	
				spawn_cooldown = { 50, 90 },
				chance_of_coordinated_attack = 0.25,		
			},
		},
	},
	hardest = {
		max_specials = 4,						
		breeds = { 	"skaven_gutter_runner", 
					
					"skaven_pack_master",
					
					"skaven_ratling_gunner",
					
					"skaven_poison_wind_globadier",
					"chaos_vortex_sorcerer",
					"chaos_corruptor_sorcerer",
					
					"skaven_warpfire_thrower"},
		methods = {
			specials_by_slots = {
				select_next_breed = "get_random_breed", 
				max_of_same	= 2,
				after_safe_zone_delay = { 30, 60 }, 	
				spawn_cooldown = { 50, 90 },
				chance_of_coordinated_attack = 0.5,		
				coordinated_attack_cooldown_multiplier = 0.5 
			},
		},
	},
	cataclysm = {
		max_specials = 5,						
		breeds = { 	"skaven_gutter_runner", 
					"skaven_pack_master",
					"skaven_ratling_gunner",
					"skaven_poison_wind_globadier",
					"chaos_vortex_sorcerer",
					"chaos_corruptor_sorcerer",
					"skaven_warpfire_thrower"},
		methods = {
			specials_by_slots = {
				select_next_breed = "get_random_breed", 
				max_of_same	= 3,
				after_safe_zone_delay = { 30, 60 }, 	
				spawn_cooldown = { 40, 70 },
				chance_of_coordinated_attack = 0.5,		
				coordinated_attack_cooldown_multiplier = 0.5 
			},
		},
	},
	cataclysm_2 = {
		max_specials = 6,						
		breeds = { 	"skaven_gutter_runner", 
					"skaven_pack_master",
					"skaven_ratling_gunner",
					"skaven_poison_wind_globadier",
					"chaos_vortex_sorcerer",
					"chaos_corruptor_sorcerer",
					"skaven_warpfire_thrower"},
		methods = {
			specials_by_slots = {
				select_next_breed = "get_random_breed", 
				max_of_same	= 3,
				after_safe_zone_delay = { 30, 60 }, 	
				spawn_cooldown = { 30, 60 },
				chance_of_coordinated_attack = 0.5,		
				coordinated_attack_cooldown_multiplier = 0.5 
			},
		},
	},
	cataclysm_3 = {
		max_specials = 6,						
		breeds = { 	"skaven_gutter_runner", 
					"skaven_pack_master",
					"skaven_ratling_gunner",
					"skaven_poison_wind_globadier",
					"chaos_vortex_sorcerer",
					"chaos_corruptor_sorcerer",
					"skaven_warpfire_thrower"},
		methods = {
			specials_by_slots = {
				select_next_breed = "get_random_breed", 
				max_of_same	= 3,
				after_safe_zone_delay = { 30, 60 }, 	
				spawn_cooldown = { 30, 60 },
				chance_of_coordinated_attack = 0.5,		
				coordinated_attack_cooldown_multiplier = 0.5 
			},
		},
	},
}
		
local SpecialDifficultyOverrides_skaven = {
	hard = {
		max_specials = 3,						
		breeds = { 	"skaven_gutter_runner", 
					
					"skaven_pack_master",
					
					"skaven_ratling_gunner",
					
					"skaven_poison_wind_globadier",
					
					
					
					"skaven_warpfire_thrower"},
		methods = {
			specials_by_slots = {
				select_next_breed = "get_random_breed", 
				max_of_same	= 2,
				after_safe_zone_delay = { 30, 60 }, 	
				spawn_cooldown = { 60, 100 },
				chance_of_coordinated_attack = 0,		
			},
		},
	},
	harder = {
		max_specials = 4,						
		breeds = { 	"skaven_gutter_runner", 
					
					"skaven_pack_master",
					
					"skaven_ratling_gunner",
					
					"skaven_poison_wind_globadier",
					
					
					
					"skaven_warpfire_thrower"},
		methods = {
			specials_by_slots = {
				select_next_breed = "get_random_breed", 
				max_of_same	= 2,
				after_safe_zone_delay = { 30, 60 }, 	
				spawn_cooldown = { 60, 100 },
				chance_of_coordinated_attack = 0.25,		
			},
		},
	},
	hardest = {
		max_specials = 4,						
		breeds = { 	"skaven_gutter_runner", 
					"skaven_pack_master",
					"skaven_ratling_gunner",
					"skaven_poison_wind_globadier",
					"skaven_warpfire_thrower"},
		methods = {
			specials_by_slots = {
				select_next_breed = "get_random_breed", 
				max_of_same	= 2,
				after_safe_zone_delay = { 30, 60 }, 	
				spawn_cooldown = { 50, 90 },
				chance_of_coordinated_attack = 0.5,		
				coordinated_attack_cooldown_multiplier = 0.5 
			},
		},
	},
	cataclysm = {
		max_specials = 5,						
		breeds = { 	"skaven_gutter_runner", 
					"skaven_pack_master",
					"skaven_ratling_gunner",
					"skaven_poison_wind_globadier",
					"skaven_warpfire_thrower"},
		methods = {
			specials_by_slots = {
				select_next_breed = "get_random_breed", 
				max_of_same	= 3,
				after_safe_zone_delay = { 30, 60 }, 	
				spawn_cooldown = { 40, 70 },
				chance_of_coordinated_attack = 0.5,		
				coordinated_attack_cooldown_multiplier = 0.5 
			},
		},
	},
	cataclysm_2 = {
		max_specials = 6,						
		breeds = { 	"skaven_gutter_runner", 
					"skaven_pack_master",
					"skaven_ratling_gunner",
					"skaven_poison_wind_globadier",
					"skaven_warpfire_thrower"},
		methods = {
			specials_by_slots = {
				select_next_breed = "get_random_breed", 
				max_of_same	= 3,
				after_safe_zone_delay = { 30, 60 }, 	
				spawn_cooldown = { 30, 60 },
				chance_of_coordinated_attack = 0.5,		
				coordinated_attack_cooldown_multiplier = 0.5 
			},
		},
	},
	cataclysm_3 = {
		max_specials = 6,						
		breeds = { 	"skaven_gutter_runner", 
					"skaven_pack_master",
					"skaven_ratling_gunner",
					"skaven_poison_wind_globadier",
					"skaven_warpfire_thrower"},
		methods = {
			specials_by_slots = {
				select_next_breed = "get_random_breed", 
				max_of_same	= 3,
				after_safe_zone_delay = { 30, 60 }, 	
				spawn_cooldown = { 30, 60 },
				chance_of_coordinated_attack = 0.5,		
				coordinated_attack_cooldown_multiplier = 0.5 
			},
		},
	},
}

local SpecialDifficultyOverrides_chaos = {
	hard = {
		max_specials = 2,						
		breeds = { 	"skaven_gutter_runner", 
					
					"skaven_pack_master",
					
					
					
					"skaven_poison_wind_globadier",
					"chaos_vortex_sorcerer",
					"chaos_vortex_sorcerer",
					"chaos_corruptor_sorcerer",
					"chaos_corruptor_sorcerer",
					"skaven_warpfire_thrower"},
		methods = {
			specials_by_slots = {
				select_next_breed = "get_random_breed", 
				max_of_same	= 1,
				after_safe_zone_delay = { 30, 60 }, 	
				spawn_cooldown = { 50, 90 },
				chance_of_coordinated_attack = 0,		
			},
		},
	},
	harder = {
		max_specials = 3,						
		breeds = { 	"skaven_gutter_runner", 
					
					"skaven_pack_master",
					
					
					
					"skaven_poison_wind_globadier",
					"chaos_vortex_sorcerer",
					"chaos_vortex_sorcerer",
					"chaos_corruptor_sorcerer",
					"chaos_corruptor_sorcerer",
					"skaven_warpfire_thrower"},
		methods = {
			specials_by_slots = {
				select_next_breed = "get_random_breed", 
				max_of_same	= 2,
				after_safe_zone_delay = { 30, 60 }, 	
				spawn_cooldown = { 50, 90 },
				chance_of_coordinated_attack = 0.25,		
			},
		},
	
	},
	hardest = {
		max_specials = 3,						
		breeds = { 	"skaven_gutter_runner", 
					
					"skaven_pack_master",
					
					
					
					"skaven_poison_wind_globadier",
					"chaos_vortex_sorcerer",
					"chaos_corruptor_sorcerer",
					"skaven_warpfire_thrower"},
		methods = {
			specials_by_slots = {
				select_next_breed = "get_random_breed", 
				max_of_same	= 2,
				after_safe_zone_delay = { 30, 60 }, 	
				spawn_cooldown = { 45, 70 },
				chance_of_coordinated_attack = 0.5,		
				coordinated_attack_cooldown_multiplier = 0.5 
			},
		},
	},
	cataclysm = {
		max_specials = 5,						
		breeds = { 	"skaven_gutter_runner", 
					"skaven_pack_master",
					"skaven_poison_wind_globadier",
					"chaos_vortex_sorcerer",
					"chaos_corruptor_sorcerer",
					"skaven_warpfire_thrower"},
		methods = {
			specials_by_slots = {
				select_next_breed = "get_random_breed", 
				max_of_same	= 3,
				after_safe_zone_delay = { 30, 60 }, 	
				spawn_cooldown = { 40, 70 },
				chance_of_coordinated_attack = 0.5,		
				coordinated_attack_cooldown_multiplier = 0.5 
			},
		},
	},
	cataclysm_2 = {
		max_specials = 6,						
		breeds = { 	"skaven_gutter_runner", 
					"skaven_pack_master",
					"skaven_poison_wind_globadier",
					"chaos_vortex_sorcerer",
					"chaos_corruptor_sorcerer",
					"skaven_warpfire_thrower"},
		methods = {
			specials_by_slots = {
				select_next_breed = "get_random_breed", 
				max_of_same	= 3,
				after_safe_zone_delay = { 30, 60 }, 	
				spawn_cooldown = { 30, 60 },
				chance_of_coordinated_attack = 0.5,		
				coordinated_attack_cooldown_multiplier = 0.5 
			},
		},
	},
	cataclysm_3 = {
		max_specials = 6,						
		breeds = { 	"skaven_gutter_runner", 
					"skaven_pack_master",
					"skaven_poison_wind_globadier",
					"chaos_vortex_sorcerer",
					"chaos_corruptor_sorcerer",
					"skaven_warpfire_thrower"},
		methods = {
			specials_by_slots = {
				select_next_breed = "get_random_breed", 
				max_of_same	= 3,
				after_safe_zone_delay = { 30, 60 }, 	
				spawn_cooldown = { 30, 60 },
				chance_of_coordinated_attack = 0.5,		
				coordinated_attack_cooldown_multiplier = 0.5 
			},
		},
	},
}

local SpecialDifficultyOverrides_beastmen = {
	hard = {
		max_specials = 2,						
		breeds = { 	"beastmen_standard_bearer",
					"chaos_vortex_sorcerer",
					"chaos_corruptor_sorcerer",
					"skaven_gutter_runner",
					"skaven_pack_master", },
		methods = {
			specials_by_slots = {
				select_next_breed = "get_random_breed", 
				max_of_same	= 2,
				after_safe_zone_delay = { 30, 60 }, 	
				spawn_cooldown = { 40, 70 },
				chance_of_coordinated_attack = 0,		
			},
		},
	},
	harder = {
		max_specials = 3,						
		breeds = { 	"beastmen_standard_bearer",
					"chaos_vortex_sorcerer",
					"chaos_corruptor_sorcerer",
					"skaven_gutter_runner",
					"skaven_pack_master", },
		methods = {
			specials_by_slots = {
				select_next_breed = "get_random_breed", 
				max_of_same	= 2,
				after_safe_zone_delay = { 30, 60 }, 	
				spawn_cooldown = { 40, 70 },
				chance_of_coordinated_attack = 0.25,		
			},
		},
	
	},
	hardest = {
		max_specials = 3,						
		breeds = { 	"beastmen_standard_bearer",
					"chaos_vortex_sorcerer",
					"chaos_corruptor_sorcerer",
					"skaven_gutter_runner",
					"skaven_pack_master", },
		methods = {
			specials_by_slots = {
				select_next_breed = "get_random_breed", 
				max_of_same	= 2,
				after_safe_zone_delay = { 30, 60 }, 	
				spawn_cooldown = { 30, 60 },
				chance_of_coordinated_attack = 0.5,		
				coordinated_attack_cooldown_multiplier = 0.5 
			},
		},
	},
	cataclysm = {
		max_specials = 4,						
		breeds = { 	"beastmen_standard_bearer",
					"chaos_vortex_sorcerer",
					"chaos_corruptor_sorcerer",
					"skaven_gutter_runner",
					"skaven_pack_master", },
		methods = {
			specials_by_slots = {
				select_next_breed = "get_random_breed", 
				max_of_same	= 3,
				after_safe_zone_delay = { 30, 60 }, 	
				spawn_cooldown = { 30, 60 },
				chance_of_coordinated_attack = 0.5,		
				coordinated_attack_cooldown_multiplier = 0.5 
			},
		},
	},
	cataclysm_2 = {
		max_specials = 5,						
		breeds = { 	"beastmen_standard_bearer",
					"chaos_vortex_sorcerer",
					"chaos_corruptor_sorcerer",
					"skaven_gutter_runner",
					"skaven_pack_master", },
		methods = {
			specials_by_slots = {
				select_next_breed = "get_random_breed", 
				max_of_same	= 3,
				after_safe_zone_delay = { 30, 60 }, 	
				spawn_cooldown = { 30, 60 },
				chance_of_coordinated_attack = 0.5,		
				coordinated_attack_cooldown_multiplier = 0.5 
			},
		},
	},
	cataclysm_3 = {
		max_specials = 6,						
		breeds = { 	"beastmen_standard_bearer",
					"chaos_vortex_sorcerer",
					"chaos_corruptor_sorcerer",
					"skaven_gutter_runner",
					"skaven_pack_master", },
		methods = {
			specials_by_slots = {
				select_next_breed = "get_random_breed", 
				max_of_same	= 4,
				after_safe_zone_delay = { 30, 60 }, 	
				spawn_cooldown = { 30, 60 },
				chance_of_coordinated_attack = 0.5,		
				coordinated_attack_cooldown_multiplier = 0.5 
			},
		},
	},
}

SpecialsSettings.deus_default = {
	disabled = false,
	breeds = { 	"skaven_gutter_runner", 
				
				"skaven_pack_master",
				
				"skaven_ratling_gunner",
				
				"skaven_poison_wind_globadier",
				"chaos_vortex_sorcerer",
				"chaos_corruptor_sorcerer",
				"skaven_warpfire_thrower"},
				
	max_specials = 2,						
	spawn_method = "specials_by_slots", 	

	methods = {
		specials_by_slots = {
			select_next_breed = "get_random_breed", 
			max_of_same	= 1,
			after_safe_zone_delay = { 30, 60 }, 	
			spawn_cooldown = { 60, 90 },
			chance_of_coordinated_attack = 0,		
			coordinated_attack_cooldown_multiplier = 0.5 
		},
	},
	rush_intervention = {
		breeds = { "skaven_pack_master", "skaven_gutter_runner" , "skaven_ratling_gunner"},  
		delay_between_interventions = 20,			
		distance_until_next_intervention = 30,		
		loneliness_value_for_special = 30,			
													
		loneliness_value_for_ambush_horde = 25,		
		chance_of_ambush_horde = 0.25,
	},
	speed_running_intervention = {
		breeds = { "skaven_pack_master", "skaven_gutter_runner" , "chaos_corruptor_sorcerer", "skaven_ratling_gunner"},  
		delay_between_speed_running_intervention_special_spawn = {{15, 30}, {12, 24}, {8, 18}, {5, 12}},	
		delay_between_speed_running_intervention_horde_spawn = {8, 12},							
		travel_distance_check_frequency = 10,													
		travel_distance_threshold = 40, 														
		required_time_spent_in_high_threat = 30, 												
		chance_of_vector_horde = 0.25, 															
		vector_horde_breeds = { "skaven_plague_monk", "chaos_berzerker", "chaos_marauder", "chaos_raider"}, 							
		vector_horde_config = {skaven_plague_monk = {2,3}, chaos_berzerker = {2,3}, chaos_marauder = {5,8}, chaos_raider = {2, 3} },	
		time_required_in_pacing_peak_to_ignore_high_intensity = 40,								
		total_travel_distance_scaling_thresholds = {80, 160, 240, 320},							
	},
	
	difficulty_overrides = SpecialDifficultyOverrides,
}

SpecialsSettings.deus_skaven = {
	disabled = false,
	breeds = { 	"skaven_gutter_runner", 
				
				"skaven_pack_master",
				
				"skaven_ratling_gunner",
				
				"skaven_poison_wind_globadier",
				
				
				"skaven_warpfire_thrower"},
				
	max_specials = 2,						
	spawn_method = "specials_by_slots", 	

	methods = {
		specials_by_slots = {
			select_next_breed = "get_random_breed", 
			max_of_same	= 1,
			after_safe_zone_delay = { 30, 60 }, 	
			spawn_cooldown = { 50, 90 },
			chance_of_coordinated_attack = 0,		
			coordinated_attack_cooldown_multiplier = 0.5 
		},
	},
	rush_intervention = {
		breeds = { "skaven_pack_master", "skaven_gutter_runner" , "skaven_ratling_gunner"},  
		delay_between_interventions = 20,			
		distance_until_next_intervention = 30,		
		loneliness_value_for_special = 30,			
													
		loneliness_value_for_ambush_horde = 25,		
		chance_of_ambush_horde = 0.25,
	},
	
	
	difficulty_overrides = SpecialDifficultyOverrides_skaven,
}

SpecialsSettings.deus_chaos = {
	disabled = false,
	breeds = { 	"skaven_gutter_runner", 
				"skaven_pack_master",
				
				"skaven_poison_wind_globadier",
				
				"chaos_vortex_sorcerer",
				"chaos_corruptor_sorcerer",
				"skaven_warpfire_thrower"},
	max_specials = 2,						
	spawn_method = "specials_by_slots", 	

	methods = {
		specials_by_time_window = {
			spawn_interval = { 60, 100 },		
			lull_time = { 20, 30 },				
			even_out_breeds = true,				
		},
		specials_by_slots = {
			select_next_breed = "get_random_breed", 
			max_of_same	= 1,
			after_safe_zone_delay = { 30, 60 }, 	
			spawn_cooldown = { 50, 80 },
			chance_of_coordinated_attack = 0,		
			coordinated_attack_cooldown_multiplier = 0.5 
		},
	},
	rush_intervention = {
		breeds = { "chaos_corruptor_sorcerer" },  
		delay_between_interventions = 20,			
		distance_until_next_intervention = 30,		
		loneliness_value_for_special = 30,			
													
		loneliness_value_for_ambush_horde = 25,		
		chance_of_ambush_horde = 0.25,
	},
	
	
	difficulty_overrides = SpecialDifficultyOverrides_chaos,
}

SpecialsSettings.deus_beastmen = {
	disabled = false,
	breeds = {
				"chaos_vortex_sorcerer",
				"chaos_corruptor_sorcerer",
				"beastmen_standard_bearer"},
	max_specials = 2,						
	spawn_method = "specials_by_slots", 	


	methods = {
		specials_by_time_window = {
			spawn_interval = { 60, 100 },		
			lull_time = { 20, 30 },				
			even_out_breeds = true,				
		},
		specials_by_slots = {
			select_next_breed = "get_random_breed", 
			max_of_same	= 1,
			after_safe_zone_delay = { 30, 60 }, 	
			spawn_cooldown = { 50, 80 },
			chance_of_coordinated_attack = 0,		
			coordinated_attack_cooldown_multiplier = 0.5 
		},
	},
	outside_navmesh_intervention = {
		disabled = true,
		breeds = { "skaven_warpfire_thrower", "skaven_poison_wind_globadier"}, 	
		intervention_time = 5, 													
		delay_between_interventions = 10,										
		needed_ordinary_enemy_aggro = 5,										
		needed_special_enemy_aggro = 1,											
	},
	rush_intervention = {
		breeds = { "chaos_corruptor_sorcerer" },  
		delay_between_interventions = 20,			
		distance_until_next_intervention = 30,		
		loneliness_value_for_special = 30,			
													
		loneliness_value_for_ambush_horde = 25,		
		chance_of_ambush_horde = 0.25,
	},
	
	
	difficulty_overrides = SpecialDifficultyOverrides_beastmen,
}

SpecialsSettings.deus_skaven_beastmen = {
	disabled = false,
	breeds = {	"skaven_gutter_runner", 
				
				"skaven_pack_master",
				
				"skaven_ratling_gunner",
				
				"skaven_poison_wind_globadier",
				
				
				"skaven_warpfire_thrower",
				"beastmen_standard_bearer"},
	max_specials = 2,						
	spawn_method = "specials_by_slots", 	


	methods = {
		specials_by_time_window = {
			spawn_interval = { 60, 100 },		
			lull_time = { 20, 30 },				
			even_out_breeds = true,				
		},
		specials_by_slots = {
			select_next_breed = "get_random_breed", 
			max_of_same	= 1,
			after_safe_zone_delay = { 30, 60 }, 	
			spawn_cooldown = { 50, 80 },
			chance_of_coordinated_attack = 0,		
			coordinated_attack_cooldown_multiplier = 0.5 
		},
	},
	outside_navmesh_intervention = {
		disabled = true,
		breeds = { "skaven_warpfire_thrower", "skaven_poison_wind_globadier"}, 	
		intervention_time = 5, 													
		delay_between_interventions = 10,										
		needed_ordinary_enemy_aggro = 5,										
		needed_special_enemy_aggro = 1,											
	},
	rush_intervention = {
		breeds = { "skaven_gutter_runner" },  
		delay_between_interventions = 20,			
		distance_until_next_intervention = 30,		
		loneliness_value_for_special = 30,			
													
		loneliness_value_for_ambush_horde = 25,		
		chance_of_ambush_horde = 0.25,
	},
	
	speed_running_intervention = {
		breeds = { "skaven_pack_master", "skaven_gutter_runner" , "skaven_warpfire_thrower", "skaven_ratling_gunner"},  
		delay_between_speed_running_intervention_special_spawn = {{15, 30}, {12, 24}, {8, 18}, {5, 12}},	
		delay_between_speed_running_intervention_horde_spawn = {8, 12},							
		travel_distance_check_frequency = 10,													
		travel_distance_threshold = 40, 														
		required_time_spent_in_high_threat = 30, 												
		chance_of_vector_horde = 0.25, 															
		vector_horde_breeds = { "skaven_plague_monk", "beastmen_bestigor", "beastmen_ungor", "beastmen_gor"}, 							
		vector_horde_config = {skaven_plague_monk = {2,3}, beastmen_bestigor = {2,3}, beastmen_ungor = {5,8}, beastmen_gor = {2, 3} },	
		time_required_in_pacing_peak_to_ignore_high_intensity = 40,								
		total_travel_distance_scaling_thresholds = {80, 160, 240, 320},							
	},
	
	
	difficulty_overrides = SpecialDifficultyOverrides_skaven_beastmen,
}

SpecialsSettings.deus_chaos_beastmen = {
	disabled = false,
	breeds = { 	"skaven_gutter_runner", 
				"skaven_pack_master",
				
				"skaven_poison_wind_globadier",
				
				"chaos_vortex_sorcerer",
				"chaos_corruptor_sorcerer",
				"skaven_warpfire_thrower",
				"beastmen_standard_bearer"},
	max_specials = 2,						
	spawn_method = "specials_by_slots", 	

	methods = {
		specials_by_time_window = {
			spawn_interval = { 60, 100 },		
			lull_time = { 20, 30 },				
			even_out_breeds = true,				
		},
		specials_by_slots = {
			select_next_breed = "get_random_breed", 
			max_of_same	= 1,
			after_safe_zone_delay = { 30, 60 }, 	
			spawn_cooldown = { 50, 80 },
			chance_of_coordinated_attack = 0,		
			coordinated_attack_cooldown_multiplier = 0.5 
		},
	},
	rush_intervention = {
		breeds = { "chaos_corruptor_sorcerer" },  
		delay_between_interventions = 20,			
		distance_until_next_intervention = 30,		
		loneliness_value_for_special = 30,			
													
		loneliness_value_for_ambush_horde = 25,		
		chance_of_ambush_horde = 0.25,
	},
	
	
	difficulty_overrides = SpecialDifficultyOverrides_chaos,
}

RoamingSettings.deus_default = {
	disabled = false,
	despawn_distance = 45,				
	despawn_distance_z = 30,			
	despawn_path_distance = 75,			
}

PackSpawningSettings.deus_default = {
	basics = PackSpawningDistribution.standard,
	roaming_set = {
		breed_packs = "standard",
		breed_packs_peeks_overide_chance = {0.5,0.75}, 	
		breed_packs_override_loaded_dice = nil, 		
		breed_packs_override = {						
			{ "shield_rats", 2, 0.035 },
			{ "plague_monks", 2, 0.035 },
			{ "marauders", 2 , 0.03},
			{ "marauders_elites", 2, 0.03 },
		},

	},
	area_density_coefficient = 0.045,					
	
	
	difficulty_overrides = {
		hard = {
			breed_packs_override = {						
				{ "shield_rats", 2, 0.04 },
				{ "plague_monks", 2, 0.035 },
				{ "marauders", 2 , 0.035},
				{ "marauders_elites", 2, 0.035 },
			},
			area_density_coefficient = 0.045,					
		},
		harder = {
			breed_packs_override = {						
				{ "shield_rats", 2, 0.04 },
				{ "plague_monks", 2, 0.035 },
				{ "marauders", 2 , 0.035},
				{ "marauders_elites", 2, 0.035 },
			},
			area_density_coefficient = 0.045,					
		},
		hardest = {
			breed_packs_override = {						
				{ "shield_rats", 2, 0.04 },
				{ "plague_monks", 2, 0.035 },
				{ "marauders", 2 , 0.035},
				{ "marauders_elites", 2, 0.035 },
			},
			area_density_coefficient = 0.045,					
		},
		cataclysm = {
			breed_packs_override = {						
				{ "shield_rats", 2, 0.04 },
				{ "plague_monks", 2, 0.04 },
				{ "marauders", 2 , 0.04},
				{ "marauders_elites", 2, 0.04 },
			},
			area_density_coefficient = 0.045,					
		},
		cataclysm_2 = {
			breed_packs_override = {						
				{ "shield_rats", 2, 0.04 },
				{ "plague_monks", 2, 0.04 },
				{ "marauders", 2 , 0.04},
				{ "marauders_elites", 2, 0.04 },
			},
			area_density_coefficient = 0.045,					
		},
		cataclysm_3 = {
			breed_packs_override = {						
				{ "shield_rats", 2, 0.045 },
				{ "plague_monks", 2, 0.045 },
				{ "marauders", 2 , 0.045},
				{ "marauders_elites", 2, 0.045 },
			},
			area_density_coefficient = 0.045,					
		},
	},
}

PackSpawningSettings.deus_skaven_beastmen = {
	basics = PackSpawningDistribution.standard,
	roaming_set = {
		breed_packs = "skaven_beastmen",
		breed_packs_peeks_overide_chance = {0.5,0.75}, 	
		breed_packs_override_loaded_dice = nil, 		
		breed_packs_override = {						
			{ "shield_rats", 2, 0.035 },
			{ "plague_monks", 2, 0.035 },
			{ "beastmen", 2 , 0.035},
			{ "beastmen_elites", 2, 0.035 },
		},

	},
	area_density_coefficient = 0.045,					
	
	
	difficulty_overrides = {
		hard = {
			breed_packs_override = {						
				{ "shield_rats", 2, 0.04 },
				{ "plague_monks", 2, 0.035 },
				{ "beastmen", 2 , 0.035 },
				{ "beastmen_elites", 2, 0.035 },
			},
			area_density_coefficient = 0.04,					
		},
		harder = {
			breed_packs_override = {						
				{ "shield_rats", 2, 0.04 },
				{ "plague_monks", 2, 0.035 },
				{ "beastmen", 2 , 0.035 },
				{ "beastmen_elites", 2, 0.035 },
			},
			area_density_coefficient = 0.04,					
		},
		hardest = {
			breed_packs_override = {						
				{ "shield_rats", 2, 0.04 },
				{ "plague_monks", 2, 0.035 },
				{ "beastmen", 2 , 0.035 },
				{ "beastmen_elites", 2, 0.035 },
			},
			area_density_coefficient = 0.04,					
		},
		cataclysm = {
			breed_packs_override = {						
				{ "shield_rats", 2, 0.04 },
				{ "plague_monks", 2, 0.04 },
				{ "beastmen", 2 , 0.04 },
				{ "beastmen_elites", 2, 0.04 },
			},
			area_density_coefficient = 0.04,					
		},
		cataclysm_2 = {
			breed_packs_override = {						
				{ "shield_rats", 2, 0.04 },
				{ "plague_monks", 2, 0.04 },
				{ "beastmen", 2 , 0.04},
				{ "beastmen_elites", 2, 0.04 },
			},
			area_density_coefficient = 0.045,					
		},
		cataclysm_3 = {
			breed_packs_override = {						
				{ "shield_rats", 2, 0.045 },
				{ "plague_monks", 2, 0.045 },
				{ "beastmen", 2 , 0.045},
				{ "beastmen_elites", 2, 0.045 },
			},
			area_density_coefficient = 0.045,					
		},
	},
}

PackSpawningSettings.deus_chaos_beastmen = {
	basics = PackSpawningDistribution.standard,
	roaming_set = {
		breed_packs = "chaos_beastmen",
		breed_packs_peeks_overide_chance = {0.5,0.75}, 	
		breed_packs_override_loaded_dice = nil, 		
		breed_packs_override = {						
			{ "marauders", 2 , 0.03},
			{ "marauders_elites", 2, 0.03 },
			{ "beastmen", 2 , 0.035},
			{ "beastmen_elites", 2, 0.035 },
		},

	},
	area_density_coefficient = 0.045,					
	
	
	difficulty_overrides = {
		hard = {
			breed_packs_override = {						
				{ "marauders", 2 , 0.03},
				{ "marauders_elites", 2, 0.03 },
				{ "beastmen", 2 , 0.035 },
				{ "beastmen_elites", 2, 0.035 },
			},
			area_density_coefficient = 0.04,					
		},
		harder = {
			breed_packs_override = {						
				{ "marauders", 2 , 0.035 },
				{ "marauders_elites", 2, 0.035 },
				{ "beastmen", 2 , 0.035 },
				{ "beastmen_elites", 2, 0.035 },
			},
			area_density_coefficient = 0.04,					
		},
		hardest = {
			breed_packs_override = {						
				{ "marauders", 2 , 0.035 },
				{ "marauders_elites", 2, 0.035 },
				{ "beastmen", 2 , 0.035 },
				{ "beastmen_elites", 2, 0.035 },
			},
			area_density_coefficient = 0.045,					
		},
		cataclysm = {
			breed_packs_override = {						
				{ "marauders", 2 , 0.04 },
				{ "marauders_elites", 2, 0.04 },
				{ "beastmen", 2 , 0.04 },
				{ "beastmen_elites", 2, 0.04 },
			},
			area_density_coefficient = 0.04,					
		},
		cataclysm_2 = {
			breed_packs_override = {						
				{ "marauders", 2 , 0.04 },
				{ "marauders_elites", 2, 0.04 },
				{ "beastmen", 2 , 0.04 },
				{ "beastmen_elites", 2, 0.04 },
			},
			area_density_coefficient = 0.04,					
		},
		cataclysm_3 = {
			breed_packs_override = {						
				{ "marauders", 2 , 0.045 },
				{ "marauders_elites", 2, 0.045 },
				{ "beastmen", 2 , 0.045 },
				{ "beastmen_elites", 2, 0.045 },
			},
			area_density_coefficient = 0.045,					
		},
	},
}

PackSpawningSettings.deus_skaven = {
	basics = PackSpawningDistribution.standard,
	roaming_set = {
		breed_packs = "skaven",
		breed_packs_peeks_overide_chance = {0.5,1.0}, 	
		breed_packs_override_loaded_dice = nil, 		
		breed_packs_override = {						
			{ "shield_rats", 2, 0.035 },
			{ "plague_monks", 2 , 0.03},
		},
	},
	area_density_coefficient = 0.045,					
	
	
	difficulty_overrides = {
		hard = {
			breed_packs_override = {						
			{ "shield_rats", 2, 0.04 },
			{ "plague_monks", 2 , 0.035},
			},
			area_density_coefficient = 0.045,					
		},
		harder = {
			breed_packs_override = {						
			{ "shield_rats", 2, 0.04 },
			{ "plague_monks", 2 , 0.035},
			},
			area_density_coefficient = 0.045,					
		},
		hardest = {
			breed_packs_override = {						
			{ "shield_rats", 2, 0.04 },
			{ "plague_monks", 2 , 0.035},
			},
			area_density_coefficient = 0.045,					
		},
		cataclysm = {
			breed_packs_override = {						
			{ "shield_rats", 2, 0.04 },
			{ "plague_monks", 2 , 0.035},
			},
			area_density_coefficient = 0.045,					
		},
		cataclysm_2 = {
			breed_packs_override = {						
			{ "shield_rats", 2, 0.04 },
			{ "plague_monks", 2 , 0.035},
			},
			area_density_coefficient = 0.045,					
		},
		cataclysm_3 = {
			breed_packs_override = {						
			{ "shield_rats", 2, 0.04 },
			{ "plague_monks", 2 , 0.035},
			},
			area_density_coefficient = 0.045,					
		},
	},
}

PackSpawningSettings.deus_chaos = {
	basics = PackSpawningDistribution.standard,
	roaming_set = {
		breed_packs = "marauders",
		breed_packs_peeks_overide_chance = {0.5,1.0}, 	
		breed_packs_override_loaded_dice = nil, 		
		breed_packs_override = {
			{ "marauders_and_warriors", 2 , 0.03 },
			{ "marauders_shields", 2, 0.03 },
			{ "marauders_elites", 2, 0.03 },
			{ "marauders_berzerkers", 2, 0.03 },
		},
	},
	area_density_coefficient = 0.035,						
	
	
	difficulty_overrides = {
		hard = {
			breed_packs_override = {						
				{ "marauders_and_warriors", 2 , 0.035 },
				{ "marauders_shields", 2, 0.035 },
				{ "marauders_elites", 2, 0.035 },
				{ "marauders_berzerkers", 2, 0.035 },
			},
			area_density_coefficient = 0.045,					
		},
		harder = {
			breed_packs_override = {						
				{ "marauders_and_warriors", 2 , 0.035 },
				{ "marauders_shields", 2, 0.035 },
				{ "marauders_elites", 2, 0.035 },
				{ "marauders_berzerkers", 2, 0.035 },
			},
			area_density_coefficient = 0.045,					
		},
		hardest = {
			breed_packs_override = {						
				{ "marauders_and_warriors", 2 , 0.035 },
				{ "marauders_shields", 2, 0.035 },
				{ "marauders_elites", 2, 0.035 },
				{ "marauders_berzerkers", 2, 0.035 },
			},
			area_density_coefficient = 0.045,					
		},
		cataclysm = {
			breed_packs_override = {						
				
				{ "marauders_and_warriors", 2 , 0.035 },
				{ "marauders_shields", 2, 0.035 },
				{ "marauders_elites", 2, 0.035 },
				{ "marauders_berzerkers", 2, 0.035 },
			},
			area_density_coefficient = 0.045,					
		},
		cataclysm_2 = {
			breed_packs_override = {						
				
				{ "marauders_and_warriors", 2 , 0.035 },
				{ "marauders_shields", 2, 0.035 },
				{ "marauders_elites", 2, 0.035 },
				{ "marauders_berzerkers", 2, 0.035 },
			},
			area_density_coefficient = 0.045,					
		},
		cataclysm_3 = {
			breed_packs_override = {						
				
				{ "marauders_and_warriors", 2 , 0.035 },
				{ "marauders_shields", 2, 0.035 },
				{ "marauders_elites", 2, 0.035 },
				{ "marauders_berzerkers", 2, 0.035 },
			},
			area_density_coefficient = 0.045,					
		},
	},
}

PackSpawningSettings.deus_beastmen = {
	basics = PackSpawningDistribution.standard,
	roaming_set = {
		breed_packs = "beastmen",
		breed_packs_peeks_overide_chance = {0.5,0.75}, 	
		breed_packs_override_loaded_dice = nil, 		
		breed_packs_override = {						
			{ "beastmen_elites", 2, 0.035 },
			{ "beastmen", 2 , 0.035},
			{ "beastmen_light", 2 , 0.04},
		},
	},
	area_density_coefficient = 0.045,					
	
	
	difficulty_overrides = {
		hard = {
			breed_packs_override = {						
			{ "beastmen_elites", 2, 0.035 },
			{ "beastmen", 2 , 0.035},
			{ "beastmen_light", 2 , 0.04},
			},
			area_density_coefficient = 0.04,					
		},
		harder = {
			breed_packs_override = {						
			{ "beastmen_elites", 2, 0.035 },
			{ "beastmen", 2 , 0.035},
			{ "beastmen_light", 2 , 0.04},
			},
			area_density_coefficient = 0.04,					
		},
		hardest = {
			breed_packs_override = {						
			{ "beastmen_elites", 2, 0.035 },
			{ "beastmen", 2 , 0.035},
			{ "beastmen_light", 2 , 0.04},
			},
			area_density_coefficient = 0.04,					
		},
		cataclysm = {
			breed_packs_override = {						
			{ "beastmen_elites", 2, 0.04 },
			{ "beastmen", 2 , 0.04},
			{ "beastmen_light", 2 , 0.045},
			},
			area_density_coefficient = 0.045,					
		},
		cataclysm_2 = {
			breed_packs_override = {						
			{ "beastmen_elites", 2, 0.04 },
			{ "beastmen", 2 , 0.04},
			{ "beastmen_light", 2 , 0.045},
			},
			area_density_coefficient = 0.045,					
		},
		cataclysm_3 = {
			breed_packs_override = {						
			{ "beastmen_elites", 2, 0.045 },
			{ "beastmen", 2 , 0.045},
			{ "beastmen_light", 2 , 0.045},
			},
			area_density_coefficient = 0.045,					
		},
	},
}

HordeSettings.deus_default = {
	disabled = false,
	chance_of_vector = 0.5,				
	chance_of_vector_blob = 0.5,			
	mix_paced_hordes = true,				

	compositions = HordeCompositions,		
	compositions_pacing = HordeCompositionsPacing, 

	ambush = HordeSettingsBasics.ambush,
	ambush_composition = "medium",

	vector = HordeSettingsBasics.vector,
	vector_composition = "medium",

	vector_blob = HordeSettingsBasics.vector_blob,
	vector_blob_composition = "medium",

	mini_patrol_composition = "mini_patrol",

	difficulty_overrides = {
		hard = {
			ambush_composition = "medium",
			vector_composition = "medium",
			vector_blob_composition = "medium"
		},
		harder = {
			ambush_composition = "large",
			vector_composition = "large",
			vector_blob_composition = "large"
		},
		hardest = {
			ambush_composition = "large",
			vector_composition = "large",
			vector_blob_composition = "large"
		},
		cataclysm = {
			ambush_composition = {"skaven_huge", "skaven_huge_shields", "skaven_huge_armor", "skaven_huge_berzerker"},
			vector_composition = {"skaven_huge", "skaven_huge_shields", "skaven_huge_armor", "skaven_huge_berzerker"},
			vector_blob_composition = {"skaven_huge", "skaven_huge_shields", "skaven_huge_armor", "skaven_huge_berzerker"},
		},
		cataclysm_2 = {
			ambush_composition = {"skaven_huge", "skaven_huge_shields", "skaven_huge_armor", "skaven_huge_berzerker"},
			vector_composition = {"skaven_huge", "skaven_huge_shields", "skaven_huge_armor", "skaven_huge_berzerker"},
			vector_blob_composition = {"skaven_huge", "skaven_huge_shields", "skaven_huge_armor", "skaven_huge_berzerker"},
		},
		cataclysm_3 = {
			ambush_composition = {"skaven_huge", "skaven_huge_shields", "skaven_huge_armor", "skaven_huge_berzerker"},
			vector_composition = {"skaven_huge", "skaven_huge_shields", "skaven_huge_armor", "skaven_huge_berzerker"},
			vector_blob_composition = {"skaven_huge", "skaven_huge_shields", "skaven_huge_armor", "skaven_huge_berzerker"},
		},
	},
}

HordeSettings.deus_chaos = {
	disabled = false,
	chance_of_vector = 1,				
	chance_of_vector_blob = 1,			
	mix_paced_hordes = true,			

	compositions = HordeCompositions,		
	compositions_pacing = HordeCompositionsPacing, 

	ambush = HordeSettingsBasics.ambush,
	ambush_composition = "chaos_medium",

	vector = HordeSettingsBasics.vector,
	vector_composition = "chaos_medium",

	vector_blob = HordeSettingsBasics.vector_blob,
	vector_blob_composition = "chaos_medium",

	mini_patrol_composition = "chaos_mini_patrol",

	difficulty_overrides = {
		hard = {
			ambush_composition = "chaos_medium",
			vector_composition = "chaos_medium",
			vector_blob_composition = "chaos_medium"
		},
		harder = {
			ambush_composition = "chaos_large",
			vector_composition = "chaos_large",
			vector_blob_composition = "chaos_large"
		},
		hardest = {
			ambush_composition = "chaos_large",
			vector_composition = "chaos_large",
			vector_blob_composition = "chaos_large"
		},
		cataclysm = {
			ambush_composition = {"chaos_huge", "chaos_huge_shields", "chaos_huge_armor", "chaos_huge_berzerker"},
			vector_composition = {"chaos_huge", "chaos_huge_shields", "chaos_huge_armor", "chaos_huge_berzerker"},
			vector_blob_composition = {"chaos_huge", "chaos_huge_shields", "chaos_huge_armor", "chaos_huge_berzerker"},
		},
		cataclysm_2 = {
			ambush_composition = {"chaos_huge", "chaos_huge_shields", "chaos_huge_armor", "chaos_huge_berzerker"},
			vector_composition = {"chaos_huge", "chaos_huge_shields", "chaos_huge_armor", "chaos_huge_berzerker"},
			vector_blob_composition = {"chaos_huge", "chaos_huge_shields", "chaos_huge_armor", "chaos_huge_berzerker"},
		},
		cataclysm_3 = {
			ambush_composition = {"chaos_huge", "chaos_huge_shields", "chaos_huge_armor", "chaos_huge_berzerker"},
			vector_composition = {"chaos_huge", "chaos_huge_shields", "chaos_huge_armor", "chaos_huge_berzerker"},
			vector_blob_composition = {"chaos_huge", "chaos_huge_shields", "chaos_huge_armor", "chaos_huge_berzerker"},
		},
	},
}

HordeSettings.deus_beastmen = {
	disabled = false,
	chance_of_vector = 0.5,				
	chance_of_vector_blob = 0.5,			
	mix_paced_hordes = false,			

	compositions = HordeCompositions,		
	compositions_pacing = HordeCompositionsPacing, 

	ambush = HordeSettingsBasics.ambush,
	ambush_composition = "beastmen_medium",

	vector = HordeSettingsBasics.vector,
	vector_composition = "beastmen_medium",

	vector_blob = HordeSettingsBasics.vector_blob,
	vector_blob_composition = "beastmen_medium",

	mini_patrol_composition = "beastmen_mini_patrol",
	
	difficulty_overrides = {
		hard = {
			ambush_composition = "beastmen_medium",
			vector_composition = "beastmen_medium",
			vector_blob_composition = "beastmen_medium"
		},
		harder = {
			ambush_composition = "beastmen_large",
			vector_composition = "beastmen_large",
			vector_blob_composition = "beastmen_large"
		},
		hardest = {
			ambush_composition = "beastmen_large",
			vector_composition = "beastmen_large",
			vector_blob_composition = "beastmen_large"
		},
		cataclysm = {
			ambush_composition = {"beastmen_huge", "beastmen_huge_armor"},
			vector_composition = {"beastmen_huge", "beastmen_huge_armor"},
			vector_blob_composition = {"beastmen_huge", "beastmen_huge_armor"},
		},
		cataclysm_2 = {
			ambush_composition = {"beastmen_huge", "beastmen_huge_armor"},
			vector_composition = {"beastmen_huge", "beastmen_huge_armor"},
			vector_blob_composition = {"beastmen_huge", "beastmen_huge_armor"},
		},
		cataclysm_3 = {
			ambush_composition = {"beastmen_huge", "beastmen_huge_armor"},
			vector_composition = {"beastmen_huge", "beastmen_huge_armor"},
			vector_blob_composition = {"beastmen_huge", "beastmen_huge_armor"},
		},
	},
}

local DeusConflictDirectorUIFlavor =
{
	description = {
		skaven = "deus_conflict_director_skaven_name",
		skaven_chaos = "deus_conflict_director_skaven_chaos_name",
		skaven_beastmen = "deus_conflict_director_skaven_beastmen_name",
		skaven_chaos_beastmen = "deus_conflict_director_skaven_chaos_beastmen_name",
		chaos = "deus_conflict_director_chaos_name",
		chaos_beastmen = "deus_conflict_director_chaos_beastmen_name",
		beastmen = "deus_conflict_director_beastmen_name"
	},
	icons = {
		
	}
}

ConflictDirectors.deus_skaven_chaos = {
	disabled = false,
	intensity = IntensitySettings.deus_default,
	pacing = PacingSettings.deus_default,
	boss = BossSettings.deus_default,
	specials = SpecialsSettings.deus_default,
	roaming = RoamingSettings.deus_default,
	pack_spawning = PackSpawningSettings.deus_default,
	horde = HordeSettings.deus_default,
	debug_color = "maroon",
	description = DeusConflictDirectorUIFlavor.description.skaven_chaos,
	factions = {"chaos", "skaven"},
}

ConflictDirectors.deus_skaven = {
	disabled = false,
	intensity = IntensitySettings.deus_default,
	pacing = PacingSettings.deus_default,
	boss = BossSettings.deus_skaven,
	specials = SpecialsSettings.deus_skaven,
	roaming = RoamingSettings.deus_default,
	pack_spawning = PackSpawningSettings.skaven,
	horde = HordeSettings.deus_default,
	debug_color = "orange",
	factions = {"skaven"},
	description = DeusConflictDirectorUIFlavor.description.skaven_chaos
}

ConflictDirectors.deus_chaos = {
	disabled = false,
	intensity = IntensitySettings.deus_default,
	pacing = PacingSettings.deus_chaos,
	boss = BossSettings.deus_chaos,
	specials = SpecialsSettings.deus_chaos,
	roaming = RoamingSettings.deus_default,
	pack_spawning = PackSpawningSettings.deus_chaos,
	horde = HordeSettings.deus_chaos,
	debug_color = "purple",
	factions = {"chaos"},
}

ConflictDirectors.deus_beastmen = {
	disabled = false,
	intensity = IntensitySettings.deus_default,
	pacing = PacingSettings.deus_beastmen,
	boss = BossSettings.deus_beastmen,
	specials = SpecialsSettings.deus_beastmen,
	roaming = RoamingSettings.deus_default,
	pack_spawning = PackSpawningSettings.deus_beastmen,
	horde = HordeSettings.deus_beastmen,
	debug_color = "purple",
	locked_func_name = "beastmen",
	factions = {"beastmen"},
}

ConflictDirectors.deus_skaven_beastmen = {
	disabled = false,
	intensity = IntensitySettings.deus_default,
	pacing = PacingSettings.deus_default,
	boss = BossSettings.deus_skaven_beastmen,
	specials = SpecialsSettings.deus_skaven_beastmen,
	roaming = RoamingSettings.deus_default,
	pack_spawning = PackSpawningSettings.deus_skaven_beastmen,
	horde = HordeSettings.deus_beastmen,
	debug_color = "orange",
	locked_func_name = "beastmen",
	description = DeusConflictDirectorUIFlavor.description.skaven_beastmen,
	factions = {"beastmen", "skaven"},
}

ConflictDirectors.deus_chaos_beastmen = {
	disabled = false,
	intensity = IntensitySettings.deus_default,
	pacing = PacingSettings.deus_default,
	boss = BossSettings.deus_chaos_beastmen,
	specials = SpecialsSettings.deus_chaos_beastmen,
	roaming = RoamingSettings.deus_default,
	pack_spawning = PackSpawningSettings.deus_chaos_beastmen,
	horde = HordeSettings.deus_beastmen,
	debug_color = "deep_sky_blue",
	locked_func_name = "beastmen",
	description = DeusConflictDirectorUIFlavor.description.chaos_beastmen,
	factions = {"chaos", "beastmen"},
}
local horde_ability_settings = {
	
	cooldown = 300, 
	max_num_horde_units_per_player = 32, 
	horde_units_batch_sync_interval = 1, 
	save_charges_between_rounds = true,
	recharge_boosts_on_downed_units = false,
	enable_activation_in_ghost_mode = true,

	
	team_size_difference_recharge_modifier = {
		[0] = 1.0,
		[1] = 1.3,
		[2] = 1.75,
		[3] = 2.5,
	},

	
	max_score_difference_modifier = 250,
	
	score_difference_recharge_modifier = {
		[250]	= {	boost_mod = 1.0,	cooldown_mod = 0.5	},
		[200]	= {	boost_mod = 1.0,	cooldown_mod = 0.6	},
		[150]	= {	boost_mod = 1.0,	cooldown_mod = 0.7	},
		[100]	= {	boost_mod = 1.0,	cooldown_mod = 0.8	},
		[50]	= {	boost_mod = 1.0,	cooldown_mod = 0.9	},
		[0]		= {	boost_mod = 1.0,	cooldown_mod = 1.0	},
		[-50]	= {	boost_mod = 1.2,	cooldown_mod = 1.1	},
		[-100]	= {	boost_mod = 1.4,	cooldown_mod = 1.2	},
		[-150]	= {	boost_mod = 1.6,	cooldown_mod = 1.3	},
		[-200]	= {	boost_mod = 1.8,	cooldown_mod = 1.4	},
		[-250]	= {	boost_mod = 2.0,	cooldown_mod = 1.5	},
	},

	
	compositions_per_faction =
	{
		skaven = "versus_horde_ability_skaven",
		chaos = "versus_horde_ability_chaos",
		beastmen = "versus_horde_ability_beastmen",
	},

	
	
	recharge_boosts =
	{
		
		actions =
		{
			pack_master_grab = 6,
			pack_master_hoist = 24,
			gutter_runner_pinned = 6,
			hero_downed = 10,
		},

		
		damage_sources =
		{
			vs_packmaster = 1.2,
			vs_gutter_runner = 1.2,
			vs_poison_wind_globadier = 1,
			vs_warpfire_thrower = 0.15,
			vs_ratling_gunner_gun = 0.15,
			vs_chaos_troll_axe = 0.4,
			vs_rat_ogre_hands = 0.4,
			vomit_face = 1.4,
		},
	},
	

























}

return horde_ability_settings

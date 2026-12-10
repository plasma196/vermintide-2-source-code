DemoSettings = Demosettings or {
	wanted_profile_index = 4, 
	career_index = "we_shade",
	difficulty = "normal",
	demo_idle_timer = 90,
	attract_timer = 90,
	disable_intro_trailer = true,
	disable_free_flight = true,
	demo_level = "ussingen_demo",
	level_resource_package = "resource_packages/levels/debug/ussingen_demo",
	inventory_resource_package = "resource_packages/inventory",
	level_name = "levels/debug/ussingen_demo/world",
	starting_camera_name = "logo_position_camera",
	camera_end_position = "character_position_camera",
	characters = {
		{
			profile_name = "wood_elf",
			career_index = 3,
			zoom_offset = Vector3Box(0.0, -1.0, -0.1),
			position_offset = Vector3Box(0.9,2.3,0),
			rotation = QuaternionBox(Quaternion.axis_angle(Vector3(0,0,1), math.degrees_to_radians(-15))),
		},
		{
			profile_name = "empire_soldier",
			career_index = 3,
			zoom_offset = Vector3Box(-0.0, -1.0, -0.1),
			position_offset = Vector3Box(-0.9,2.3,0),
			rotation = QuaternionBox(Quaternion.axis_angle(Vector3(0,0,1), math.degrees_to_radians(65))),
		},
	},
	play_on_select = {
		wood_elf = "Play_wood_elf_career_presentation_shade_vo",
		empire_soldier = "Play_soldier_career_presentation_huntsman_vo",
	},
}


if DemoSettings.key_combinations_allowed == nil then
	if Window == nil then
		key_combinations_allowed = {}
	else
		DemoSettings.key_combinations_allowed = {
			[Window.KEYSTROKE_ALT_ENTER] = (BUILD == "dev" or BUILD == "debug") and true or false,
			[Window.KEYSTROKE_ALT_F4] = (BUILD == "dev" or BUILD == "debug") and true or false,
			[Window.KEYSTROKE_ALT_TAB] = (BUILD == "dev" or BUILD == "debug") and true or false,
			[Window.KEYSTROKE_WINDOWS] = (BUILD == "dev" or BUILD == "debug") and true or false,
		}
	end
end


DemoOfflineBackendTitleInternalData = {
	character_starting_gear = {
		wh_bountyhunter = {								
			slot_ranged = "wh_repeating_pistols_0000",
			slot_hat = "bountyhunter_hat_0000",
			slot_melee = "wh_1h_falchion_0001",
			slot_skin = "skin_wh_bountyhunter",
			slot_necklace = "necklace",
			slot_ring = "ring",
			slot_trinket_1 = "trinket",
			slot_frame = "frame_0000",		
		},
		wh_zealot = {
			slot_ranged = "wh_brace_of_pistols",
			slot_hat = "zealot_hat_0000",
			slot_melee = "wh_fencing_sword",
			slot_skin = "skin_wh_zealot",
			slot_necklace = "necklace",
			slot_ring = "ring",
			slot_trinket_1 = "trinket",
			slot_frame = "frame_0000",
		},
		bw_unchained = {
			slot_ranged = "bw_skullstaff_fireball",
			slot_hat = "unchained_hat_0000",
			slot_melee = "bw_sword",
			slot_skin = "skin_bw_unchained",
			slot_necklace = "necklace",
			slot_ring = "ring",
			slot_trinket_1 = "trinket",
			slot_frame = "frame_0000",
		},
		we_shade = {									
			slot_ranged = "we_crossbow_repeater_0001",
			slot_hat = "shade_hat_0000",
			slot_melee = "we_spear_0001",
			slot_skin = "skin_ww_shade",
			slot_necklace = "necklace",
			slot_ring = "ring",
			slot_trinket_1 = "trinket",
			slot_frame = "frame_0000",
		},
		dr_ironbreaker = {								
			slot_ranged = "dr_rakegun_0001",
			slot_hat = "ironbreaker_hat_0000",
			slot_melee = "dr_shield_hammer_0000",
			slot_skin = "skin_dr_ironbreaker",
			slot_necklace = "necklace",
			slot_ring = "ring",
			slot_trinket_1 = "trinket",
			slot_frame = "frame_0000",
		},
		es_knight = {									
			slot_ranged = "es_repeating_handgun_0001",
			slot_hat = "knight_hat_0000",
			slot_melee = "es_2h_hammer_0000",
			slot_skin = "skin_es_knight",
			slot_necklace = "necklace",
			slot_ring = "ring",
			slot_trinket_1 = "trinket",
			slot_frame = "frame_0000",
		},
		bw_scholar = {
			slot_ranged = "bw_skullstaff_fireball",
			slot_hat = "scholar_hat_0000",
			slot_melee = "bw_sword",
			slot_skin = "skin_bw_scholar",
			slot_necklace = "necklace",
			slot_ring = "ring",
			slot_trinket_1 = "trinket",
			slot_frame = "frame_0000",
		},
		bw_adept = {
			slot_ranged = "bw_skullstaff_fireball",
			slot_hat = "adept_hat_0000",
			slot_melee = "bw_sword",
			slot_skin = "skin_bw_adept",
			slot_necklace = "necklace",
			slot_ring = "ring",
			slot_trinket_1 = "trinket",
			slot_frame = "frame_0000",
		},
		we_maidenguard = {
			slot_ranged = "we_longbow",
			slot_hat = "maidenguard_hat_0000",
			slot_melee = "we_1h_sword",
			slot_skin = "skin_ww_maidenguard",
			slot_necklace = "necklace",
			slot_ring = "ring",
			slot_trinket_1 = "trinket",
			slot_frame = "frame_0000",
		},
		dr_slayer = {
			slot_ranged = "dr_2h_hammer",
			slot_hat = "slayer_hat_0000",
			slot_melee = "dr_2h_hammer",
			slot_skin = "skin_dr_slayer",
			slot_necklace = "necklace",
			slot_ring = "ring",
			slot_trinket_1 = "trinket",
			slot_frame = "frame_0000",
		},
		es_mercenary = {
			slot_ranged = "es_blunderbuss",
			slot_hat = "mercenary_hat_0000",
			slot_melee = "es_2h_sword",
			slot_skin = "skin_es_mercenary",
			slot_necklace = "necklace",
			slot_ring = "ring",
			slot_trinket_1 = "trinket",
			slot_frame = "frame_0000",
		},
		wh_captain = {
			slot_ranged = "wh_brace_of_pistols",
			slot_hat = "witchhunter_hat_0000",
			slot_melee = "wh_fencing_sword",
			slot_skin = "skin_wh_captain",
			slot_necklace = "necklace",
			slot_ring = "ring",
			slot_trinket_1 = "trinket",
			slot_frame = "frame_0000",
		},
		we_waywatcher = {
			slot_ranged = "we_longbow",
			slot_hat = "waywatcher_hat_0000",
			slot_melee = "we_1h_sword",
			slot_skin = "skin_ww_waywatcher",
			slot_necklace = "necklace",
			slot_ring = "ring",
			slot_trinket_1 = "trinket",
			slot_frame = "frame_0000",
		},
		es_huntsman = {
			slot_ranged = "es_blunderbuss",
			slot_hat = "huntsman_hat_0000",
			slot_melee = "es_2h_sword",
			slot_skin = "skin_es_huntsman",
			slot_necklace = "necklace",
			slot_ring = "ring",
			slot_trinket_1 = "trinket",
			slot_frame = "frame_0000",
		},
		dr_ranger = {
			slot_ranged = "dr_crossbow",
			slot_hat = "ranger_hat_0000",
			slot_melee = "dr_2h_hammer",
			slot_skin = "skin_dr_ranger",
			slot_necklace = "necklace",
			slot_ring = "ring",
			slot_trinket_1 = "trinket",
			slot_frame = "frame_0000",
		}
	}
}

DemoOfflineBackendTitleInternalData.starting_inventory_items = {
		{
			name = "mercenary_hat_0000"
		},
		{
			name = "es_2h_hammer_0000",
			custom_data = {
				rarity = "default",
				power_level = 5
			}
		},
		{
			name = "es_repeating_handgun_0001",
			custom_data = {
				rarity = "default",
				power_level = 5
			}
		},
		{
			name = "skin_es_mercenary"
		},
		{
			name = "frame_0000"
		},
		{
			name = "huntsman_hat_0000"
		},
		{
			name = "skin_es_huntsman"
		},
		{
			name = "knight_hat_0000"
		},
		{
			name = "skin_es_knight"
		},
		{
			name = "ranger_hat_0000"
		},
		{
			name = "dr_shield_hammer_0000",
			custom_data = {
				rarity = "default",
				power_level = 5
			}
		},
		{
			name = "dr_rakegun_0001",
			custom_data = {
				rarity = "default",
				power_level = 5
			}
		},
		{
			name = "skin_dr_ranger"
		},
		{
			name = "ironbreaker_hat_0000"
		},
		{
			name = "skin_dr_ironbreaker"
		},
		{
			name = "slayer_hat_0000"
		},
		{
			name = "skin_dr_slayer"
		},
		{
			name = "waywatcher_hat_0000"
		},
		{
			name = "we_spear_0001",
			custom_data = {
				rarity = "default",
				power_level = 5
			}
		},
		{
			name = "we_crossbow_repeater_0001",
			custom_data = {
				rarity = "default",
				power_level = 5
			}
		},
		{
			name = "skin_ww_waywatcher"
		},
		{
			name = "shade_hat_0000"
		},
		{
			name = "skin_ww_shade"
		},
		{
			name = "maidenguard_hat_0000"
		},
		{
			name = "skin_ww_maidenguard"
		},
		{
			name = "witchhunter_hat_0000"
		},
		{
			name = "wh_1h_falchion_0001",
			custom_data = {
				rarity = "default",
				power_level = 5
			}
		},
		{
			name = "wh_repeating_pistols_0000",
			custom_data = {
				rarity = "default",
				power_level = 5
			}
		},
		{
			name = "skin_wh_captain"
		},
		{
			name = "zealot_hat_0000"
		},
		{
			name = "skin_wh_zealot"
		},
		{
			name = "bountyhunter_hat_0000"
		},
		{
			name = "skin_wh_bountyhunter"
		},
		{
			name = "adept_hat_0000"
		},
		{
			name = "bw_sword",
			custom_data = {
				rarity = "default",
				power_level = 5
			}
		},
		{
			name = "bw_skullstaff_fireball",
			custom_data = {
				rarity = "default",
				power_level = 5
			}
		},
		{
			name = "skin_bw_adept"
		},
		{
			name = "scholar_hat_0000"
		},
		{
			name = "skin_bw_scholar"
		},
		{
			name = "unchained_hat_0000"
		},
		{
			name = "skin_bw_unchained"
		},
			{
			name = "ring",
			custom_data = {
				rarity = "default",
				power_level = 5
			}
		},
			{
			name = "necklace",
			custom_data = {
				rarity = "default",
				power_level = 5
			}
		},
			{
			name = "trinket",
			custom_data = {
				rarity = "default",
				power_level = 5
			}
		}
	}

DemoBackendSaveDataVersion = 4

DefaultDemoLocalBackendData = {
	items = {
		{key="wh_fencing_sword_0000",			xp=0, data = { amount = 1 }, power_level = 0 },		
		{key="wh_brace_of_pistols_0000",		xp=0, data = { amount = 1 }, power_level = 0 },		
		{key="wh_hat_0000",						xp=0, data = { amount = 1 }, power_level = 0 },		

		{key="bw_sword_0000",					xp=0, data = { amount = 1 }, power_level = 0 },		
		{key="bw_skullstaff_fireball_0000",		xp=0, data = { amount = 1 }, power_level = 0 },		
		{key="bw_gate_0000",					xp=0, data = { amount = 1 }, power_level = 0 },		

		{key="dr_shield_axe_0000",				xp=0, data = { amount = 1 }, power_level = 0 },		
        {key="dr_rakegun_0001",					xp=0, data = { amount = 1 }, power_level = 0 },		
		{key="dr_helmet_0000",					xp=0, data = { amount = 1 }, power_level = 0 },		

		{key="we_spear_0001",					xp=0, data = { amount = 1 }, power_level = 0 },		
		{key="we_shortbow_0000",				xp=0, data = { amount = 1 }, power_level = 0 },		
		{key="ww_hood_0000",					xp=0, data = { amount = 1 }, power_level = 0 },		

		{key="es_2h_hammer_0000",				xp=0, data = { amount = 1 }, power_level = 0 },		
		{key="es_blunderbuss_0000",				xp=0, data = { amount = 1 }, power_level = 0 },		
        {key="es_hat_0000",						xp=0, data = { amount = 1 }, power_level = 0 },		

        {key="wh_2h_sword_0000",				xp=0, data = { amount = 1 }, power_level = 0 },		
        {key="bw_skullstaff_geiser_0000",		xp=0, data = { amount = 1 }, power_level = 0 },		
        {key="dr_2h_axe_0000",					xp=0, data = { amount = 1 }, power_level = 0 },		
        {key="we_1h_sword_0000",				xp=0, data = { amount = 1 }, power_level = 0 },		
        {key="es_repeating_handgun_0001",		xp=0, data = { amount = 1 }, power_level = 0 },		

        {key="witchhunter_hat_0000",			xp=0, data = { amount = 1 }, power_level = 0 },		
        {key="zealot_hat_0000",					xp=0, data = { amount = 1 }, power_level = 0 },		
        {key="bountyhunter_hat_0000",			xp=0, data = { amount = 1 }, power_level = 0 },		
        {key="wh_1h_falchion_0001",				xp=0, data = { amount = 1 }, power_level = 0 },		
        {key="wh_1h_axe_0000",					xp=0, data = { amount = 1 }, power_level = 0 },		
        {key="wh_repeating_pistols_0000",		xp=0, data = { amount = 1 }, power_level = 0 },		
        {key="wh_crossbow_0000",				xp=0, data = { amount = 1 }, power_level = 0 },		

        {key="unchained_hat_0000",				xp=0, data = { amount = 1 }, power_level = 0 },		
        {key="adept_hat_0000",					xp=0, data = { amount = 1 }, power_level = 0 },		
        {key="scholar_hat_0000",				xp=0, data = { amount = 1 }, power_level = 0 },		
        {key="bw_flame_sword_0000",				xp=0, data = { amount = 1 }, power_level = 0 },		
        {key="bw_1h_mace_0000",					xp=0, data = { amount = 1 }, power_level = 0 },		
        {key="bw_skullstaff_spear_0000",		xp=0, data = { amount = 1 }, power_level = 0 },		

        {key="ironbreaker_hat_0000",			xp=0, data = { amount = 1 }, power_level = 0 },		
        {key="slayer_hat_0000",					xp=0, data = { amount = 1 }, power_level = 0 },		
        {key="ranger_hat_0000",					xp=0, data = { amount = 1 }, power_level = 0 },		
        {key="dr_shield_hammer_0000",			xp=0, data = { amount = 1 }, power_level = 0 },		
        {key="dr_dual_wield_axes_0000",			xp=0, data = { amount = 1 }, power_level = 0 },		
        {key="dr_1h_axe_0000",					xp=0, data = { amount = 1 }, power_level = 0 },		
        {key="dr_drake_pistol_0000",			xp=0, data = { amount = 1 }, power_level = 0 },		

        {key="shade_hat_0000",					xp=0, data = { amount = 1 }, power_level = 0 },		
        {key="maidenguard_hat_0000",			xp=0, data = { amount = 1 }, power_level = 0 },		
        {key="we_dual_wield_daggers_0000",		xp=0, data = { amount = 1 }, power_level = 0 },		
        {key="we_dual_wield_sword_dagger_0000",	xp=0, data = { amount = 1 }, power_level = 0 },		
        {key="we_spear_0000",					xp=0, data = { amount = 1 }, power_level = 0 },		
        {key="we_longbow_0000",					xp=0, data = { amount = 1 }, power_level = 0 },		
        {key="we_crossbow_repeater_0001",		xp=0, data = { amount = 1 }, power_level = 0 },		

        {key="huntsman_hat_0000",				xp=0, data = { amount = 1 }, power_level = 0 },		
        {key="mercenary_hat_0000",				xp=0, data = { amount = 1 }, power_level = 0 },		
        {key="knight_hat_0000",					xp=0, data = { amount = 1 }, power_level = 0 },		
        {key="es_1h_mace_0000",					xp=0, data = { amount = 1 }, power_level = 0 },		
        {key="es_halberd_0000",					xp=0, data = { amount = 1 }, power_level = 0 },		
		{key="es_handgun_0000",					xp=0, data = { amount = 1 }, power_level = 0 },		
        {key="es_2h_hammer_tutorial",			xp=0, data = { amount = 1 }, power_level = 0 },		

	},
	loadout = {
		witch_hunter = 				{slot_melee=1,		slot_ranged=2, 		slot_hat=3 	},
		bright_wizard = 			{slot_melee=4,		slot_ranged=5, 		slot_hat=6 	},
		dwarf_ranger = 				{slot_melee=7, 		slot_ranged=8, 		slot_hat=9	},
		wood_elf = 					{slot_melee=10, 	slot_ranged=11, 	slot_hat=12 },
		empire_soldier = 			{slot_melee=13, 	slot_ranged=14, 	slot_hat=15 },

		wh_zealot = 				{slot_melee=24,		slot_ranged=27, 	slot_hat=22	},
		wh_bountyhunter = 			{slot_melee=24,		slot_ranged=26, 	slot_hat=23 }, 
		wh_captain = 				{slot_melee=1,		slot_ranged=2, 		slot_hat=21 },

		bw_scholar = 				{slot_melee=4,		slot_ranged=33, 	slot_hat=30	},
		bw_adept = 					{slot_melee=32,		slot_ranged=5, 		slot_hat=29 },
		bw_unchained = 				{slot_melee=31,		slot_ranged=17, 	slot_hat=28 },

		dr_ironbreaker = 			{slot_melee=37,		slot_ranged=40,	 	slot_hat=34 },
		dr_slayer = 				{slot_melee=38,		slot_ranged=8, 		slot_hat=35	}, 
		dr_ranger = 				{slot_melee=39,		slot_ranged=8, 		slot_hat=36	},

		we_shade = 					{slot_melee=10,		slot_ranged=47, 	slot_hat=41 }, 
		we_maidenguard = 			{slot_melee=45,		slot_ranged=11, 	slot_hat=42 },
		we_waywatcher = 			{slot_melee=10,		slot_ranged=46, 	slot_hat=12	},

		es_huntsman = 				{slot_melee=51,		slot_ranged=53, 	slot_hat=48 },
		es_knight = 				{slot_melee=13,		slot_ranged=20, 	slot_hat=50 }, 
		es_mercenary = 				{slot_melee=52,		slot_ranged=14, 	slot_hat=49 },

		empire_soldier_tutorial = 	{slot_melee=54, 	slot_ranged=nil, 	slot_hat=15 },
	},
	profile_attributes = {
		experience = 0,
		prestige = 0,
	},
	stats = {
	},
	save_data_version = DemoBackendSaveDataVersion,
}

DEFAULT_DEMO_ATTRIBUTES = {
	witch_hunter_prestige = 0,
	witch_hunter_experience = 0,
	witch_hunter_career = 2,

	bright_wizard_prestige = 0,
	bright_wizard_experience = 0,
	bright_wizard_career = 3,

	dwarf_ranger_prestige = 0,
	dwarf_ranger_experience = 0,
	dwarf_ranger_career = 2,

	wood_elf_prestige = 0,
	wood_elf_experience = 0,
	wood_elf_career = 3,

	empire_soldier_prestige = 0,
	empire_soldier_experience = 0,
	empire_soldier_career = 3,

	empire_soldier_tutorial_prestige = 0,
	empire_soldier_tutorial_experience = 0,
	empire_soldier_tutorial_career = 2,
}
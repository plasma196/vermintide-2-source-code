OfflineBackendTitleInternalData.sign_in_rewards = {
	
	steam = {
		{
			id = "vt2_collectors_edition",
			rewarded_from = "pre_order",
			custom_function = "steam_check_vt2_collectors_edition_ownership",
			items = {
				{ name = "frame_collectors_edition", item_type = "frame", },
				{ name = "skin_dr_ranger_helmgart", item_type = "skin", },
				{ name = "skin_es_mercenary_helmgart", item_type = "skin", },
				{ name = "skin_ww_waywatcher_helmgart", item_type = "skin", },
				{ name = "skin_wh_captain_helmgart", item_type = "skin", },
				{ name = "skin_bw_adept_helmgart", item_type = "skin", },
				{ name = "collectors_deed_0001", item_type = "deed", custom_data = { level_key = "farmlands", difficulty = "normal" } },
				{ name = "collectors_deed_0002", item_type = "deed", custom_data = { level_key = "elven_ruins", difficulty = "normal" } },
				{ name = "collectors_deed_0003", item_type = "deed", custom_data = { level_key = "military", difficulty = "normal" } },
			}
		},
		{
			id = "celebrate_2019",
			rewarded_from = "base_game",
			items = {
				{	name = "frame_celebration_03", item_type = "frame", }
			},
			custom_function = "user_is_created_before_steam_celebrate_2019"
		},
		{
			id = "stay_home_event",
			rewarded_from = "base_game",
			items = {
				{	name = "frame_0096", item_type = "frame", }
			},
			custom_function = "user_is_created_before_stay_home_event"
		},
		{
			id = 'event_skulls_for_the_skull_throne_2021_new',
			rewarded_from = 'base_game',
			custom_function = 'skulls_for_skull_throne_2021_new',
			start_time = 1622739600000,
			end_time = 1623657600000,
			items = {
				{ name = 'frame_skulls_2021', item_type = "frame", }
			}

		},
		{
			id = 'event_skulls_for_the_skull_throne_2023',
			rewarded_from = 'base_game',
			custom_function = 'skulls_for_the_skull_throne_2023',
			start_time = 1685001600000,
			end_time = 1685952000000,
			items = {
				{ name = 'bw_fireball_staff_skin_01_runed_04', item_type = "weapon_skin", },
				{ name = 'dw_handgun_skin_02_runed_04', item_type = "weapon_skin", },
				{ name = 'es_2h_sword_exe_skin_05_runed_04', item_type = "weapon_skin", },
				{ name = 'we_dual_dagger_skin_01_runed_04', item_type = "weapon_skin", },
				{ name = 'wh_brace_of_pistols_skin_05_runed_04', item_type = "weapon_skin", },
			}

		},
	},
	
	xboxlive = {
		{
			id = "dev_frame",
			rewarded_from = 'base_game',
			custom_function = "user_is_developer",
			items = {
				{ name = "frame_dev", item_type = "frame", }
			}
		},
		{
			id = 'event_skulls_for_the_skull_throne_2021_new',
			rewarded_from = 'base_game',
			custom_function = 'skulls_for_skull_throne_2021_new',
			start_time = 1622739600000,
			end_time = 1623657600000,
			items = {
				{ name = 'frame_skulls_2021', item_type = "frame", }
			}

		},
	},
	psn = {
		{
			id = "dev_frame",
			rewarded_from = 'base_game',
			custom_function = "user_is_developer",
			items = {
				{ name = "frame_dev", item_type = "frame", }
			}
		},
		{
			id = "celebrate_psn_2021",
			rewarded_from = 'base_game',
			items = {
				{	name = "frame_celebration_03", item_type = "frame", }
			},
			custom_function = "user_is_created_before_psn_celebrate_2021"
		},
	},
}

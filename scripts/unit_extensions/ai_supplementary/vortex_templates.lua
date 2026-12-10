VortexTemplates = {
	standard = {
		breed_name = "chaos_vortex",
		inner_fx_name = "fx/wpn_chaos_plague_vortex_small",			
		inner_fx_z_scale_multiplier = 0.1,							
		outer_fx_name = "fx/wpn_chaos_plague_vortex_small_outer",	
		outer_fx_z_scale_multiplier = 0.1,							
		
		start_radius = 0.1,
		min_fx_radius = 2,											
		min_inner_radius = 0.38,									
		min_outer_radius = 2,										
		full_outer_radius = 8,										
		full_inner_radius = 3.5,									
		full_fx_radius = 8,											
		
		max_height = 10,											
		max_allowed_inner_radius_dist = 1.5,						

		ai_attractable = true,										
		ai_rotation_speed = 15,										
		ai_radius_change_speed = 1,									
		ai_ascension_speed = 3,										
		ai_attract_speed = 20, 										
		ai_eject_height = {3,5},
		player_attractable = true,									
		player_ascend_speed = 1.0,									
		player_rotation_speed = 10,									
		player_radius_change_speed = 1,								
		player_attract_speed = 15, 									
		player_eject_speed = 12,									
		player_eject_distance = 12,									
		player_eject_height = 2.5,									
		player_in_vortex_max_duration = 5,							

		player_actions_allowed = false,								
		player_ejected_bliss_time = 5,								
		time_of_life = {20,22},										
		windup_time = 0.5,
		forced_standing_still = false,								
		random_wander = false,										
		stop_and_process_player = true,								

		use_nav_cost_map_volumes = true,
		high_cost_nav_cost_map_cost_type = "vortex_danger_zone",
		medium_cost_nav_cost_map_cost_type = "vortex_near",

		
		damage = 5,
		post_vortex_buff = "vortex_base",
	},
	boss_sorcerer = {
		breed_name = "chaos_vortex",
		inner_fx_name = "fx/wpn_chaos_plague_vortex",				
		inner_fx_z_scale_multiplier = 0.1,							
		outer_fx_name = "fx/wpn_chaos_plague_vortex_small_outer",	
		outer_fx_z_scale_multiplier = 0.1,							

		start_radius = 0.1,
		min_fx_radius = 7,											
		min_inner_radius = 6,										
		min_outer_radius = 7,										
		full_outer_radius = 9,										
		full_inner_radius = 7.5,									
		full_fx_radius = 9,											
		
		max_height = 20,											
		max_allowed_inner_radius_dist = 1.5,						

		ai_attractable = true,										
		ai_rotation_speed = 15,										
		ai_radius_change_speed = 1,									
		ai_ascension_speed = 3,										
		ai_attract_speed = 20, 										
		ai_eject_height = {3,4},
		player_attractable = true,									
		player_ascend_speed = 1.0,									
		player_rotation_speed = 10,									
		player_radius_change_speed = 1,								
		player_attract_speed = 15, 									
		player_eject_speed = 12,									
		player_eject_distance = 6,									
		player_eject_height = 3.5,									
		player_in_vortex_max_duration = 5,							

		player_actions_allowed = false,								
		player_ejected_bliss_time = 5,								
		time_of_life = {7,8},										
		windup_time = 1,
		forced_standing_still = true,								
		random_wander = false,										
		stop_and_process_player = true,								

		use_nav_cost_map_volumes = true,
		high_cost_nav_cost_map_cost_type = "vortex_danger_zone",
		medium_cost_nav_cost_map_cost_type = "vortex_near",

		
		damage = 5,
		post_vortex_buff = "vortex_base",

		
		suck_in_ai_func = function ( blackboard )
			local stat_names = {"halescourge_tornado_enemies", "halescourge_tornado_enemies_cata"}
			for i = 1, #stat_names do
				local current_difficulty = Managers.state.difficulty:get_difficulty()
				local allowed_difficulties = QuestSettings.allowed_difficulties[stat_names[i]]
				local allowed_difficulty = allowed_difficulties[current_difficulty]

				if allowed_difficulty and not blackboard.completed_vortex_suck_in_challenge then
					if not blackboard.num_ai_units_sucked_in then
						blackboard.num_ai_units_sucked_in = 0
					end

					local num_ai_units_sucked_in = blackboard.num_ai_units_sucked_in or 0
					blackboard.num_ai_units_sucked_in = num_ai_units_sucked_in + 1

					if blackboard.num_ai_units_sucked_in >= QuestSettings.halescourge_tornado_enemies then
						local statistics_db = Managers.player:statistics_db()
						statistics_db:increment_stat_and_sync_to_clients(stat_names[i])
						blackboard.completed_vortex_suck_in_challenge = true




					end
				end
			end
		end,
	},
	elite_mutator = {
		breed_name = "chaos_vortex",
		inner_fx_name = "fx/wpn_chaos_plague_vortex_small",			
		inner_fx_z_scale_multiplier = 0.1,							
		outer_fx_name = "fx/wpn_chaos_plague_vortex_small_outer",	
		outer_fx_z_scale_multiplier = 0.1,							
		
		start_radius = 0.1,
		min_fx_radius = 2,											
		min_inner_radius = 0.38,									
		min_outer_radius = 2,										
		full_outer_radius = 8,										
		full_inner_radius = 3.5,									
		full_fx_radius = 8,											
		
		max_height = 10,											
		max_allowed_inner_radius_dist = 1.5,						

		ai_attractable = true,										
		ai_rotation_speed = 15,										
		ai_radius_change_speed = 1,									
		ai_ascension_speed = 3,										
		ai_attract_speed = 20, 										
		ai_eject_height = {3,5},
		player_attractable = true,									
		player_ascend_speed = 1.0,									
		player_rotation_speed = 10,									
		player_radius_change_speed = 1,								
		player_attract_speed = 15, 									
		player_eject_speed = 16,									
		player_eject_distance = 20,									
		player_eject_height = 2.5,									
		player_in_vortex_max_duration = 5,							

		player_actions_allowed = false,								
		player_ejected_bliss_time = 5,								
		time_of_life = {20,22},										
		windup_time = 0.5,
		forced_standing_still = false,								
		random_wander = false,										
		stop_and_process_player = true,								

		use_nav_cost_map_volumes = true,
		high_cost_nav_cost_map_cost_type = "vortex_danger_zone",
		medium_cost_nav_cost_map_cost_type = "vortex_near",

		
		damage = 5,
		post_vortex_buff = "vortex_base",
	},

	carousel = {
		breed_name = "chaos_vortex",
		breed = Breeds["chaos_vortex"],
		inner_fx_name = "fx/wpn_chaos_plague_vortex_small",			
		inner_fx_z_scale_multiplier = 0.1,							
		outer_fx_name = "fx/wpn_chaos_plague_vortex_small_outer",	
		outer_fx_z_scale_multiplier = 0.1,							
		
		start_radius = 0.1,
		min_fx_radius = 2,											
		min_inner_radius = 0.38,									
		min_outer_radius = 2,										
		full_outer_radius = 8,										
		full_inner_radius = 3.5,									
		full_fx_radius = 8,											
		
		max_height = 10,											
		max_allowed_inner_radius_dist = 1.5,						

		ai_attractable = true,										
		ai_rotation_speed = 15,										
		ai_radius_change_speed = 1,									
		ai_ascension_speed = 3,										
		ai_attract_speed = 20, 										
		ai_eject_height = {3,5},
		player_attractable = true,									
		player_ascend_speed = 1.0,									
		player_rotation_speed = 10,									
		player_radius_change_speed = 1,								
		player_attract_speed = 15, 									
		player_eject_speed = 12,									
		player_eject_distance = 12,									
		player_eject_height = 2.5,									
		player_in_vortex_max_duration = 5,							

		player_actions_allowed = false,								
		player_ejected_bliss_time = 5,								
		time_of_life = {5,8},										
		windup_time = 0.5,
		forced_standing_still = false,								
		random_wander = false,										
		stop_and_process_player = true,								

		use_nav_cost_map_volumes = true,
		high_cost_nav_cost_map_cost_type = "vortex_danger_zone",
		medium_cost_nav_cost_map_cost_type = "vortex_near",

		
		damage = 5,
		post_vortex_buff = "vortex_base",
	},	
}

DLCUtils.merge("vortex_templates", VortexTemplates)
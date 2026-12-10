LiquidAreaDamageTemplates = {}








LiquidAreaDamageTemplates.templates = {
	bile_troll_vomit_near = {
		max_liquid = 30,
		starting_pressure = 20,
		end_pressure = 3,
		time_of_life = 7,
		cell_size = 1.0,
		linearized_flow = false,
		
		use_nav_cost_map_volumes = true,
		nav_cost_map_cost_type = "troll_bile",
		
		fx_name_rim = nil,
		fx_name_filled = "fx/wpnfx_troll_vomit_impact_01",
		sfx_name_start = "Play_enemy_troll_puke_loop",
		sfx_name_stop = "Stop_enemy_troll_puke_loop",
		
		do_direct_damage_ai = true,
		do_direct_damage_player = false,
		damage_type = "vomit_ground",
		immune_breeds = {chaos_spawn = true, chaos_troll = true, chaos_dummy_troll = true, skaven_rat_ogre = true, skaven_stormfiend = true},
		
		difficulty_direct_damage = { 
			easy = 				{1.0, 1.0, 0, 0, 1.0},
			normal = 			{1.0, 1.0, 0, 0, 1.0},
			hard = 				{1.0, 1.0, 0, 0, 1.0},
			harder = 			{1.0, 1.0, 0, 0, 1.0},
			hardest = 			{1.0, 1.0, 0, 0, 1.0},
			cataclysm = 		{1.0, 1.0, 0, 0, 1.0},
			cataclysm_2 = 		{1.0, 1.0, 0, 0, 1.0},
			cataclysm_3 = 		{1.0, 1.0, 0, 0, 1.0},
			versus_base = 		{1.0, 1.0, 0, 0, 1.0},
		},
		
		apply_buff_to_ai = false,
		apply_buff_to_player = true,
		buff_template_name = "bile_troll_vomit_ground_base",
		buff_template_type = "troll_bile_ground",
		buff_condition_function = "bile_troll_vomit_ground_base_condition",
		
		liquid_spread_function = "pour_spread",
		init_function = "bile_troll_vomit_init",
		update_function = "bile_troll_vomit_update"
	},
	bile_troll_vomit = {
		max_liquid = 20,
		starting_pressure = 20,
		end_pressure = 3,
		time_of_life = 7,
		cell_size = 1.0,
		linearized_flow = false,
		
		use_nav_cost_map_volumes = true,
		nav_cost_map_cost_type = "troll_bile",
		
		fx_name_rim = nil,
		fx_name_filled = "fx/wpnfx_troll_vomit_impact_01",
		sfx_name_start = "Play_enemy_troll_puke_loop",
		sfx_name_stop = "Stop_enemy_troll_puke_loop",
		
		do_direct_damage_ai = true,
		do_direct_damage_player = false,
		damage_type = "vomit_ground",
		immune_breeds = {chaos_spawn = true, chaos_troll = true, chaos_dummy_troll = true, skaven_rat_ogre = true, skaven_stormfiend = true},
		
		difficulty_direct_damage = { 
			easy = 				{1.0, 1.0, 0, 0, 1.0},
			normal = 			{1.0, 1.0, 0, 0, 1.0},
			hard = 				{1.0, 1.0, 0, 0, 1.0},
			harder = 			{1.0, 1.0, 0, 0, 1.0},
			hardest = 			{1.0, 1.0, 0, 0, 1.0},
			cataclysm = 		{1.0, 1.0, 0, 0, 1.0},
			cataclysm_2 = 		{1.0, 1.0, 0, 0, 1.0},
			cataclysm_3 = 		{1.0, 1.0, 0, 0, 1.0},
			versus_base = 		{1.0, 1.0, 0, 0, 1.0},
		},
		
		apply_buff_to_ai = false,
		apply_buff_to_player = true,
		buff_template_name = "bile_troll_vomit_ground_base",
		buff_template_type = "troll_bile_ground",
		buff_condition_function = "bile_troll_vomit_ground_base_condition",
		
		liquid_spread_function = "default_spread",
		init_function = "bile_troll_vomit_init",
		update_function = "bile_troll_vomit_update",

		
		hit_player_function = function ( player_unit, player_and_bot_units, source_unit )
			if Unit.alive(source_unit) then
				local blackboard = BLACKBOARDS[source_unit]
				if blackboard then 
					blackboard.has_done_bile_damage = true
				end
			end
		end,
	},

	
	bile_troll_chief_downed_vomit = {
		max_liquid = 160,			
		starting_pressure = 30,		
		end_pressure = 3,			
		time_of_life = 7,			
		cell_size = 1.0,			
		linearized_flow = false,	
		
		use_nav_cost_map_volumes = true,
		nav_cost_map_cost_type = "troll_bile",
		
		fx_name_rim = nil,
		fx_name_filled = "fx/wpnfx_troll_vomit_impact_01",
		sfx_name_start = "Play_enemy_troll_puke_loop",
		sfx_name_stop = "Stop_enemy_troll_puke_loop",
		
		do_direct_damage_ai = true,
		do_direct_damage_player = false,
		damage_type = "vomit_ground",
		immune_breeds = {chaos_spawn = true, chaos_troll = true, chaos_dummy_troll = true, skaven_rat_ogre = true, skaven_stormfiend = true},
		
		difficulty_direct_damage = { 
			easy = 				{1.0, 1.0, 0, 0, 1.0},
			normal = 			{1.0, 1.0, 0, 0, 1.0},
			hard = 				{1.0, 1.0, 0, 0, 1.0},
			harder = 			{1.0, 1.0, 0, 0, 1.0},
			hardest = 			{1.0, 1.0, 0, 0, 1.0},
			cataclysm = 		{1.0, 1.0, 0, 0, 1.0},
			cataclysm_2 = 		{1.0, 1.0, 0, 0, 1.0},
			cataclysm_3 = 		{1.0, 1.0, 0, 0, 1.0},
			versus_base = 		{1.0, 1.0, 0, 0, 1.0},
		},
		
		apply_buff_to_ai = false,
		apply_buff_to_player = true,
		buff_template_name = "bile_troll_vomit_ground_downed",
		buff_template_type = "troll_bile_ground",
		buff_condition_function = "bile_troll_vomit_ground_base_condition",
		
		liquid_spread_function = "pour_spread",
		init_function = "bile_troll_vomit_init",
		update_function = "bile_troll_vomit_update",

		
		
		
		
		
		
		
		
		
	},
	

	vs_bile_troll_vomit_near = {
		max_liquid = 80,			
		starting_pressure = 30,		
		end_pressure = 3,			
		time_of_life = 7,			
		cell_size = 1.0,			
		linearized_flow = false,	
		
		use_nav_cost_map_volumes = true,
		nav_cost_map_cost_type = "troll_bile",
		
		fx_name_rim = nil,
		fx_name_filled = "fx/wpnfx_troll_vomit_impact_01",
		sfx_name_start = "Play_enemy_troll_puke_loop",
		sfx_name_stop = "Stop_enemy_troll_puke_loop",
		
		do_direct_damage_ai = true,
		do_direct_damage_player = false,
		damage_type = "vomit_ground",
		immune_breeds = {chaos_spawn = true, chaos_troll = true, chaos_dummy_troll = true, skaven_rat_ogre = true, skaven_stormfiend = true, vs_chaos_troll = true,
		vs_gutter_runner = true, vs_packmaster = true, vs_poison_wind_globadier = true, vs_ratling_gunner = true, vs_warpfire_thrower = true, vs_chaos_troll = true}, 

		difficulty_direct_damage = { 
			easy = 				{2.0, 2.0, 0, 0, 2.0},
			normal = 			{2.0, 2.0, 0, 0, 2.0},
			hard = 				{2.0, 2.0, 0, 0, 2.0},
			harder = 			{2.0, 2.0, 0, 0, 2.0},
			hardest = 			{2.0, 2.0, 0, 0, 2.0},
			cataclysm = 		{2.0, 2.0, 0, 0, 2.0},
			cataclysm_2 = 		{2.0, 2.0, 0, 0, 2.0},
			cataclysm_3 = 		{2.0, 2.0, 0, 0, 2.0},
			versus_base = 		{2.0, 2.0, 0, 0, 2.0},
		},
		
		apply_buff_to_ai = false,
		apply_buff_to_player = true,
		buff_template_name = "bile_troll_vomit_ground_base",
		buff_template_type = "troll_bile_ground",
		buff_condition_function = "bile_troll_vomit_ground_base_condition",
		
		liquid_spread_function = "pour_spread",
		init_function = "vs_bile_troll_vomit_init",
		update_function = "vs_bile_troll_vomit_update"
	},
	vs_bile_troll_vomit = {
		max_liquid = 80,			
		starting_pressure = 30,		
		end_pressure = 3,			
		time_of_life = 7,			
		cell_size = 1.0,			
		linearized_flow = false,	
		
		use_nav_cost_map_volumes = true,
		nav_cost_map_cost_type = "troll_bile",
		
		fx_name_rim = nil,
		fx_name_filled = "fx/wpnfx_troll_vomit_impact_01",
		sfx_name_start = "Play_enemy_troll_puke_loop",
		sfx_name_stop = "Stop_enemy_troll_puke_loop",
		
		do_direct_damage_ai = true,
		do_direct_damage_player = false,
		damage_type = "vomit_ground",
		immune_breeds = {chaos_spawn = true, chaos_troll = true, chaos_dummy_troll = true, skaven_rat_ogre = true, skaven_stormfiend = true, vs_chaos_troll = true,
		vs_gutter_runner = true, vs_packmaster = true, vs_poison_wind_globadier = true, vs_ratling_gunner = true, vs_warpfire_thrower = true, vs_chaos_troll = true}, 
		
		difficulty_direct_damage = { 
			easy = 				{2.8, 2.8, 0, 0, 2.8},
			normal = 			{2.8, 2.8, 0, 0, 2.8},
			hard = 				{2.8, 2.8, 0, 0, 2.8},
			harder = 			{2.8, 2.8, 0, 0, 2.8},
			hardest = 			{2.8, 2.8, 0, 0, 2.8},
			cataclysm = 		{2.8, 2.8, 0, 0, 2.8},
			cataclysm_2 = 		{2.8, 2.8, 0, 0, 2.8},
			cataclysm_3 = 		{2.8, 2.8, 0, 0, 2.8},
			versus_base = 		{2.8, 2.8, 0, 0, 2.8},
		},
		
		apply_buff_to_ai = false,
		apply_buff_to_player = true,
		buff_template_name = "bile_troll_vomit_ground_base",
		buff_template_type = "troll_bile_ground",
		buff_condition_function = "bile_troll_vomit_ground_base_condition",
		
		liquid_spread_function = "pour_spread",
		init_function = "vs_bile_troll_vomit_init",
		update_function = "vs_bile_troll_vomit_update",

		
		hit_player_function = function ( player_unit, player_and_bot_units, source_unit )
			if Unit.alive(source_unit) then
				local blackboard = BLACKBOARDS[source_unit]
				if blackboard then 
					blackboard.has_done_bile_damage = true
				end
			end
		end,
	},
	nurgle_liquid = {
		max_liquid = 12,
		starting_pressure = 10,
		end_pressure = 3,
		time_of_life = 10,
		cell_size = 0.6,
		linearized_flow = false,
		
		use_nav_cost_map_volumes = true,
		nav_cost_map_cost_type = "troll_bile",
		
		fx_name_rim = nil,
		fx_name_filled = "fx/nurgle_liquid_blob_ground_01",
		sfx_name_start = "Play_nurgle_infection_loop",
		sfx_name_stop = "Stop_nurgle_infection_loop",
		
		do_direct_damage_ai = true,
		do_direct_damage_player = false,
		damage_type = "vomit_ground",
		immune_breeds = {chaos_spawn = true, chaos_troll = true, chaos_dummy_troll = true, skaven_rat_ogre = true, skaven_stormfiend = true},
		
		difficulty_direct_damage = { 
			easy = 				{1.0, 1.0, 0, 0, 1.0},
			normal = 			{1.0, 1.0, 0, 0, 1.0},
			hard = 				{1.0, 1.0, 0, 0, 1.0},
			harder = 			{1.0, 1.0, 0, 0, 1.0},
			hardest = 			{1.0, 1.0, 0, 0, 1.0},
			cataclysm = 		{1.0, 1.0, 0, 0, 1.0},
			cataclysm_2 = 		{1.0, 1.0, 0, 0, 1.0},
			cataclysm_3 = 		{1.0, 1.0, 0, 0, 1.0},
			versus_base = 		{1.0, 1.0, 0, 0, 1.0},
		},
		
		apply_buff_to_ai = false,
		apply_buff_to_player = true,
		buff_template_name = "bile_troll_vomit_ground_base",
		buff_template_type = "troll_bile_ground",
		buff_condition_function = "bile_troll_vomit_ground_base_condition",
		
		liquid_spread_function = "pour_spread",
		init_function = "bile_troll_vomit_init",
		update_function = "bile_troll_vomit_update",

		
		hit_player_function = function ( hit_player_unit, player_and_bot_units )
			
			local stat_names = {"nurgle_bathed_all", "nurgle_bathed_all_cata"}
			for h = 1, #stat_names do
				local current_difficulty = Managers.state.difficulty:get_difficulty()
				local stat_name = stat_names[h]
				local allowed_difficulties = QuestSettings.allowed_difficulties[stat_name]
				local allowed_difficulty = allowed_difficulties[current_difficulty]
				
				if allowed_difficulty then
					local status_extension = ScriptUnit.extension( hit_player_unit, "status_system" )

					local num_times_bathed_in_nurgle_liquid = status_extension.num_times_bathed_in_nurgle_liquid or 0
					status_extension.num_times_bathed_in_nurgle_liquid = num_times_bathed_in_nurgle_liquid + 1

					local completed_challenge = false

					
					for i=0, #player_and_bot_units do
						local player_unit = player_and_bot_units[i]
						if Unit.alive(player_unit) then
							local player_unit_status_extension = ScriptUnit.extension( player_unit, "status_system" )
							local num_times_bathed =  player_unit_status_extension.num_times_bathed_in_nurgle_liquid
							if num_times_bathed and num_times_bathed >= QuestSettings.nurgle_bathed_all then
								local statistics_db = Managers.player:statistics_db()
								statistics_db:increment_stat_and_sync_to_clients(stat_names[h])





								completed_challenge = true
								break
							end




						end
					end

					
					if completed_challenge then
						for i=0, #player_and_bot_units do
							local player_unit = player_and_bot_units[i]
							 if Unit.alive(player_unit) then
								local player_unit_status_extension = ScriptUnit.extension( player_unit, "status_system" )
								player_unit_status_extension.num_times_bathed_in_nurgle_liquid = nil
							end
						end
					end
				end
			end
		end,
	},
	stormfiend_firewall = {
		max_liquid = 20,
		starting_pressure = 30,
		end_pressure = 2,
		time_of_life = 8,
		cell_size = 1.0,
		linearized_flow = true,
		
		use_nav_cost_map_volumes = true,
		nav_cost_map_cost_type = "stormfiend_warpfire",
		
		fx_name_rim = "fx/wpnfx_warp_fire_remains_rim",
		fx_name_filled = "fx/wpnfx_warp_fire_remains",
		sfx_name_start = "Play_enemy_stormfiend_fire_ground_loop",
		sfx_name_stop = "Stop_enemy_stormfiend_fire_ground_loop",

		do_direct_damage_ai = true,
		do_direct_damage_player = false,
		damage_type = "warpfire_ground",
		immune_breeds = {skaven_grey_seer = true, chaos_spawn = true, chaos_troll = true, chaos_dummy_troll = true, skaven_rat_ogre = true, skaven_stormfiend = true, skaven_warpfire_thrower=true},
		
		difficulty_direct_damage = { 
			easy = 				{1.0, 1.0, 0, 0, 1.0},
			normal = 			{2.0, 2.0, 0, 0, 1.0},
			hard = 				{4.0, 4.0, 0, 0, 3.0},
			harder = 			{6.0, 6.0, 0, 0, 6.0},
			hardest = 			{8.0, 8.0, 0, 0, 8.0},
			cataclysm = 		{1.0, 1.0, 0, 0, 1.0},
			cataclysm_2 = 		{1.0, 1.0, 0, 0, 1.0},
			cataclysm_3 = 		{1.0, 1.0, 0, 0, 1.0},
			versus_base = 		{1.0, 1.0, 0, 0, 1.0},
		},

		apply_buff_to_ai = false,
		apply_buff_to_player = true,
		buff_template_name = "stormfiend_warpfire_ground_base",
		buff_template_type = "stormfiend_warpfire_ground",
		buff_condition_function = "stormfiend_warpfire_ground_base_condition",
		
		liquid_spread_function = "forward_spread",

		
		hit_player_function = function ( player_unit, player_and_bot_units, source_unit )
			if Unit.alive(source_unit) then
				local blackboard = BLACKBOARDS[source_unit]

				blackboard.has_dealt_burn_damage = true
			end
		end,
	},


























































	lamp_oil_fire = {
		max_liquid = 50,
		starting_pressure = 15,
		end_pressure = 2,
		time_of_life = 10,
		cell_size = 1.0,
		linearized_flow = false,
		
		use_nav_cost_map_volumes = true,
		nav_cost_map_cost_type = "lamp_oil_fire",
		
		fx_name_rim = "fx/wpnfx_lamp_oil_remains_rim",
		fx_name_filled = "fx/wpnfx_lamp_oil_remains",
		sfx_name_start = "Play_props_lamp_oil_fire",
		sfx_name_stop = "Stop_props_lamp_oil_fire",

		do_direct_damage_ai = true,
		do_direct_damage_player = true,
		damage_type = "burn",
		immune_breeds = {},

		difficulty_direct_damage = { 
			easy = 				{10.0, 10.0, 10.0, 2.0, 10.0},
			normal = 			{10.0, 10.0, 10.0, 5.0, 10.0},
			hard = 				{10.0, 10.0, 10.0, 6.0, 10.0},
			harder = 			{10.0, 10.0, 10.0, 7.0, 10.0},
			hardest = 			{10.0, 10.0, 10.0, 8.0, 10.0},
			cataclysm = 		{10.0, 10.0, 10.0, 6.0, 10.0},
			cataclysm_2 = 		{10.0, 10.0, 10.0, 7.0, 10.0},
			cataclysm_3 = 		{10.0, 10.0, 10.0, 8.0, 10.0},
			versus_base = 		{10.0, 10.0, 10.0, 5.0, 10.0},
		},
		
		liquid_spread_function = "pour_spread",
	},
	warpfire_death_fire = {
		max_liquid = 20,
		starting_pressure = 15,
		end_pressure = 2,
		time_of_life = 5,
		cell_size = 0.75,
		linearized_flow = false,
		
		use_nav_cost_map_volumes = true,
		nav_cost_map_cost_type = "warpfire_thrower_warpfire",
		
		fx_name_rim = "fx/wpnfx_warp_fire_remains_rim",
		fx_name_filled = "fx/chr_warp_fire_flamethrower_remains_01",
		sfx_name_start = "Play_enemy_stormfiend_fire_ground_loop",
		sfx_name_stop = "Stop_enemy_stormfiend_fire_ground_loop",

		do_direct_damage_ai = true,
		do_direct_damage_player = true,
		damage_type = "warpfire_ground",
		immune_breeds = {},

		difficulty_direct_damage = { 
			easy = 				{10.0, 10.0, 10.0, 2.0, 10.0},
			normal = 			{10.0, 10.0, 10.0, 5.0, 10.0},
			hard = 				{10.0, 10.0, 10.0, 6.0, 10.0},
			harder = 			{10.0, 10.0, 10.0, 7.0, 10.0},
			hardest = 			{10.0, 10.0, 10.0, 8.0, 10.0},
			cataclysm = 		{10.0, 10.0, 10.0, 6.0, 10.0},
			cataclysm_2 = 		{10.0, 10.0, 10.0, 7.0, 10.0},
			cataclysm_3 = 		{10.0, 10.0, 10.0, 8.0, 10.0},
			versus_base = 		{10.0, 10.0, 10.0, 5.0, 10.0},
		},
		
		liquid_spread_function = "pour_spread",
	},
	sienna_unchained_ability_patch = {
		max_liquid = 10,
		starting_pressure = 15,
		end_pressure = 2,
		time_of_life = 3,
		cell_size = 1.0,
		above = 2,
		below = 30,
		linearized_flow = false,
		
		fx_name_rim = "fx/chr_unchained_living_bomb_lingering",
		fx_name_filled = "fx/chr_unchained_living_bomb_lingering_rim",
		sfx_name_start = "Play_props_lamp_oil_fire",
		sfx_name_stop = "Stop_props_lamp_oil_fire",

		do_direct_damage_ai = false,
		do_direct_damage_player = false,
		damage_type = "burninating",
		immune_breeds = {},
		
		difficulty_direct_damage = { 
			easy = 				{0.0, 0.0, 0.0, 0.0, 0.0},
			normal = 			{0.0, 0.0, 0.0, 0.0, 0.0},
			hard = 				{0.0, 0.0, 0.0, 0.0, 0.0},
			harder = 			{0.0, 0.0, 0.0, 0.0, 0.0},
			hardest = 			{0.0, 0.0, 0.0, 0.0, 0.0},
			cataclysm = 		{0.0, 0.0, 0.0, 0.0, 0.0},
			cataclysm_2 = 		{0.0, 0.0, 0.0, 0.0, 0.0},
			cataclysm_3 = 		{0.0, 0.0, 0.0, 0.0, 0.0},
			versus_base = 		{0.0, 0.0, 0.0, 0.0, 0.0},
		},
		damage_buff_template_name = "burning_dot_1tick",
		
		liquid_spread_function = "pour_spread",
	},
	sienna_unchained_ability_patch_increased_damage = {
		max_liquid = 10,
		starting_pressure = 15,
		end_pressure = 2,
		time_of_life = 3,
		cell_size = 1.0,
		above = 2,
		below = 30,
		linearized_flow = false,
		
		fx_name_rim = "fx/chr_unchained_living_bomb_lingering",
		fx_name_filled = "fx/chr_unchained_living_bomb_lingering_rim",
		sfx_name_start = "Play_props_lamp_oil_fire",
		sfx_name_stop = "Stop_props_lamp_oil_fire",

		do_direct_damage_ai = false,
		do_direct_damage_player = false,
		damage_type = "burninating",
		immune_breeds = {},
		
		difficulty_direct_damage = { 
			easy = 				{10.0, 10.0, 10.0, 0.0, 10.0},
			normal = 			{10.0, 10.0, 10.0, 0.0, 10.0},
			hard = 				{10.0, 10.0, 10.0, 0.0, 10.0},
			harder = 			{10.0, 10.0, 10.0, 0.0, 10.0},
			hardest = 			{10.0, 10.0, 10.0, 0.0, 10.0},
			cataclysm = 		{10.0, 10.0, 10.0, 0.0, 10.0},
			cataclysm_2 = 		{10.0, 10.0, 10.0, 0.0, 10.0},
			cataclysm_3 = 		{10.0, 10.0, 10.0, 0.0, 10.0},
			versus_base = 		{10.0, 10.0, 10.0, 0.0, 10.0},
		},
		damage_buff_template_name = "burning_dot_1tick",
		
		liquid_spread_function = "pour_spread",
	},
}


LiquidAreaDamageTemplates.templates.troll_chief_vomit = table.clone(LiquidAreaDamageTemplates.templates.bile_troll_vomit)
LiquidAreaDamageTemplates.templates.troll_chief_vomit.fx_name_filled = "fx/wpnfx_troll_chief_vomit_impact_01"
LiquidAreaDamageTemplates.templates.troll_chief_vomit_near = table.clone(LiquidAreaDamageTemplates.templates.bile_troll_vomit_near)
LiquidAreaDamageTemplates.templates.troll_chief_vomit_near.fx_name_filled = "fx/wpnfx_troll_chief_vomit_impact_01"









function LiquidAreaDamageTemplates.pour_spread(angle)
	return 1
end
function LiquidAreaDamageTemplates.default_spread(angle)
	return math.max((1-angle/math.pi)^2 - 0.45, 0)
end

function LiquidAreaDamageTemplates.forward_spread(angle)
	return math.max((1-angle/(math.pi*0.25)), 0)
end

function LiquidAreaDamageTemplates.flamethrower_spread(angle)
	return math.max((1-angle/math.pi)^2, 0)
end


function LiquidAreaDamageTemplates.bile_troll_vomit_init(self, t)
	local troll_unit = self._source_attacker_unit
	if HEALTH_ALIVE[troll_unit] then
		local world = self._world
		
		local tongue_node = Unit.node(troll_unit, "j_tongue_01")
		local tongue_pos = Unit.world_position(troll_unit, tongue_node)

		local vomit_unit_name = "units/weapons/enemy/wpn_troll_vomit/wpn_troll_vomit"
		local unit_spawner = Managers.state.unit_spawner
		local vomit_unit = unit_spawner:spawn_local_unit(vomit_unit_name, tongue_pos, nil, nil)
		World.link_unit(world, vomit_unit, troll_unit, tongue_node)
		
		Unit.flow_event(vomit_unit, "fade_in")
		self._vomit_unit = vomit_unit

		local action = BreedActions.chaos_troll.vomit
		local firing_time = action.firing_time
		self._firing_time_deadline = t + firing_time
	end
end



function LiquidAreaDamageTemplates.vs_bile_troll_vomit_init(self, t)
	local troll_unit = self._source_attacker_unit
	if HEALTH_ALIVE[troll_unit] then
		local world = self._world
		local vomit_unit_name = "units/weapons/enemy/wpn_troll_vomit/wpn_troll_vomit"
		local unit_spawner = Managers.state.unit_spawner

		local vomit_unit
		local player = Managers.player:unit_owner(troll_unit)
		if player and player.remote then
			local tongue_node = Unit.node(troll_unit, "j_tongue_01")
			local tongue_pos = Unit.world_position(troll_unit, tongue_node)
			vomit_unit = unit_spawner:spawn_local_unit(vomit_unit_name, tongue_pos, nil, nil)
			World.link_unit(world, vomit_unit, troll_unit, tongue_node)
			Unit.flow_event(vomit_unit, "fade_in")
			self._fade_out_vomit = true
		else
			
			local first_person_extension = ScriptUnit.has_extension(troll_unit, "first_person_system")
			
			local local_player = Managers.player:local_player()
			if local_player then
				local vp_name = local_player.viewport_name
				local vp = ScriptWorld.viewport(self._world, vp_name, true)
				local camera = ScriptViewport.camera(vp)
				local camera_unit = Camera.get_data(camera, "unit")
				
				local camera_position = first_person_extension:current_position()
				vomit_unit = unit_spawner:spawn_local_unit(vomit_unit_name, camera_position, nil, nil)
				World.link_unit(world, vomit_unit, camera_unit, 0)
				Unit.set_local_position(vomit_unit,0, Vector3(0,0,-0.5))
				Unit.set_local_rotation(vomit_unit,0 , Quaternion.axis_angle(Vector3.up(), math.pi/2))
				Unit.flow_event(vomit_unit, "spawn_1p_effect")
			end
		end

		self._vomit_unit = vomit_unit

		local action = BreedActions.chaos_troll.vomit
		local firing_time = action.firing_time
		self._firing_time_deadline = t + firing_time
	end
end

function LiquidAreaDamageTemplates.nurgle_noxious_init(self, t)
	local unit = self._source_attacker_unit
	if HEALTH_ALIVE[unit] then
		local world = self._world
		
		local node = Unit.node(unit, "j_spine")
		local pos = Unit.world_position(unit, node)

		local rotation
		if self._flow_dir then
			local dir = self._flow_dir:unbox()
			rotation = Quaternion.look(dir, Vector3.up())
		else
			rotation = Quaternion.identity()
		end

		local vomit_unit_name = "units/weapons/enemy/wpn_troll_vomit/wpn_troll_vomit"
		local unit_spawner = Managers.state.unit_spawner
		local vomit_unit = unit_spawner:spawn_local_unit(vomit_unit_name, pos, nil, nil)
		World.link_unit(world, vomit_unit, unit, node)
		Unit.set_local_scale(vomit_unit, 0, Vector3(0.6, 0.6, 0.6))
		
		
		
		Unit.flow_event(vomit_unit, "fade_in")
		self._vomit_unit = vomit_unit

		self._firing_time_deadline = t + 1
	end
end


function LiquidAreaDamageTemplates.bile_troll_vomit_update(self, t, dt)
	local vomit_unit = self._vomit_unit
	local troll_unit = self._source_attacker_unit
	local source_unit_is_alive = HEALTH_ALIVE[troll_unit]
	local firing_time_deadline = self._firing_time_deadline

	if source_unit_is_alive and (vomit_unit ~= nil and t < firing_time_deadline) then
		return true
	else
		if vomit_unit ~= nil then
			Unit.flow_event(vomit_unit, "fade_out") 
			self._vomit_unit = nil
		end

		return false
	end
end

function LiquidAreaDamageTemplates.vs_bile_troll_vomit_update(self, t, dt)
	local vomit_unit = self._vomit_unit
	local troll_unit = self._source_attacker_unit
	local source_unit_is_alive = HEALTH_ALIVE[troll_unit]
	local firing_time_deadline = self._firing_time_deadline

	if source_unit_is_alive and (vomit_unit ~= nil and t < firing_time_deadline) then
		return true
	else
		if vomit_unit ~= nil then
			if self._fade_out_vomit then
				Unit.flow_event(vomit_unit, "fade_out") 
			end
			self._vomit_unit = nil
		end

		return false
	end
end









function LiquidAreaDamageTemplates.bile_troll_vomit_ground_base_condition(unit)
	local buff_extension = ScriptUnit.has_extension(unit, "buff_system")
	return not buff_extension:has_buff_type("troll_bile_face")
end

function LiquidAreaDamageTemplates.stormfiend_warpfire_ground_base_condition(unit)
	local buff_extension = ScriptUnit.has_extension(unit, "buff_system")
	return not buff_extension:has_buff_type("stormfiend_warpfire_face")
end
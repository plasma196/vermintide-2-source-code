


local push_radius = 2.5
local time_mod = 0.9

local weapon_template = {}
weapon_template.actions = {
	action_one = {
		default = {
			anim_event = "attack_swing_charge",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "melee_start",
			attack_hold_input = "action_one_hold",
			uninterruptible = true,
			anim_time_scale = time_mod *1.1,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.5,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_combo = {
			anim_event = "attack_swing_charge_left_pose",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "melee_start",
			uninterruptible = true,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.5,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_left"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		default_left_heavy = {
			anim_event = "attack_swing_charge_pose",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "melee_start",
			uninterruptible = true,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.3,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right"},
				{ input="action_one_release", start_time = 0.45, action="action_one", sub_action = "heavy_attack"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_right = {
			anim_event = "attack_swing_charge_left_pose",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "melee_start",
			uninterruptible = true,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.5,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_last"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_left"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_right_bopp = {
			anim_event = "attack_swing_charge_pose",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "melee_start",
			uninterruptible = true,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.5,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_last"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_left"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_left = {
			anim_event = "attack_swing_charge_pose",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "melee_start",
			uninterruptible = true,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.3,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		
		heavy_attack = {
			anim_event = "attack_swing_heavy",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1,
			anim_time_scale = time_mod *1.1,
			kind = "shield_slam",
			uninterruptible = true,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.1,
				end_time = 0.2,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.45, action="action_one", sub_action = "default_combo", release_required = "action_one_hold"},
				{ input="action_one_hold", start_time = 0.45, action="action_one", sub_action = "default_combo", release_required = "action_one_hold"},
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.45, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			push_radius = 2.5,
			dedicated_target_range = 3.5,
			forward_offset = 0.75,
			damage_window_start = 0.2,
			damage_window_end = 0.25,
			hit_effect = "melee_hit_hammers_2h",
			
			
			impact_sound_event = "shield_hit",
			no_damage_impact_sound_event = "shield_hit_armour",
			armor_impact_sound_event = "shield_hit_armour",

			additional_critical_strike_chance = 0.0,
			
			damage_profile = "shield_slam",
			damage_profile_aoe =  "shield_slam_aoe",
			damage_profile_target = "shield_slam_target",
			charge_value = "heavy_attack",
			
			hit_time = 0.2,
			weapon_action_hand = "left",
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.2, 
		},
		
		heavy_attack_left = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.25,
			anim_time_scale = time_mod *1.10,
			kind = "sweep",
			width_mod = 25,
			range_mod = 1.4,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.5,
				end_time = 0.3,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.75,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, action="action_one", sub_action = "default_left_heavy", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.65, action="action_one", sub_action = "default_left_heavy", release_required = "action_one_hold" },
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.27,
			damage_window_end = 0.39,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			
			hit_mass_count = TANK_HIT_MASS_COUNT,

			headshot_multiplier = 2,
			charge_value = "heavy_attack",

			additional_critical_strike_chance = 0.0,
			
			use_precision_sweep = false,
			
			damage_profile = "medium_blunt_tank_1h",

			baked_sweep = {
				{ 0.23666666666666669, 0.77119922637939453, 0.045009374618530273, -0.14521431922912598, -0.62523603439331055, -0.44842883944511414, 0.37211385369300842, -0.51915568113327026 },
				{ 0.26777777777777778, 0.7487335205078125, 0.11508607864379883, -0.13045823574066162, -0.57216733694076538, -0.45626789331436157, 0.34261560440063477, -0.58911693096160889 },
				{ 0.29888888888888893, 0.69793891906738281, 0.25696790218353271, -0.097443580627441406, -0.45230528712272644, -0.51001924276351929, 0.25521254539489746, -0.68568712472915649 },
				{ 0.33000000000000002, 0.50890445709228516, 0.56491363048553467, -0.10073506832122803, -0.13997142016887665, -0.6312522292137146, 0.019309200346469879, -0.76259809732437134 },
				{ 0.3611111111111111, -0.14525985717773438, 0.66372829675674438, -0.1050029993057251, -0.49443301558494568, 0.45064166188240051, 0.58423256874084473, 0.45948952436447144 },
				{ 0.39222222222222225, -0.40609645843505859, 0.45589911937713623, -0.15843737125396729, -0.66180890798568726, 0.21850864589214325, 0.67035144567489624, 0.25473895668983459 },
				{ 0.42333333333333334, -0.51501274108886719, 0.281494140625, -0.21016812324523926, 0.72326487302780151, -0.066218793392181396, -0.67139816284179688, -0.14740279316902161 },
			 },			
		},
		
		light_attack_left = {
			anim_event = "attack_swing_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod *1.15,
			kind = "sweep",
			range_mod = 1.3,
			width_mod = 25,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.6,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.75, end_time = 1.25, action="action_one", sub_action = "default_left" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			critical_strike =
			{
			},
			damage_window_start = 0.38,
			damage_window_end = 0.52,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_2h",
			
			hit_mass_count = TANK_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "light_blunt_tank",

			baked_sweep = {
				{ 0.34666666666666668, 0.47659206390380859, 0.51865792274475098, 0.02019798755645752, -0.36823001503944397, -0.54192912578582764, 0.33574753999710083, -0.67675185203552246 },
				{ 0.38111111111111112, 0.35128879547119141, 0.60401058197021484, 0.0058419704437255859, -0.24977570772171021, -0.5975494384765625, 0.23363438248634338, -0.72523218393325806 },
				{ 0.41555555555555557, 0.16162109375, 0.68843787908554077, -0.020075440406799316, -0.011281696148216724, -0.6289898157119751, 0.020152976736426353, -0.77707040309906006 },
				{ 0.45000000000000001, -0.20151138305664063, 0.65081179141998291, -0.11128497123718262, 0.42886596918106079, -0.46233126521110535, -0.43382453918457031, -0.64352160692214966 },
				{ 0.48444444444444446, -0.40178108215332031, 0.42589306831359863, -0.23574864864349365, -0.6599997878074646, 0.16977980732917786, 0.6641506552696228, 0.30737459659576416 },
				{ 0.51888888888888896, -0.43578147888183594, 0.30479764938354492, -0.33317756652832031, -0.61935818195343018, 0.04845898225903511, 0.73935526609420776, 0.25961694121360779 },
				{ 0.55333333333333334, -0.41757965087890625, 0.22114861011505127, -0.41117238998413086, -0.61622893810272217, -0.064911633729934692, 0.74259108304977417, 0.25417885184288025 },
			 },
			
		},
		
		light_attack_right = {
			anim_event = "attack_swing_right_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod *1.15,
			kind = "sweep",
			range_mod = 1.3,
			width_mod = 25,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.6,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.75, end_time = 1.25, action="action_one", sub_action = "default_right" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			critical_strike =
			{
				critical_damage_attack_template = "light_blunt_tank",
			},
			damage_window_start = 0.38,
			damage_window_end = 0.52,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_2h",
			
			hit_mass_count = TANK_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.0,
			
			use_precision_sweep = false,
			
			damage_profile = "light_blunt_tank_diag",

			baked_sweep = {
				{ 0.34666666666666668, -0.28945541381835938, 0.24152719974517822, 0.06851959228515625, 0.81575250625610352, -0.1338275671005249, 0.30420216917991638, 0.47339102625846863 },
				{ 0.38111111111111112, -0.19710636138916016, 0.46223163604736328, 0.056683897972106934, -0.65290755033493042, 0.29858550429344177, -0.13952665030956268, -0.6819756031036377 },
				{ 0.41555555555555557, -0.014286041259765625, 0.67194491624832153, -0.056461215019226074, -0.15388469398021698, 0.43162870407104492, 0.035643085837364197, -0.88811361789703369 },
				{ 0.45000000000000001, 0.52953529357910156, 0.60907226800918579, -0.39333748817443848, 0.67667853832244873, 0.2480027973651886, 0.39074382185935974, -0.57264304161071777 },
				{ 0.48444444444444446, 0.82944297790527344, 0.30172896385192871, -0.55332648754119873, 0.61720192432403564, 0.39575847983360291, 0.53895300626754761, -0.41468861699104309 },
				{ 0.51888888888888896, 0.83222675323486328, 0.070040583610534668, -0.63723427057266235, 0.70478338003158569, 0.4277949333190918, 0.49183914065361023, -0.27993950247764587 },
				{ 0.55333333333333334, 0.70117473602294922, -0.10835754871368408, -0.65440011024475098, 0.88671571016311646, 0.29715478420257568, 0.33810997009277344, -0.10543239861726761 },
			 },			
		},
		
		light_attack_last = {
			anim_event = "attack_swing_up_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod *1.15,
			kind = "sweep",
			range_mod = 1.3,
			width_mod = 25,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.6,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, end_time = 1.25, action="action_one", sub_action = "default_combo" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			critical_strike =
			{
				critical_damage_attack_template = "light_blunt_tank",
			},
			damage_window_start = 0.23,
			damage_window_end = 0.34,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			
			
			
			impact_sound_event = "blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_2h",
			
			hit_mass_count = TANK_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.1,

			use_precision_sweep = false,
			
			damage_profile = "light_blunt_smiter",

			baked_sweep = {
				{ 0.19666666666666668, 0.57016944885253906, 0.53976428508758545, -0.25228607654571533, 0.10815665870904922, 0.84695416688919067, -0.18869319558143616, 0.48514506220817566 },
				{ 0.22611111111111112, 0.42488002777099609, 0.63799083232879639, -0.17914104461669922, -0.028762094676494598, -0.86144894361495972, -0.053097989410161972, -0.50424116849899292 },
				{ 0.25555555555555559, 0.17076873779296875, 0.70384311676025391, -0.11373841762542725, -0.15736372768878937, 0.77926629781723022, 0.38916906714439392, 0.46532580256462097 },
				{ 0.28500000000000003, -0.058828353881835938, 0.65474981069564819, -0.018982887268066406, -0.28693938255310059, 0.61629539728164673, 0.63191336393356323, 0.37219810485839844 },
				{ 0.31444444444444447, -0.24666500091552734, 0.43638336658477783, 0.11359930038452148, -0.37701341509819031, 0.39968937635421753, 0.80187290906906128, 0.2347533106803894 },
				{ 0.34388888888888891, -0.3213653564453125, 0.22349429130554199, 0.12535500526428223, -0.43042290210723877, 0.20289051532745361, 0.86059731245040894, 0.18150432407855988 },
				{ 0.37333333333333335, -0.3181304931640625, 0.031078457832336426, 0.06180727481842041, -0.46761384606361389, 0.046654369682073593, 0.86101675033569336, 0.19445027410984039 },
			 },			
		},
		
		light_attack_bopp = {
			anim_event = "attack_swing_down",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.45,
			total_time = 1.5,
			kind = "sweep",
			range_mod = 1.3,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.25,
				end_time = 0.3,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.75,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.55, action="action_one", sub_action = "default_right_bopp", release_required = "action_two_hold" },
				
				{ input="action_two_hold", start_time = 0.55, action="action_two", sub_action = "default", release_required = "action_two_hold"} ,
				{ input="action_two_hold", start_time = 0.75, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.55, action="action_wield", sub_action = "default"},
			},
			
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			damage_window_start = 0.4,
			damage_window_end = 0.48,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_2h",

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			
			damage_profile = "light_blunt_smiter",

			baked_sweep = {
				{ 0.3666666666666667, 0.19493007659912109, 0.35874366760253906, 0.29506576061248779, -0.55999737977981567, -0.10792297124862671, -0.00098443939350545406, -0.82143443822860718 },
				{ 0.39111111111111113, 0.15732765197753906, 0.49204683303833008, 0.23303735256195068, -0.39913070201873779, -0.11042709648609161, -0.034079451113939285, -0.90958184003829956 },
				{ 0.41555555555555557, 0.10095310211181641, 0.64968037605285645, 0.076441526412963867, -0.042237445712089539, -0.092593438923358917, -0.040159616619348526, -0.99399685859680176 },
				{ 0.44, 0.017811775207519531, 0.74792671203613281, -0.2242622971534729, 0.52867507934570313, -0.039740376174449921, -0.037985116243362427, -0.84704220294952393 },
				{ 0.46444444444444444, -0.068279266357421875, 0.65411877632141113, -0.52613890171051025, 0.82872426509857178, -0.01058661937713623, -0.10642640292644501, -0.5493425726890564 },
				{ 0.48888888888888887, -0.092782974243164063, 0.38151025772094727, -0.72258108854293823, 0.96870434284210205, -0.022597691044211388, -0.16215623915195465, -0.18656530976295471 },
				{ 0.51333333333333331, -0.085359573364257813, 0.10302519798278809, -0.73760569095611572, 0.96930927038192749, -0.033471047878265381, -0.20961005985736847, 0.1240277886390686 },
			 },			
		},
		push = {
			anim_event = "attack_push",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 0.8,
			kind = "push_stagger",
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.25,
				end_time = 0.2,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.4, action="action_one", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_one_hold", start_time = 0.4, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window= 0.0},
				{ input="action_one_hold", start_time = 0.25, end_time = 0.8, action = "action_one", sub_action = "light_attack_bopp", doubleclick_window= 0.0, hold_required = {"action_two_hold","action_one_hold"} },
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default", send_buffer = true},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
			},
			push_radius = push_radius,
			push_angle = 100,
			outer_push_angle = 180,
			dedicated_target_range = 2,
			damage_window_start = 0.05,
			damage_window_end = 0.2,
			hit_effect = "melee_hit_sword_1h",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			chain_condition_func = function( attacker_unit, input_extension )
				local status_extension = ScriptUnit.extension( attacker_unit, "status_system" )

				return not status_extension:fatigued()
			end,
			
			damage_profile_inner = "shield_push",
			damage_profile_outer = "medium_push",
			
			fatigue_regen_delay = 0.75,
			
			weapon_action_hand = "right",
		},
	},
	action_two = {
		default = {
			anim_event = "parry_pose",
			anim_end_event = "parry_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			total_time = math.huge,
			hold_input = "action_two_hold",
			minimum_hold_time = 0.2,
			cooldown = 0.15,
			kind = "block",
			enter_function = function(attacker_unit, input_extension, remaining_time)
				return input_extension:reset_release_input_with_delay(remaining_time)
			end,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.6,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.2, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.2, action="action_one", sub_action = "push", hold_required = {"action_two_hold"}, doubleclick_window = 0.0},
				{ input="action_one", start_time = 0.2, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window = 0.0},
			},
			weapon_action_hand = "left",
		},
	},
	
    action_inspect = ActionTemplates.action_inspect,
    action_wield = ActionTemplates.wield,
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_wide_sweeps",
	"weapon_keyword_crowd_control",
	"weapon_keyword_powerful_blocks",
}

weapon_template.tooltip_compare = {
	light = {
		action_name = "action_one",
		sub_action_name = "light_attack_left",
	},
	heavy = {
		action_name = "action_one",
		sub_action_name = "heavy_attack_left",
	},
}

weapon_template.tooltip_detail = {
	light = {
		action_name = "action_one",
		sub_action_name = "default",
	},
	heavy = {
		action_name = "action_one",
		sub_action_name = "default",
	},
	push = {
		action_name = "action_one",
		sub_action_name = "push",
	},
}

weapon_template.attack_meta_data = {
	tap_attack = {
		arc = 1,
	},
	hold_attack = {
		arc = 2,
	}
}

weapon_template.defense_meta_data = {
	push = "heavy"
}


weapon_template.aim_assist_settings = {
	base_multiplier = 0,
	no_aim_input_multiplier = 0,
	max_range = 5,
	effective_max_range = 4,
	
	breed_scalars = {
		skaven_storm_vermin = 1,
		skaven_slave = 1,  
		skaven_clan_rat = 1,
	},
}

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	1,
		[DamageTypes.CLEAVE] = 			5,
		[DamageTypes.SPEED] = 			3,
		[DamageTypes.STAGGER] = 		4,
		[DamageTypes.DAMAGE] = 			1,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	2,
		[DamageTypes.CLEAVE] = 			5,
		[DamageTypes.SPEED] = 			1,
		[DamageTypes.STAGGER] = 		5,
		[DamageTypes.DAMAGE] = 			1,
	}
}

weapon_template.right_hand_unit = "units/weapons/player/wpn_empire_short_sword/wpn_empire_short_sword"
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.one_handed_melee_weapon.right
weapon_template.left_hand_unit = "units/weapons/player/wpn_empire_shield_01_t1/wpn_emp_shield_01_t1"
weapon_template.left_hand_attachment_node_linking = AttachmentNodeLinking.shield
weapon_template.display_unit = "units/weapons/weapon_display/display_shield_hammer"
weapon_template.wield_anim = "to_1h_hammer_shield"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/1h_hammer_shield"
weapon_template.buff_type = "MELEE_1H"
weapon_template.weapon_type = "MACE_1H_SHIELD"
weapon_template.shield_block = true
weapon_template.max_fatigue_points = 10
weapon_template.dodge_count = 2
weapon_template.can_block_ranged_attacks = true
weapon_template.block_angle = 180
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.2
weapon_template.outer_block_fatigue_point_multiplier = 2
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.00 },
	change_dodge_speed = { external_optional_multiplier = 1.00 },
}



weapon_template.wwise_dep_right_hand = { "wwise/one_handed_hammers" }
weapon_template.wwise_dep_left_hand = { "wwise/two_handed_hammers" }





local one_handed_hammer_shield_template_1 = table.clone(weapon_template)
local one_handed_hammer_shield_template_2 = table.clone(weapon_template)
one_handed_hammer_shield_template_2.actions.action_one.light_attack_left.range_mod = 1.0
one_handed_hammer_shield_template_2.actions.action_one.light_attack_right.range_mod = 1.0
one_handed_hammer_shield_template_2.actions.action_one.light_attack_last.range_mod = 1.0


local inspect_table = table.clone(ActionTemplates.action_inspect)
inspect_table.action_inspect_hold.anim_event = "inspect_start_2"
one_handed_hammer_shield_template_2.actions.action_inspect = inspect_table

return {
	["one_handed_hammer_shield_template_1"] = one_handed_hammer_shield_template_1,
	["one_handed_hammer_shield_template_2"] = one_handed_hammer_shield_template_2,
}
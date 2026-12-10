


local push_radius = 2.25
local time_mod = 0.9

local weapon_template = {}
weapon_template.actions = {
	action_one = {
		default = {
			anim_event = "attack_swing_charge_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "melee_start",
			attack_hold_input = "action_one_hold",
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.2,
				end_time = 0.3,
				},
				{
				buff_name = "planted_charging_decrease_movement",
				
				external_multiplier = 0.4,
				start_time = 0.3,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.65, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.6, end_time = 1.2, action = nil, sub_action = nil,  blocker = true},
				
			},
			stop_action_on_leave_for_bot = true, 
			blocking_charge = true,
			blocking_charge_start_time = 0.3,
			aim_assist_ramp_multiplier = 0.1, 
			aim_assist_max_ramp_multiplier = 0.3, 

			weapon_sway_settings = {
				camera_look_sensitivity = 1,
				look_sensitivity = 0.5,
				lerp_speed = math.huge,
				sway_range = 1.0,
				recentering_lerp_speed = 2,
			}

		},
		default_right_pose = {
			anim_event = "attack_swing_charge_right_diagonal_pose",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			custom_start_anim_data = {
				third_person = true,
				anim_event = "swap_charge_stance",
				variable_name = "holding_right_charge",
				variable_value = 1,
			},
			custom_finish_anim_data = {
				third_person = true,
				anim_event = "swap_charge_stance",
				variable_name = "holding_right_charge",
				variable_value = 0,
			},
			total_time = math.huge,
			kind = "melee_start",
			
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.2,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right"},
				{ input="action_one_release", start_time = 0.65, action="action_one", sub_action = "heavy_attack_right"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.6, end_time = 1.2, action = nil, sub_action = nil,  blocker = true},
				
			},
			stop_action_on_leave_for_bot = true, 
			blocking_charge = true,
			blocking_charge_start_time = 0.3,
			aim_assist_ramp_multiplier = 0.1, 
			aim_assist_max_ramp_multiplier = 0.3, 

			weapon_sway_settings = {
				camera_look_sensitivity = 1,
				look_sensitivity = 0.5,
				lerp_speed = math.huge,
				sway_range = 1.0,
				recentering_lerp_speed = 2,
			}

		},
		default_left_down_pose = {
			
			anim_event = "attack_swing_charge_down_pose",
			total_time = math.huge,
			kind = "melee_start",
			
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.2,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.65, action="action_one", sub_action = "heavy_attack_down"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.6, end_time = 1.2, action = nil, sub_action = nil,  blocker = true},
				
			},
			stop_action_on_leave_for_bot = true, 
			blocking_charge = true,
			blocking_charge_start_time = 0.3,
			aim_assist_ramp_multiplier = 0.1, 
			aim_assist_max_ramp_multiplier = 0.3, 

			weapon_sway_settings = {
				camera_look_sensitivity = 1,
				look_sensitivity = 0.5,
				lerp_speed = math.huge,
				sway_range = 1.0,
				recentering_lerp_speed = 2,
			}
		},
		default_left_uppercut = {
			
			anim_event = "attack_swing_charge_down_pose",
			total_time = math.huge,
			kind = "melee_start",
			
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.2,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_uppercut"},
				{ input="action_one_release", start_time = 0.65, action="action_one", sub_action = "heavy_attack_down"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.6, end_time = 1.2, action = nil, sub_action = nil,  blocker = true},
				
			},
			stop_action_on_leave_for_bot = true, 
			blocking_charge = true,
			blocking_charge_start_time = 0.3,
			aim_assist_ramp_multiplier = 0.1, 
			aim_assist_max_ramp_multiplier = 0.3, 

			weapon_sway_settings = {
				camera_look_sensitivity = 1,
				look_sensitivity = 0.5,
				lerp_speed = math.huge,
				sway_range = 1.0,
				recentering_lerp_speed = 2,
			}
		},
		default_left_last = {
			
			anim_event = "attack_swing_charge_left_diagonal_pose",
			total_time = math.huge,
			kind = "melee_start",
			
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.2,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_bopp"},
				{ input="action_one_release", start_time = 0.65, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.6, end_time = 1.2, action = nil, sub_action = nil,  blocker = true},
				
			},
			stop_action_on_leave_for_bot = true, 
			blocking_charge = true,
			blocking_charge_start_time = 0.3,
			aim_assist_ramp_multiplier = 0.1, 
			aim_assist_max_ramp_multiplier = 0.3, 

			weapon_sway_settings = {
				camera_look_sensitivity = 1,
				look_sensitivity = 0.5,
				lerp_speed = math.huge,
				sway_range = 1.0,
				recentering_lerp_speed = 2,
			}
		},
		
		heavy_attack_left = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.15,
			total_time = 1.06, 
			kind = "sweep",
			range_mod = 1.65,
			sweep_z_offset = 0.1,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.5,
				end_time = 0.45,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, action="action_one", sub_action = "default_right_pose", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.6, action="action_one", sub_action = "default_right_pose", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.05, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.65, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.15,
			damage_window_end = 0.35,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",
			hit_effect = "melee_hit_sword_2h",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_mass_count = HEAVY_LINESMAN_HIT_MASS_COUNT,
			
			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			slide_armour_hit = true,
			
			damage_profile = "heavy_slashing_axe_linesman",

			baked_sweep = {
				{ 0.11666666666666667, 0.37916851043701172, 0.46857833862304688, 0.10753250122070313, -0.29659613966941833, -0.2202712744474411, -0.27154350280761719, -0.88869309425354004 },
				{ 0.16111111111111109, 0.29477310180664063, 0.38428878784179688, 0.092877388000488281, -0.26348325610160828, -0.30120742321014404, -0.14100953936576843, -0.90552026033401489 },
				{ 0.20555555555555555, 0.041419029235839844, 0.47562408447265625, -0.014042854309082031, 0.34486070275306702, -0.41127189993858337, -0.19103001058101654, -0.82184797525405884 },
				{ 0.24999999999999997, -0.27964305877685547, 0.51214981079101563, -0.19674110412597656, 0.66995137929916382, -0.32470971345901489, -0.34008768200874329, -0.5745164155960083 },
				{ 0.2944444444444444, -0.50883674621582031, 0.27951431274414063, -0.41633081436157227, 0.81974232196807861, -0.20597819983959198, -0.3777957558631897, -0.3779759407043457 },
				{ 0.3388888888888888, -0.57008266448974609, 0.099315643310546875, -0.45980739593505859, 0.8482469916343689, -0.17180202901363373, -0.4430026113986969, -0.2339012622833252 },
				{ 0.3833333333333333, -0.45741939544677734, 0.052516937255859375, -0.54785728454589844, 0.86712843179702759, -0.15251770615577698, -0.44492059946060181, -0.1639275848865509 },
			 },

		},
		
		heavy_attack_right = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_right_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.15,
			total_time = 1.06,  
			kind = "sweep",
			range_mod = 1.65,
			sweep_z_offset = 0.1,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.5,
				end_time = 0.45,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, action="action_one", sub_action = "default_left_down_pose", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.8, action="action_one", sub_action = "default_left_down_pose", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.05, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.85, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.13,
			damage_window_end = 0.25,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",
			hit_effect = "melee_hit_sword_2h",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_mass_count = HEAVY_LINESMAN_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			slide_armour_hit = true,
			
			damage_profile = "heavy_slashing_axe_linesman",

			baked_sweep = {
				{ 0.096666666666666679, -0.15964508056640625, 0.52252578735351562, 0.064363479614257812, -0.27085280418395996, 0.12157601118087769, -0.41983100771903992, -0.85767126083374023 },
				{ 0.1277777777777778, -0.11417579650878906, 0.51655197143554688, -0.032162666320800781, -0.17489375174045563, 0.35917216539382935, -0.21349309384822845, -0.89153140783309937 },
				{ 0.15888888888888889, 0.077657699584960938, 0.55312538146972656, -0.11317157745361328, 0.36446911096572876, 0.41308066248893738, 0.21872240304946899, -0.80541115999221802 },
				{ 0.19, 0.185791015625, 0.54751014709472656, -0.15367031097412109, 0.64271146059036255, 0.30649018287658691, 0.33585754036903381, -0.6165919303894043 },
				{ 0.22111111111111109, 0.4304656982421875, 0.42280387878417969, -0.22773933410644531, 0.82192146778106689, 0.18428163230419159, 0.41261464357376099, -0.34674856066703796 },
				{ 0.25222222222222224, 0.16099929809570312, 0.64770126342773438, -0.15932655334472656, 0.37692001461982727, 0.50227570533752441, 0.43168455362319946, -0.64753299951553345 },
				{ 0.28333333333333333, 0.15553855895996094, 0.64446640014648438, -0.16550159454345703, 0.41590490937232971, 0.46963223814964294, 0.44422170519828796, -0.63963723182678223 },
			},			

		},
		
		heavy_attack_down = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_down",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			
			total_time = 1.06,  
			kind = "sweep",
			range_mod = 1.65,
			sweep_z_offset = 0.1,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.5,
				end_time = 0.45,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, action="action_one", sub_action = "default_left_last", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.8, action="action_one", sub_action = "default", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.05, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.85, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.22,
			damage_window_end = 0.31,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",
			hit_effect = "melee_hit_sword_2h",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "heavy_slashing_smiter",

			baked_sweep = {
				{ 0.18666666666666668, 0.26868057250976563, 0.4469757080078125, 0.16346216201782227, -0.36629596352577209, -0.10649275034666061, -0.19191807508468628, -0.90424221754074097 },
				{ 0.21277777777777779, 0.14287471771240234, 0.49118804931640625, 0.15268802642822266, -0.33468776941299438, -0.19829656183719635, -0.19696855545043945, -0.89992552995681763 },
				{ 0.2388888888888889, 0.0927734375, 0.54838180541992188, 0.13570737838745117, -0.16469894349575043, -0.23793128132820129, -0.11417537927627563, -0.9503825306892395 },
				{ 0.26500000000000001, 0.078059196472167969, 0.66701126098632813, 0.022402763366699219, 0.21008279919624329, -0.25353080034255981, -0.15655076503753662, -0.93117088079452515 },
				{ 0.2911111111111111, 0.013705253601074219, 0.72364044189453125, -0.22794294357299805, 0.57006484270095825, -0.1474035233259201, -0.10682392865419388, -0.8011784553527832 },
				{ 0.31722222222222218, -0.061872482299804688, 0.66131591796875, -0.49976634979248047, 0.80957847833633423, -0.049028594046831131, -0.12122426927089691, -0.57226192951202393 },
				{ 0.34333333333333332, -0.088849067687988281, 0.4658203125, -0.6930079460144043, 0.94559317827224731, -0.014193644747138023, -0.14236374199390411, -0.29220667481422424 },
			 },

		},
		
		light_attack_left = {
			uninterruptible = true,
			anim_event = "attack_swing_up_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.8,
			anim_time_scale = time_mod * 1.15,
			forced_interpolation = 1/120,
			kind = "sweep",
			range_mod = 1.5,
			sweep_z_offset = 0.1,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.8,
				end_time = 0.6,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, end_time = 1.3, action="action_one", sub_action = "default_right_pose" },
				{ input="action_one_hold", start_time = 1.3, action="action_one", sub_action = "default_right_pose"},
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.65, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.23,
			damage_window_end = 0.39,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",
			hit_effect = "melee_hit_sword_2h",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,
			
			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "medium_slashing_linesman_uppercut",

			baked_sweep = {
				{ 0.19666666666666668, 0.63249683380126953, 0.39414215087890625, -0.29136180877685547, -0.17036713659763336, -0.80512779951095581, 0.20315328240394592, -0.53054016828536987 },
				{ 0.23444444444444446, 0.4885101318359375, 0.57979583740234375, -0.19304656982421875, -0.10054460912942886, -0.82216483354568481, -0.077111966907978058, -0.55496799945831299 },
				{ 0.27222222222222225, 0.15990829467773438, 0.6854705810546875, -0.12764453887939453, -0.13804928958415985, 0.72405028343200684, 0.50670015811920166, 0.44715598225593567 },
				{ 0.31000000000000005, -0.041756629943847656, 0.66473388671875, -0.048668384552001953, -0.22348363697528839, 0.61015874147415161, 0.68148106336593628, 0.33666738867759705 },
				{ 0.3477777777777778, -0.29862785339355469, 0.40533065795898438, 0.1051173210144043, -0.32538193464279175, 0.42937982082366943, 0.81806713342666626, 0.20131006836891174 },
				{ 0.38555555555555554, -0.35166454315185547, 0.11352920532226563, 0.082670211791992188, -0.39755722880363464, 0.19390363991260529, 0.8794819712638855, 0.17567318677902222 },
				{ 0.42333333333333334, -0.33434295654296875, -0.085330963134765625, -0.025869846343994141, -0.45733758807182312, 0.017842303961515427, 0.8637237548828125, 0.21096265316009521 },
			 },

		},
		
		light_attack_right = {
			uninterruptible = true,
			anim_event = "attack_swing_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.86,
			anim_time_scale = time_mod * 1.15,
			kind = "sweep",
			range_mod = 1.5,
			sweep_z_offset = 0.1,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.8,
				end_time = 0.6,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.75, end_time = 1, action="action_one", sub_action = "default_left_uppercut" },
				{ input="action_one", start_time = 1, action="action_one", sub_action = "default_left_uppercut"},
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.75, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.35,
			damage_window_end = 0.48,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",
			hit_effect = "melee_hit_sword_2h",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "medium_slashing_linesman",

			baked_sweep = {
				{ 0.31666666666666665, -0.41110992431640625, 0.498809814453125, -0.10012197494506836, -0.44142749905586243, 0.56491249799728394, -0.26360896229743958, -0.64538824558258057 },
				{ 0.34944444444444445, -0.33631038665771484, 0.59093475341796875, -0.1012425422668457, -0.34809088706970215, 0.6184917688369751, -0.20716291666030884, -0.67333811521530151 },
				{ 0.38222222222222219, -0.20609760284423828, 0.68157196044921875, -0.10542440414428711, -0.20450764894485474, 0.66437357664108276, -0.099438555538654327, -0.71196651458740234 },
				{ 0.41499999999999998, 0.12944698333740234, 0.6800689697265625, -0.13768577575683594, 0.21445079147815704, 0.60707533359527588, 0.32287794351577759, -0.69370043277740479 },
				{ 0.44777777777777772, 0.35200405120849609, 0.58710861206054688, -0.14858722686767578, 0.44079560041427612, 0.42331278324127197, 0.56119674444198608, -0.55817902088165283 },
				{ 0.48055555555555551, 0.57376384735107422, 0.38516998291015625, -0.16262006759643555, 0.58790004253387451, 0.23448874056339264, 0.70745861530303955, -0.31446924805641174 },
				{ 0.51333333333333331, 0.65886783599853516, 0.24283599853515625, -0.1809992790222168, 0.62124985456466675, 0.21237988770008087, 0.73898553848266602, -0.15114142000675201 },
			 },

		},
		
		light_attack_uppercut = {
			uninterruptible = true,
			anim_event = "attack_swing_down",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.86,
			anim_time_scale = time_mod * 1.15,
			kind = "sweep",
			range_mod = 1.5,
			sweep_z_offset = 0.1,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.8,
				end_time = 0.6,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.85, end_time = 1, action="action_one", sub_action = "default" },
				{ input="action_one", start_time = 1, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.7, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.75, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.4,
			damage_window_end = 0.45,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",
			hit_effect = "melee_hit_sword_2h",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "medium_slashing_smiter",

			baked_sweep = {
				{ 0.3666666666666667, 0.19896125793457031, 0.367828369140625, 0.30134201049804688, -0.56264829635620117, -0.10771661996841431, -0.00030666601378470659, -0.81964868307113647 },
				{ 0.38611111111111113, 0.16812419891357422, 0.48009181022644043, 0.25165772438049316, -0.4347078800201416, -0.1101188138127327, -0.027452174574136734, -0.89339202642440796 },
				{ 0.40555555555555556, 0.12987995147705078, 0.5902855396270752, 0.15867578983306885, -0.24106338620185852, -0.10769838094711304, -0.045116916298866272, -0.96345937252044678 },
				{ 0.42500000000000004, 0.075572967529296875, 0.7101442813873291, -0.030951261520385742, 0.16367374360561371, -0.074285320937633514, -0.035878647118806839, -0.98305916786193848 },
				{ 0.44444444444444448, 0.0047521591186523438, 0.7385941743850708, -0.29710865020751953, 0.60152667760848999, -0.038168936967849731, -0.043402042239904404, -0.79675906896591187 },
				{ 0.46388888888888891, -0.063338279724121094, 0.64658594131469727, -0.52635163068771362, 0.82394421100616455, -0.010928048752248287, -0.10446974635124207, -0.55685067176818848 },
				{ 0.48333333333333334, -0.08769989013671875, 0.44720268249511719, -0.69795656204223633, 0.94982433319091797, -0.02067527174949646, -0.14525821805000305, -0.27623587846755981 },
			 },
		},
		
		light_attack_bopp = {
			uninterruptible = true,
			anim_event = "attack_swing_down_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.86,
			anim_time_scale = time_mod * 1.35,
			kind = "sweep",
			range_mod = 1.5,
			sweep_z_offset = 0.1,
			width_mod = 30,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.8,
				end_time = 0.6,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.85, end_time = 1.15, action="action_one", sub_action = "default_left_down_pose", release_required = "action_two_hold" },
				{ input="action_one", start_time = 1.15, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.75, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.65, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.42,
			damage_window_end = 0.49,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",
			hit_effect = "melee_hit_sword_2h",
			
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "medium_slashing_smiter_2h",

			baked_sweep = {
				{ 0.38666666666666666, -0.19895839691162109, 0.36809921264648438, 0.20868587493896484, -0.70040673017501831, 0.10822300612926483, -0.12767815589904785, -0.69384187459945679 },
				{ 0.40944444444444444, -0.14293670654296875, 0.54535293579101563, 0.17929506301879883, -0.47393956780433655, 0.12509943544864655, -0.06049124151468277, -0.86952418088912964 },
				{ 0.43222222222222223, -0.068545341491699219, 0.69375991821289063, 0.022417545318603516, 0.067246250808238983, 0.20529258251190186, 0.057510089129209518, -0.97469252347946167 },
				{ 0.45499999999999996, -0.020898818969726563, 0.73135757446289063, -0.059223175048828125, 0.32851389050483704, 0.21070374548435211, 0.12670974433422089, -0.91193592548370361 },
				{ 0.47777777777777775, 0.27248096466064453, 0.51309967041015625, -0.65493011474609375, 0.53341847658157349, 0.16884236037731171, 0.046616293489933014, -0.82751673460006714 },
				{ 0.50055555555555553, 0.52609062194824219, 0.2521820068359375, -0.77451086044311523, 0.72512602806091309, 0.43020734190940857, 0.090460740029811859, -0.53002893924713135 },
				{ 0.52333333333333332, 0.64144420623779297, 0.28485488891601563, -0.69214534759521484, 0.75242656469345093, 0.53597360849380493, 0.22942394018173218, -0.30651471018791199 },
			 },

		},
		push = {
			anim_event = "attack_push",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.2, 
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
				{ input="action_one_hold", start_time = 0.4, end_time = 0.8, action = "action_one", sub_action = "light_attack_bopp", doubleclick_window= 0.0, hold_required = {"action_two_hold","action_one_hold"} },
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default", send_buffer = true},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
			},
			
			enter_function = function(attacker_unit, input_extension)
				return input_extension:reset_release_input()
			end,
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
			
			damage_profile_inner = "medium_push",
			damage_profile_outer = "light_push",
			
			charge_value = "action_push",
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
				
				external_multiplier = 0.5,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.2, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.2, action="action_one", sub_action = "push", hold_required = {"action_two_hold"}, doubleclick_window = 0.0},
				{ input="action_one", start_time = 0.2, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window = 0.0},
			}
		},
	},
	



























































































































































































































    action_inspect = ActionTemplates.action_inspect,
    action_wield = ActionTemplates.wield,
}

weapon_template.right_hand_unit = "units/weapons/player/wpn_greatsword/wpn_greatsword"
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.two_handed_melee_weapon
weapon_template.display_unit = "units/weapons/weapon_display/display_2h_swords"
weapon_template.wield_anim = "to_bastard_sword"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/bastard_sword"
weapon_template.max_fatigue_points = 6
weapon_template.dodge_count = 3
weapon_template.buff_type = "MELEE_2H"
weapon_template.weapon_type = "SWORD_2H"
weapon_template.block_angle = 90
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.5
weapon_template.outer_block_fatigue_point_multiplier = 2
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.2 },
	change_dodge_speed = { external_optional_multiplier = 1.2 },
}


weapon_template.attack_meta_data = {
	tap_attack = {
		arc = 1,
	},
	hold_attack = {
		arc = 2,
	}
}

weapon_template.aim_assist_settings = {
	base_multiplier = 0.025,
	no_aim_input_multiplier = 0,
	max_range = 5,
	effective_max_range = 3,
	vertical_only = true,
	breed_scalars = {
		skaven_storm_vermin = 0.25,
		skaven_slave = 1,  
		skaven_clan_rat = 1,
	},
}

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	2,
		[DamageTypes.CLEAVE] = 			5,
		[DamageTypes.SPEED] = 			3,
		[DamageTypes.STAGGER] = 		2,
		[DamageTypes.DAMAGE] = 			5,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	5,
		[DamageTypes.CLEAVE] = 			4,
		[DamageTypes.SPEED] = 			2,
		[DamageTypes.STAGGER] = 		6,
		[DamageTypes.DAMAGE] = 			4,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_high_damage",
	"weapon_keyword_wide_sweeps",
	"weapon_keyword_crowd_control",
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








weapon_template.wwise_dep_right_hand = { "wwise/two_handed_swords" }


local bastard_sword_vs = table.clone(weapon_template)





return {
	["bastard_sword_template"] = weapon_template,
	["bastard_sword_template_vs"] = table.clone(bastard_sword_vs)
}
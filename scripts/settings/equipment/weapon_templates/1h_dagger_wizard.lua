


local push_radius = 2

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
			attack_hold_input = "action_one_hold",
			kind = "dummy",
			melee_start = true,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.65,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.55, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action = nil, sub_action = nil},
				{ auto_chain=true, start_time = 0.85, action="action_one", sub_action = "heavy_attack_left"},
			},
			aim_assist_ramp_multiplier = 0.1, 
			aim_assist_max_ramp_multiplier = 0.3, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_right = {
			anim_event = "attack_swing_charge",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "dummy",
			melee_start = true,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.65,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right"},
				{ input="action_one_release", start_time = 0.55, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action = nil, sub_action = nil},
				{ auto_chain=true, start_time = 0.85, action="action_one", sub_action = "heavy_attack_left"},
			},
			aim_assist_ramp_multiplier = 0.1, 
			aim_assist_max_ramp_multiplier = 0.3, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_right_heavy = {
			anim_event = "attack_swing_charge_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "dummy",
			melee_start = true,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.65,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right"},
				{ input="action_one_release", start_time = 0.55, action="action_one", sub_action = "heavy_attack_right"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action = nil, sub_action = nil},
				{ auto_chain=true, start_time = 0.85, action="action_one", sub_action = "heavy_attack_right"},
			},
			aim_assist_ramp_multiplier = 0.1, 
			aim_assist_max_ramp_multiplier = 0.3, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_left = {
			anim_event = "attack_swing_charge",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "dummy",
			melee_start = true,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.65,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.35, action="action_one", sub_action = "light_attack_stab"},
				{ input="action_one_release", start_time = 0.65, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action = nil, sub_action = nil},
				{ auto_chain=true, start_time = 0.85, action="action_one", sub_action = "heavy_attack_left"},
			},
			aim_assist_ramp_multiplier = 0.1, 
			aim_assist_max_ramp_multiplier = 0.3, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_last = {
			anim_event = "attack_swing_charge",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "dummy",
			melee_start = true,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.65,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.35, action="action_one", sub_action = "light_attack_last"},
				{ input="action_one_release", start_time = 0.65, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action = nil, sub_action = nil},
				{ auto_chain=true, start_time = 0.85, action="action_one", sub_action = "heavy_attack_left"},
			},
			aim_assist_ramp_multiplier = 0.1, 
			aim_assist_max_ramp_multiplier = 0.3, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		heavy_attack_left = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			kind = "shield_slam",
			anim_time_scale = 1.2,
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
				{ input="action_one", start_time = 0.4, action="action_one", sub_action = "default_right_heavy", release_required = "action_one_hold"},
				{ input="action_one_hold", start_time = 0.4, action="action_one", sub_action = "default_right_heavy", release_required = "action_one_hold"},
				{ input="action_one", start_time = 1.05, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.49, action="action_two", sub_action = "default"},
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
			hit_effect = "staff_spark",
			impact_particle_effect = "fx/wpnfx_staff_spark_impact",
			
			
			damage_profile_target = "dagger_burning_slam_target_fencer",
			damage_profile = "dagger_burning_slam_fencer",
			damage_profile_aoe =  "dagger_burning_slam_fencer_aoe",
			
			
			
			impact_sound_event = "fire_hit",
			no_damage_impact_sound_event = "fire_hit_armour",
			armor_impact_sound_event = "fire_hit",
			
			hit_time = 0.2,
			
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
			increment_stat_on_hit = "ceremonial_dagger_burn",
		},
		heavy_attack_right = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			kind = "sweep",
			range_mod = 1.35,
			width_mod = 30,
			anim_time_scale = 1.2,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.25,
				end_time = 0.25,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.25,
				
				external_multiplier = 0.65,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.5, end_time = 1.05, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.5, end_time = 1.05, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.05, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.25, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			chain_condition_func = function( attacker_unit, input_extension )
				input_extension:reset_release_input()
				return true
			end,
			damage_window_start = 0.05,
			damage_window_end = 0.2,
			
			dedicated_target_range = 2.5,
			
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_effect = "staff_spark",
			
			
			impact_sound_event = "fire_hit",
			no_damage_impact_sound_event = "fire_hit_armour",
			armor_impact_sound_event = "fire_hit",
			
			

			damage_profile = "medium_burning_smiter_stab_H",
			
			use_precision_sweep = true,
			max_targets = 1,
			
			increment_stat_on_hit = "ceremonial_dagger_burn",

			baked_sweep = {
				{ 0.01666666666666667, -0.27850508689880371, 0.14074230194091797, 0.12345105409622192, -0.30902478098869324, 0.59296482801437378, 0.74063646793365479, 0.065985053777694702 },
				{ 0.052777777777777785, -0.27590286731719971, 0.19479084014892578, 0.12904757261276245, -0.29475483298301697, 0.61373579502105713, 0.71952712535858154, 0.13685280084609985 },
				{ 0.088888888888888906, -0.24187982082366943, 0.28341484069824219, 0.12611716985702515, -0.27150502800941467, 0.66320598125457764, 0.66447639465332031, 0.21192917227745056 },
				{ 0.125, -0.1845862865447998, 0.38042831420898438, 0.10846179723739624, -0.21957363188266754, 0.72258925437927246, 0.58986139297485352, 0.28585958480834961 },
				{ 0.16111111111111112, -0.1034398078918457, 0.51202964782714844, 0.056512534618377686, -0.11262260377407074, 0.80954784154891968, 0.44919553399085999, 0.36079341173171997 },
				{ 0.19722222222222224, 0.040532469749450684, 0.60251331329345703, -0.048221588134765625, 0.019765831530094147, 0.86261290311813354, 0.32477700710296631, 0.38733470439910889 },
				{ 0.23333333333333334, 0.22942173480987549, 0.62414264678955078, -0.19251948595046997, 0.15464042127132416, 0.87879371643066406, 0.11309482902288437, 0.43705546855926514 },
			 },			
		},
		light_attack_left = {
			anim_event = "attack_swing_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = 1.2,
			total_time = 2.1,
			kind = "sweep",
			range_mod = 1.15,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.25,
				end_time = 0.25,
				},
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.25,
				
				external_multiplier = 0.7,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.4, end_time = 1.2, action="action_one", sub_action = "default_right" },
				{ input="action_one", start_time = 0.85, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.24,
			damage_window_end = 0.34,
			
			dedicated_target_range = 2.5,
			hit_effect = "melee_hit_sword_1h",
			first_person_hit_anim = "shake_hit",
			
			hit_armor_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_dagger_hit",
			no_damage_impact_sound_event = "slashing_dagger_hit_armour",
			
			charge_value = "light_attack",

			
			

			damage_profile = "dagger_1h_light_linesman", 

			baked_sweep = {
				{ 0.20666666666666667, 0.48127841949462891, 0.53510189056396484, 0.090330839157104492, -0.21563102304935455, -0.33360207080841064, 0.13825243711471558, -0.90724813938140869 },
				{ 0.23444444444444446, 0.44240379333496094, 0.57293963432312012, 0.048193573951721191, -0.19469097256660461, -0.34383812546730042, 0.11484174430370331, -0.91141766309738159 },
				{ 0.26222222222222225, 0.34759521484375, 0.62138605117797852, -0.0055450201034545898, -0.09520142525434494, -0.36515164375305176, 0.041458196938037872, -0.92513900995254517 },
				{ 0.29000000000000004, 0.16041088104248047, 0.73259568214416504, -0.14951193332672119, 0.27903798222541809, -0.42032501101493835, -0.09119347482919693, -0.85857349634170532 },
				{ 0.31777777777777777, -0.14366626739501953, 0.6795356273651123, -0.27307331562042236, 0.65433138608932495, -0.31673651933670044, -0.35319116711616516, -0.58888411521911621 },
				{ 0.34555555555555556, -0.31664228439331055, 0.47358846664428711, -0.30747342109680176, 0.81467992067337036, -0.13882763683795929, -0.46432384848594666, -0.3184758722782135 },
				{ 0.37333333333333335, -0.40568780899047852, 0.23159551620483398, -0.30693769454956055, 0.85550773143768311, 0.026695666834712029, -0.50802409648895264, -0.096464544534683228 },
			 },			
		},
		light_attack_right = {
			anim_event = "attack_swing_right_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = 1.2,
			total_time = 2.1,
			kind = "sweep",
			range_mod = 1.15,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.25,
				end_time = 0.25,
				},
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.25,
				
				external_multiplier = 0.7,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.45, end_time = 1.2, action="action_one", sub_action = "default_left" },
				{ input="action_one", start_time = 0.85, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.3,
			damage_window_end = 0.45,
			
			dedicated_target_range = 2.5,
			hit_effect = "melee_hit_sword_1h",
			
			hit_armor_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_dagger_hit",
			no_damage_impact_sound_event = "slashing_dagger_hit_armour",
			
			charge_value = "light_attack",

			
			

			damage_profile = "dagger_1h_light_linesman", 


			baked_sweep = {
				{ 0.26666666666666666, -0.25312900543212891, 0.29268836975097656, 0.025385856628417969, -0.6751670241355896, 0.21966060996055603, -0.3846011757850647, -0.58989888429641724 },
				{ 0.30277777777777776, -0.13537740707397461, 0.55841732025146484, -0.020223140716552734, -0.31983795762062073, 0.37449163198471069, -0.16825456917285919, -0.85390287637710571 },
				{ 0.33888888888888891, 0.23704648017883301, 0.68558311462402344, -0.18461847305297852, 0.39549636840820313, 0.47452473640441895, 0.28730535507202148, -0.73202770948410034 },
				{ 0.375, 0.54678225517272949, 0.56173992156982422, -0.28014135360717773, 0.60798442363739014, 0.37859055399894714, 0.43843990564346313, -0.54295003414154053 },
				{ 0.41111111111111109, 0.67627805471420288, 0.43230247497558594, -0.31234908103942871, 0.67047005891799927, 0.29549422860145569, 0.49851912260055542, -0.46328374743461609 },
				{ 0.44722222222222224, 0.73276424407958984, 0.30139732360839844, -0.32985305786132813, 0.70759296417236328, 0.21782293915748596, 0.53606349229812622, -0.40558761358261108 },
				{ 0.48333333333333334, 0.74022763967514038, 0.17533683776855469, -0.33138704299926758, 0.72529882192611694, 0.14977133274078369, 0.56006443500518799, -0.3712654709815979 },
			 },			
		},
		light_attack_stab = {
			anim_event = "attack_swing_stab",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = 1.1,
			total_time = 2.1,
			kind = "sweep",
			range_mod = 1.15,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.25,
				end_time = 0.25,
				},
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.25,
				
				external_multiplier = 0.7,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.4, action="action_one", sub_action = "default_last"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.2,
			damage_window_end = 0.3,
			
			dedicated_target_range = 2.5,
			hit_effect = "melee_hit_sword_1h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_dagger_hit",
			no_damage_impact_sound_event = "slashing_dagger_hit_armour",
			
			charge_value = "light_attack",

			use_precision_sweep = true,
			

			damage_profile = "dagger_1h_light_smiter_stab", 
			
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.7, 
			aim_assist_ramp_decay_delay = 0.0, 

			baked_sweep = {
				{ 0.16666666666666669, 0.31873965263366699, -0.38828277587890625, -0.060508251190185547, 0.0098981847986578941, 0.736663818359375, 0.22878000140190125, -0.63630819320678711 },
				{ 0.19444444444444445, 0.32660371065139771, -0.26661109924316406, -0.024577617645263672, 0.19201666116714478, 0.69457149505615234, 0.56335735321044922, -0.40413922071456909 },
				{ 0.22222222222222224, 0.31183147430419922, 0.014682769775390625, -0.0085644721984863281, 0.2373235672712326, 0.64565140008926392, 0.60474997758865356, -0.40135926008224487 },
				{ 0.25, 0.15285277366638184, 0.32255172729492188, -0.0058579444885253906, 0.22862139344215393, 0.63209319114685059, 0.62768995761871338, -0.3926776647567749 },
				{ 0.27777777777777779, 0.098736286163330078, 0.52813911437988281, -0.031783580780029297, 0.22868569195270538, 0.65565961599349976, 0.61638903617858887, -0.37131911516189575 },
				{ 0.30555555555555558, 0.094096660614013672, 0.55930423736572266, -0.031499862670898438, 0.23695571720600128, 0.64684069156646729, 0.61276370286941528, -0.38725933432579041 },
				{ 0.33333333333333331, 0.098402500152587891, 0.54094696044921875, -0.031223297119140625, 0.24310733377933502, 0.63782799243927002, 0.6124299168586731, -0.3987528383731842 },
			 },			
		},
		light_attack_last = {
			anim_event = "attack_swing_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = 1.1,
			total_time = 2.1,
			kind = "sweep",
			range_mod = 1.15,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.25,
				end_time = 0.25,
				},
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.25,
				
				external_multiplier = 0.7,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.55, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.33,
			damage_window_end = 0.43,
			
			dedicated_target_range = 2.5,
			hit_effect = "melee_hit_sword_1h",
			first_person_hit_anim = "shake_hit",
			
			hit_armor_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_dagger_hit",
			no_damage_impact_sound_event = "slashing_dagger_hit_armour",
			
			charge_value = "light_attack",

			

			additional_critical_strike_chance = 0.1,
			

			damage_profile = "dagger_1h_light_linesman", 
			
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.7, 
			aim_assist_ramp_decay_delay = 0.0, 

			baked_sweep = {
				{ 0.29666666666666669, 0.48556327819824219, 0.56571459770202637, -0.18232369422912598, -0.17314305901527405, -0.8201410174369812, 0.067591853439807892, -0.54112982749938965 },
				{ 0.32444444444444448, 0.42234992980957031, 0.65098237991333008, -0.16334617137908936, -0.13455606997013092, -0.84544926881790161, -0.022383179515600204, -0.51634228229522705 },
				{ 0.35222222222222221, 0.20365810394287109, 0.72847461700439453, -0.10499966144561768, 0.06396009773015976, -0.79512870311737061, -0.2792089581489563, -0.53452956676483154 },
				{ 0.38, -0.091960430145263672, 0.66300845146179199, -0.008031010627746582, -0.2666555643081665, 0.61531257629394531, 0.59495049715042114, 0.44307920336723328 },
				{ 0.40777777777777779, -0.32095146179199219, 0.40109419822692871, 0.07770240306854248, -0.38021066784858704, 0.36333078145980835, 0.83356308937072754, 0.1691247969865799 },
				{ 0.43555555555555558, -0.37109851837158203, 0.17722511291503906, 0.027381777763366699, -0.45680788159370422, 0.090909063816070557, 0.88456237316131592, -0.024730175733566284 },
				{ 0.46333333333333332, -0.32773494720458984, -0.057885169982910156, -0.072380423545837402, -0.45040062069892883, -0.17327630519866943, 0.86564326286315918, -0.1333281397819519 },
			 },			
		},
		push_stab = {
			anim_event = "attack_swing_stab",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			anim_time_scale = 1.1,
			total_time = 2.1,
			kind = "sweep",
			range_mod = 1.2,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.45,
				end_time = 0.25,
				},
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.25,
				
				external_multiplier = 0.7,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.35, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, action="action_two", sub_action = "default", release_required = "action_two_hold", doubleclick_window= 0.0},
				{ input="action_two_hold", start_time = 0.35, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.2,
			damage_window_end = 0.3,
			
			dedicated_target_range = 2.5,
			hit_effect = "melee_hit_sword_1h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_dagger_hit",
			no_damage_impact_sound_event = "slashing_dagger_hit_armour",
			
			charge_value = "light_attack",

			use_precision_sweep = true,
			
			damage_profile = "light_fencer_stab",
			
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.7, 
			aim_assist_ramp_decay_delay = 0.0, 

			baked_sweep = {
				{ 0.16666666666666669, 0.31556534767150879, -0.38881015777587891, -0.062068462371826172, 0.00028591917362064123, 0.73519599437713623, 0.21033203601837158, -0.64439684152603149 },
				{ 0.19444444444444445, 0.32672780752182007, -0.26833152770996094, -0.024586200714111328, 0.19141325354576111, 0.69542521238327026, 0.56179779767990112, -0.40512704849243164 },
				{ 0.22222222222222224, 0.31301391124725342, 0.012195587158203125, -0.0082211494445800781, 0.23741535842418671, 0.64508086442947388, 0.60524219274520874, -0.40148034691810608 },
				{ 0.25, 0.15329241752624512, 0.32072639465332031, -0.0059056282043457031, 0.22839894890785217, 0.63217049837112427, 0.62774693965911865, -0.39259156584739685 },
				{ 0.27777777777777779, 0.097674131393432617, 0.53259849548339844, -0.031904697418212891, 0.22858339548110962, 0.65552699565887451, 0.61655133962631226, -0.37134665250778198 },
				{ 0.30555555555555558, 0.094109296798706055, 0.55928325653076172, -0.031655311584472656, 0.23725385963916779, 0.64658933877944946, 0.61264592409133911, -0.38768261671066284 },
				{ 0.33333333333333331, 0.098375082015991211, 0.54078960418701172, -0.031163692474365234, 0.24326103925704956, 0.63755357265472412, 0.61250519752502441, -0.39898231625556946 },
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
				{ input="action_one", start_time = 0.2, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window= 0.0},
				{ input="action_one_hold", start_time = 0.2, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window= 0.0},
				{ input="action_one_hold", start_time = 0.2, end_time = 0.8, action = "action_one", sub_action = "push_stab", doubleclick_window= 0.0, hold_required = {"action_two_hold","action_one_hold"} },
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default", send_buffer = true},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
			},
			push_radius = push_radius,
			push_angle = 100,
			outer_push_angle = 180,
			dedicated_target_range = 2,
			damage_window_start = 0.05,
			damage_window_end = 0.2,
			hit_effect = "melee_hit_sword_1h",
			
			
			impact_sound_event = "slashing_dagger_hit",
			no_damage_impact_sound_event = "slashing_dagger_hit_armour",
			
			chain_condition_func = function( attacker_unit, input_extension )
				local status_extension = ScriptUnit.extension( attacker_unit, "status_system" )

				return not status_extension:fatigued()
			end,
			
			damage_profile_inner = "light_push",
			damage_profile_outer = "light_push",
			fatigue_cost = "action_stun_push",
			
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
				
				external_multiplier = 0.85,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.2, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.2, action="action_one", sub_action = "push", hold_required = {"action_two_hold"}, doubleclick_window = 0.0},
				{ input="action_one", start_time = 0.2, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window = 0.0},
			},
		},
	},
    action_inspect = ActionTemplates.action_inspect,
    action_wield = ActionTemplates.wield,
}

weapon_template.right_hand_unit = "units/weapons/player/wpn_empire_short_sword/wpn_empire_short_sword"
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.one_handed_melee_weapon.right
weapon_template.display_unit = "units/weapons/weapon_display/display_1h_dagger_wizard"
weapon_template.wield_anim = "to_1h_dagger"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/1h_dagger"
weapon_template.buff_type = "MELEE_1H"
weapon_template.weapon_type = "DAGGER_1H"
weapon_template.max_fatigue_points = 6
weapon_template.dodge_count = 6
weapon_template.block_angle = 40
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.5
weapon_template.outer_block_fatigue_point_multiplier = 2
weapon_template.increment_stat_on_equip = "equipped_ceremonial_daggers"
weapon_template.buffs = {


	change_dodge_distance = { external_optional_multiplier = 1.3 }, 
	change_dodge_speed = { external_optional_multiplier = 1.3 }, 
}

weapon_template.attack_meta_data = {
	tap_attack = {
		arc = 1,
	},
	hold_attack = {
		arc = 1,
	}
}

weapon_template.aim_assist_settings = {
	base_multiplier = 0.025,
	no_aim_input_multiplier = 0,
	max_range = 5,
	effective_max_range = 3,
	
	breed_scalars = {
		skaven_storm_vermin = 0.25,
		skaven_slave = 1,  
		skaven_clan_rat = 1,
	},
}

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	0,
		[DamageTypes.CLEAVE] = 			2,
		[DamageTypes.SPEED] = 			5,
		[DamageTypes.STAGGER] = 		0,
		[DamageTypes.DAMAGE] = 			2,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	3,
		[DamageTypes.CLEAVE] = 			3,
		[DamageTypes.SPEED] = 			2,
		[DamageTypes.STAGGER] = 		3,
		[DamageTypes.DAMAGE] = 			5,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_damage_over_time",
	"weapon_keyword_crowd_control",
	"weapon_keyword_fast_attacks",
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


weapon_template.wwise_dep_right_hand = {
	"wwise/one_handed_swords",
	"wwise/one_handed_daggers",
}





return { ["one_handed_daggers_template_1"] = weapon_template }
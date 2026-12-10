


local push_radius = 2.5
local time_mod = 0.9

local STATE_STAFF = "staff"
local STATE_SCYTHE = "scythe"
local STAFF_DURATION = 0.5 
local TRANSITION_BACK_ANIM_EVENT = "to_quarter_staff_auto"

local weapon_template = {}
weapon_template.actions = {
	action_one = {
		
		
		default = {
			anim_event = "attack_swing_charge_left",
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
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.35, action="action_one", sub_action = "light_attack_01"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_01"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 2.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 1.6, action="action_one", sub_action = "heavy_attack_01"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
		},
		
		default_02 = {
			anim_event = "attack_swing_charge_right",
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
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.39, action="action_one", sub_action = "light_attack_02"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_02"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 2.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 1.6, action="action_one", sub_action = "heavy_attack_02"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
		},
		
		default_03 = {
			anim_event = "attack_swing_charge_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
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
				{ input="action_one_release", start_time = 0.0, end_time = 0.35, action="action_one", sub_action = "light_attack_03"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_03"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 2.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 1.6, action="action_one", sub_action = "heavy_attack_03"},
			},
		},
		
		default_04 = {
			anim_event = "attack_swing_charge_right", 
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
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
				{ input="action_one_release", start_time = 0.0, end_time = 0.35, action="action_one", sub_action = "light_attack_04"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_02"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 2.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 1.6, action="action_one", sub_action = "heavy_attack_02"},
			},
		},

		
		
		light_attack_01 = {
			uninterruptible = true,
			anim_event = "attack_swing_left_diagonal",
   			
     		
    		
    		
       		
    		
			

			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.0,
			total_time = 2.5,
			kind = "sweep",
			range_mod = 1.3, 
			width_mod = 30, 
			height_mod = 10,
			weapon_up_offset_mod = 0.25,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.4,
				end_time = 0.2,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.2,
				
				external_multiplier = 1.4,
				end_time = 0.35,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.5,
				
				external_multiplier = 0.4,
				end_time = 0.55,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.8, end_time = 1.5, action="action_one", sub_action = "default_02" },
				{ input="action_one", start_time = 1.5, action="action_one", sub_action = "default_02"},
				{ input="action_two_hold", start_time = 0.7, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, end_time = 0.3, action="action_wield", sub_action = "default"},
				{ input="action_wield", start_time = 0.75, action="action_wield", sub_action = "default"},
				{ input="action_three", start_time = 0.45, action="action_three", sub_action = "default"},
			},
			

			damage_window_start = 26/60, 
			damage_window_end = 32/60, 
			
			dedicated_target_range = 2.85,
			hit_stop_anim = "attack_hit_alt_effect",
			charge_value = "light_attack",
			
			damage_profile = "medium_smiter_depowered",
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			hit_effect = "melee_hit_hammers_2h",
			use_precision_sweep = true,
			additional_critical_strike_chance = 0.0,

			weapon_mode_key = "scythe_state",
			weapon_mode_overrides = {
				[STATE_SCYTHE] = {
					damage_profile = "medium_slashing_smiter_2h",
					impact_sound_event = "axe_2h_hit",
					no_damage_impact_sound_event = "blunt_hit_armour",
					hit_effect = "melee_hit_axes_2h",
					use_precision_sweep = true,
					additional_critical_strike_chance = 0.0,
					hit_stop_anim = "attack_hit",
				}
			},


			baked_sweep = {
				{ 0.40000000000000002, 0.30054664611816406, 0.52195930480957031, 0.042963504791259766, -0.49719655513763428, -0.24019616842269897, -0.14090164005756378, -0.82173484563827515 },
				{ 0.42777777777777781, 0.23145675659179688, 0.68642616271972656, -0.026688098907470703, -0.31982281804084778, -0.2581840455532074, -0.21674084663391113, -0.88548165559768677 },
				{ 0.45555555555555555, 0.12834835052490234, 0.78149795532226563, -0.11328458786010742, 0.082302078604698181, -0.28318578004837036, -0.14443394541740417, -0.94454807043075562 },
				{ 0.48333333333333334, -0.083592414855957031, 0.75217628479003906, -0.17353963851928711, 0.36627492308616638, -0.36255168914794922, -0.19328907132148743, -0.83488821983337402 },
				{ 0.51111111111111107, -0.29885292053222656, 0.44003677368164063, -0.32950878143310547, 0.71486479043960571, -0.30629861354827881, -0.46994462609291077, -0.41749444603919983 },
				{ 0.53888888888888886, -0.38064861297607422, 0.081512451171875, -0.36398458480834961, 0.76543629169464111, -0.31140381097793579, -0.56168317794799805, -0.040582779794931412 },
				{ 0.56666666666666665, -0.32607078552246094, 0.055963516235351563, -0.33360528945922852, -0.52994745969772339, 0.52291375398635864, 0.60157150030136108, -0.2895318865776062 },
			},			

			
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		
		light_attack_02 = {
			uninterruptible = true,
			anim_event = "attack_swing_up_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.0,
			total_time = 2.5,
			kind = "sweep",
			range_mod = 1.3, 
			width_mod = 30, 
			height_mod = 10,
			weapon_up_offset_mod = 0.25,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.4,
				end_time = 0.2,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.2,
				
				external_multiplier = 1.4,
				end_time = 0.35,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.5,
				
				external_multiplier = 0.4,
				end_time = 0.8,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.36, end_time = 1.0, action="action_one", sub_action = "default_03" },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.6, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, end_time = 0.3, action="action_wield", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
				{ input="action_three", start_time = 0.9, action="action_three", sub_action = "default"},
			},
			
			
			damage_window_start = 13/60, 
			damage_window_end = 17/60, 
			
			dedicated_target_range = 2.85,
			hit_stop_anim = "attack_hit_alt_effect",
			
			
			damage_profile = "medium_blunt_tank",
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			hit_effect = "melee_hit_hammers_2h",
			use_precision_sweep = true,
			
			additional_critical_strike_chance = 0.05,


			weapon_mode_key = "scythe_state",
			weapon_mode_overrides = {
				[STATE_SCYTHE] = {
					damage_profile = "medium_slashing_axe_linesman_burning",
					impact_sound_event = "slashing_hit",
					no_damage_impact_sound_event = "blunt_hit_armour",
					hit_effect = "melee_hit_axes_2h",
					use_precision_sweep = true,
					additional_critical_strike_chance = 0.0,
					hit_stop_anim = "attack_hit",
				}
			},
			

			baked_sweep = {
				{ 0.18333333333333335, -0.16759061813354492, 0.66189956665039063, -0.54922294616699219, -0.10948411375284195, 0.97789639234542847, -0.038498610258102417, -0.17392461001873016 },
				{ 0.20555555555555557, -0.11287260055541992, 0.85207176208496094, -0.38993644714355469, -0.033875696361064911, 0.95387101173400879, 0.22838704288005829, -0.19189038872718811 },
				{ 0.22777777777777777, -0.0095143318176269531, 0.89747810363769531, -0.16458415985107422, 0.014378730207681656, 0.89832168817520142, 0.39348134398460388, -0.19489461183547974 },
				{ 0.25, 0.17293119430541992, 0.8235015869140625, 0.14958810806274414, 0.058757036924362183, 0.76489090919494629, 0.59716117382049561, -0.23428203165531158 },
				{ 0.2722222222222222, 0.43770551681518555, 0.6122283935546875, 0.41524124145507813, 0.24411386251449585, 0.56880193948745728, 0.73459881544113159, -0.2779160737991333 },
				{ 0.2944444444444444, 0.51970911026000977, 0.33924102783203125, 0.42061233520507813, 0.38893553614616394, 0.43662497401237488, 0.71045100688934326, -0.39159578084945679 },
				{ 0.31666666666666665, 0.54245805740356445, 0.14911651611328125, 0.29849863052368164, 0.41556650400161743, 0.37422493100166321, 0.69716817140579224, -0.44857186079025269 },
			},
			

			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		
		light_attack_03 = {
			uninterruptible = true,
			anim_event = "attack_swing_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.0,
			total_time = 2.5,
			kind = "sweep",
			range_mod = 1.3, 
			width_mod = 30, 
			height_mod = 10,
			
			weapon_up_offset_mod = 0.25,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.4,
				end_time = 0.2,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.2,
				
				external_multiplier = 1.4,
				end_time = 0.35,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.5,
				
				external_multiplier = 0.4,
				end_time = 0.8,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.67, end_time = 1.0, action="action_one", sub_action = "default_04" },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.7, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, end_time = 0.3, action="action_wield", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
				{ input="action_three", start_time = 0.9, action="action_three", sub_action = "default"},
			},
			

			damage_window_start = 28/60, 
			damage_window_end = 33/60, 
			
			dedicated_target_range = 2,
			hit_stop_anim = "attack_hit_alt_effect",
			
			
			damage_profile = "medium_blunt_tank",
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			hit_effect = "melee_hit_hammers_2h",
			use_precision_sweep = false,
			
			additional_critical_strike_chance = 0.0,

			weapon_mode_key = "scythe_state",
			weapon_mode_overrides = {
				[STATE_SCYTHE] = {
					damage_profile = "medium_slashing_scythe_linesman",
					impact_sound_event = "slashing_hit",
					no_damage_impact_sound_event = "slashing_hit_armour",
					hit_effect = "melee_hit_axes_2h",
					use_precision_sweep = false,
					
					additional_critical_strike_chance = 0.0,
					hit_stop_anim = "attack_hit",
				}
			},
			

			baked_sweep = {
				{ 0.43333333333333335, 0.50958353281021118, 0.25835990905761719, -0.070559024810791016, -0.4663357138633728, -0.44135347008705139, 0.083960399031639099, -0.76202940940856934 },
				{ 0.45833333333333337, 0.47576242685317993, 0.4109649658203125, -0.063484668731689453, -0.33022674918174744, -0.60136157274246216, 0.076531678438186646, -0.72350358963012695 },
				{ 0.48333333333333334, 0.14919000864028931, 0.70773696899414063, -0.05251312255859375, 0.074448540806770325, -0.6893954873085022, -0.14616090059280396, -0.70556950569152832 },
				{ 0.5083333333333333, -0.10131257772445679, 0.72175407409667969, -0.063989639282226563, 0.30982330441474915, -0.60633516311645508, -0.3436896800994873, -0.64671832323074341 },
				{ 0.53333333333333333, -0.39280790090560913, 0.51193618774414063, -0.11132287979125977, -0.52147126197814941, 0.39856955409049988, 0.60738307237625122, 0.44754418730735779 },
				{ 0.55833333333333335, -0.44212049245834351, 0.15189743041992188, -0.11224126815795898, -0.62569248676300049, 0.24814537167549133, 0.70089632272720337, 0.23596012592315674 },
				{ 0.58333333333333337, -0.40438169240951538, 0.039552688598632813, -0.099411487579345703, -0.68682432174682617, 0.038273666054010391, 0.72371983528137207, 0.055110134184360504 },
			},
			
			

			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 
		},		
		
		light_attack_04 = {
			uninterruptible = true,
			anim_event = "attack_swing_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.0,
			total_time = 2.5,
			kind = "sweep",
			range_mod = 1.3, 
			width_mod = 30, 
			height_mod = 10,
			
			weapon_up_offset_mod = 0.25,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.4,
				end_time = 0.2,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.2,
				
				external_multiplier = 1.4,
				end_time = 0.35,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.5,
				
				external_multiplier = 0.4,
				end_time = 0.8,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.75, end_time = 1.5, action="action_one", sub_action = "default" },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.7, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, end_time = 0.3, action="action_wield", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
				{ input="action_three", start_time = 0.9, action="action_three", sub_action = "default"},
			},
			

			damage_window_start = 22/60, 
			damage_window_end = 28/60, 
			
			dedicated_target_range = 2,
			hit_stop_anim = "attack_hit_alt_effect",
			
			
			damage_profile = "medium_blunt_tank",
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			hit_effect = "melee_hit_hammers_2h",
			use_precision_sweep = false,
			
			additional_critical_strike_chance = 0.0,

			weapon_mode_key = "scythe_state",
			weapon_mode_overrides = {
				[STATE_SCYTHE] = {
					damage_profile = "medium_slashing_scythe_linesman",
					impact_sound_event = "slashing_hit",
					no_damage_impact_sound_event = "slashing_hit_armour",
					hit_effect = "melee_hit_axes_2h",
					use_precision_sweep = false,
					
					additional_critical_strike_chance = 0.0,
					hit_stop_anim = "attack_hit",
				}
			},
			

			baked_sweep = {
				{ 0.33333333333333331, -0.69331717491149902, 0.16170310974121094, -0.062896251678466797, -0.45809882879257202, 0.52488797903060913, 0.0091944457963109016, -0.717323899269104 },
				{ 0.3611111111111111, -0.64121508598327637, 0.16611671447753906, -0.1127924919128418, -0.45636865496635437, 0.56431484222412109, -0.056430969387292862, -0.68563252687454224 },
				{ 0.3888888888888889, -0.53533720970153809, 0.62006378173828125, -0.10993289947509766, -0.096857890486717224, 0.70345813035964966, 0.11434821039438248, -0.69475877285003662 },
				{ 0.41666666666666663, -0.03949427604675293, 0.98254585266113281, -0.064168930053710938, 0.31060951948165894, 0.59876692295074463, 0.38492491841316223, -0.62994670867919922 },
				{ 0.44444444444444442, 0.45947480201721191, 0.93000602722167969, -0.069688320159912109, 0.50642764568328857, 0.46319317817687988, 0.54475492238998413, -0.48189753293991089 },
				{ 0.47222222222222221, 0.73706841468811035, 0.51476097106933594, -0.094679832458496094, 0.62370067834854126, 0.35215634107589722, 0.64339715242385864, -0.27022886276245117 },
				{ 0.5, 0.59543251991271973, 0.11525917053222656, -0.55720615386962891, 0.72099429368972778, 0.16597847640514374, 0.30307236313819885, -0.60063749551773071 },
			},
			
			

			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 
		},

		
		
		heavy_attack_01 = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			
			kind = "sweep",
			range_mod = 1.3, 
			width_mod = 30, 
			height_mod = 10,

			sweep_z_offset = 0.05,
			weapon_up_offset_mod = 0.25,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.4,
				end_time = 0.2,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, action="action_one", sub_action = "default_02", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default_02" },
				{ input="action_two_hold", start_time = 0.7, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
				{ input="action_three", start_time = 0.6, action="action_three", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			
			
			damage_window_start = 0.3,
			damage_window_end = 0.4,
			push_radius = 3.0,
			
			dedicated_target_range = 3.0,
			charge_value = "heavy_attack",
			
			damage_profile = "heavy_slashing_linesman_scythe",
			impact_sound_event = "slashing_hit",
			slide_armour_hit = true,
			no_damage_impact_sound_event = "blunt_hit_armour",
			hit_effect = "melee_hit_axes_2h",
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,
			hit_stop_anim = "attack_hit",


			baked_sweep = {
				{ 0.26666666666666666, 0.41520977020263672, 0.60861968994140625, -0.053312391042709351, -0.13105513155460358, -0.73144763708114624, 0.10592913627624512, -0.66074806451797485 },
				{ 0.29444444444444445, 0.13320732116699219, 0.76308059692382813, -0.047780841588973999, 0.082479469478130341, -0.69695591926574707, -0.12603609263896942, -0.70111656188964844 },
				{ 0.32222222222222224, -0.16298151016235352, 0.78122711181640625, -0.046770185232162476, 0.30376112461090088, -0.60256999731063843, -0.36987915635108948, -0.63861417770385742 },
				{ 0.34999999999999998, -0.37711381912231445, 0.64922332763671875, -0.042201608419418335, 0.43489637970924377, -0.51148205995559692, -0.49399256706237793, -0.55246973037719727 },
				{ 0.37777777777777777, -0.50173711776733398, 0.39977359771728516, -0.015812486410140991, -0.57398843765258789, 0.38484492897987366, 0.61548483371734619, 0.37895908951759338 },
				{ 0.40555555555555556, -0.53078031539916992, 0.15895271301269531, -0.025302261114120483, 0.69193631410598755, -0.20763114094734192, -0.66849464178085327, -0.17671582102775574 },
				{ 0.43333333333333335, -0.51663398742675781, 0.040326118469238281, -0.11622151732444763, 0.74784964323043823, -0.078184656798839569, -0.65107017755508423, -0.1035168319940567 },
			},
		},
		
		heavy_attack_02 = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_right", 
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			
			kind = "sweep",
			range_mod = 1.3, 
			width_mod = 30, 
			height_mod = 10,
			sweep_z_offset = 0.10,
			weapon_up_offset_mod = 0.25,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.4,
				end_time = 0.2,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, action="action_one", sub_action = "default_03", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.7, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
				{ input="action_three", start_time = 0.65, action="action_three", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			
			critical_strike = {
			},
			
			
			damage_window_start = 0.23,
			damage_window_end = 0.4,
			push_radius = 3.0,
			dedicated_target_range = 3.0,
			
			charge_value = "heavy_attack",


			damage_profile = "heavy_slashing_linesman_scythe",
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			hit_effect = "melee_hit_axes_2h",
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,
			additional_critical_strike_chance = 0.0,
			hit_stop_anim = "attack_hit",
			slide_armour_hit = true,


			baked_sweep = {
				{ 0.19666666666666668, -0.45056343078613281, 0.16849327087402344, -0.12175804376602173, -0.64040935039520264, 0.36291578412055969, -0.19824968278408051, -0.64719796180725098 },
				{ 0.23611111111111113, -0.30356979370117188, 0.56010341644287109, -0.077320456504821777, -0.19687546789646149, 0.69771683216094971, -0.014487086795270443, -0.688637375831604 },
				{ 0.27555555555555555, 0.22207355499267578, 0.91119003295898438, -0.056496739387512207, 0.40968161821365356, 0.53406316041946411, 0.44253361225128174, -0.59253817796707153 },
				{ 0.315, 0.51903462409973145, 0.84919500350952148, -0.10255640745162964, 0.50056225061416626, 0.42252099514007568, 0.52659428119659424, -0.54185956716537476 },
				{ 0.35444444444444445, 0.62532472610473633, 0.73098325729370117, -0.086229622364044189, 0.54753702878952026, 0.36282232403755188, 0.55623513460159302, -0.50908315181732178 },
				{ 0.3938888888888889, 0.75971269607543945, 0.45589637756347656, -0.12383407354354858, 0.61939209699630737, 0.28836894035339355, 0.63933748006820679, -0.35276681184768677 },
				{ 0.43333333333333335, 0.5665428638458252, -0.0071563720703125, -0.34968554973602295, 0.7318960428237915, -0.012426198460161686, 0.56612175703048706, -0.37905135750770569 },
			},
		},

		
		heavy_attack_03 = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_left_diagonal", 
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			
			kind = "sweep",
			range_mod = 1.3, 
			width_mod = 30, 
			height_mod = 10,
			sweep_z_offset = 0.10,
			weapon_up_offset_mod = 0.25,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.4,
				end_time = 0.2,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, action="action_one", sub_action = "default_04", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.7, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
				{ input="action_three", start_time = 0.65, action="action_three", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			
			critical_strike = {
			},
			
			
			damage_window_start = 0.32,
			damage_window_end = 0.44,
			push_radius = 3.0,
			dedicated_target_range = 3.0,
			
			charge_value = "heavy_attack",
			
			
			damage_profile = "heavy_slashing_linesman_scythe_diagonal",
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			hit_effect = "melee_hit_axes_2h",
			use_precision_sweep = true,
			hit_stop_anim = "attack_hit",

		},

		
		
		heavy_attack_04 = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_left_diagonal", 
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			
			kind = "sweep",
			range_mod = 1.3, 
			width_mod = 30, 
			height_mod = 10,
			sweep_z_offset = 0.10,
			weapon_up_offset_mod = 0.25,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.4,
				end_time = 0.2,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, action="action_one", sub_action = "default", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.7, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
				{ input="action_three", start_time = 0.65, action="action_three", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			
			critical_strike = {
			},
			
			
			damage_window_start = 0.32,
			damage_window_end = 0.44,
			push_radius = 3.0,
			dedicated_target_range = 3.0,
			
			hit_stop_anim = "attack_hit_alt_effect",
			charge_value = "heavy_attack",
			
			damage_profile = "scythe_blunt_smiter",
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			hit_effect = "melee_hit_hammers_2h",

			weapon_mode_key = "scythe_state",
			weapon_mode_overrides = {
				[STATE_SCYTHE] = {
					damage_profile = "heavy_slashing_smiter_executioner",
					impact_sound_event = "slashing_hit",
					no_damage_impact_sound_event = "blunt_hit_armour",
					hit_effect = "melee_hit_axes_2h",
					use_precision_sweep = true,
					hit_stop_anim = "attack_hit",
				}
			},


			baked_sweep = {
				{ 0.28666666666666668, 0.3104248046875, 0.55622768402099609, 0.1757810115814209, -0.36557438969612122, -0.36744979023933411, -0.018158299848437309, -0.85498905181884766 },
				{ 0.31777777777777777, 0.17102861404418945, 0.71086215972900391, 0.067413926124572754, -0.052251670509576797, -0.29817894101142883, -0.12182193994522095, -0.94526106119155884 },
				{ 0.34888888888888892, 0.052559733390808105, 0.79405498504638672, -0.10201036930084229, 0.26144894957542419, -0.29416969418525696, -0.15955992043018341, -0.90534484386444092 },
				{ 0.38, -0.19650793075561523, 0.72155189514160156, -0.35977733135223389, 0.55506658554077148, -0.30685034394264221, -0.29581049084663391, -0.71431088447570801 },
				{ 0.41111111111111109, -0.26507079601287842, 0.368865966796875, -0.53262126445770264, 0.78664898872375488, -0.3067893385887146, -0.44335785508155823, -0.30082803964614868 },
				{ 0.44222222222222218, -0.15202689170837402, 0.16031455993652344, -0.58222806453704834, 0.85918915271759033, -0.41852259635925293, -0.28874599933624268, 0.057084817439317703 },
				{ 0.47333333333333333, -0.10843932628631592, 0.015852928161621094, -0.53661799430847168, 0.82444596290588379, -0.39896419644355774, -0.27149409055709839, 0.29564750194549561 },
			},
			

		},
		
		
		light_attack_bopp = {
			uninterruptible = true,
			anim_event = "attack_swing_left_diagonal_last",			
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.0,
			total_time = 2.5,
			kind = "sweep",
			range_mod = 1.6, 
			width_mod = 30,
			
			weapon_up_offset_mod = 0.25,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.4,
				end_time = 0.2,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.2,
				
				external_multiplier = 1.4,
				end_time = 0.35,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.5,
				
				external_multiplier = 0.4,
				end_time = 0.8,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, end_time = 1.8, action="action_one", sub_action = "default_02" }, 
				{ input="action_one", start_time = 1.8, action="action_one", sub_action = "default_02"},
				{ input="action_two_hold", start_time = 0.45, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, end_time = 0.3, action="action_wield", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
				{ input="action_three", start_time = 0.65, action="action_three", sub_action = "default"},
			},
			

			damage_window_start = 13/60, 
			damage_window_end = 18/60, 
			
			dedicated_target_range = 2,
			hit_stop_anim = "attack_hit_alt_effect",
			hit_stop_kill_anim = "hit_right_shake", 
			charge_value = "light_attack",
			
			damage_profile = "medium_blunt_tank",
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			hit_effect = "melee_hit_hammers_2h",
			use_precision_sweep = false,
			
			additional_critical_strike_chance = 0.0,

			weapon_mode_key = "scythe_state",
			weapon_mode_overrides = {
				[STATE_SCYTHE] = {
					damage_profile = "medium_slashing_axe_linesman_burning",
					impact_sound_event = "slashing_hit",
					no_damage_impact_sound_event = "slashing_hit_armour",
					hit_effect = "melee_hit_axes_2h",
					use_precision_sweep = false,
					
					additional_critical_strike_chance = 0.0,
					hit_stop_anim = "attack_hit",
				}
			},
			

			baked_sweep = {
				{ 0.18333333333333335, 0.31371915340423584, 0.54137563705444336, 0.072621345520019531, -0.4966428279876709, -0.16589108109474182, -0.10229622572660446, -0.84579050540924072 },
				{ 0.20833333333333334, 0.24690043926239014, 0.67888927459716797, -0.008594512939453125, -0.34349238872528076, -0.23335771262645721, -0.1888810396194458, -0.88987702131271362 },
				{ 0.23333333333333334, 0.14380168914794922, 0.76874780654907227, -0.099702835083007813, 0.025148391723632813, -0.28086507320404053, -0.21731889247894287, -0.93448108434677124 },
				{ 0.2583333333333333, 0.013918399810791016, 0.76638221740722656, -0.15150046348571777, 0.33097928762435913, -0.33594992756843567, -0.16506728529930115, -0.86622351408004761 },
				{ 0.28333333333333333, -0.20756900310516357, 0.68469953536987305, -0.264678955078125, 0.48989400267601013, -0.37312602996826172, -0.22438403964042664, -0.75526994466781616 },
				{ 0.30833333333333335, -0.39087057113647461, 0.23055648803710938, -0.37360095977783203, 0.78791987895965576, -0.26020768284797668, -0.50998377799987793, -0.2266954779624939 },
				{ 0.33333333333333331, -0.35590028762817383, 0.079586982727050781, -0.33903741836547852, 0.62917798757553101, -0.47576147317886353, -0.5987846851348877, 0.13871967792510986 },
			},
			

			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		light_attack_bopp_02 = {
			uninterruptible = true,
			anim_event = "attack_swing_up_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.0,
			total_time = 2.5,
			kind = "sweep",
			range_mod = 1.6, 
			width_mod = 30,
			
			weapon_up_offset_mod = 0.25,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.4,
				end_time = 0.2,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.2,
				
				external_multiplier = 1.4,
				end_time = 0.35,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.5,
				
				external_multiplier = 0.4,
				end_time = 0.8,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, end_time = 1.8, action="action_one", sub_action = "default_03" },
				{ input="action_one", start_time = 1.8, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, end_time = 0.3, action="action_wield", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
				{ input="action_three", start_time = 0.65, action="action_three", sub_action = "default"},
			},
			
			damage_window_start = 0.23,
			damage_window_end = 0.35,
			
			dedicated_target_range = 2,
			hit_stop_anim = "attack_hit_alt_effect",
			hit_stop_kill_anim = "hit_left_shake", 
			
			charge_value = "light_attack",
			
			damage_profile = "medium_blunt_tank",
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			hit_effect = "melee_hit_hammers_2h",
			use_precision_sweep = true,
			
			additional_critical_strike_chance = 0.0,

			weapon_mode_key = "scythe_state",
			weapon_mode_overrides = {
				[STATE_SCYTHE] = {
					damage_profile = "medium_slashing_axe_linesman_burning",
					impact_sound_event = "slashing_hit",
					no_damage_impact_sound_event = "blunt_hit_armour",
					hit_effect = "melee_hit_axes_2h",
					use_precision_sweep = true,
					additional_critical_strike_chance = 0.0,
					hit_stop_anim = "attack_hit",
				}
			},
			

			baked_sweep = {
				{ 0.19666666666666668, -0.11637759208679199, 0.30611515045166016, -0.57256007194519043, -0.22787429392337799, 0.8696979284286499, -0.43025484681129456, -0.081114605069160461 },
				{ 0.2277777777777778, -0.16224896907806396, 0.57724475860595703, -0.57236003875732422, -0.13550345599651337, 0.96875488758087158, -0.13941590487957001, -0.15400005877017975 },
				{ 0.25888888888888889, -0.10174977779388428, 0.86650466918945313, -0.36533164978027344, -0.026148129254579544, 0.94690316915512085, 0.25686907768249512, -0.19159576296806335 },
				{ 0.28999999999999998, 0.068495631217956543, 0.86616611480712891, -0.012212753295898438, 0.032362483441829681, 0.84221887588500977, 0.48955094814300537, -0.22351710498332977 },
				{ 0.32111111111111112, 0.4204641580581665, 0.63232707977294922, 0.40378332138061523, 0.22658267617225647, 0.5842970609664917, 0.73097360134124756, -0.27006447315216064 },
				{ 0.35222222222222221, 0.52650940418243408, 0.27109909057617188, 0.39212822914123535, 0.40265029668807983, 0.41186636686325073, 0.70514798164367676, -0.41352775692939758 },
				{ 0.3833333333333333, 0.54727017879486084, 0.035510063171386719, 0.17334699630737305, 0.40015563368797302, 0.35194692015647888, 0.69689458608627319, -0.47994458675384521 },
			},

			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 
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
				{ input="action_one", start_time = 0.3, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window = 0.0},
				{ input="action_one_hold", start_time = 0.3, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window = 0.0},
				{ input="action_one_hold", start_time = 0.35, end_time = 0.8, action="action_one", sub_action = "light_attack_bopp", doubleclick_window = 0.0, hold_required = {"action_two_hold","action_one_hold"} },
				{ input="action_two_hold", start_time = 0.45, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
				{ input="action_three", start_time = 0.3, action="action_three", sub_action = "default"},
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
			
			damage_profile_inner = "medium_push",
			damage_profile_outer = "light_push",
			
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
				{ input="action_three", start_time = 0.2, action="action_three", sub_action = "default"},
			},
		},
	},
	
	
	action_three = {
		default = {
			anim_event = "special_action",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "melee_start",
			attack_hold_input = "action_three_hold",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.9,
				end_time = 1.0,
				},
				{
				buff_name = "planted_decrease_movement",
				start_time = 1.0,
				
				external_multiplier = 0.6,
				end_time = 1.4,
				},
			},
			allowed_chain_actions = {
				{ input="action_three_release", start_time = 0.7, action="action_three", sub_action = "special_action_attack"},
				{ input="action_three_hold", start_time = 0.1, end_time = 1.4, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_three", sub_action = "special_action_attack" },
			},
			enter_function = function( attacker_unit, input_extension, _, weapon_extension )
				return input_extension:reset_release_input()
			end,

			condition_func = function(player_unit, input_extension, ammo_extension, weapon_extension)
				if weapon_extension then
					return weapon_extension:get_custom_data("scythe_state") == STATE_SCYTHE
				end
				return false
			end,
			chain_condition_func = function(player_unit, input_extension, ammo_extension, weapon_extension)
				if weapon_extension then
					return weapon_extension:get_custom_data("scythe_state") == STATE_SCYTHE
				end
				return false
			end,
		},

		special_action_attack = {
			uninterruptible = true,
			anim_event = "special_action_02",

			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.0,
			total_time = 0.8,
			kind = "shield_slam",

			uninterruptible = true,
			push_radius = 3,
			dedicated_target_range = 4,
			forward_offset = 1,
			damage_window_start = 0.2,
			damage_window_end = 0.35,
			hit_effect = "melee_hit_hammers_2h",
			
			
			impact_sound_event = "shield_hit",
			no_damage_impact_sound_event = "shield_hit_armour",
			armor_impact_sound_event = "shield_hit_armour",

			additional_critical_strike_chance = 0.0,
			
			damage_profile = "scythe_discharge",
			damage_profile_aoe =  "scythe_discharge",
			damage_profile_target = "scythe_discharge",
			charge_value = "heavy_attack",
			
			hit_time = 0.2,
			weapon_action_hand = "right",
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.2, 


			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.1,
				end_time = 0.1,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.1,
				
				external_multiplier = 0.2,
				end_time = 0.35,
				},
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.5,
				
				external_multiplier = 0.4,
				end_time = 0.55,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.3, end_time = 1.5, action="action_one", sub_action = "default_02" },
				{ input="action_one", start_time = 1.5, action="action_one", sub_action = "default_02"},
				{ input="action_two_hold", start_time = 0.7, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, end_time = 0.1, action="action_wield", sub_action = "default"},
				{ input="action_wield", start_time = 0.75, action="action_wield", sub_action = "default"},
			},
			
			finish_function = function( attacker_unit, reason, weapon_extension )
				if weapon_extension then
					weapon_extension:set_custom_data("activation_t", Managers.time:time( "game" ))
					weapon_extension:set_custom_data("scythe_state", STATE_STAFF)
					Unit.flow_event(weapon_extension.unit, "close")
					
				end
			end,

			enter_function = function( attacker_unit, input_extension, remaining_time, weapon_extension )
			end,
		},
	},

    action_inspect = ActionTemplates.action_inspect,
    action_wield = ActionTemplates.wield,
}


weapon_template.update = function(weapon_extension, dt, t)
	if not weapon_extension then
		return
	end

	local current_state = weapon_extension:get_custom_data("scythe_state")
	if current_state == STATE_STAFF then
		local activation_t = weapon_extension:get_custom_data("activation_t")
		if activation_t + STAFF_DURATION < t then
			if not weapon_extension:has_current_action() or
				weapon_extension:is_after_damage_window() or
				weapon_extension:get_current_action_settings().kind == "melee_start"
			then
				Unit.flow_event(weapon_extension.unit, "open")
				weapon_extension:set_custom_data("scythe_state", STATE_SCYTHE) 
				
				weapon_extension:trigger_anim_event(TRANSITION_BACK_ANIM_EVENT)
			end
		end
	end













end

weapon_template.on_wield = function(weapon_extension, hand_name)
	if not weapon_extension then
		return
	end

	local current_state = weapon_extension:get_custom_data("scythe_state")
	if not current_state or current_state == STATE_STAFF then
		Unit.flow_event(weapon_extension.unit, "close")
		weapon_extension:set_custom_data("scythe_state", STATE_STAFF)
	else
		Unit.flow_event(weapon_extension.unit, "open")
	end
end


weapon_template.right_hand_unit = "units/weapons/player/wpn_empire_short_sword/wpn_empire_short_sword"
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.ghost_scythe
weapon_template.display_unit = "units/weapons/weapon_display/display_2h_hammers"
weapon_template.wield_anim = "to_quarter_staff_wield" 
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/ghost_scythe"
weapon_template.buff_type = "MELEE_2H"
weapon_template.weapon_type = "MACE_2H"
weapon_template.max_fatigue_points = 6
weapon_template.dodge_count = 2
weapon_template.block_angle = 90
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.5
weapon_template.outer_block_fatigue_point_multiplier = 2.0
weapon_template.sound_event_block_within_arc = "weapon_foley_blunt_2h_block_wood"
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.00 },
	change_dodge_speed = { external_optional_multiplier = 1.00 },
}

weapon_template.custom_data = {
	scythe_state = STATE_SCYTHE, 
	activation_t = 0,
	
}

weapon_template.attack_meta_data = {
	tap_attack = {
		max_range = 2.75,
		arc = 0,
	},
	hold_attack = {
		max_range = 3.00,
		arc = 2,
	}
}
weapon_template.aim_assist_settings = {
	base_multiplier = 0,
	no_aim_input_multiplier = 0,
	max_range = 5,
	effective_max_range = 4,
	breed_scalars = {
		skaven_storm_vermin = 1,
		skaven_slave = 0.5,  
		skaven_clan_rat = 0.5,
	},
}

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	3,
		[DamageTypes.CLEAVE] = 			3,
		[DamageTypes.SPEED] = 			2,
		[DamageTypes.STAGGER] = 		3,
		[DamageTypes.DAMAGE] = 			4,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	3,
		[DamageTypes.CLEAVE] = 			7,
		[DamageTypes.SPEED] = 			2,
		[DamageTypes.STAGGER] = 		4,
		[DamageTypes.DAMAGE] = 			4,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_wide_sweeps",
	"weapon_keyword_crowd_control",
	"weapon_keyword_damage_over_time",
}

weapon_template.tooltip_compare = {
	light = {
		action_name = "action_one",
		sub_action_name = "light_attack_01",
	},
	heavy = {
		action_name = "action_one",
		sub_action_name = "heavy_attack_01",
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




weapon_template.wwise_dep_right_hand = { "wwise/two_handed_hammers", "wwise/scythe" }






return { ["staff_scythe"] = table.clone(weapon_template) }



local push_radius = 3.0
local time_mod = 0.9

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
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.4, action="action_one", sub_action = "heavy_attack", force_release_input = "action_one_hold" },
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
			anim_event = "attack_swing_charge_left",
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
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack", force_release_input = "action_one_hold" },
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_left = {
			anim_event = "attack_swing_charge_left",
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
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack", force_release_input = "action_one_hold" },
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		default_left_heavy = {
			anim_event = "attack_swing_charge_right_diagonal_pose",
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
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_right", force_release_input = "action_one_hold" },
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_right"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_stab_heavy = {
			anim_event = "attack_swing_charge_stab",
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
				
				external_multiplier = 0.6,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_stab", force_release_input = "action_one_hold" },
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_stab"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		
		heavy_attack = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1,
			anim_time_scale = time_mod * 1.15,
			kind = "sweep",			
			
			range_mod = 1.35,
			width_mod = 35,
			sweep_z_offset = 0.05,
			weapon_up_offset_mod = 0.25,
			
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.8,
				end_time = 0.3,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.5, end_time = 1.0, action="action_one", sub_action = "default_left_heavy", release_required = "action_one_hold", doubleclick_window = 0.0},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action="action_one", sub_action = "default_left_heavy", release_required = "action_one_hold", doubleclick_window = 0.0},
				{ input="action_one", start_time = 1, action="action_one", sub_action = "default", doubleclick_window = 0.0},
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			dedicated_target_range = 3.5,
			damage_window_start = 0.27,
			damage_window_end = 0.43,
			impact_axis = Vector3Box(0,0,-1),
			
			
			dedicated_target_range = 2,
			hit_effect = "melee_hit_sword_1h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_mass_count = TANK_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "medium_slashing_tank_1h",
			
			invert_attack_direction = true,


			baked_sweep = {
				{ 0.23666666666666669, 0.78095483779907227, -0.29594039916992188, -0.21362495422363281, 0.65094459056854248, -0.3156726062297821, 0.67591732740402222, -0.14056210219860077 },
				{ 0.27444444444444449, 0.87113523483276367, -0.0104217529296875, -0.20604801177978516, 0.70656275749206543, -0.080995574593544006, 0.67476785182952881, -0.19722352921962738 },
				{ 0.31222222222222223, 0.79735279083251953, 0.46652030944824219, -0.19597053527832031, 0.71532005071640015, 0.23850680887699127, 0.57829320430755615, -0.31146225333213806 },
				{ 0.34999999999999998, 0.4087977409362793, 0.84491348266601563, -0.15371894836425781, 0.55431360006332397, 0.41293314099311829, 0.56766390800476074, -0.44719168543815613 },
				{ 0.38777777777777778, -0.22560787200927734, 0.87929534912109375, -0.15307044982910156, 0.34384965896606445, 0.58039319515228271, 0.43982204794883728, -0.59284716844558716 },
				{ 0.42555555555555558, -1.1989026069641113, 0.83878517150878906, -0.16137504577636719, 0.081925064325332642, 0.67456847429275513, 0.24504292011260986, -0.69151991605758667 },
				{ 0.46333333333333332, -1.7195658683776855, 0.05486297607421875, -0.24368095397949219, -0.18127617239952087, 0.67768245935440063, -0.0020141014829277992, -0.71265798807144165 },
			 },

		},
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
			
		
		
		
			
		

		

		
			
		
		
		
		heavy_attack_right = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_down_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			kind = "sweep",
			range_mod = 1.35,
			width_mod = 35,
			sweep_z_offset = 0.05,
			weapon_up_offset_mod = 0.25,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.6,
				end_time = 0.35,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.5, end_time = 1.05, action="action_one", sub_action = "default_stab_heavy", release_required = "action_one_hold", doubleclick_window = 0.0 },
				{ input="action_one_hold", start_time = 0.5, end_time = 1.05, action="action_one", sub_action = "default_stab_heavy", release_required = "action_one_hold", doubleclick_window = 0.0 },
				{ input="action_one", start_time = 1.05, action="action_one", sub_action = "default", doubleclick_window = 0.0 },
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			chain_condition_func = function( attacker_unit, input_extension )
				input_extension:reset_release_input()
				return true
			end,
			damage_window_start = 0.30,
			damage_window_end = 0.37,
			
			dedicated_target_range = 2.5,
			hit_effect = "melee_hit_sword_1h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			
			damage_profile = "heavy_slashing_smiter",

			baked_sweep = {
				{ 0.26666666666666666, -0.22733736038208008, 0.1390843391418457, 0.1606062650680542, -0.68792247772216797, 0.23700156807899475, -0.14378468692302704, -0.67075997591018677 },
				{ 0.28944444444444445, -0.24041175842285156, 0.35242462158203125, 0.26783299446105957, -0.45255842804908752, 0.26411300897598267, -0.096547365188598633, -0.84623509645462036 },
				{ 0.31222222222222223, -0.15876293182373047, 0.63302803039550781, 0.28532028198242188, 0.0069187763147056103, 0.18255139887332916, -0.04415450245141983, -0.98217999935150146 },
				{ 0.33499999999999996, 0.016702413558959961, 0.97198200225830078, -0.20522749423980713, 0.51395601034164429, 0.18317139148712158, 0.072927944362163544, -0.83485263586044312 },
				{ 0.35777777777777775, 0.36689293384552002, 0.67505264282226563, -0.86207097768783569, 0.83940815925598145, 0.15981870889663696, 0.13135039806365967, -0.50259238481521606 },
				{ 0.38055555555555554, 0.50218617916107178, 0.16691684722900391, -1.0855873823165894, 0.93311494588851929, 0.22261959314346313, 0.11463290452957153, -0.25806263089179993 },
				{ 0.40333333333333332, 0.56189346313476563, 0.0019841194152832031, -1.0610547065734863, 0.94987338781356812, 0.2400808185338974, 0.13134841620922089, -0.15116028487682343 },
			 },			
		},
		
		heavy_attack_stab = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_stab",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.15,
			total_time = 2.25,
			kind = "sweep",
			range_mod = 1.35,
			width_mod = 25,
			sweep_z_offset = 0.05,
			weapon_up_offset_mod = 0.25,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.6,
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
				{ input="action_one", start_time = 0.5, end_time = 1.05, action="action_one", sub_action = "default", release_required = "action_one_hold", doubleclick_window = 0.0 },
				{ input="action_one_hold", start_time = 0.5, end_time = 1.05, action="action_one", sub_action = "default", release_required = "action_one_hold", doubleclick_window = 0.0 },
				{ input="action_one", start_time = 1.05, action="action_one", sub_action = "default", doubleclick_window = 0.0 },
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			chain_condition_func = function( attacker_unit, input_extension )
				input_extension:reset_release_input()
				return true
			end,
			damage_window_start = 0.25,
			damage_window_end = 0.32,
			
			dedicated_target_range = 2.75,
			hit_effect = "melee_hit_sword_1h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "stab_hit",
			no_damage_impact_sound_event = "stab_hit_armour",
			
			

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			
			damage_profile = "medium_slashing_smiter_stab_1h",


			baked_sweep = {
				{ 0.21666666666666667, 0.37301778793334961, -1.1218414306640625, -0.059517860412597656, 0.22161516547203064, 0.65517538785934448, 0.64345461130142212, -0.32802164554595947 },
				{ 0.23944444444444446, 0.39489221572875977, -1.14208984375, -0.05765533447265625, 0.21999607980251312, 0.65786236524581909, 0.64008516073226929, -0.33031788468360901 },
				{ 0.26222222222222225, 0.4260869026184082, -0.87981414794921875, -0.04477691650390625, 0.2188764363527298, 0.66281998157501221, 0.62898546457290649, -0.34225723147392273 },
				{ 0.28500000000000003, 0.44880294799804688, -0.44828033447265625, -0.034270286560058594, 0.222031369805336, 0.66156452894210815, 0.61976712942123413, -0.35905876755714417 },
				{ 0.30777777777777776, 0.47930812835693359, 0.13068389892578125, 0.075870513916015625, 0.19826927781105042, 0.68332207202911377, 0.62530934810638428, -0.32054397463798523 },
				{ 0.33055555555555555, 0.23357105255126953, 0.64419937133789063, -0.025473594665527344, 0.26464477181434631, 0.63661450147628784, 0.59205442667007446, -0.41732096672058105 },
				{ 0.35333333333333333, 0.21202278137207031, 0.71405792236328125, -0.018405914306640625, 0.2636227011680603, 0.65021651983261108, 0.59532427787780762, -0.39154896140098572 },
			 },

		},
		
		light_attack_left = {
			anim_event = "attack_swing_stab",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.3,
			total_time = 2.1,
			kind = "sweep",
			range_mod = 1.35,
			width_mod = 25,
			sweep_z_offset = 0.05,
			range_mod_add = 0.50,
			weapon_up_offset_mod = -0.25,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.4,
				end_time = 0.3,
				},
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.6,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.50, end_time = 1.2, action="action_one", sub_action = "default_left", release_required = "action_one_hold"  },
				{ input="action_one_hold", start_time = 0.50, end_time = 1.2, action="action_one", sub_action = "default_left", release_required = "action_one_hold"  },
				{ input="action_one", start_time = 1.2, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.38,
			damage_window_end = 0.52,
			
			dedicated_target_range = 2.5,
			hit_effect = "melee_hit_hammers_2h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			
			damage_profile = "light_slashing_smiter_stab",

			baked_sweep = {
				{ 0.34666666666666668, 0.59735488891601563, -0.29859542846679688, -0.34070491790771484, 0.47014948725700378, 0.43828332424163818, 0.44509208202362061, -0.62350648641586304 },
				{ 0.38111111111111112, 0.22276973724365234, 0.76987838745117188, -0.097202301025390625, 0.63556814193725586, 0.25563240051269531, 0.14664822816848755, -0.71358221769332886 },
				{ 0.41555555555555557, 0.14496040344238281, 0.85880851745605469, -0.10024166107177734, 0.65166240930557251, 0.17584545910358429, 0.10600546002388, -0.7301899790763855 },
				{ 0.45000000000000001, 0.15213203430175781, 0.86144447326660156, -0.091962814331054688, 0.64887911081314087, 0.18699398636817932, 0.1237482950091362, -0.72710072994232178 },
				{ 0.48444444444444446, 0.1548609733581543, 0.86195945739746094, -0.087452888488769531, 0.6390565037727356, 0.23085494339466095, 0.17285734415054321, -0.71304494142532349 },
				{ 0.51888888888888896, 0.15628147125244141, 0.86424446105957031, -0.087494850158691406, 0.63333487510681152, 0.24443873763084412, 0.19100849330425262, -0.70897984504699707 },
				{ 0.55333333333333334, 0.15507221221923828, 0.86990547180175781, -0.096596717834472656, 0.6479722261428833, 0.20644396543502808, 0.14764682948589325, -0.71813178062438965 },
			 },

		},
		
		light_attack_right = {
			anim_event = "attack_swing_stab_lh",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.3,
			total_time = 2.1,
			kind = "sweep",
			range_mod = 1.35,
			width_mod = 25,
			sweep_z_offset = 0.05,
			range_mod_add = 0.50,
			weapon_up_offset_mod = -0.25,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.4,
				end_time = 0.3,
				},
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.6,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.50, end_time = 1.2, action="action_one", sub_action = "default_right", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.50, end_time = 1.2, action="action_one", sub_action = "default_right", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.2, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.38,
			damage_window_end = 0.52,
			
			dedicated_target_range = 2.5,
			hit_effect = "melee_hit_sword_1h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			
			damage_profile = "light_slashing_smiter_stab",

			baked_sweep = {
				{ 0.34666666666666668, 0.50709295272827148, -0.35647964477539063, 0.32262420654296875, 0.34061288833618164, 0.68211239576339722, 0.52209591865539551, -0.38225832581520081 },
				{ 0.38111111111111112, 0.16213178634643555, 0.65819740295410156, 0.011832237243652344, 0.030266452580690384, 0.71350699663162231, 0.68408703804016113, -0.14838036894798279 },
				{ 0.41555555555555557, 0.13479948043823242, 0.69588661193847656, 0.00695037841796875, 0.038041744381189346, 0.71472227573394775, 0.68829238414764404, -0.11823073774576187 },
				{ 0.45000000000000001, 0.13678789138793945, 0.69413185119628906, 0.00785064697265625, 0.035330403596162796, 0.71478205919265747, 0.68849629163742065, -0.11752151697874069 },
				{ 0.48444444444444446, 0.13712978363037109, 0.69410133361816406, 0.003276824951171875, 0.033367462456226349, 0.71134704351425171, 0.6906888484954834, -0.12578114867210388 },
				{ 0.51888888888888896, 0.1399378776550293, 0.69305992126464844, -0.0058536529541015625, 0.054500415921211243, 0.70784950256347656, 0.68895620107650757, -0.14600752294063568 },
				{ 0.55333333333333334, 0.1430201530456543, 0.690032958984375, -0.013604164123535156, 0.076169118285179138, 0.70513385534286499, 0.68619173765182495, -0.16163386404514313 },
			 },

		},
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
			
		
		
		
			
		
			
		

		

		
			
		
		
		
		
		light_attack_stab_postpush = {
			anim_event = "push_stab",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.3,
			total_time = 1.1,
			kind = "sweep",
			range_mod = 1.35,
			width_mod = 25,
			sweep_z_offset = 0.05,
			weapon_up_offset_mod = 0.25,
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
				{ input="action_one", start_time = 0.4, action="action_one", sub_action = "default_left_heavy", release_required = "action_two_hold" },
				{ input="action_one_hold", start_time = 0.4, action="action_one", sub_action = "default_left_heavy", release_required = "action_two_hold" },
				{ input="action_two_hold", start_time = 0.45, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.30,
			damage_window_end = 0.40,
			
			dedicated_target_range = 2.5,
			hit_effect = "melee_hit_hammers_2h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			
			damage_profile = "light_slashing_smiter_stab",
			attack_direction ="up",

			baked_sweep = {
				{ 0.26666666666666666, 0.42241716384887695, -0.93109893798828125, -0.04671478271484375, 0.2184913158416748, 0.66254925727844238, 0.63100188970565796, -0.33930313587188721 },
				{ 0.29444444444444445, 0.48753118515014648, -0.29104995727539063, 0.015124320983886719, 0.22897991538047791, 0.67908120155334473, 0.60578382015228271, -0.34560510516166687 },
				{ 0.32222222222222224, 0.3712310791015625, 0.42765617370605469, -0.056444168090820313, 0.2516264021396637, 0.62373542785644531, 0.59403276443481445, -0.44132012128829956 },
				{ 0.34999999999999998, 0.20747518539428711, 0.70594215393066406, -0.018350601196289063, 0.26380178332328796, 0.64860707521438599, 0.59516215324401855, -0.39433422684669495 },
				{ 0.37777777777777777, 0.22158432006835938, 0.71355628967285156, -0.017343521118164063, 0.26320174336433411, 0.6504092812538147, 0.59279888868331909, -0.39532539248466492 },
				{ 0.40555555555555556, 0.21927499771118164, 0.71297454833984375, -0.017972946166992188, 0.26052525639533997, 0.64799410104751587, 0.59264510869979858, -0.40125063061714172 },
				{ 0.43333333333333335, 0.21759223937988281, 0.710601806640625, -0.0211639404296875, 0.25781318545341492, 0.64559942483901978, 0.59298145771026611, -0.40633335709571838 },
			 },

		},
		
		light_attack_last = {
			anim_event = "attack_swing_heavy_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.25,
			total_time = 1.1,
			kind = "sweep",
			range_mod = 1.35,
			width_mod = 35,
			sweep_z_offset = 0.05,
			range_mod_add = 0.50,
			weapon_up_offset_mod = -0.25,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.4,
				end_time = 0.3,
				},
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.6,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, action="action_one", sub_action = "default", release_required = "action_one_hold"  },
				{ input="action_one_hold", start_time = 0.65, action="action_one", sub_action = "default", release_required = "action_one_hold"  },
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.27,
			damage_window_end = 0.43,
			
			dedicated_target_range = 2.5,
			hit_effect = "melee_hit_hammers_2h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "medium_slashing_linesman_spear",
			attack_direction ="up",

			baked_sweep = {
				{ 0.23666666666666669, 0.78095483779907227, -0.29594039916992188, -0.21362495422363281, 0.65094459056854248, -0.3156726062297821, 0.67591732740402222, -0.14056210219860077 },
				{ 0.27444444444444449, 0.87113523483276367, -0.0104217529296875, -0.20604801177978516, 0.70656275749206543, -0.080995574593544006, 0.67476785182952881, -0.19722352921962738 },
				{ 0.31222222222222223, 0.79735279083251953, 0.46652030944824219, -0.19597053527832031, 0.71532005071640015, 0.23850680887699127, 0.57829320430755615, -0.31146225333213806 },
				{ 0.34999999999999998, 0.4087977409362793, 0.84491348266601563, -0.15371894836425781, 0.55431360006332397, 0.41293314099311829, 0.56766390800476074, -0.44719168543815613 },
				{ 0.38777777777777778, -0.22560787200927734, 0.87929534912109375, -0.15307044982910156, 0.34384965896606445, 0.58039319515228271, 0.43982204794883728, -0.59284716844558716 },
				{ 0.42555555555555558, -1.1989026069641113, 0.83878517150878906, -0.16137504577636719, 0.081925064325332642, 0.67456847429275513, 0.24504292011260986, -0.69151991605758667 },
				{ 0.46333333333333332, -1.7195658683776855, 0.05486297607421875, -0.24368095397949219, -0.18127617239952087, 0.67768245935440063, -0.0020141014829277992, -0.71265798807144165 },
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
				
				external_multiplier = 1.1,
				end_time = 0.2,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.2, action="action_one", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_one_hold", start_time = 0.2, action="action_one", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_one_hold", start_time = 0.2, end_time = 0.8, action = "action_one", sub_action = "light_attack_stab_postpush", doubleclick_window= 0.0, hold_required = {"action_two_hold","action_one_hold"} },
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default", send_buffer = true},
				{ input="action_wield", start_time = 0.2, action="action_wield", sub_action = "default"},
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

weapon_template.right_hand_unit = "units/weapons/player/wpn_empire_short_sword/wpn_empire_short_sword"
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.one_handed_melee_weapon.right
weapon_template.left_hand_unit = "units/weapons/player/wpn_empire_shield_01_t1/wpn_emp_shield_01_t1"
weapon_template.left_hand_attachment_node_linking = AttachmentNodeLinking.shield
weapon_template.display_unit = "units/weapons/weapon_display/display_shield_spear"
weapon_template.wield_anim = "to_1h_spear_shield"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/1h_spear_shield"
weapon_template.buff_type = "MELEE_1H"
weapon_template.weapon_type = "SWORD_1H_SHIELD"
weapon_template.shield_block = true
weapon_template.max_fatigue_points = 10
weapon_template.dodge_count = 3
weapon_template.can_block_ranged_attacks = true
weapon_template.block_angle = 120
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.2
weapon_template.outer_block_fatigue_point_multiplier = 2
weapon_template.sound_event_block_within_arc = "weapon_foley_blunt_1h_block_wood"
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.05 },
	change_dodge_speed = { external_optional_multiplier = 1.05 },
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
		[DamageTypes.ARMOR_PIERCING] = 	3,
		[DamageTypes.CLEAVE] = 			3,
		[DamageTypes.SPEED] = 			4,
		[DamageTypes.STAGGER] = 		0,
		[DamageTypes.DAMAGE] = 			3,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	4,
		[DamageTypes.CLEAVE] = 			3,
		[DamageTypes.SPEED] = 			2,
		[DamageTypes.STAGGER] = 		3,
		[DamageTypes.DAMAGE] = 			5,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_fast_attacks",
	"weapon_keyword_wide_sweeps",
	"weapon_keyword_powerful_blocks",
}

weapon_template.tooltip_compare = {
	light = {
		action_name = "action_one",
		sub_action_name = "light_attack_left",
	},
	heavy = {
		action_name = "action_one",
		sub_action_name = "heavy_attack",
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






weapon_template.wwise_dep_right_hand = { "wwise/one_handed_swords" }
weapon_template.wwise_dep_left_hand = { "wwise/two_handed_axes" }

return { ["one_handed_spears_shield_template"] = weapon_template }




local unit_set_flow_variable = Unit.set_flow_variable
local unit_flow_event = Unit.flow_event

local push_radius = 2
local time_mod = 0.9
local base_charge_speed = 1.5

local weapon_mode_normal = 1
local weapon_mode_charged = 2

local weapon_template = {}
weapon_template.actions = {
	action_one = {
		
		default = {
			anim_event = "attack_swing_charge_stab",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "book_charge",
			melee_start = true,
			charge_speed = base_charge_speed,
			weapon_action_hand = "left",
			attack_hold_input = "action_one_hold",
			initial_charge_delay = 0.5,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.65,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_01"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_stab_select"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.7, end_time = 1.2, action = nil, sub_action = nil,  blocker = true},
				
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		
		default_pose = {
			anim_event = "attack_swing_charge_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "book_charge",
			melee_start = true,
			charge_speed = base_charge_speed,
			weapon_action_hand = "left",
			attack_hold_input = "action_one_hold",
			initial_charge_delay = 0.5,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.25,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_01_pose"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_left_select"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.7, end_time = 1.2, action = nil, sub_action = nil,  blocker = true},
				
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		
		default_right = {
			anim_event = "attack_swing_charge_left_diagonal", 
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "book_charge",
			melee_start = true,
			charge_speed = base_charge_speed,
			weapon_action_hand = "left",
			initial_charge_delay = 0.5,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.65,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_02"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_left_select"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.7, end_time = 1.2, action = nil, sub_action = nil,  blocker = true},
				
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		
		heavy_attack_left_select = {
			kind = "action_selector",
			conditional_actions = {
				{
					sub_action = "heavy_attack_left_charged",
					condition = function(talent_extension, buff_extension, weapon_extension)
						return weapon_extension and weapon_extension:get_custom_data("charge") >= 1
					end
				},
			},
			default_action = { sub_action = "heavy_attack_left" },
			weapon_action_hand = "left",
		},
		heavy_attack_left = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.20,
			anim_time_scale = time_mod *1.2,
			width_mod = 25,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.0,
				end_time = 0.2,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, action="action_one", sub_action = "default", release_required = "action_one_hold" }, 
				{ input="action_one_hold", start_time = 0.65, action="action_one", sub_action = "default", release_required = "action_one_hold" }, 
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.2, action="action_two", sub_action = "default"},
				{ input = "action_three", start_time = 0.8, action = "action_three", sub_action = "default" },
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			additional_critical_strike_chance = 0.0,
			critical_strike = {
			},
			damage_window_start = 0.22,
			damage_window_end = 0.32,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_stop_kill_anim = "attack_hit_alt_effect",
			hit_armor_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit",
			
			
			impact_sound_event = "blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			charge_value = "heavy_attack",

			use_precision_sweep = true,
			
			damage_profile = "medium_blunt_smiter_1h",
			
			
			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.9, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			weapon_action_hand = "left",

			baked_sweep = {
				{ 0.18666666666666668, -0.0591888427734375, 0.40927600860595703, 0.23561716079711914, -0.64046800136566162, -0.08281843364238739, 0.12738323211669922, -0.75280505418777466 },
				{ 0.21444444444444444, -0.02547454833984375, 0.48994064331054688, 0.18538045883178711, -0.60437279939651489, -0.062409915030002594, 0.11327768117189407, -0.78613406419754028 },
				{ 0.24222222222222223, -0.0087060928344726563, 0.66646003723144531, 0.12330913543701172, -0.072376981377601624, -0.012792495079338551, 0.076272286474704742, -0.99437445402145386 },
				{ 0.27000000000000002, -0.02516937255859375, 0.73840808868408203, -0.20325040817260742, 0.45750680565834045, -0.0041527622379362583, 0.0043066153302788734, -0.88918602466583252 },
				{ 0.29777777777777781, -0.052074909210205078, 0.57862472534179688, -0.58517932891845703, 0.76699483394622803, -0.040371406823396683, 0.0057055647484958172, -0.64035665988922119 },
				{ 0.3255555555555556, -0.064316272735595703, 0.38061332702636719, -0.80137395858764648, 0.81765955686569214, -0.0622670017182827, 0.041196715086698532, -0.57084017992019653 },
				{ 0.35333333333333333, -0.066786289215087891, 0.27914810180664063, -0.882415771484375, 0.82547599077224731, -0.10890519618988037, 0.079944737255573273, -0.54803097248077393 },
			},
		},
		heavy_attack_left_charged = {
			uninterruptible = true,
			anim_event = "attack_swing_left_diagonal_last",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.20,
			anim_time_scale = time_mod *1.2,
			width_mod = 25,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.0,
				end_time = 0.2,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, action="action_one", sub_action = "default", release_required = "action_one_hold" }, 
				{ input="action_one_hold", start_time = 0.65, action="action_one", sub_action = "default", release_required = "action_one_hold" }, 
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.2, action="action_two", sub_action = "default"},
				{ input = "action_three", start_time = 0.8, action = "action_three", sub_action = "default" },
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension, remaining_time, weapon_extension )
				if weapon_extension then
					weapon_extension:set_custom_data("charge", 0)
					local inventory_extension = ScriptUnit.has_extension(attacker_unit, "inventory_system")
					if inventory_extension then
						

						local hammer_unit, book_unit = inventory_extension:get_all_weapon_unit()
						if book_unit then
							unit_set_flow_variable(book_unit, "current_charge", 0)
							unit_flow_event(book_unit, "lua_update_charge")
						end
					end
				end
				return input_extension:reset_release_input()
			end,
			
			
			
			
			
			
			additional_critical_strike_chance = 0.0,
			critical_strike = {
			},
			damage_window_start = 0.22,
			damage_window_end = 0.32,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_stop_kill_anim = "attack_hit_alt_effect",
			hit_armor_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit",
			
			
			impact_sound_event = "blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			charge_value = "heavy_attack",

			use_precision_sweep = true,
			
			damage_profile = "medium_blunt_smiter_1h", 
			impact_explosion_template = "hammer_book_charged_impact_explosion",
			
			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.9, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			weapon_action_hand = "left",

			baked_sweep = {
				{ 0.18666666666666668, -0.079469203948974609, 0.25583171844482422, 0.26187372207641602, -0.70946991443634033, -0.0070963511243462563, 0.068720422685146332, -0.70134127140045166 },
				{ 0.21444444444444444, -0.03188323974609375, 0.46170425415039063, 0.19278097152709961, -0.62145328521728516, -0.049866020679473877, 0.10334671288728714, -0.77500236034393311 },
				{ 0.24222222222222223, -0.0063757896423339844, 0.67455482482910156, 0.12076759338378906, -0.072808526456356049, -0.018726153299212456, 0.080378860235214233, -0.99392527341842651 },
				{ 0.27000000000000002, -0.023718833923339844, 0.752655029296875, -0.20697402954101563, 0.45308613777160645, -0.00066208903444930911, 0.0068558012135326862, -0.89144015312194824 },
				{ 0.29777777777777781, -0.052912712097167969, 0.57813549041748047, -0.58864974975585938, 0.76712328195571899, -0.04143320769071579, 0.0045376773923635483, -0.6401442289352417 },
				{ 0.3255555555555556, -0.064662933349609375, 0.37540435791015625, -0.80754852294921875, 0.81788474321365356, -0.063656844198703766, 0.042187001556158066, -0.57029175758361816 },
				{ 0.35333333333333333, -0.066819667816162109, 0.28040885925292969, -0.8823552131652832, 0.82540905475616455, -0.10832981765270233, 0.079376727342605591, -0.54832828044891357 },
			 },			
		},
		
		heavy_attack_stab_select = {
			kind = "action_selector",
			conditional_actions = {
				{
					sub_action = "heavy_attack_stab_charged",
					condition = function(talent_extension, buff_extension, weapon_extension)
						return weapon_extension and weapon_extension:get_custom_data("charge") >= 1
					end
				},
			},
			default_action = { sub_action = "heavy_attack_stab" },
			weapon_action_hand = "left",
		},
		heavy_attack_stab = {
			uninterruptible = true,
			anim_event = "attack_swing_stab",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.20,
			anim_time_scale = time_mod *1.2,
			width_mod = 25,
			
			range_mod = 1.2,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.0,
				end_time = 0.2,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.5, action="action_one", sub_action = "default_right", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.5, action="action_one", sub_action = "default_right", release_required = "action_one_hold" },
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.2, action="action_two", sub_action = "default"},
				{ input = "action_three", start_time = 0.8, action = "action_three", sub_action = "default" },
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			additional_critical_strike_chance = 0.0,
			critical_strike = {
			},



			damage_window_start = 0.2, 
			damage_window_end = 0.3,	
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_stop_kill_anim = "attack_hit_alt_effect",
			hit_armor_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit",
			

			baked_sweep = {
				{ 0.16666666666666667, -0.45802211761474609, -0.3986663818359375, -0.27550888061523438, 0.65248799324035645, -0.15112137794494629, -0.11255872994661331, -0.73399752378463745 },
				{ 0.15277777777777779, -0.46747589111328125, -0.470245361328125, -0.28101396560668945, 0.66012507677078247, -0.12407459318637848, 0.016141137108206749, -0.74066179990768433 },
				{ 0.18888888888888888, -0.43738079071044922, -0.27067947387695313, -0.26996612548828125, 0.65791290998458862, -0.089763395488262177, 0.028158161789178848, -0.74719494581222534 },
				{ 0.22499999999999998, -0.41812896728515625, -0.077301025390625, -0.21054267883300781, 0.65882444381713867, -0.087320737540721893, 0.029766051098704338, -0.74661868810653687 },
				{ 0.26111111111111107, -0.27868175506591797, 0.20484161376953125, -0.18161773681640625, 0.6558881402015686, -0.078577011823654175, 0.048993583768606186, -0.7491568922996521 },
				{ 0.29722222222222217, -0.16484546661376953, 0.22809219360351563, -0.182342529296875, 0.65861994028091431, -0.054336018860340118, 0.020860671997070313, -0.75022143125534058 },
				{ 0.33333333333333331, -0.17267227172851563, 0.2462921142578125, -0.18473052978515625, 0.66120189428329468, -0.057967778295278549, 0.024167764931917191, -0.74757462739944458 },
			},


			
			impact_sound_event = "blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			charge_value = "heavy_attack",

			use_precision_sweep = false,
			
			damage_profile = "medium_blunt_smiter_1h_priest",
			
			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.9, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			weapon_action_hand = "left",
		},
		heavy_attack_stab_charged = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_stab",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.20,
			anim_time_scale = time_mod *1.2,
			width_mod = 100, 
			
			range_mod = 1.2,
			kind = "lunge",
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.0,
				end_time = 0.2,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.5, action="action_one", sub_action = "default_right", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.5, action="action_one", sub_action = "default_right", release_required = "action_one_hold" },
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default"},
				{ input = "action_three", start_time = 0.8, action = "action_three", sub_action = "default" },
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension, remaining_time, weapon_extension )
				if weapon_extension then
					weapon_extension:set_custom_data("charge", 0)
					local inventory_extension = ScriptUnit.has_extension(attacker_unit, "inventory_system")
					if inventory_extension then
						
						
						local hammer_unit, book_unit = inventory_extension:get_all_weapon_unit()
						if book_unit then
							unit_set_flow_variable(book_unit, "current_charge", 0)
							unit_flow_event(book_unit, "lua_update_charge")
						end
					end
				end
				return input_extension:reset_release_input()
			end,
			
			
			
			
			
			
			additional_critical_strike_chance = 0.0,
			critical_strike = {
			},
			damage_window_start = 0.01, 
			damage_window_end = 0.30,	
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_stop_kill_anim = "attack_hit_alt_effect",
			hit_armor_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit",
			
			
			impact_sound_event = "blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			charge_value = "heavy_attack",

			use_precision_sweep = true,
			
			damage_profile = "medium_blunt_smiter_1h_thrust",

			lunge_settings = {
				initial_speed = 20,
				falloff_to_speed = 5,
				duration = 0.32,
			},
			
			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.9, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			weapon_action_hand = "left",
		},

		
		light_attack_01 = {
			anim_event = "attack_swing_right_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod *1.0,
			range_mod = 1.2,
			width_mod = 25,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.9,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.60, end_time = 1.25, action="action_one", sub_action = "default_right" }, 
				{ input="action_one_hold", start_time = 0.60, end_time = 1.25, action="action_one", sub_action = "default_right" }, 
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
				{ input = "action_three", start_time = 0.8, action = "action_three", sub_action = "default" },
			},
			damage_window_start = 0.35,
			damage_window_end = 0.45,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_stop_kill_anim = "attack_hit_alt_effect",
			hit_armor_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit",
			
			
			impact_sound_event = "blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			
			use_precision_sweep = false,

			hit_mass_count = TANK_HIT_MASS_COUNT,
			damage_profile = "light_blunt_smiter",
			additional_critical_strike_chance = 0.1,

			weapon_action_hand = "left",

			baked_sweep = {
				{ 0.31666666666666665, -0.11570930480957031, -0.073693275451660156, 0.36322164535522461, -0.57187491655349731, -0.029218003153800964, 0.048228397965431213, -0.81840056180953979 },
				{ 0.34444444444444444, -0.22611474990844727, 0.23102664947509766, 0.34440994262695313, -0.54721462726593018, 0.046530012041330338, 0.0062715411186218262, -0.8356744647026062 },
				{ 0.37222222222222223, -0.21840906143188477, 0.58488845825195313, 0.15191364288330078, -0.1594712883234024, 0.21928724646568298, 0.05635998398065567, -0.96088790893554688 },
				{ 0.40000000000000002, 0.010462284088134766, 0.86360645294189453, -0.073128700256347656, 0.40182808041572571, 0.2009086012840271, 0.14187653362751007, -0.88206636905670166 },
				{ 0.42777777777777776, 0.36040353775024414, 0.57665538787841797, -0.61615276336669922, 0.89348876476287842, 0.10863763093948364, 0.27648037672042847, -0.33680009841918945 },
				{ 0.45555555555555555, 0.51944112777709961, 0.20651340484619141, -0.65977716445922852, 0.86150366067886353, -0.23374411463737488, 0.42476889491081238, -0.15081968903541565 },
				{ 0.48333333333333334, 0.53693389892578125, 0.13503551483154297, -0.53268909454345703, 0.38553214073181152, -0.56169688701629639, 0.56677168607711792, -0.46328333020210266 },
			 },						
		},
		light_attack_01_pose = {
			anim_event = "attack_swing_right_diagonal_axe", 
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod *1.0,
			range_mod = 1.2,
			width_mod = 25,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.9,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.60, end_time = 1.25, action="action_one", sub_action = "default_right" }, 
				{ input="action_one_hold", start_time = 0.60, end_time = 1.25, action="action_one", sub_action = "default_right" }, 
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
				{ input = "action_three", start_time = 0.8, action = "action_three", sub_action = "default" },
			},
			damage_window_start = 0.35,
			damage_window_end = 0.45,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_stop_kill_anim = "attack_hit_alt_effect",
			hit_armor_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit",
			
			
			impact_sound_event = "blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			
			use_precision_sweep = false,

			hit_mass_count = TANK_HIT_MASS_COUNT,
			damage_profile = "light_blunt_smiter",
			additional_critical_strike_chance = 0.1,

			weapon_action_hand = "left",

			baked_sweep = {
				{ 0.31666666666666665, -0.10376310348510742, -0.080311775207519531, 0.39288663864135742, -0.53315353393554688, -0.037971258163452148, 0.054861754179000854, -0.84338349103927612 },
				{ 0.34444444444444444, -0.22058582305908203, 0.245452880859375, 0.36706638336181641, -0.49734169244766235, 0.035003297030925751, -0.0053285788744688034, -0.86683195829391479 },
				{ 0.37222222222222223, -0.21617841720581055, 0.61305713653564453, 0.16585779190063477, -0.086553938686847687, 0.20262879133224487, 0.057419750839471817, -0.97373151779174805 },
				{ 0.40000000000000002, 0.026367664337158203, 0.88326644897460938, -0.11625194549560547, 0.50009369850158691, 0.17477169632911682, 0.12509970366954803, -0.83887499570846558 },
				{ 0.42777777777777776, 0.35753393173217773, 0.58391857147216797, -0.61140012741088867, 0.88935363292694092, 0.11293110996484756, 0.27808693051338196, -0.34491205215454102 },
				{ 0.45555555555555555, 0.51763010025024414, 0.21194267272949219, -0.66231822967529297, 0.86991947889328003, -0.2180955708026886, 0.41781824827194214, -0.14526644349098206 },
				{ 0.48333333333333334, 0.53773975372314453, 0.13736057281494141, -0.53620815277099609, 0.40381035208702087, -0.55615115165710449, 0.56663548946380615, -0.45448580384254456 },
			 },			
		},
		
		light_attack_02 = {
			anim_event = "attack_swing_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod *1.0,
			range_mod = 1.2,
			width_mod = 25,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.1,
				
				external_multiplier = 1.3,
				end_time = 0.4,
				},
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.45,
				
				external_multiplier = 0.9,
				end_time = 0.9,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.60, end_time = 1.25, action="action_one", sub_action = "default_pose" }, 
				{ input="action_one_hold", start_time = 0.60, end_time = 1.25, action="action_one", sub_action = "default_pose" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input = "action_three", start_time = 0.8, action = "action_three", sub_action = "default" },
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.35, 
			damage_window_end = 0.45, 
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_stop_kill_anim = "attack_hit_alt_effect",
			hit_armor_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit",
			
			
			impact_sound_event = "blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			
			use_precision_sweep = false,
			additional_critical_strike_chance = 0.1,
			
			hit_mass_count = TANK_HIT_MASS_COUNT,
			damage_profile = "light_blunt_smiter",

			weapon_action_hand = "left",

			baked_sweep = {
				{ 0.31666666666666665, 0.30942535400390625, 0.13295459747314453, 0.11517333984375, -0.54726237058639526, -0.20885078608989716, 0.097247399389743805, -0.80462926626205444 },
				{ 0.34444444444444444, 0.30438613891601563, 0.21668243408203125, 0.1465611457824707, -0.5191306471824646, -0.23444026708602905, 0.03920411691069603, -0.82097756862640381 },
				{ 0.37222222222222223, 0.21972560882568359, 0.57208919525146484, 0.10151147842407227, -0.29929199814796448, -0.27659812569618225, 0.080342695116996765, -0.90964978933334351 },
				{ 0.40000000000000002, -0.0090351104736328125, 0.89687156677246094, -0.14126014709472656, 0.39332708716392517, -0.21393033862113953, -0.12971161305904388, -0.88470476865768433 },
				{ 0.42777777777777776, -0.39621639251708984, 0.75562763214111328, -0.58381271362304688, 0.71561306715011597, -0.19066835939884186, -0.35323673486709595, -0.57163578271865845 },
				{ 0.45555555555555555, -0.51242494583129883, 0.34449672698974609, -0.75217485427856445, 0.84852051734924316, -0.22365354001522064, -0.31375280022621155, -0.36269989609718323 },
				{ 0.48333333333333334, -0.46235322952270508, 0.23447322845458984, -0.69781875610351563, 0.81968098878860474, -0.25686350464820862, -0.3355814516544342, -0.38669022917747498 },
			 },			
		},
		
		push_attack = {
			anim_event = "attack_swing_up_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod *1.2,
			range_mod = 1.2,
			width_mod = 25,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.9,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.50, end_time = 1.25, action="action_one", sub_action = "default_right" },
				{ input="action_one_hold", start_time = 0.50, end_time = 1.25, action="action_one", sub_action = "default_right" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_three", start_time = 0.5, action="action_three", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			damage_window_start = 0.25,
			damage_window_end = 0.35,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			
			use_precision_sweep = false,
			
			hit_mass_count = TANK_HIT_MASS_COUNT,
			damage_profile = "light_blunt_tank",

			weapon_action_hand = "left",

			baked_sweep = {
				{ 0.21666666666666667, 0.42547130584716797, 0.12789440155029297, -0.37540197372436523, 0.47505161166191101, 0.63540506362915039, -0.42996299266815186, 0.43095043301582336 },
				{ 0.24444444444444444, 0.40695810317993164, 0.49071693420410156, -0.27706050872802734, -0.3839033842086792, -0.75997775793075562, 0.15331533551216125, -0.50154423713684082 },
				{ 0.2722222222222222, 0.071936130523681641, 0.79823780059814453, -0.090554714202880859, -0.075729072093963623, -0.77296340465545654, -0.25825059413909912, -0.57454264163970947 },
				{ 0.29999999999999999, -0.38588571548461914, 0.76593875885009766, 0.015996932983398438, -0.26552900671958923, 0.58563625812530518, 0.6328166127204895, 0.43135562539100647 },
				{ 0.32777777777777778, -0.67672824859619141, 0.44066810607910156, 0.059359073638916016, -0.41745930910110474, 0.2892824113368988, 0.82790070772171021, 0.23795756697654724 },
				{ 0.35555555555555551, -0.74363374710083008, 0.096768379211425781, -0.084253311157226563, -0.479866623878479, 0.15033198893070221, 0.81753277778625488, 0.28065729141235352 },
				{ 0.3833333333333333, -0.76028871536254883, -0.026683807373046875, -0.30356693267822266, -0.66278249025344849, 0.070308007299900055, 0.71566939353942871, 0.20879064500331879 },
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
				{ input="action_one", start_time = 0.3, action="action_one", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_one_hold", start_time = 0.32, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window= 0.0},
				{ input="action_one_hold", start_time = 0.3, end_time = 0.8, action = "action_one", sub_action = "push_attack", doubleclick_window= 0.0, hold_required = {"action_two_hold","action_one_hold"} },
				{ input="action_two_hold", start_time = 0.3, action="action_two", sub_action = "default", send_buffer = true},
				{ input = "action_three", start_time = 0.3, action = "action_three", sub_action = "default" },
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
			},
			push_radius = push_radius,
			push_angle = 100,
			outer_push_angle = 180,
			dedicated_target_range = 2,
			damage_window_start = 0.05,
			damage_window_end = 0.2,
			hit_effect = "melee_hit_hammers_1h",
			attack_template = "basic_sweep_push",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			chain_condition_func = function( attacker_unit, input_extension )
				local status_extension = ScriptUnit.extension( attacker_unit, "status_system" )

				return not status_extension:fatigued()
			end,
			
			damage_profile_inner = "medium_push",
			damage_profile_outer = "light_push",
			
			charge_value = "action_push",
			weapon_action_hand = "left",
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
	
	action_three = {
		default = {
			anim_event = "spell_pose",
			anim_end_event = "attack_finished_02",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			hold_input = "action_three_hold",
			minimum_hold_time = 0.4, 
			cooldown = 0.15,
			initial_charge_delay = 0.25,
			kind = "book_charge",
			charge_speed = base_charge_speed,
			weapon_action_hand = "left",
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.9,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.2, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window = 0.0},
				{ input="action_two_hold", start_time = 0.2, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.2, action="action_wield", sub_action = "default"},
			},
		},
	},
    action_inspect = ActionTemplates.action_inspect,
    action_wield = ActionTemplates.wield,
}

weapon_template.right_hand_unit = "units/weapons/player/wpn_wh_book_02/wpn_wh_book_02"
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.book.right
weapon_template.left_hand_unit = "units/weapons/player/wpn_empire_short_sword/wpn_empire_short_sword"
weapon_template.left_hand_attachment_node_linking = AttachmentNodeLinking.one_handed_melee_weapon.left
weapon_template.display_unit = "units/weapons/weapon_display/display_hammer_book"
weapon_template.wield_anim = "to_1h_hammer_book"

weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/1h_hammer_book"
weapon_template.buff_type = "MELEE_1H"
weapon_template.weapon_type = "MACE_1H"
weapon_template.max_fatigue_points = 6
weapon_template.dodge_count = 3
weapon_template.block_angle = 90
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.5
weapon_template.outer_block_fatigue_point_multiplier = 2
weapon_template.sound_event_block_within_arc = "weapon_foley_blunt_1h_block_wood"
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.2 },
	change_dodge_speed = { external_optional_multiplier = 1.2 },
}
weapon_template.custom_data = {
	charge = 0,
}


weapon_template.attack_meta_data = {
	tap_attack = {
		arc = 0,
	},
	hold_attack = {
		arc = 1,
	},
}
weapon_template.dominant_left = true 

weapon_template.aim_assist_settings = {
	base_multiplier = 0,
	no_aim_input_multiplier = 0,
	max_range = 5,
	effective_max_range = 4,
	vertical_only = true,
	breed_scalars = {
		skaven_storm_vermin = 1,
		skaven_slave = 1,  
		skaven_clan_rat = 1,
	},
}

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	3,
		[DamageTypes.CLEAVE] = 			0,
		[DamageTypes.SPEED] = 			3,
		[DamageTypes.STAGGER] = 		3,
		[DamageTypes.DAMAGE] = 			4,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	5,
		[DamageTypes.CLEAVE] = 			5,
		[DamageTypes.SPEED] = 			0,
		[DamageTypes.STAGGER] = 		5,
		[DamageTypes.DAMAGE] = 			4,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_fast_attacks",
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
 

weapon_template.wwise_dep_right_hand = { "wwise/one_handed_hammers" }



local one_handed_hammer_book_priest_preview = table.clone(weapon_template)
one_handed_hammer_book_priest_preview.left_hand_attachment_node_linking = AttachmentNodeLinking.book.left
one_handed_hammer_book_priest_preview.right_hand_attachment_node_linking = AttachmentNodeLinking.one_handed_melee_weapon.right

weapon_template.tooltip_special_action_description = "special_action_hammer_book"





return {
	["one_handed_hammer_book_priest_template"] = weapon_template,
	["one_handed_hammer_book_priest_preview_template"] = one_handed_hammer_book_priest_preview,
}
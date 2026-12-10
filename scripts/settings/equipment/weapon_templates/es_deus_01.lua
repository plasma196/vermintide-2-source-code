


local push_radius = 3.0
local time_mod = 0.8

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
				
				external_multiplier = 0.5,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_last"},
				{ input="action_one_release", start_time = 1, action="action_one", sub_action = "heavy_attack_stab", force_release_input = "action_one_hold" },
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_stab"},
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
				{ input="action_one_release", start_time = 1, action="action_one", sub_action = "heavy_attack_stab", force_release_input = "action_one_hold" },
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
			anim_time_scale = time_mod,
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
				{ input="action_two", start_time = 1, action="action_two", sub_action = "default", doubleclick_window = 0.0},
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			dedicated_target_range = 3.5,
			damage_window_start = 0.28,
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
			
			damage_profile = "medium_slashing_tank_es_01",
			
			invert_attack_direction = true,

			baked_sweep = {
				{ 0.2466666666666667, 0.84816741943359375, -0.10765933990478516, -0.20754414796829224, 0.48263940215110779, -0.52127581834793091, 0.46281129121780396, -0.53022307157516479 },
				{ 0.28277777777777779, 0.85855770111083984, 0.26488733291625977, -0.20527946949005127, 0.63195556402206421, -0.36937788128852844, 0.32199686765670776, -0.60042488574981689 },
				{ 0.31888888888888889, 0.60146808624267578, 0.73878335952758789, -0.15025246143341064, 0.69920659065246582, -0.13304929435253143, 0.16318976879119873, -0.68321090936660767 },
				{ 0.35499999999999998, -0.0148162841796875, 0.94039463996887207, -0.14732891321182251, 0.67357081174850464, 0.087628789246082306, -0.0059226141311228275, -0.73388594388961792 },
				{ 0.39111111111111108, -0.50912761688232422, 0.7216956615447998, -0.18042176961898804, 0.58203691244125366, 0.33827102184295654, -0.19743135571479797, -0.7126196026802063 },
				{ 0.42722222222222217, -0.75348186492919922, 0.41804385185241699, -0.25830858945846558, 0.40503209829330444, 0.55931824445724487, -0.40102019906044006, -0.6019095778465271 },
				{ 0.46333333333333332, 0.025651931762695313, 0.21631574630737305, -0.84956908226013184, 0.72784537076950073, -0.30124840140342712, -0.24588492512702942, -0.56482839584350586 },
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
			anim_time_scale = time_mod,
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
			damage_window_start = 0.3,
			damage_window_end = 0.38,
			
			dedicated_target_range = 2.5,
			hit_effect = "melee_hit_sword_1h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			
			damage_profile = "medium_slashing_tank_es_01",

			baked_sweep = {
				{ 0.26666666666666666, -0.21895790100097656, 0.11526107788085938, 0.15563392639160156, -0.69842678308486938, 0.22516123950481415, -0.1596071720123291, -0.66032415628433228 },
				{ 0.2911111111111111, -0.22590446472167969, 0.37268447875976563, 0.29427099227905273, -0.36037781834602356, 0.25068724155426025, -0.093102380633354187, -0.89365303516387939 },
				{ 0.31555555555555553, -0.089839935302734375, 0.82283687591552734, 0.15589356422424316, 0.19784392416477203, 0.15410447120666504, 0.0057567101903259754, -0.96802711486816406 },
				{ 0.33999999999999997, 0.11115264892578125, 0.91634464263916016, -0.26224637031555176, 0.58426117897033691, 0.12894073128700256, 0.072572961449623108, -0.79796385765075684 },
				{ 0.36444444444444446, 0.28578472137451172, 0.65758705139160156, -0.76467752456665039, 0.84944272041320801, 0.13708895444869995, 0.089290708303451538, -0.50167816877365112 },
				{ 0.3888888888888889, 0.40459251403808594, 0.34636735916137695, -0.90543341636657715, 0.91543614864349365, 0.17865405976772308, 0.10376108437776566, -0.345388263463974 },
				{ 0.41333333333333333, 0.38057422637939453, 0.36348295211791992, -0.8851473331451416, 0.90942567586898804, 0.14736054837703705, 0.094008304178714752, -0.37734892964363098 },
			 },			
		},
		heavy_attack_stab = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_stab",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod,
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
				
				external_multiplier = 2,
				end_time = 0.4,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.4,
				
				external_multiplier = 0.6,
				end_time = 0.6,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.55, end_time = 1.05, action="action_one", sub_action = "default", release_required = "action_one_hold", doubleclick_window = 0.0 },
				{ input="action_one_hold", start_time = 0.55, end_time = 1.05, action="action_one", sub_action = "default", release_required = "action_one_hold", doubleclick_window = 0.0 },
				{ input="action_one", start_time = 1.05, action="action_one", sub_action = "default", doubleclick_window = 0.0 },
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			chain_condition_func = function( attacker_unit, input_extension )
				input_extension:reset_release_input()
				return true
			end,
			damage_window_start = 0.25,
			damage_window_end = 0.33,
			
			dedicated_target_range = 2.75,
			hit_effect = "melee_hit_sword_1h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "stab_hit",
			no_damage_impact_sound_event = "stab_hit_armour",
			
			

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			
			damage_profile = "medium_stab_es_01",

			baked_sweep = {
				{ 0.21666666666666667, 0.37902069091796875, -1.4750046730041504, -0.062692105770111084, 0.22026298940181732, 0.65589934587478638, 0.64251285791397095, -0.32932907342910767 },
				{ 0.24111111111111111, 0.41851139068603516, -1.6096830368041992, -0.051622927188873291, 0.21957795321941376, 0.66127896308898926, 0.6347355842590332, -0.33407571911811829 },
				{ 0.26555555555555554, 0.47542953491210938, -1.2165961265563965, -0.033435404300689697, 0.22385178506374359, 0.66227561235427856, 0.62253868579864502, -0.35174861550331116 },
				{ 0.29000000000000004, 0.38170909881591797, 0.052495241165161133, -0.016184508800506592, 0.23339329659938812, 0.66757619380950928, 0.59854775667190552, -0.37631142139434814 },
				{ 0.31444444444444447, 0.24193668365478516, 0.54056024551391602, -0.013505697250366211, 0.24898973107337952, 0.65207767486572266, 0.60669320821762085, -0.380423903465271 },
				{ 0.33888888888888891, 0.19093990325927734, 0.73506689071655273, -0.035760343074798584, 0.26805764436721802, 0.65813666582107544, 0.58861356973648071, -0.38540297746658325 },
				{ 0.36333333333333334, 0.20786380767822266, 0.72527313232421875, -0.024480640888214111, 0.26417556405067444, 0.6487610936164856, 0.59359568357467651, -0.39618748426437378 },
			 },			
		},
		light_attack_left = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1,
			anim_time_scale = time_mod,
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
				
				external_multiplier = 1.1,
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
				{ input="action_one", start_time = 0.48, action="action_one", sub_action = "default_left_heavy", release_required = "action_one_hold"  },
				{ input="action_one_hold", start_time = 0.48, action="action_one", sub_action = "default_left_heavy", release_required = "action_one_hold"  },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			dedicated_target_range = 3.5,
			damage_window_start = 0.28,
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
			
			damage_profile = "medium_slashing_linesman_spear_es_01",
			
			invert_attack_direction = true,

			baked_sweep = {
				{ 0.2466666666666667, 0.84634113311767578, -0.11351704597473145, -0.20776182413101196, 0.47995457053184509, -0.52396637201309204, 0.46462851762771606, -0.52841562032699585 },
				{ 0.28277777777777779, 0.85886192321777344, 0.2627708911895752, -0.20511859655380249, 0.63103961944580078, -0.37021824717521667, 0.32286244630813599, -0.6004059910774231 },
				{ 0.31888888888888889, 0.59826850891113281, 0.74135303497314453, -0.14955240488052368, 0.69856363534927368, -0.13165333867073059, 0.1622193306684494, -0.68436920642852783 },
				{ 0.35499999999999998, 0.029001235961914063, 0.93591666221618652, -0.14559453725814819, 0.676491379737854, 0.066967226564884186, 0.0058189393021166325, -0.73337638378143311 },
				{ 0.39111111111111108, -0.51117229461669922, 0.71969199180603027, -0.18047976493835449, 0.58123540878295898, 0.33942112326622009, -0.19847822189331055, -0.71243607997894287 },
				{ 0.42722222222222217, -0.75056648254394531, 0.42374372482299805, -0.2585408091545105, 0.4119667112827301, 0.55276733636856079, -0.39824458956718445, -0.60508930683135986 },
				{ 0.46333333333333332, 0.02600860595703125, 0.22224807739257813, -0.84767341613769531, 0.72489327192306519, -0.29736155271530151, -0.24168810248374939, -0.57244455814361572 },
			 },			
		},
		light_attack_right = {
			uninterruptible = true,
			anim_event = "attack_swing_up",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			anim_time_scale = time_mod,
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
				
				external_multiplier = 1.1,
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
				{ input="action_one", start_time = 0.43, action="action_one", sub_action = "default_right", release_required = "action_one_hold" }, 
				{ input="action_one_hold", start_time = 0.43, action="action_one", sub_action = "default_right", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.05, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			chain_condition_func = function( attacker_unit, input_extension )
				input_extension:reset_release_input()
				return true
			end,
			damage_window_start = 0.33,
			damage_window_end = 0.47,
			
			dedicated_target_range = 2.5,
			hit_effect = "melee_hit_sword_1h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			
			damage_profile = "medium_slashing_linesman_spear_es_01",

			baked_sweep = {
				{ 0.29666666666666669, -0.60690212249755859, 0.40149974822998047, -0.3463141918182373, -0.52973490953445435, 0.62749505043029785, 0.13246557116508484, -0.5550529956817627 },
				{ 0.33111111111111113, -0.47780704498291016, 0.69170761108398438, -0.24823188781738281, 0.12731346487998962, 0.80416613817214966, 0.012413541786372662, -0.58047741651535034 },
				{ 0.36555555555555558, -0.075586318969726563, 0.96819734573364258, -0.064091205596923828, 0.57154619693756104, 0.3999144434928894, 0.10060828179121017, -0.7094232439994812 },
				{ 0.40000000000000002, 0.3022613525390625, 0.98359155654907227, 0.087299704551696777, 0.58383327722549438, 0.11313144862651825, 0.27361577749252319, -0.75595921277999878 },
				{ 0.43444444444444441, 0.65458774566650391, 0.80150008201599121, 0.20602226257324219, 0.54750329256057739, -0.092082597315311432, 0.32170698046684265, -0.76698476076126099 },
				{ 0.46888888888888891, 1.0476293563842773, 0.24525117874145508, 0.088316202163696289, 0.64042544364929199, -0.15314507484436035, 0.58560186624526978, -0.47272852063179016 },
				{ 0.5033333333333333, 0.94744110107421875, -0.23317933082580566, -0.054437160491943359, 0.62091827392578125, -0.32565093040466309, 0.55384832620620728, -0.44907012581825256 },
			 },			
		},
		light_attack_last = {
			anim_event = "attack_swing_stab",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.15,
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
				
				external_multiplier = 1.1,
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
			damage_window_start = 0.28,
			damage_window_end = 0.42,
			
			dedicated_target_range = 2.5,
			hit_effect = "melee_hit_hammers_2h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			
			damage_profile = "light_slash_stab_es_01",		

			baked_sweep = {
				{ 0.2466666666666667, 0.30456733703613281, 0.68665003776550293, -0.10605055093765259, 0.62904787063598633, 0.26737517118453979, 0.17677600681781769, -0.70820873975753784 },
				{ 0.28111111111111114, 0.15892314910888672, 0.85390090942382813, -0.10122615098953247, 0.64963728189468384, 0.18432587385177612, 0.11865314096212387, -0.72795391082763672 },
				{ 0.31555555555555559, 0.149261474609375, 0.86063194274902344, -0.097165346145629883, 0.65377324819564819, 0.17135392129421234, 0.099438033998012543, -0.73029482364654541 },
				{ 0.34999999999999998, 0.14928054809570313, 0.8605344295501709, -0.097268402576446533, 0.65072673559188843, 0.17911216616630554, 0.11024989932775497, -0.72960162162780762 },
				{ 0.38444444444444448, 0.14926052093505859, 0.86060214042663574, -0.097255110740661621, 0.64547181129455566, 0.18999792635440826, 0.1240837424993515, -0.7292943000793457 },
				{ 0.41888888888888887, 0.14850807189941406, 0.86201238632202148, -0.097986876964569092, 0.64206504821777344, 0.20294398069381714, 0.13239461183547974, -0.72734993696212769 },
				{ 0.45333333333333331, 0.14632606506347656, 0.86589670181274414, -0.10363471508026123, 0.6494554877281189, 0.1894325315952301, 0.10258472710847855, -0.72924578189849854 },
			 },			
		},
		light_attack_stab_postpush = {
			anim_event = "push_stab",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.15,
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
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.25,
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

			damage_profile = "light_slash_stab_es_01",
			attack_direction ="up",

			baked_sweep = {
				{ 0.21666666666666667, 0.27233505249023438, -1.4242901802062988, 0.47008109092712402, 0.36571961641311646, 0.68042498826980591, 0.54570209980010986, -0.3247770369052887 },
				{ 0.25277777777777777, 0.29923152923583984, -1.4806170463562012, 0.39337372779846191, 0.4074326753616333, 0.64286398887634277, 0.55691343545913696, -0.33252355456352234 },
				{ 0.28888888888888892, 0.495330810546875, -0.21086359024047852, 0.26223015785217285, 0.27958551049232483, 0.67757070064544678, 0.5497443675994873, -0.4006381630897522 },
				{ 0.32500000000000001, 0.18340682983398438, 0.7353363037109375, 0.10910534858703613, 0.28540259599685669, 0.68178278207778931, 0.56152075529098511, -0.3720378577709198 },
				{ 0.36111111111111116, 0.21943092346191406, 0.72979450225830078, 0.042621612548828125, 0.27759811282157898, 0.66599899530410767, 0.57517445087432861, -0.38543358445167542 },
				{ 0.39722222222222225, 0.22710704803466797, 0.71206808090209961, 0.036457300186157227, 0.27566498517990112, 0.66208344697952271, 0.5763586163520813, -0.39174607396125793 },
				{ 0.43333333333333335, 0.22180747985839844, 0.71292209625244141, 0.029264688491821289, 0.27351775765419006, 0.66375470161437988, 0.5748099684715271, -0.39269751310348511 },
			 },			
		},
		push = {
			anim_event = "attack_push",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 0.9,
			total_time = 0.4,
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
				{ input="action_one", start_time = 0.2, action="action_one", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_one_hold", start_time = 0.2, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window= 0.0},
				{ input="action_one_hold", start_time = 0.2, end_time = 0.8, action = "action_one", sub_action = "light_attack_stab_postpush", doubleclick_window= 0.0, hold_required = {"action_two_hold","action_one_hold"} },
				{ input="action_two_hold", start_time = 0.3, action="action_two", sub_action = "default", send_buffer = true},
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
				{ input="action_one", start_time = 0.2, action="action_one", sub_action = "push", hold_required = {"action_two_hold"}, doubleclick_window = 0.0},
				{ input="action_one", start_time = 0.2, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window = 0.0},
				{ input="action_three", start_time = 0.2, action="action_three", sub_action = "parry_stab"},
				{ input="action_wield", start_time = 0.2, action="action_wield", sub_action = "default"},
			},
			weapon_action_hand = "left",
		},
	},
	
	action_three = {
		default = {
			total_time = 0.0,
			kind = "dummy",
			allowed_chain_actions = {
			},
		},
		parry_stab = {
			anim_event = "parry_stab",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod,
			total_time = 1.0,
			kind = "sweep",
			keep_block = true,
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
				{ input="action_three", start_time = 0.5, action="action_three", sub_action = "parry_stab_02"},
				{ input="action_one", start_time = 0.7, action="action_one", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_two_hold", start_time = 0.65, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.18,
			damage_window_end = 0.38,
			
			dedicated_target_range = 2.5,
			hit_effect = "melee_hit_hammers_2h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			chain_condition_func = function( attacker_unit, input_extension )
				local status_extension = ScriptUnit.extension( attacker_unit, "status_system" )

				return not status_extension:fatigued()
			end,

			damage_profile = "light_slash_stab_es_01",

			use_precision_sweep = true,
			
			charge_value = "action_push",
			add_fatigue_on_hit = true,
			fatigue_cost = "action_stun_push",
			weapon_action_hand = "right",

			baked_sweep = {
				{ 0.14666666666666667, 0.39907169342041016, -1.061765193939209, 0.00053238868713378906, 0.26957789063453674, 0.67684167623519897, 0.64398401975631714, -0.23344726860523224 },
				{ 0.19111111111111112, 0.57697296142578125, -0.3908543586730957, 0.04037785530090332, 0.21972388029098511, 0.6910976767539978, 0.62309092283248901, -0.29302406311035156 },
				{ 0.23555555555555557, 0.24826908111572266, 0.6974635124206543, -0.017516374588012695, 0.27123057842254639, 0.63842642307281494, 0.59225153923034668, -0.40998014807701111 },
				{ 0.28000000000000003, 0.22136402130126953, 0.71274757385253906, -0.018104791641235352, 0.26309746503829956, 0.65029340982437134, 0.59277206659317017, -0.39562541246414185 },
				{ 0.32444444444444442, 0.21855735778808594, 0.71097612380981445, -0.020501852035522461, 0.25892305374145508, 0.6463744044303894, 0.59291332960128784, -0.40449085831642151 },
				{ 0.36888888888888893, 0.21461296081542969, 0.70621299743652344, -0.02724146842956543, 0.25401440262794495, 0.64335614442825317, 0.59325176477432251, -0.41185185313224792 },
				{ 0.41333333333333333, 0.21536636352539063, 0.70295286178588867, -0.032297849655151367, 0.25224423408508301, 0.64121758937835693, 0.59546512365341187, -0.41307878494262695 },
			},
		},
		parry_stab_02 = {
			anim_event = "parry_stab_02",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod,
			total_time = 1.0,
			kind = "sweep",
			keep_block = true,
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
					
					external_multiplier = 1.5,
					end_time = 0.40,
				},
				{
					buff_name = "planted_fast_decrease_movement",
					start_time = 0.40,
					
					external_multiplier = 0.4,
					end_time = 0.8,
				},
			},
			allowed_chain_actions = {
				{ input="action_three", start_time = 0.8, action="action_three", sub_action = "parry_stab"},
				{ input="action_one", start_time = 1.2, action="action_one", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_two_hold", start_time = 0.9, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.31,
			damage_window_end = 0.53,
			
			dedicated_target_range = 2.5,
			hit_effect = "melee_hit_hammers_2h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",

			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",

			chain_condition_func = function( attacker_unit, input_extension )
				local status_extension = ScriptUnit.extension( attacker_unit, "status_system" )

				return not status_extension:fatigued()
			end,

			damage_profile = "light_slash_stab_es_01",

			use_precision_sweep = true,

			charge_value = "action_push",
			add_fatigue_on_hit = true,
			fatigue_cost = "action_stun_push",
			weapon_action_hand = "right",

			baked_sweep = {
				{ 0.27666666666666667, 0.36040782928466797, -0.81924200057983398, 0.40488338470458984, 0.51281261444091797, 0.62824016809463501, 0.54518711566925049, -0.21238784492015839 },
				{ 0.32444444444444442, 0.43871402740478516, -0.23366546630859375, 0.22466254234313965, 0.4567553699016571, 0.57425671815872192, 0.6471295952796936, -0.20694683492183685 },
				{ 0.37222222222222223, 0.31446266174316406, 0.61592006683349609, 0.15463566780090332, 0.23103636503219604, 0.71563410758972168, 0.55351990461349487, -0.35791850090026855 },
				{ 0.42000000000000004, 0.31215667724609375, 0.58706808090209961, 0.15763163566589355, 0.2794119119644165, 0.69120192527770996, 0.52928739786148071, -0.40499848127365112 },
				{ 0.46777777777777779, 0.31439590454101563, 0.56703948974609375, 0.16568422317504883, 0.28122836351394653, 0.68583357334136963, 0.52784955501556396, -0.41462969779968262 },
				{ 0.51555555555555554, 0.31132316589355469, 0.56510734558105469, 0.16559123992919922, 0.28426572680473328, 0.68163377046585083, 0.52523559331893921, -0.42272442579269409 },
				{ 0.56333333333333335, 0.30489540100097656, 0.56625127792358398, 0.16609859466552734, 0.28221914172172546, 0.68046540021896362, 0.52490770816802979, -0.42636963725090027 },
			},
		},
	},
	
    action_inspect = ActionTemplates.action_inspect,
    action_wield = ActionTemplates.wield,
    action_instant_grenade_throw = ActionTemplates.instant_equip_grenade,
    action_instant_heal_self = ActionTemplates.instant_equip_and_heal_self,
    action_instant_heal_other = ActionTemplates.instant_equip_and_heal_other,
    action_instant_drink_potion = ActionTemplates.instant_equip_and_drink_potion,
    action_instant_equip_tome = ActionTemplates.instant_equip_tome,
    action_instant_equip_grimoire = ActionTemplates.instant_equip_grimoire,
    action_instant_equip_grenade = ActionTemplates.instant_equip_grenade_only,
    action_instant_equip_healing_draught = ActionTemplates.instant_equip_and_drink_healing_draught,
}

weapon_template.right_hand_unit = "units/weapons/player/wpn_es_deus_spear_01/wpn_es_deus_spear_01"
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.one_handed_melee_weapon.right
weapon_template.left_hand_unit = "units/weapons/player/wpn_empire_shield_02/wpn_emp_shield_02"
weapon_template.left_hand_attachment_node_linking = AttachmentNodeLinking.shield
weapon_template.display_unit = "units/weapons/weapon_display/display_shield_sword"
weapon_template.wield_anim = "to_es_deus_01"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/es_deus_01"
weapon_template.buff_type = "MELEE_1H"
weapon_template.weapon_type = "SWORD_1H_SHIELD"
weapon_template.max_fatigue_points = 10
weapon_template.dodge_count = 3
weapon_template.can_block_ranged_attacks = true
weapon_template.block_angle = 120
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.2
weapon_template.outer_block_fatigue_point_multiplier = 2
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
		[DamageTypes.ARMOR_PIERCING] = 	2,
		[DamageTypes.CLEAVE] = 			2,
		[DamageTypes.SPEED] = 			3,
		[DamageTypes.STAGGER] = 		1,
		[DamageTypes.DAMAGE] = 			3,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	4,
		[DamageTypes.CLEAVE] = 			4,
		[DamageTypes.SPEED] = 			2,
		[DamageTypes.STAGGER] = 		2,
		[DamageTypes.DAMAGE] = 			4,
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

weapon_template.tooltip_special_action_description = "special_action_spear_and_shield_deus"


weapon_template.wwise_dep_right_hand = { "wwise/es_deus_01" }

return { ["es_deus_01_template"] = weapon_template }




local push_radius = 2

local time_mod = 1.0

local weapon_template = {}
weapon_template.actions = {
	action_one = {
		default = {
			anim_event = "attack_swing_charge_down",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			anim_time_scale = time_mod * 1.2,
			kind = "melee_start",
			attack_hold_input = "action_one_hold",
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.85,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left"},
				
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				
				{ auto_chain=true, start_time = 0.5, action="action_one", sub_action = "default_charge", send_buffer = true},
			},
			stop_action_on_leave_for_bot = true, 
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_charge = {
			uninterruptible = true,
			anim_event = "attack_swing_charge_down",
			looping_anim = true,
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "melee_start",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.85,
				end_time = 0.2,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.2,
				
				external_multiplier = 1.1,
				end_time = 0.3,
				},
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.75,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.3, end_time = 0.5, action="action_one", sub_action = "heavy_attack"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, action="action_one", sub_action = "default_charge", send_buffer = true},
				{ auto_chain=true, start_time = 0.5, action="action_one", sub_action = "heavy_attack"},
			},
			stop_action_on_leave_for_bot = true, 
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_charge_2 = {
			uninterruptible = true,
			anim_event = "attack_swing_charge",
			anim_event_3p = "attack_swing_charge_left",
			looping_anim = true,
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "melee_start",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.85,
				end_time = 0.2,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.2,
				
				external_multiplier = 1.1,
				end_time = 0.3,
				},
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.75,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0, end_time = 0.5, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, action="action_one", sub_action = "default_charge_2", send_buffer = true},
				{ auto_chain=true, start_time = 0.5, action="action_one", sub_action = "heavy_attack"},
			},
			stop_action_on_leave_for_bot = true, 
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_right = {
			anim_event = "attack_swing_charge_down",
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
				
				external_multiplier = 0.75,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_last"},
				
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				
				{ auto_chain=true, start_time = 0.5, action="action_one", sub_action = "default_charge", send_buffer = true},
			},
			stop_action_on_leave_for_bot = true, 
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_left = {
			anim_event = "attack_swing_charge",
			anim_event_3p = "attack_swing_charge_left",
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
				
				external_multiplier = 0.85,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right"},
				
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				
				{ auto_chain=true, start_time = 0.5, action="action_one", sub_action = "default_charge_2", send_buffer = true},
			},
			stop_action_on_leave_for_bot = true, 
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_last = {
			anim_event = "attack_swing_charge_down",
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
				
				external_multiplier = 0.85,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_down"},
				
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				
				{ auto_chain=true, start_time = 0.5, action="action_one", sub_action = "default_charge", send_buffer = true},
			},
			stop_action_on_leave_for_bot = true, 
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		
		heavy_attack = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_down",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.20,
			anim_time_scale = time_mod * 1.2,
			range_mod = 1.4,
			width_mod = 25,
			sweep_z_offset = 0.35,
			weapon_up_offset_mod = 0.15,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.5,
				end_time = 0.3,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.75,
				end_time = 0.4,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.5, action="action_one", sub_action = "default_left", release_required = "action_one" },
				{ input="action_one_hold", start_time = 0.5, action="action_one", sub_action = "default_left" },
				
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
				
				

			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			additional_critical_strike_chance = 0.0,
			critical_strike = {
			},
			damage_window_start = 0.37,
			damage_window_end = 0.53,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			
			
			
			impact_sound_event = "flail_hit",
			

			no_damage_impact_sound_event = "flail_hit_armour",
			
			
			
			
			hit_effect = "melee_hit_hammers_1h",

			use_precision_sweep = true,
			
			
			damage_profile = "heavy_blunt_smiter_burn",
			impact_explosion_template = "flaming_flail_impact_heavy",
			
			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.6, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			baked_sweep = {
				{ 0.33666666666666667, 0.20036125183105469, 0.3142247200012207, 0.22526800632476807, -0.26186010241508484, -0.090073652565479279, 0.73631012439727783, -0.61738431453704834 },
				{ 0.37444444444444447, 0.19239270687103271, 0.50256252288818359, 0.13360702991485596, 0.003331267274916172, 0.14534913003444672, 0.70358514785766602, -0.69557929039001465 },
				{ 0.41222222222222221, 0.18182814121246338, 0.59093093872070313, -0.094366133213043213, 0.27489340305328369, 0.35499554872512817, 0.56171715259552002, -0.6948997974395752 },
				{ 0.45000000000000001, 0.13275754451751709, 0.5699009895324707, -0.36012887954711914, 0.43740352988243103, 0.49335092306137085, 0.42917841672897339, -0.61732417345046997 },
				{ 0.48777777777777775, 0.054928779602050781, 0.46858692169189453, -0.59571051597595215, 0.53372454643249512, 0.56823629140853882, 0.33922132849693298, -0.52647393941879272 },
				{ 0.52555555555555555, 0.033014059066772461, 0.32981109619140625, -0.67758369445800781, 0.61531811952590942, 0.55964523553848267, 0.30446112155914307, -0.46420276165008545 },
				{ 0.56333333333333335, 0.053676486015319824, 0.20493650436401367, -0.70526993274688721, 0.6876680850982666, 0.51105469465255737, 0.29222425818443298, -0.42490071058273315 },
			 },			
		},
		
		heavy_attack_left = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.20,
			anim_time_scale = time_mod * 1.2,
			range_mod = 1.4,
			width_mod = 25,
			sweep_z_offset = 0.35,
			weapon_up_offset_mod = 0.15,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.3,
				end_time = 0.3,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.75,
				end_time = 0.4,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, action="action_one", sub_action = "default_last", release_required = "action_one" },
				{ input="action_one_hold", start_time = 0.6, action="action_one", sub_action = "default" },
				
				{ input="action_two_hold", start_time = 0.6, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.6, action="action_wield", sub_action = "default"},
				
				

			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			additional_critical_strike_chance = 0.0,
			critical_strike = {
			},
			damage_window_start = 0.37,
			damage_window_end = 0.53,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "flail_hit",
			

			no_damage_impact_sound_event = "flail_hit_armour",
			
			
			hit_mass_count = TANK_HIT_MASS_COUNT,
			
			hit_effect = "melee_hit_hammers_1h",

			use_precision_sweep = false,
			ignore_armour_hit = true,
			
			damage_profile = "medium_blunt_tank_spiked",
			
			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.6, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			baked_sweep = {
				{ 0.33666666666666667, 0.59343540668487549, 0.35158538818359375, -0.19920104742050171, 0.48889654874801636, 0.68413430452346802, -0.28952056169509888, 0.45729464292526245 },
				{ 0.37444444444444447, 0.48178577423095703, 0.51076412200927734, -0.19904357194900513, 0.35380327701568604, 0.80197298526763916, -0.24210679531097412, 0.41598910093307495 },
				{ 0.41222222222222221, 0.30588483810424805, 0.64988040924072266, -0.14515787363052368, -0.064522705972194672, -0.79938423633575439, -0.056507054716348648, -0.59466695785522461 },
				{ 0.45000000000000001, -0.027243971824645996, 0.67139244079589844, -0.086449325084686279, 0.44589534401893616, -0.47287604212760925, -0.55382537841796875, -0.52042561769485474 },
				{ 0.48777777777777775, -0.32162356376647949, 0.50954771041870117, -0.075338423252105713, -0.56677454710006714, 0.29799824953079224, 0.70888036489486694, 0.29572349786758423 },
				{ 0.52555555555555555, -0.41769242286682129, 0.33588981628417969, -0.16812938451766968, -0.57733368873596191, 0.20573882758617401, 0.76852786540985107, 0.18363624811172485 },
				{ 0.56333333333333335, -0.4053800106048584, 0.25864696502685547, -0.26854902505874634, -0.46228417754173279, 0.018210995942354202, 0.84832942485809326, 0.25748586654663086 },
			 },			
		},
		
		light_attack_left = {
			uninterruptible = true,
			anim_event = "attack_swing_left",
			anim_event_3p = "attack_swing_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod * 1.1,
			range_mod = 1.25,
			width_mod = 25,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.75,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, end_time = 1.25, action="action_one", sub_action = "default_left" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.25, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.65, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},

			},
			damage_window_start = 0.4,
			damage_window_end = 0.48,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "flail_hit",
			no_damage_impact_sound_event = "flail_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			
			use_precision_sweep = false,
			ignore_armour_hit = false,
			
			damage_profile = "light_blunt_tank_spiked",

			baked_sweep = {
				{ 0.3666666666666667, 0.47981142997741699, 0.47006464004516602, -0.046043157577514648, -0.55585682392120361, -0.57905560731887817, 0.31172886490821838, -0.50847125053405762 },
				{ 0.39111111111111113, 0.40986776351928711, 0.56631231307983398, -0.051638960838317871, -0.39785739779472351, -0.69203829765319824, 0.25009122490882874, -0.54794806241989136 },
				{ 0.41555555555555557, 0.25109124183654785, 0.6872563362121582, -0.063557863235473633, 0.069159857928752899, -0.68340224027633667, -0.06505218893289566, -0.72384148836135864 },
				{ 0.44, 0.065675020217895508, 0.69951581954956055, -0.10612630844116211, 0.45606696605682373, -0.43822771310806274, -0.36684930324554443, -0.68218845129013062 },
				{ 0.46444444444444444, -0.17164134979248047, 0.63235664367675781, -0.17357915639877319, 0.57299751043319702, -0.23883660137653351, -0.55643069744110107, -0.55228227376937866 },
				{ 0.48888888888888887, -0.34316492080688477, 0.50444507598876953, -0.24791920185089111, -0.63678574562072754, 0.1574709415435791, 0.6488005518913269, 0.38570022583007813 },
				{ 0.51333333333333331, -0.41746211051940918, 0.38133716583251953, -0.30679851770401001, -0.66646099090576172, 0.12820281088352203, 0.68379491567611694, 0.26798951625823975 },
			 },			
		},
		
		light_attack_right = {
			uninterruptible = true,
			anim_event = "attack_swing_right_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod * 1.1,
			range_mod = 1.25,
			width_mod = 25,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.75,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, end_time = 1.25, action="action_one", sub_action = "default_right" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.25, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.65, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},

			},
			damage_window_start = 0.44,
			damage_window_end = 0.54,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "flail_hit",
			no_damage_impact_sound_event = "flail_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			
			use_precision_sweep = false,
			ignore_armour_hit = false,
			
			damage_profile = "light_blunt_tank_spiked",

			baked_sweep = {
				{ 0.40666666666666668, -0.11615449190139771, 0.51144742965698242, 0.0061680078506469727, -0.51126188039779663, 0.32419601082801819, -0.10372503846883774, -0.78914469480514526 },
				{ 0.43444444444444447, 0.013343274593353271, 0.59260463714599609, -0.078048825263977051, -0.19105306267738342, 0.40927731990814209, 0.12696784734725952, -0.88310247659683228 },
				{ 0.46222222222222226, 0.19506281614303589, 0.64206504821777344, -0.17725515365600586, 0.22837372124195099, 0.4446215033531189, 0.33082643151283264, -0.80044430494308472 },
				{ 0.48999999999999999, 0.41138201951980591, 0.67480707168579102, -0.30202209949493408, 0.49297568202018738, 0.44966521859169006, 0.43126615881919861, -0.6072772741317749 },
				{ 0.51777777777777778, 0.70373350381851196, 0.49568080902099609, -0.44947147369384766, 0.5991939902305603, 0.44561231136322021, 0.51842421293258667, -0.41669261455535889 },
				{ 0.54555555555555557, 0.80621629953384399, 0.31230258941650391, -0.55223405361175537, 0.61142712831497192, 0.41662248969078064, 0.54548442363739014, -0.39373764395713806 },
				{ 0.57333333333333336, 0.77635985612869263, 0.18298959732055664, -0.56015276908874512, 0.6296619176864624, 0.43385377526283264, 0.57075828313827515, -0.29921865463256836 },
			 },			
		},
		
		light_attack_last = {
			uninterruptible = true,
			anim_event = "attack_swing_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod * 1.2,
			range_mod = 1.3,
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
				
				external_multiplier = 0.75,
				end_time = 0.6,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.62, end_time = 1.25, action="action_one", sub_action = "default_last" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.25, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.6, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},

			},
			damage_window_start = 0.40,
			damage_window_end = 0.52,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "flail_hit",
			no_damage_impact_sound_event = "flail_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",

			use_precision_sweep = false,
			ignore_armour_hit = true,
			
			damage_profile = "light_blunt_smiter",

			baked_sweep = {
				{ 0.3666666666666667, 0.39472782611846924, 0.45877361297607422, 0.047976434230804443, -0.34273985028266907, -0.27957761287689209, 0.34119850397109985, -0.82942712306976318 },
				{ 0.39777777777777779, 0.25529921054840088, 0.65722942352294922, 0.0022404789924621582, -0.14357858896255493, -0.36528053879737854, 0.13973361253738403, -0.90908187627792358 },
				{ 0.42888888888888893, 0.12776052951812744, 0.7022395133972168, -0.068085253238677979, 0.24466276168823242, -0.41664814949035645, -0.20018208026885986, -0.85233306884765625 },
				{ 0.46000000000000002, -0.13782501220703125, 0.6720738410949707, -0.1845247745513916, 0.56329083442687988, -0.27236080169677734, -0.35858187079429626, -0.69277846813201904 },
				{ 0.49111111111111111, -0.37377452850341797, 0.50157308578491211, -0.34119820594787598, 0.7448960542678833, -0.14136491715908051, -0.38529029488563538, -0.52602005004882813 },
				{ 0.52222222222222225, -0.45017886161804199, 0.33867454528808594, -0.38745081424713135, 0.761974036693573, -0.070089332759380341, -0.50611704587936401, -0.39790534973144531 },
				{ 0.55333333333333334, -0.088167309761047363, 0.31908559799194336, -0.70483911037445068, 0.72305124998092651, 0.078424230217933655, -0.25684678554534912, -0.6364559531211853 },
			 },			
		},
		
		light_attack_down = {
			uninterruptible = true,
			anim_event = "attack_swing_down_right",
			anim_event_3p = "attack_swing_right_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod * 1.05,
			range_mod = 1.3,
			width_mod = 25,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.75,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, end_time = 1.25, action="action_one", sub_action = "default" },
				
				{ input="action_two_hold", start_time = 0.0, end_time = 0.25, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.6, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},

			},
			damage_window_start = 0.31,
			damage_window_end = 0.40,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "flail_hit",
			no_damage_impact_sound_event = "flail_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",

			use_precision_sweep = false,
			ignore_armour_hit = true,
			
			damage_profile = "light_blunt_smiter",
			
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 

			baked_sweep = {
				{ 0.27666666666666667, -0.14925605058670044, 0.28020238876342773, 0.15280520915985107, -0.61453157663345337, 0.2519301176071167, -0.35006821155548096, -0.6605561375617981 },
				{ 0.30277777777777781, -0.11703318357467651, 0.32506799697875977, 0.18586242198944092, -0.55171209573745728, 0.34288638830184937, -0.2156672477722168, -0.72906124591827393 },
				{ 0.3288888888888889, -0.047709763050079346, 0.37939691543579102, 0.16532707214355469, -0.31620335578918457, 0.24195113778114319, 0.064403735101222992, -0.91505587100982666 },
				{ 0.35499999999999998, 0.055893346667289734, 0.52882289886474609, 0.055939197540283203, 0.22510288655757904, 0.077381685376167297, 0.079959124326705933, -0.96796035766601563 },
				{ 0.38111111111111112, 0.075977131724357605, 0.59257602691650391, -0.18381202220916748, 0.65774637460708618, 0.029662735760211945, -0.023562047630548477, -0.75228631496429443 },
				{ 0.40722222222222226, 0.11020354926586151, 0.58714580535888672, -0.33477503061294556, 0.76929128170013428, 0.067317597568035126, -0.013777857646346092, -0.63519251346588135 },
				{ 0.43333333333333335, 0.16953045129776001, 0.51234674453735352, -0.47719788551330566, 0.83752316236495972, 0.10566578060388565, 2.4905344616854563e-05, -0.53608733415603638 },
			 },			
		},
		
		light_attack_bopp = {
			uninterruptible = true,
			anim_event = "attack_swing_right",
			anim_event_3p = "attack_swing_right_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod * 1.25,
			range_mod = 1.25,
			width_mod = 25,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.75,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, end_time = 1.25, action="action_one", sub_action = "default_right", release_required = "action_two_hold" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.55, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},

			},
			
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			damage_window_start = 0.30,
			damage_window_end = 0.45,
			
			hit_mass_count = TANK_HIT_MASS_COUNT,
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "flail_hit",
			no_damage_impact_sound_event = "flail_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",

			use_precision_sweep = false,
			ignore_armour_hit = true,
			
			damage_profile = "light_blunt_tank_spiked",

			baked_sweep = {
				{ 0.26666666666666666, -0.44726693630218506, 0.44989919662475586, -0.081702947616577148, -0.65160453319549561, 0.51853483915328979, -0.23248617351055145, -0.50247710943222046 },
				{ 0.30277777777777776, -0.32564449310302734, 0.55618429183959961, -0.062235057353973389, -0.483003169298172, 0.45651587843894958, -0.25717887282371521, -0.70154130458831787 },
				{ 0.33888888888888891, -0.12919414043426514, 0.63206672668457031, -0.088241159915924072, -0.04501090943813324, 0.49420458078384399, -0.047915525734424591, -0.86685639619827271 },
				{ 0.375, 0.10169577598571777, 0.65866947174072266, -0.12721759080886841, 0.45703628659248352, 0.41029608249664307, 0.27217742800712585, -0.74073916673660278 },
				{ 0.41111111111111109, 0.40008795261383057, 0.66254949569702148, -0.19522947072982788, 0.64200067520141602, 0.31559509038925171, 0.49753597378730774, -0.49060451984405518 },
				{ 0.44722222222222224, 0.75982916355133057, 0.53836345672607422, -0.31140810251235962, 0.80672287940979004, 0.23413693904876709, 0.53983408212661743, -0.054380796849727631 },
				{ 0.48333333333333334, 0.92264628410339355, 0.24729824066162109, -0.35108107328414917, 0.78001922369003296, -0.12272604554891586, 0.41686585545539856, 0.45025691390037537 },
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
				{ input="action_one", start_time = 0.3, action="action_one", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_one_hold", start_time = 0.3, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window= 0.0},
				{ input="action_one_hold", start_time = 0.3, end_time = 0.8, action = "action_one", sub_action = "light_attack_bopp", doubleclick_window= 0.0, hold_required = {"action_two_hold","action_one_hold"} },
				{ input="action_two_hold", start_time = 0.3, action="action_two", sub_action = "default", send_buffer = true},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},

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
				
				external_multiplier = 0.8,
				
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
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.flail
weapon_template.display_unit = "units/weapons/weapon_display/display_1h_flail"
weapon_template.wield_anim = "to_1h_flail"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/1h_flail"
weapon_template.buff_type = "MELEE_1H"
weapon_template.weapon_type = "FLAIL_1H"
weapon_template.max_fatigue_points = 6
weapon_template.dodge_count = 4
weapon_template.block_angle = 90
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.5
weapon_template.outer_block_fatigue_point_multiplier = 2
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.15 },
	change_dodge_speed = { external_optional_multiplier = 1.15 },
}

weapon_template.attack_meta_data = {
	tap_attack = {
		arc = 1,
	},
	hold_attack = {
		arc = 1,
		attack_chain = {
			start_action_name = "action_one", start_sub_action_name = "default",
			transitions = {
				action_one = {
					default = 				{ wanted_action_name = "action_one", wanted_sub_action_name = "default_charge", bot_wait_input = "hold_attack", bot_wanted_input = "hold_attack" },
					default_charge = 		{ wanted_action_name = "action_one", wanted_sub_action_name = "heavy_attack",  bot_wait_input = "hold_attack", bot_wanted_input = nil },
					default_charge_2 = 		{ wanted_action_name = "action_one", wanted_sub_action_name = "heavy_attack_left", bot_wait_input = "hold_attack", bot_wanted_input = nil },
					default_right = 		{ wanted_action_name = "action_one", wanted_sub_action_name = "default_charge", bot_wait_input = "hold_attack", bot_wanted_input = "hold_attack" },
					default_left = 			{ wanted_action_name = "action_one", wanted_sub_action_name = "default_charge_2", bot_wait_input = "hold_attack", bot_wanted_input = "hold_attack" },
					default_last = 			{ wanted_action_name = "action_one", wanted_sub_action_name = "default_charge",  bot_wait_input = "hold_attack", bot_wanted_input = "hold_attack" },
					heavy_attack = 			{ wanted_action_name = "action_one", wanted_sub_action_name = "default_left", bot_wait_input = nil, bot_wanted_input = "hold_attack" },
					heavy_attack_left = 	{ wanted_action_name = "action_one", wanted_sub_action_name = "default", bot_wait_input = nil, bot_wanted_input = "hold_attack" },
					light_attack_left = 	{ wanted_action_name = "action_one", wanted_sub_action_name = "default_left", bot_wait_input = nil, bot_wanted_input = "tap_attack" },
					light_attack_right = 	{ wanted_action_name = "action_one", wanted_sub_action_name = "default_right", bot_wait_input = nil, bot_wanted_input = "tap_attack" },
					light_attack_last = 	{ wanted_action_name = "action_one", wanted_sub_action_name = "default_last", bot_wait_input = nil, bot_wanted_input = "tap_attack" },
					light_attack_down = 	{ wanted_action_name = "action_one", wanted_sub_action_name = "default", bot_wait_input = nil, bot_wanted_input = "tap_attack" },
					light_attack_bopp = 	nil, 
					push = 					nil, 
				},
				action_two = {
					default = 				nil, 
				},
			},
		},
	},
}
WeaponUtils.add_bot_meta_data_chain_actions(weapon_template.actions, weapon_template.attack_meta_data.hold_attack.attack_chain.transitions)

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
		[DamageTypes.CLEAVE] = 			2,
		[DamageTypes.SPEED] = 			3,
		[DamageTypes.STAGGER] = 		3,
		[DamageTypes.DAMAGE] = 			5,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	3,
		[DamageTypes.CLEAVE] = 			6,
		[DamageTypes.SPEED] = 			1,
		[DamageTypes.STAGGER] = 		5,
		[DamageTypes.DAMAGE] = 			5,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_ignore_shields",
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
		sub_action_name = "heavy_attack",
	},
}

















weapon_template.wwise_dep_right_hand = { "wwise/flail" }





return { ["one_handed_flails_flaming_template"] = weapon_template }



local push_radius = 2.5
local time_mod = 1.0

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
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.75,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_01"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.2, end_time = 0.5, action="action_one", sub_action = "default_charge", send_buffer = true},
				{ auto_chain=true, start_time = 0.5, action="action_one", sub_action = "default_charge", send_buffer = true},
			},
			blocking_charge = true,
			blocking_charge_start_time = 0.3,

			stop_action_on_leave_for_bot = true, 
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_02 = {
			anim_event = "attack_swing_charge",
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
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_02"},
				
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 0.8, action="action_one", sub_action = "default_charge_2", send_buffer = true},
				{ auto_chain=true, start_time = 0.8, action="action_one", sub_action = "default_charge_2", send_buffer = true},
			},
			blocking_charge = true,
			blocking_charge_start_time = 0.3,

			stop_action_on_leave_for_bot = true, 
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_02_pose = { 
			anim_event = "attack_swing_charge_pose",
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
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_02_pose"},
				
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 0.8, action="action_one", sub_action = "default_charge_2", send_buffer = true},
				{ auto_chain=true, start_time = 0.8, action="action_one", sub_action = "default_charge_2", send_buffer = true},
			},
			blocking_charge = true,
			blocking_charge_start_time = 0.3,

			stop_action_on_leave_for_bot = true, 
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_03 = {
			anim_event = "attack_swing_charge",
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
				
				external_multiplier = 0.65,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_03"},
				
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				
				{ auto_chain=true, start_time = 0.5, action="action_one", sub_action = "default_charge", send_buffer = true},
			},
			blocking_charge = true,
			blocking_charge_start_time = 0.3,

			stop_action_on_leave_for_bot = true, 
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_03_pose = {
			anim_event = "attack_swing_charge_down_pose",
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
				
				external_multiplier = 0.65,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_03"},
				
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				
				{ auto_chain=true, start_time = 0.5, action="action_one", sub_action = "default_charge", send_buffer = true},
			},
			blocking_charge = true,
			blocking_charge_start_time = 0.3,

			stop_action_on_leave_for_bot = true, 
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_04 = {
			anim_event = "attack_swing_charge",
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
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_04"},
				
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				
				{ auto_chain=true, start_time = 0.5, action="action_one", sub_action = "default_charge", send_buffer = true},
			},
			blocking_charge = true,
			blocking_charge_start_time = 0.3,

			stop_action_on_leave_for_bot = true, 
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_05 = {
			anim_event = "attack_swing_charge_pose",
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
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_05"}, 
				
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				
				{ auto_chain=true, start_time = 0.5, action="action_one", sub_action = "default_charge", send_buffer = true},
			},
			blocking_charge = true,
			blocking_charge_start_time = 0.3,

			stop_action_on_leave_for_bot = true, 
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_06 = {
			anim_event = "attack_swing_charge_pose",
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
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_05"},
				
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
			anim_event = "attack_swing_charge",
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
				start_time = 0,
				
				external_multiplier = 0.6,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.3, end_time = 0.83, action="action_one", sub_action = "heavy_attack"}, 
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, action="action_one", sub_action = "default_charge", send_buffer = true},
				{ auto_chain=true, start_time = 0.5, action="action_one", sub_action = "heavy_attack"},
			},
			chain_block_charge = true,
			blocking_charge = true,
			blocking_charge_start_time = 0.0,

			stop_action_on_leave_for_bot = true, 
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_charge_2 = {
			uninterruptible = true,
			anim_event = "attack_swing_charge",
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
				start_time = 0,
				
				external_multiplier = 0.6,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.3, end_time = 0.83, action="action_one", sub_action = "heavy_attack_02"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, action="action_one", sub_action = "default_charge_2", send_buffer = true},
				{ auto_chain=true, start_time = 0.5, action="action_one", sub_action = "heavy_attack_02"},
			},
			chain_block_charge = true,
			blocking_charge = true,
			blocking_charge_start_time = 0.0,

			stop_action_on_leave_for_bot = true, 
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},

		
		heavy_attack = {
			uninterruptible = true,
			anim_event = "attack_swing_left",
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
				
				external_multiplier = 0.65,
				end_time = 0.4,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, action="action_one", sub_action = "default_02", release_required = "action_one" },
				{ input="action_one_hold", start_time = 0.6, action="action_one", sub_action = "default_02" }, 
				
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
				{ 0.33666666666666667, 0.53666400909423828, 0.35484790802001953, -0.031698226928710938, -0.68146777153015137, -0.39010003209114075, 0.31511625647544861, -0.53303408622741699 },
				{ 0.37444444444444447, 0.4519047737121582, 0.51191329956054688, -0.049774169921875, -0.49719130992889404, -0.63490760326385498, 0.29758045077323914, -0.51101750135421753 },
				{ 0.41222222222222221, 0.26745033264160156, 0.68263626098632813, -0.060638904571533203, 0.022290857508778572, -0.69799262285232544, -0.031055264174938202, -0.71508389711380005 },
				{ 0.45000000000000001, 0.000774383544921875, 0.68317985534667969, -0.14993476867675781, 0.6020323634147644, -0.18538042902946472, -0.26469358801841736, -0.73015648126602173 },
				{ 0.48777777777777775, -0.3128962516784668, 0.51680278778076172, -0.23901462554931641, 0.48210284113883972, 0.31052684783935547, -0.34312999248504639, -0.74391645193099976 },
				{ 0.52555555555555555, -0.40457487106323242, 0.36989688873291016, -0.17605733871459961, -0.093052737414836884, 0.48018983006477356, -0.36076438426971436, -0.79410833120346069 },
				{ 0.56333333333333335, -0.41285419464111328, 0.30479145050048828, -0.12338447570800781, -0.39273202419281006, 0.45203697681427002, -0.37481927871704102, -0.70776742696762085 },
			},
		},
		
		heavy_attack_02 = {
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
				
				external_multiplier = 0.65,
				end_time = 0.4,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, action="action_one", sub_action = "default", release_required = "action_one" },
				{ input="action_one_hold", start_time = 1, action="action_one", sub_action = "default" }, 
				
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
				{ 0.33666666666666667, 0.58575582504272461, 0.36496448516845703, -0.20184516906738281, 0.47974914312362671, 0.69529616832733154, -0.28670492768287659, 0.45188966393470764 },
				{ 0.37444444444444447, 0.47572565078735352, 0.51736640930175781, -0.19837045669555664, 0.3466726541519165, 0.8053814172744751, -0.23978686332702637, 0.4167506992816925 },
				{ 0.41222222222222221, 0.27654743194580078, 0.66040611267089844, -0.13576459884643555, 0.00036763725802302361, -0.77948057651519775, -0.12866504490375519, -0.61307036876678467 },
				{ 0.45000000000000001, -0.050869464874267578, 0.66721820831298828, -0.089224338531494141, 0.46263113617897034, -0.45483767986297607, -0.56847882270812988, -0.50589233636856079 },
				{ 0.48777777777777775, -0.33177423477172852, 0.49251365661621094, -0.072312355041503906, -0.56843686103820801, 0.28890028595924377, 0.71560770273208618, 0.2851698100566864 },
				{ 0.52555555555555555, -0.37174224853515625, 0.33532524108886719, 0.013843059539794922, -0.39883998036384583, -0.0063249273225665092, 0.82111054658889771, 0.40824532508850098 },
				{ 0.56333333333333335, -0.36765718460083008, 0.24660491943359375, 0.003047943115234375, 0.028459047898650169, 0.13006591796875, -0.83908677101135254, -0.52745276689529419 },
			},
		},



		
		light_attack_01 = {
			uninterruptible = true,
			anim_event = "attack_swing_down",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod * 1.0,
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
				{ input="action_one", start_time = 0.65, end_time = 1.25, action="action_one", sub_action = "default_02_pose" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.25, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.65, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.41,
			damage_window_end = 0.5,
			
			dedicated_target_range = 2,
			
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "flail_hit",
			no_damage_impact_sound_event = "flail_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			
			use_precision_sweep = false,
			ignore_armour_hit = false,

			hit_mass_count = TANK_HIT_MASS_COUNT,
			
			damage_profile = "light_blunt_smiter",

			baked_sweep = {
				{ 0.37666666666666665, 0.23894548416137695, 0.21222519874572754, 0.34151732921600342, -0.68738269805908203, -0.13602195680141449, 0.11680406332015991, -0.70381808280944824 },
				{ 0.40277777777777779, 0.16224288940429688, 0.37315797805786133, 0.24979329109191895, -0.38668736815452576, -0.10826466977596283, 0.072776772081851959, -0.9129377007484436 },
				{ 0.42888888888888888, 0.061926841735839844, 0.57187867164611816, -0.0051079988479614258, 0.35098671913146973, -0.054818633943796158, 0.024785352870821953, -0.93444579839706421 },
				{ 0.45499999999999996, 0.018807411193847656, 0.6778409481048584, -0.10299134254455566, 0.5416378378868103, -0.097284846007823944, -0.081034936010837555, -0.83102190494537354 },
				{ 0.4811111111111111, -0.024775028228759766, 0.72143936157226563, -0.1816946268081665, 0.70927602052688599, -0.11655500531196594, -0.12091414630413055, -0.68463295698165894 },
				{ 0.50722222222222224, -0.059308052062988281, 0.67209839820861816, -0.3445974588394165, 0.80676102638244629, -0.16680203378200531, -0.17879965901374817, -0.53790760040283203 },
				{ 0.53333333333333333, -0.080548286437988281, 0.4939887523651123, -0.49194753170013428, 0.9333154559135437, -0.074433580040931702, -0.14326538145542145, -0.32071313261985779 },
			 },					
		},
		
		light_attack_02 = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_down",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod * 1.0,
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
				{ input="action_one", start_time = 0.6, end_time = 1.25, action="action_one", sub_action = "default_03" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.25, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.65, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.33,
			damage_window_end = 0.385,
			
			dedicated_target_range = 2,
			
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "flail_hit",
			no_damage_impact_sound_event = "flail_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			
			use_precision_sweep = false,
			ignore_armour_hit = false,
			
			hit_mass_count = TANK_HIT_MASS_COUNT,
			
			damage_profile = "light_blunt_smiter",

			baked_sweep = {
				{ 0.29666666666666669, 0.033555507659912109, 0.10280895233154297, 0.22991418838500977, -0.46957048773765564, 0.25029459595680237, -0.011761178262531757, -0.84659194946289063 },
				{ 0.31694444444444447, 0.02043914794921875, 0.25978469848632813, 0.16224813461303711, -0.1443558931350708, 0.19207935035228729, -0.063070863485336304, -0.96865320205688477 },
				{ 0.33722222222222226, 0.0094709396362304688, 0.41488552093505859, 0.071355342864990234, 0.15874621272087097, 0.12515576183795929, -0.072437189519405365, -0.97667217254638672 },
				{ 0.35750000000000004, 0.027981758117675781, 0.54331111907958984, -0.058223724365234375, 0.45153874158859253, 0.085698775947093964, -0.007504297886043787, -0.88809472322463989 },
				{ 0.37777777777777777, 0.063800811767578125, 0.58496189117431641, -0.20378208160400391, 0.65441519021987915, 0.044679153710603714, 0.011298775672912598, -0.75472962856292725 },
				{ 0.39805555555555555, 0.10107612609863281, 0.58849239349365234, -0.31317377090454102, 0.76213151216506958, 0.02862810343503952, 0.0092931864783167839, -0.64672225713729858 },
				{ 0.41833333333333333, 0.14588737487792969, 0.55064964294433594, -0.41988039016723633, 0.8106924295425415, 0.073486365377902985, 0.0047207111492753029, -0.58082294464111328 },
			},
		},
				
		light_attack_02_pose = { 
			uninterruptible = true,
			anim_event = "attack_swing_down_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod * 1.0,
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
				{ input="action_one", start_time = 0.6, end_time = 1.25, action="action_one", sub_action = "default_03" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.25, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.65, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.33,
			damage_window_end = 0.38,
			
			dedicated_target_range = 2,
			
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "flail_hit",
			no_damage_impact_sound_event = "flail_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			
			use_precision_sweep = false,
			ignore_armour_hit = false,
			
			hit_mass_count = TANK_HIT_MASS_COUNT,
			
			damage_profile = "light_blunt_smiter",

			baked_sweep = {
				{ 0.29666666666666669, -0.12061262130737305, 0.34008693695068359, 0.22171163558959961, 0.78383290767669678, -0.29397439956665039, -0.22935852408409119, 0.49656793475151062 },
				{ 0.31611111111111112, -0.069831371307373047, 0.34344100952148438, 0.20415830612182617, -0.73383653163909912, 0.17125777900218964, 0.1614229679107666, -0.63725775480270386 },
				{ 0.33555555555555555, -0.017726421356201172, 0.41699123382568359, 0.17451190948486328, -0.50943565368652344, 0.11997205018997192, 0.15845324099063873, -0.8372422456741333 },
				{ 0.35499999999999998, 0.050306797027587891, 0.64673805236816406, 0.012068271636962891, 0.24467271566390991, 0.094166658818721771, 0.099868997931480408, -0.95984065532684326 },
				{ 0.37444444444444447, 0.088606357574462891, 0.70898818969726563, -0.166351318359375, 0.63378351926803589, 0.055801145732402802, 0.052420306950807571, -0.76971215009689331 },
				{ 0.3938888888888889, 0.10411357879638672, 0.68665981292724609, -0.29429721832275391, 0.76992326974868774, 0.089255750179290771, 0.013032275252044201, -0.63172924518585205 },
				{ 0.41333333333333333, 0.13582324981689453, 0.60931110382080078, -0.40013504028320313, 0.81800103187561035, 0.11418500542640686, -0.00089594960445538163, -0.56376874446868896 },
			},

		},
		
		light_attack_03 = {
			uninterruptible = true,
			anim_event = "attack_slam",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.75,
			anim_time_scale = time_mod * 1.0,
			range_mod = 1.3,
			width_mod = 25,
			kind = "shield_slam",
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
				{ input="action_one", start_time = 0.7, end_time = 1.25, action="action_one", sub_action = "default_04" }, 
				{ input="action_one", start_time = 0.75, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.25, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.6, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},

			first_person_hit_anim = "attack_hit",
			hit_stop_anim = "attack_hit",

			push_radius = 2.5,
			dedicated_target_range = 3.5,
			forward_offset = 0.75,
			damage_window_start = 0.38,
			damage_window_end = 0.44,
			hit_effect = "melee_hit_hammers_2h",
			
			
			impact_sound_event = "shield_hit",
			no_damage_impact_sound_event = "shield_hit_armour",
			armor_impact_sound_event = "shield_hit_armour",
			
			damage_profile_target = "shield_slam_target",
			damage_profile = "priest_shield_slam_shotgun",
			damage_profile_aoe =  "priest_shield_slam_shotgun_aoe",
			
			

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			attack_direction ="up",
			hit_time = 0.39,
			charge_value = "light_attack",
		},
		
		light_attack_04 = {
			uninterruptible = true,
			anim_event = "attack_swing_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod * 1,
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
				{ input="action_one", start_time = 0.6, end_time = 1.25, action="action_one", sub_action = "default_05" },
				
				{ input="action_two_hold", start_time = 0.0, end_time = 0.25, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.6, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.2,
			damage_window_end = 0.32,
			
			dedicated_target_range = 2,
			
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "flail_hit",
			no_damage_impact_sound_event = "flail_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",

			use_precision_sweep = false,
			ignore_armour_hit = true,

			damage_profile = "light_blunt_tank_spiked",
			
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 

			baked_sweep = {
				{ 0.16666666666666669, 0.43832588195800781, 0.37354779243469238, 0.082048416137695313, -0.43965050578117371, -0.28634795546531677, 0.3703770637512207, -0.76650714874267578 },
				{ 0.1977777777777778, 0.30236434936523438, 0.61249756813049316, 0.019199371337890625, -0.21484962105751038, -0.33358773589134216, 0.21528135240077972, -0.8923075795173645 },
				{ 0.22888888888888889, 0.16655063629150391, 0.69701027870178223, -0.046684980392456055, 0.091348059475421906, -0.41408494114875793, -0.085447408258914948, -0.90160298347473145 },
				{ 0.26000000000000001, -0.012232780456542969, 0.70468640327453613, -0.13560581207275391, 0.49314150214195251, -0.33560198545455933, -0.32515788078308105, -0.73379504680633545 },
				{ 0.2911111111111111, -0.30653858184814453, 0.57587409019470215, -0.27493667602539063, 0.67243838310241699, -0.18083341419696808, -0.39945551753044128, -0.59628951549530029 },
				{ 0.32222222222222219, -0.43374347686767578, 0.35874009132385254, -0.37563610076904297, 0.78993183374404907, -0.088417269289493561, -0.44233304262161255, -0.41536912322044373 },
				{ 0.35333333333333333, -0.43936920166015625, 0.1839137077331543, -0.41546201705932617, 0.79316455125808716, -0.053000841289758682, -0.54114866256713867, -0.27429759502410889 },
			 },			
		},
		
		light_attack_05 = {
			uninterruptible = true,
			anim_event = "attack_swing_right_diagonal",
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
				{ input="action_one", start_time = 0.6, end_time = 1.25, action="action_one", sub_action = "default_03_pose" },
				
				{ input="action_two_hold", start_time = 0.0, end_time = 0.25, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.6, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.41,
			damage_window_end = 0.53,
			
			dedicated_target_range = 2,
			
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "flail_hit",
			no_damage_impact_sound_event = "flail_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",

			use_precision_sweep = false,
			ignore_armour_hit = true,
			
			damage_profile = "light_blunt_tank_spiked",
			
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 


			baked_sweep = {
				{ 0.37666666666666665, -0.27403879165649414, 0.32637310028076172, 0.1433250904083252, -0.73279261589050293, 0.16298285126686096, -0.23196567595005035, -0.61858183145523071 },
				{ 0.40777777777777779, -0.13631033897399902, 0.53625869750976563, 0.076586723327636719, -0.46791833639144897, 0.29869776964187622, -0.062072664499282837, -0.8294450044631958 },
				{ 0.43888888888888888, 0.023806333541870117, 0.63383150100708008, -0.063165187835693359, -0.076461173593997955, 0.41787701845169067, 0.1954636424779892, -0.88392674922943115 },
				{ 0.46999999999999997, 0.21611118316650391, 0.66244745254516602, -0.16703176498413086, 0.26356378197669983, 0.44139358401298523, 0.37020325660705566, -0.77372831106185913 },
				{ 0.50111111111111106, 0.51248717308044434, 0.53960371017456055, -0.3502800464630127, 0.55201280117034912, 0.45804238319396973, 0.47450399398803711, -0.51022088527679443 },
				{ 0.53222222222222226, 0.67651176452636719, 0.30941963195800781, -0.45557308197021484, 0.60636407136917114, 0.42945027351379395, 0.5405232310295105, -0.3946259617805481 },
				{ 0.56333333333333335, 0.69964289665222168, 0.17830276489257813, -0.50583982467651367, 0.63057154417037964, 0.40185844898223877, 0.55529105663299561, -0.36406204104423523 },
			 },			
		},

		
		light_attack_05_removed_shield_slam = {  
			uninterruptible = true,
			anim_event = "attack_slam",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1,
			anim_time_scale = time_mod * 1.0,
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
				{ input="action_one", start_time = 0.3, end_time = 1.25, action="action_one", sub_action = "default_06" },
				{ input="action_one", start_time = 0.75, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.25, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.6, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.40,
			damage_window_end = 0.52,
			
			dedicated_target_range = 2,
			
			hit_stop_anim = "attack_hit",
			
			impact_sound_event = "flail_hit",
			no_damage_impact_sound_event = "flail_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",

			use_precision_sweep = false,
			ignore_armour_hit = true,
			
			damage_profile = "light_blunt_smiter", 
		},


		
		light_attack_bopp = {
			uninterruptible = true,
			anim_event = "attack_swing_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,

			total_time = 1.20,
			anim_time_scale = time_mod * 1.1,
			range_mod = 1.25,
			width_mod = 25,
			sweep_z_offset = 0.35,
			weapon_up_offset_mod = 0.15,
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
				{ input="action_one", start_time = 0.7, action="action_one", sub_action = "default_03", release_required = "action_one" },
				{ input="action_one_hold", start_time = 0.7, action="action_one", sub_action = "default_03" }, 
				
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
			
			dedicated_target_range = 2,
			
			hit_stop_anim = "attack_hit",
			


			
			impact_sound_event = "flail_hit",
			

			no_damage_impact_sound_event = "flail_hit_armour",
			
			
			hit_mass_count = TANK_HIT_MASS_COUNT,
			
			hit_effect = "melee_hit_hammers_1h",

			use_precision_sweep = false,
			ignore_armour_hit = false,
			


			damage_profile = "light_blunt_tank_spiked",
			
			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.6, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			baked_sweep = {
				{ 0.33666666666666667, 0.53685665130615234, 0.35440635681152344, -0.031664371490478516, -0.68184030055999756, -0.38931703567504883, 0.31507125496864319, -0.53315681219100952 },
				{ 0.37444444444444447, 0.45256805419921875, 0.510986328125, -0.049673557281494141, -0.49856433272361755, -0.63378489017486572, 0.29797965288162231, -0.5108410120010376 },
				{ 0.41222222222222221, 0.26185846328735352, 0.68488407135009766, -0.061333656311035156, 0.039018351584672928, -0.69310849905014038, -0.042865674942731857, -0.71849894523620605 },
				{ 0.45000000000000001, -0.0094127655029296875, 0.67973613739013672, -0.15539789199829102, 0.61267518997192383, -0.15797433257102966, -0.25375062227249146, -0.73163098096847534 },
				{ 0.48777777777777775, -0.31234979629516602, 0.5172882080078125, -0.23891067504882813, 0.48325252532958984, 0.30961564183235168, -0.34278848767280579, -0.74370777606964111 },
				{ 0.52555555555555555, -0.40404224395751953, 0.37212657928466797, -0.17800140380859375, -0.081093132495880127, 0.47944080829620361, -0.3608209490776062, -0.79584461450576782 },
				{ 0.56333333333333335, -0.41286277770996094, 0.30420494079589844, -0.12292003631591797, -0.39500010013580322, 0.45141458511352539, -0.3750385046005249, -0.70678567886352539 },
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
		},
	},

    action_inspect = ActionTemplates.action_inspect,
    action_wield = ActionTemplates.wield,
}

weapon_template.right_hand_unit = "units/weapons/player/wpn_empire_short_sword/wpn_empire_short_sword"
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.flail
weapon_template.left_hand_unit = "units/weapons/player/wpn_empire_shield_01_t1/wpn_emp_shield_01_t1"
weapon_template.left_hand_attachment_node_linking = AttachmentNodeLinking.shield
weapon_template.display_unit = "units/weapons/weapon_display/display_shield_hammer"
weapon_template.wield_anim = "to_1h_flail_shield"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/1h_flail_shield"
weapon_template.buff_type = "MELEE_1H"
weapon_template.weapon_type = "FLAIL_1H"
weapon_template.shield_block = true
weapon_template.max_fatigue_points = 8
weapon_template.dodge_count = 3
weapon_template.can_block_ranged_attacks = true
weapon_template.block_angle = 180
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.2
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
		arc = 2,
		attack_chain = {
			start_action_name = "action_one", start_sub_action_name = "default",
			transitions = {
				action_one = {
					default               = { wanted_action_name = "action_one", wanted_sub_action_name = "default_charge", bot_wait_input = "hold_attack", bot_wanted_input = "hold_attack" },
					default_02            = { wanted_action_name = "action_one", wanted_sub_action_name = "default_charge_2", bot_wait_input = "hold_attack", bot_wanted_input = "hold_attack" },
					default_02_pose       = { wanted_action_name = "action_one", wanted_sub_action_name = "default_charge_2", bot_wait_input = "hold_attack", bot_wanted_input = "hold_attack" },
					default_03            = { wanted_action_name = "action_one", wanted_sub_action_name = "default_charge", bot_wait_input = "hold_attack", bot_wanted_input = "hold_attack" },
					default_03_pose       = { wanted_action_name = "action_one", wanted_sub_action_name = "default_charge", bot_wait_input = "hold_attack", bot_wanted_input = "hold_attack" },
					default_04            = { wanted_action_name = "action_one", wanted_sub_action_name = "default_charge", bot_wait_input = "hold_attack", bot_wanted_input = "hold_attack" },
					default_05            = { wanted_action_name = "action_one", wanted_sub_action_name = "default_charge", bot_wait_input = "hold_attack", bot_wanted_input = "hold_attack" },
					default_charge        = { wanted_action_name = "action_one", wanted_sub_action_name = "heavy_attack", bot_wait_input = "hold_attack", bot_wanted_input = nil },
					default_charge_2      = { wanted_action_name = "action_one", wanted_sub_action_name = "heavy_attack_02", bot_wait_input = "hold_attack", bot_wanted_input = nil },
					heavy_attack          = { wanted_action_name = "action_one", wanted_sub_action_name = "default_02", bot_wait_input = nil, bot_wanted_input = "hold_attack" },
					heavy_attack_02       = { wanted_action_name = "action_one", wanted_sub_action_name = "default", bot_wait_input = nil, bot_wanted_input = "hold_attack" },
					light_attack_01       = { wanted_action_name = "action_one", wanted_sub_action_name = "default_02_pose", bot_wait_input = nil, bot_wanted_input = "tap_attack" },
					light_attack_02       = { wanted_action_name = "action_one", wanted_sub_action_name = "default_03", bot_wait_input = nil, bot_wanted_input = "tap_attack" },
					light_attack_02_pose  = { wanted_action_name = "action_one", wanted_sub_action_name = "default_03", bot_wait_input = nil, bot_wanted_input = "tap_attack" },
					light_attack_03       = { wanted_action_name = "action_one", wanted_sub_action_name = "default_04", bot_wait_input = nil, bot_wanted_input = "tap_attack" },
					light_attack_04       = { wanted_action_name = "action_one", wanted_sub_action_name = "default_05", bot_wait_input = nil, bot_wanted_input = "tap_attack" },
					light_attack_05       = { wanted_action_name = "action_one", wanted_sub_action_name = "default_03_pose", bot_wait_input = nil, bot_wanted_input = "tap_attack" },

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

weapon_template.tooltip_keywords = {
	"weapon_keyword_ignore_shields",
	"weapon_keyword_wide_sweeps",
	"weapon_keyword_crowd_control",
}

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	2,
		[DamageTypes.CLEAVE] = 			4,
		[DamageTypes.SPEED] = 			3,
		[DamageTypes.STAGGER] = 		3,
		[DamageTypes.DAMAGE] = 			4,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	4,
		[DamageTypes.CLEAVE] = 			5,
		[DamageTypes.SPEED] = 			1,
		[DamageTypes.STAGGER] = 		5,
		[DamageTypes.DAMAGE] = 			4,
	}
}

weapon_template.tooltip_compare = {
	light = {
		action_name = "action_one",
		sub_action_name = "light_attack_01",
	},
	heavy = {
		action_name = "action_one",
		sub_action_name = "heavy_attack",
	},
}

weapon_template.weapon_sway_settings = {
	camera_look_sensitivity = 1,
	look_sensitivity = 0.5,
	sway_range = 1.0,
	lerp_speed = 6,						
	
	recenter_acc = 30,
	recetner_dampening = 1,
	recenter_max_vel = 30,
}

















weapon_template.wwise_dep_right_hand = { "wwise/flail" }





return { ["one_handed_flail_shield_template"] = weapon_template }
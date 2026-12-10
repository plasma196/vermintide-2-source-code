


local push_radius = 2.5
local time_mod = 0.9

local weapon_mode_normal = nil
local weapon_mode_charged = 1

local weapon_template = {}
weapon_template.actions = {
	action_one = {
		default = {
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
				{ input="action_one_release", start_time = 0.0, end_time = 0.35, action="action_one", sub_action = "light_attack_01"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_01"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default", release_required = "action_two_hold"},
				
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="weapon_reload", start_time = 0.0, action="weapon_reload", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.5, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_01"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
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
				
				external_multiplier = 0.5,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.25, action="action_one", sub_action = "light_attack_02"},
				{ input="action_one_release", start_time = 0.45, action="action_one", sub_action = "heavy_attack_02"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				
				{ input="weapon_reload", start_time = 0.0, action="weapon_reload", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.5, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.6, action="action_one", sub_action = "heavy_attack_02"},
			},
		},
		default_03 = {
			anim_event = "attack_swing_charge_right_down",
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
				{ input="action_one_release", start_time = 0.0, end_time = 0.25, action="action_one", sub_action = "light_attack_03"},
				{ input="action_one_release", start_time = 0.35, action="action_one", sub_action = "heavy_attack_03"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default", release_required = "action_two_hold"},
				
				{ input="weapon_reload", start_time = 0.0, action="weapon_reload", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.5, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.8, action="action_one", sub_action = "heavy_attack_03"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
		},

		
		heavy_attack_01 = {
			uninterruptible = true,
			anim_event = "attack_swing_up", 
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			
			kind = "sweep",
			range_mod = 1.30,
			width_mod = 30,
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
				{ input="action_one", start_time = 0.65, end_time = 1.2, action="action_one", sub_action = "default_02", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.2, action="action_one", sub_action = "default" },
				{ input="weapon_reload", start_time = 0.0, action="weapon_reload", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.7, action="action_two", sub_action = "default_from_out_of_screen"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
				{ input = "action_three", start_time = 0.85, action = "action_three", sub_action = "default_from_offscreen"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			
			damage_window_start = 0.3,
			damage_window_end = 0.5,
			push_radius = 3.0,
			hit_effect = "melee_hit_hammers_2h",
			first_person_hit_anim = "hit_left_shake",
			hit_stop_anim = "attack_hit",
			
			dedicated_target_range = 3.0,

			additional_critical_strike_chance = 0.1,
			
			use_precision_sweep = false,
			
			hit_mass_count = TANK_HIT_MASS_COUNT,
			slide_armour_hit = true,
			
			damage_profile = "priest_hammer_heavy_blunt_tank_upper",
			
			
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			charge_value = "heavy_attack",


			baked_sweep = {
				{ 0.26666666666666666, -0.227996826171875, 0.48102951049804688, -0.18421483039855957, -0.51527953147888184, 0.56459254026412964, -0.49024450778961182, -0.41878712177276611 },
				{ 0.31111111111111112, -0.17911630868911743, 0.52664470672607422, -0.14414525032043457, -0.46356204152107239, 0.65247815847396851, -0.37728443741798401, -0.46587446331977844 },
				{ 0.35555555555555557, 0.038689136505126953, 0.51630115509033203, -0.044394493103027344, -0.27671027183532715, 0.82573860883712769, -0.13055975735187531, -0.47385796904563904 },
				{ 0.40000000000000002, 0.22304153442382813, 0.40731525421142578, 0.021411299705505371, -0.033538445830345154, 0.88203847408294678, 0.13093544542789459, -0.45137485861778259 },
				{ 0.44444444444444442, 0.31200700998306274, 0.19499778747558594, -0.0023535490036010742, 0.16989113390445709, 0.67946112155914307, 0.62254661321640015, -0.34914952516555786 },
				{ 0.48888888888888893, 0.33029642701148987, -0.18982219696044922, -0.076736927032470703, 0.20367428660392761, 0.44477233290672302, 0.86168229579925537, 0.13490006327629089 },
				{ 0.53333333333333333, 0.36456915736198425, -0.25805282592773438, -0.10302913188934326, 0.20852272212505341, 0.39923229813575745, 0.85510498285293579, 0.25676319003105164 },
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
			range_mod = 1.30,
			width_mod = 30,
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
				{ input="action_one", start_time = 0.65, end_time = 1.35, action="action_one", sub_action = "default_03", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.35, action="action_one", sub_action = "default", release_required = "action_one_hold" },
				
				{ input="weapon_reload", start_time = 0.0, action="weapon_reload", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.7, action="action_two", sub_action = "default_from_out_of_screen"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
				{ input = "action_three", start_time = 0.75, action = "action_three", sub_action = "default_from_offscreen"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			critical_strike = {
			},
			
			
			damage_window_start = 0.35,
			damage_window_end = 0.5,
			push_radius = 3.0,
			hit_effect = "melee_hit_hammers_2h",
			first_person_hit_anim = "hit_right_shake",
			hit_stop_anim = "attack_hit",
			
			dedicated_target_range = 3.0,

			additional_critical_strike_chance = 0.0,
			
			use_precision_sweep = false,
			
			hit_mass_count = TANK_HIT_MASS_COUNT,
			slide_armour_hit = true,
			
			damage_profile = "heavy_blunt_tank",
			
			
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			charge_value = "heavy_attack",

			baked_sweep = {
				{ 0.31666666666666665, 0.16953390836715698, 0.48927116394042969, -0.035489082336425781, -0.15414656698703766, 0.80411368608474731, -0.076978109776973724, -0.56895905733108521 },
				{ 0.35277777777777775, 0.27152395248413086, 0.43785381317138672, -0.035530447959899902, 0.011030995287001133, 0.74080860614776611, 0.20654411613941193, -0.63907784223556519 },
				{ 0.3888888888888889, 0.30726960301399231, 0.48340320587158203, -0.12812924385070801, 0.37091851234436035, 0.55419987440109253, 0.4425201416015625, -0.59954804182052612 },
				{ 0.42499999999999999, 0.30422177910804749, 0.18708324432373047, -0.14750158786773682, 0.58082151412963867, 0.26610198616981506, 0.71847879886627197, -0.27499881386756897 },
				{ 0.46111111111111114, 0.26906412839889526, 0.047733306884765625, -0.1531757116317749, 0.65043514966964722, 0.22474586963653564, 0.71083277463912964, -0.14539672434329987 },
				{ 0.49722222222222223, 0.26559820771217346, -0.084679603576660156, -0.1732635498046875, 0.77144742012023926, 0.20945167541503906, 0.60069054365158081, -0.013031132519245148 },
				{ 0.53333333333333333, 0.27170932292938232, -0.19010734558105469, -0.20296871662139893, 0.85927891731262207, 0.21179759502410889, 0.45954692363739014, 0.074821360409259796 },
			},
		},
		
		heavy_attack_03 = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_right_diagonal", 
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			
			kind = "sweep",
			range_mod = 1.30,
			width_mod = 30,
			sweep_z_offset = 0.05,
			weapon_up_offset_mod = 0.25,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.75,
				end_time = 0.2,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, end_time = 1.0, action="action_one", sub_action = "default", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default" },
				{ input="weapon_reload", start_time = 0.0, action="weapon_reload", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.7, action="action_two", sub_action = "default_from_out_of_screen"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
				{ input = "action_three", start_time = 0.75, action = "action_three", sub_action = "default_from_offscreen"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			
			damage_window_start = 0.3,
			damage_window_end = 0.43,
			push_radius = 3.0,
			hit_effect = "melee_hit_hammers_2h",
			first_person_hit_anim = "hit_left_shake",
			hit_stop_anim = "attack_hit",
			
			dedicated_target_range = 3.0,

			additional_critical_strike_chance = 0.0,
			
			use_precision_sweep = true,
			
			hit_mass_count = TANK_HIT_MASS_COUNT,
			slide_armour_hit = true,
			
			damage_profile = "priest_hammer_blunt_smiter",
			
			
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			charge_value = "heavy_attack",

			baked_sweep = {
				{ 0.26666666666666666, -0.0067689418792724609, 0.63341903686523438, 0.18792176246643066, -0.64698827266693115, 0.08969038724899292, -0.11757375299930573, -0.74802291393280029 },
				{ 0.29944444444444446, -0.016073226928710938, 0.6763916015625, 0.050700664520263672, -0.49860593676567078, 0.038746565580368042, -0.075324766337871552, -0.86268013715744019 },
				{ 0.3322222222222222, -0.0053658485412597656, 0.70986843109130859, -0.13310122489929199, -0.31269434094429016, 0.010349338874220848, 0.030838174745440483, -0.94929665327072144 },
				{ 0.36499999999999999, 0.012783050537109375, 0.73772430419921875, -0.34762310981750488, -0.1513054370880127, -0.0098030595108866692, 0.071286872029304504, -0.98586446046829224 },
				{ 0.39777777777777779, 0.0067381858825683594, 0.57750511169433594, -0.51855897903442383, 0.2663084864616394, -0.004769408144056797, 0.0014795010210946202, -0.9638749361038208 },
				{ 0.43055555555555552, 0.010546207427978516, 0.32291221618652344, -0.63976478576660156, 0.70340102910995483, 0.015224460512399673, 0.015417479909956455, -0.71046286821365356 },
				{ 0.46333333333333332, 0.046652793884277344, 0.19236278533935547, -0.69311070442199707, 0.8123747706413269, -0.064067289233207703, 0.17253288626670837, -0.55333089828491211 },
			 },			
		},
	

		
		light_attack_01 = {
			uninterruptible = true,
			anim_event = "attack_swing_down_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.0,
			total_time = 1.5, 
			kind = "sweep",
			range_mod = 1.3,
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
				
				external_multiplier = 0.75,
				end_time = 0.8,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.7, end_time = 1.2, action="action_one", sub_action = "default_02" },
				{ input="action_one", start_time = 1.2, action="action_one", sub_action = "default"},
				{ input="weapon_reload", start_time = 0.0, action="weapon_reload", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.7, action="action_two", sub_action = "default_from_out_of_screen"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, end_time = 0.3, action="action_wield", sub_action = "default"},
				{ input="action_wield", start_time = 0.75, action="action_wield", sub_action = "default"},
				{ input = "action_three", start_time = 0.7, action = "action_three", sub_action = "default_from_offscreen"},
			},

			damage_window_start = 0.32,
			damage_window_end = 0.47,
			
			dedicated_target_range = 2.85,
			hit_stop_anim = "attack_hit",
			hit_effect = "melee_hit_hammers_2h",
			
			
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			charge_value = "light_attack",

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			
			damage_profile = "medium_blunt_smiter_2h_hammer",
			
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 
			

			baked_sweep = {
				{ 0.28666666666666668, -0.20361649990081787, 0.39415836334228516, 0.13566112518310547, -0.68304675817489624, -0.12466604262590408, 0.10645263642072678, -0.71173965930938721 },
				{ 0.32277777777777777, -0.16666966676712036, 0.44611454010009766, 0.11589920520782471, -0.64610224962234497, -0.086659938097000122, 0.074346378445625305, -0.7546619176864624 },
				{ 0.35888888888888887, -0.10177946090698242, 0.535064697265625, 0.059004902839660645, -0.59613251686096191, 0.038351751863956451, 0.0057327449321746826, -0.80194908380508423 },
				{ 0.39500000000000002, -0.020412027835845947, 0.60445690155029297, -0.051384329795837402, -0.46810156106948853, 0.15559662878513336, -0.050469536334276199, -0.86840283870697021 },
				{ 0.43111111111111111, 0.03363347053527832, 0.55134868621826172, -0.2520366907119751, -0.16943460702896118, 0.15708424150943756, -0.14452944695949554, -0.96214747428894043 },
				{ 0.46722222222222221, 0.11414515972137451, 0.1433258056640625, -0.2770993709564209, 0.69247424602508545, 0.1154709979891777, 0.082127287983894348, -0.70739024877548218 },
				{ 0.5033333333333333, 0.29076617956161499, -0.3697662353515625, -0.44803345203399658, 0.90779721736907959, 0.083122387528419495, 0.052635658532381058, -0.40770626068115234 },
			},
		},
		
		light_attack_02 = {
			uninterruptible = true,
			anim_event = "attack_swing_up_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.0,
			total_time = 1.5, 
			kind = "sweep",
			range_mod = 1.3,
			width_mod = 30,
			weapon_up_offset_mod = 0.25,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.6,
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
				
				external_multiplier = 0.75,
				end_time = 0.8,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.7, end_time = 1.0, action="action_one", sub_action = "default_03" },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default_03"},
				{ input="weapon_reload", start_time = 0.0, action="weapon_reload", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.7, action="action_two", sub_action = "default_from_out_of_screen"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, end_time = 0.3, action="action_wield", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
				{ input = "action_three", start_time = 0.7, action = "action_three", sub_action = "default_from_offscreen"},
			},

			damage_window_start = 0.31,
			damage_window_end = 0.50,
			
			dedicated_target_range = 2.85,

			hit_stop_kill_anim = "attack_hit_alt_effect",
			hit_stop_anim = "attack_hit",
			
			
			
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_2h",
			charge_value = "light_attack",

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			
			slide_armour_hit = true,
			damage_profile = "medium_blunt_smiter_2h_hammer",
			

			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 


			baked_sweep = {
				{ 0.27666666666666667, 0.4834250807762146, -0.35438442230224609, -0.50842809677124023, 0.74012178182601929, 0.26535192131996155, 0.064997069537639618, -0.61447823047637939 },
				{ 0.31944444444444442, 0.37633419036865234, 0.074385643005371094, -0.80792355537414551, 0.44747313857078552, 0.22351649403572083, 0.213565394282341, -0.8391650915145874 },
				{ 0.36222222222222222, 0.35166874527931213, 0.59643840789794922, -0.73466163873672485, 0.030037160962820053, 0.22828859090805054, 0.20158155262470245, -0.95202261209487915 },
				{ 0.40500000000000003, 0.15542137622833252, 0.72945594787597656, -0.31776058673858643, -0.042159125208854675, 0.38282155990600586, 0.031723842024803162, -0.92231440544128418 },
				{ 0.44777777777777777, -0.17895317077636719, 0.48725223541259766, 0.045525908470153809, -0.48569661378860474, 0.16409055888652802, 0.089924946427345276, -0.85386568307876587 },
				{ 0.49055555555555552, -0.27720552682876587, 0.29777336120605469, 0.18117010593414307, -0.71754652261734009, 0.11553270369768143, 0.1455211341381073, -0.67126953601837158 },
				{ 0.53333333333333333, -0.24520456790924072, 0.20232105255126953, 0.22656035423278809, 0.84324800968170166, -0.22185960412025452, -0.20084716379642487, 0.44651040434837341 },
			},
		},
		
		light_attack_03 = {
			uninterruptible = true,
			anim_event = "attack_swing_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.0,
			total_time = 1.5, 
			kind = "sweep",
			range_mod = 1.35,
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
				{ input="action_one", start_time = 0.7, end_time = 1.1, action="action_one", sub_action = "default" }, 
				{ input="action_one", start_time = 1.1, action="action_one", sub_action = "default"},
				{ input="weapon_reload", start_time = 0.0, action="weapon_reload", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.7, action="action_two", sub_action = "default_from_out_of_screen"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, end_time = 0.3, action="action_wield", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
				{ input = "action_three", start_time = 0.8, action = "action_three", sub_action = "default_from_offscreen"},
			},

			damage_window_start = 0.30,
			damage_window_end = 0.45,
			
			dedicated_target_range = 2,
			hit_stop_anim = "attack_hit",
			hit_effect = "melee_hit_hammers_2h",
			
			
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			charge_value = "light_attack",
			
			additional_critical_strike_chance = 0.1,

			
			
			slide_armour_hit = true,
			damage_profile = "medium_blunt_tank",
			hit_mass_count = TANK_HIT_MASS_COUNT,

			
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 


			baked_sweep = {
				{ 0.26666666666666666, 0.1173708438873291, 0.69981575012207031, 0.091942429542541504, -0.62887227535247803, -0.057493101805448532, 0.022027980536222458, -0.77506715059280396 },
				{ 0.30277777777777776, 0.42333599925041199, 0.62613487243652344, 0.028013706207275391, -0.61466777324676514, -0.11037971824407578, 0.40232720971107483, -0.66942709684371948 },
				{ 0.33888888888888891, 0.11906915903091431, 0.71497631072998047, -0.16961002349853516, -0.22591659426689148, -0.55770450830459595, 0.10151708126068115, -0.79222577810287476 },
				{ 0.375, -0.23838531970977783, 0.41539573669433594, -0.22301411628723145, 0.27696573734283447, -0.56424164772033691, -0.33986616134643555, -0.69958013296127319 },
				{ 0.41111111111111109, -0.26386994123458862, 0.21971416473388672, -0.23610436916351318, -0.5317155122756958, 0.35405346751213074, 0.59559643268585205, 0.48702120780944824 },
				{ 0.44722222222222224, -0.23992860317230225, 0.15112113952636719, -0.25522136688232422, -0.63947194814682007, 0.17780597507953644, 0.69294643402099609, 0.28157758712768555 },
				{ 0.48333333333333334, -0.10930633544921875, 0.16281795501708984, -0.27529060840606689, -0.64641249179840088, 0.12111844122409821, 0.74412065744400024, 0.11732739955186844 },
			},
		},


		

		
		push = {
			anim_event = "attack_push",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.0,
			kind = "push_stagger",
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1,
				end_time = 0.2,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.3, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window = 0.0},
				{ input="action_one_hold", start_time = 0.35, end_time = 0.8, action="action_one", sub_action = "punch", doubleclick_window = 0.0, hold_required = {"action_two_hold","action_one_hold"} },
				{ input="action_one_hold", start_time = 0.3, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window = 0.0},
				{ input="weapon_reload", start_time = 0.0, action="weapon_reload", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.45, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
				{ input = "action_three", start_time = 0.5, action = "action_three", sub_action = "default"},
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
		punch = {
			uninterruptible = true,
			anim_event = "attack_slam",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.0,
			total_time = 1,
			kind = "sweep",
			range_mod = 0.7,
			width_mod = 30,
			sweep_z_offset = 0.20,
			weapon_up_offset_mod = 0.35,
			
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.8,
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
				
				external_multiplier = 0.8,
				end_time = 0.8,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.55, end_time = 1.8, action="action_one", sub_action = "default" },
				{ input="action_one", start_time = 1.8, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.7, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_wield", start_time = 0.0, end_time = 0.3, action="action_wield", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
				{ input = "action_three", start_time = 0.8, action = "action_three", sub_action = "default"},
			},
			damage_window_start = 0.25,
			damage_window_end = 0.32,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "attack_hit",
			hit_stop_anim = "attack_hit",
			hit_effect = "melee_hit_hammers_2h",
			
			
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			charge_value = "light_attack",

			additional_critical_strike_chance = 0.0,

			
			
			damage_profile = "light_blunt_smiter_stab",
			
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 


			baked_sweep = {
				{ 0.25, 0.38310909271240234, -0.47150897979736328, 0.045625448226928711, 0.19342619180679321, 0.68502128124237061, 0.65286076068878174, -0.2590465247631073 },
				{ 0.28, 0.40972232818603516, -0.43228721618652344, 0.010809659957885742, 0.21117369830608368, 0.6782233715057373, 0.63672894239425659, -0.29999178647994995 },
				{ 0.30, 0.37592220306396484, -0.16926479339599609, -0.013623952865600586, 0.23801389336585999, 0.66234868764877319, 0.61181432008743286, -0.36100810766220093 },
				{ 0.32, 0.14677333831787109, 0.48833942413330078, -0.01981055736541748, 0.24411778151988983, 0.65132230520248413, 0.62478244304656982, -0.35472911596298218 },
			},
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
		default_from_out_of_screen = {
			anim_event = "parry_pose_02",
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

	
	action_three = {
		default = {
			uninterruptible = true,
			anim_event = "attack_slam",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.0,
			total_time = 1,
			kind = "sweep",
			range_mod = 0.7,
			width_mod = 30,
			sweep_z_offset = 0.20,
			weapon_up_offset_mod = 0.35,
			
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.8,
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
				
				external_multiplier = 0.8,
				end_time = 0.8,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, end_time = 1.8, action="action_one", sub_action = "default" },
				{ input="action_one", start_time = 1.8, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.7, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_wield", start_time = 0.0, end_time = 0.3, action="action_wield", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.25,
			damage_window_end = 0.32,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "attack_hit",
			hit_stop_anim = "attack_hit",
			hit_effect = "melee_hit_hammers_2h",
			
			
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			charge_value = "light_attack",

			additional_critical_strike_chance = 0.0,

			
			
			damage_profile = "light_blunt_smiter_stab",
			
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 


			baked_sweep = {
				{ 0.25, 0.38310909271240234, -0.47150897979736328, 0.045625448226928711, 0.19342619180679321, 0.68502128124237061, 0.65286076068878174, -0.2590465247631073 },
				{ 0.28, 0.40972232818603516, -0.43228721618652344, 0.010809659957885742, 0.21117369830608368, 0.6782233715057373, 0.63672894239425659, -0.29999178647994995 },
				{ 0.30, 0.37592220306396484, -0.16926479339599609, -0.013623952865600586, 0.23801389336585999, 0.66234868764877319, 0.61181432008743286, -0.36100810766220093 },
				{ 0.32, 0.14677333831787109, 0.48833942413330078, -0.01981055736541748, 0.24411778151988983, 0.65132230520248413, 0.62478244304656982, -0.35472911596298218 },
			},
		},
		default_from_offscreen = {
			uninterruptible = true,
			anim_event = "attack_slam_charge",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.0,
			total_time = 1,
			kind = "sweep",
			range_mod = 0.7,
			width_mod = 30,
			sweep_z_offset = 0.20,
			weapon_up_offset_mod = 0.35,
			
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.8,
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
				
				external_multiplier = 0.8,
				end_time = 0.8,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, end_time = 1.8, action="action_one", sub_action = "default" },
				{ input="action_one", start_time = 1.8, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.7, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_wield", start_time = 0.0, end_time = 0.3, action="action_wield", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.25,
			damage_window_end = 0.32,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "attack_hit",
			hit_stop_anim = "attack_hit",
			hit_effect = "melee_hit_hammers_2h",
			
			
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			charge_value = "light_attack",

			additional_critical_strike_chance = 0.0,

			
			
			damage_profile = "light_blunt_smiter_stab",
			
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 


			baked_sweep = {
				{ 0.25, 0.38310909271240234, -0.47150897979736328, 0.045625448226928711, 0.19342619180679321, 0.68502128124237061, 0.65286076068878174, -0.2590465247631073 },
				{ 0.28, 0.40972232818603516, -0.43228721618652344, 0.010809659957885742, 0.21117369830608368, 0.6782233715057373, 0.63672894239425659, -0.29999178647994995 },
				{ 0.30, 0.37592220306396484, -0.16926479339599609, -0.013623952865600586, 0.23801389336585999, 0.66234868764877319, 0.61181432008743286, -0.36100810766220093 },
				{ 0.32, 0.14677333831787109, 0.48833942413330078, -0.01981055736541748, 0.24411778151988983, 0.65132230520248413, 0.62478244304656982, -0.35472911596298218 },
			},
		},
	},
    action_inspect = ActionTemplates.action_inspect,
    action_wield = ActionTemplates.wield,
}

weapon_template.right_hand_unit = "units/weapons/player/wpn_empire_short_sword/wpn_empire_short_sword"
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.two_handed_melee_weapon
weapon_template.display_unit = "units/weapons/weapon_display/display_2h_hammers"
weapon_template.wield_anim = "to_2h_hammer_priest"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/2h_hammer_priest"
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
		[DamageTypes.ARMOR_PIERCING] = 	5,
		[DamageTypes.CLEAVE] = 			2,
		[DamageTypes.SPEED] = 			2,
		[DamageTypes.STAGGER] = 		3,
		[DamageTypes.DAMAGE] = 			6,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	4,
		[DamageTypes.CLEAVE] = 			6,
		[DamageTypes.SPEED] = 			1,
		[DamageTypes.STAGGER] = 		6,
		[DamageTypes.DAMAGE] = 			6,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_wide_sweeps",
	"weapon_keyword_crowd_control",
	"weapon_keyword_armour_piercing",
}

weapon_template.tooltip_compare = {
	light = {
		action_name = "action_one",
		sub_action_name = "light_attack_left",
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

weapon_template.weapon_sway_settings = {
	camera_look_sensitivity = 1,
	look_sensitivity = 0.5,
	sway_range = 1.0,
	lerp_speed = math.huge,
	
	recenter_acc = 5,
	recetner_dampening = 1,
	recenter_max_vel = 5,
}


weapon_template.wwise_dep_right_hand = { "wwise/two_handed_hammers" }

weapon_template.tooltip_special_action_description = "special_action_2h_hammer_priest"





return { ["two_handed_hammer_priest_template"] = weapon_template}
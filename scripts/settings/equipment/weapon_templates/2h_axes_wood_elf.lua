


local push_radius = 2.25
local time_mod = 0.95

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
				
				external_multiplier = 0.75,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left_upward"},
				{ input="action_one_release", start_time = 0.65, action="action_one", sub_action = "heavy_attack_down_first"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.85, end_time = 1.5, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.95, action="action_one", sub_action = "heavy_attack_down_first"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_left = {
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
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right_upward"},
				{ input="action_one_release", start_time = 0.65, action="action_one", sub_action = "heavy_attack_down_first"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.85, end_time = 1.5, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.95, action="action_one", sub_action = "heavy_attack_down_first"},
			},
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
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.65, action="action_one", sub_action = "heavy_attack_down_first"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.85, end_time = 1.5, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.95, action="action_one", sub_action = "heavy_attack_down_first"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		
		light_attack_right_upward = {
			uninterruptible = true,
			anim_event = "attack_swing_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			anim_time_scale = time_mod * 1.2,
			kind = "sweep",
			range_mod = 1.35,
			sweep_z_offset = 0.1,
			weapon_up_offset_mod = 0.15,
			width_mod = 25,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.7,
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
				start_time = 0.35,
				
				external_multiplier = 0.8,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_two_hold", start_time = 0.0, end_time = 0.1, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.55, action="action_two", sub_action = "default"},
				{ input="action_one", start_time = 0.6, action="action_one", sub_action = "default_right", release_required = "action_one_hold"},
				{ input="action_one_hold", start_time = 0.6, action="action_one", sub_action = "default_right", release_required = "action_one_hold"},
				{ input="action_wield", start_time = 0.6, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.3,
			damage_window_end = 0.55,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
				
			hit_effect = "melee_hit_axes_2h",
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "medium_slashing_axe_linesman",

			baked_sweep = {
				{ 0.26666666666666666, -0.25196456909179688, 0.21381592750549316, -0.12872946262359619, -0.49228277802467346, 0.5668255090713501, -0.42013508081436157, -0.50975775718688965 },
				{ 0.31944444444444442, -0.17285680770874023, 0.33025169372558594, -0.14535939693450928, -0.48574090003967285, 0.58926445245742798, -0.43521261215209961, -0.47687870264053345 },
				{ 0.37222222222222223, -0.058782577514648438, 0.4440760612487793, -0.088158965110778809, -0.33310005068778992, 0.74654471874237061, -0.17275610566139221, -0.54942762851715088 },
				{ 0.42500000000000004, 0.096317768096923828, 0.48827433586120605, -0.04587090015411377, -0.045367557555437088, 0.77195662260055542, 0.173418328166008, -0.60987770557403564 },
				{ 0.4777777777777778, 0.19304752349853516, 0.37222719192504883, -0.052448749542236328, 0.32895189523696899, 0.57268983125686646, 0.58481323719024658, -0.47096753120422363 },
				{ 0.53055555555555567, 0.45762109756469727, 0.093472480773925781, 0.020168423652648926, 0.49652877449989319, 0.38388913869857788, 0.75820541381835938, -0.17667174339294434 },
				{ 0.58333333333333337, 0.51990652084350586, 0.074778437614440918, -0.015959739685058594, 0.43716776371002197, 0.36762848496437073, 0.81345778703689575, -0.10963603109121323 },
			 },
			
		},
		
		light_attack_left_upward = {
			uninterruptible = true,
			anim_event = "attack_swing_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			anim_time_scale = time_mod * 1.0,
			kind = "sweep",
			range_mod = 1.35,
			sweep_z_offset = 0.1,
			weapon_up_offset_mod = 0.15,
			width_mod = 25,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.7,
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
				start_time = 0.35,
				
				external_multiplier = 0.8,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_two_hold", start_time = 0.0, end_time = 0.15, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.55, action="action_two", sub_action = "default"},
				{ input="action_one", start_time = 0.65, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.65, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_wield", start_time = 0.65, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			damage_window_start = 0.3,
			damage_window_end = 0.5,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_axes_2h",
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
				
			damage_profile = "medium_slashing_axe_linesman",

			baked_sweep = {
				{ 0.26666666666666666, 0.48273313045501709, 0.43497610092163086, -0.11728551983833313, 0.55631619691848755, 0.62695604562759399, -0.34576705098152161, 0.42176240682601929 },
				{ 0.31111111111111112, 0.35600554943084717, 0.57454967498779297, -0.14839044213294983, -0.36715397238731384, -0.71765005588531494, 0.2907981276512146, -0.51537656784057617 },
				{ 0.35555555555555557, 0.18533933162689209, 0.63092565536499023, -0.13607564568519592, -0.15311214327812195, -0.78423434495925903, 0.14028891921043396, -0.58468133211135864 },
				{ 0.40000000000000002, 0.013399064540863037, 0.56894493103027344, -0.062292367219924927, 0.10154084861278534, -0.75498229265213013, -0.32097139954566956, -0.562732994556427 },
				{ 0.44444444444444442, -0.24883979558944702, 0.32418584823608398, -0.0099890530109405518, -0.33148956298828125, 0.56528717279434204, 0.67443734407424927, 0.34014594554901123 },
				{ 0.48888888888888893, -0.2024109959602356, 0.15990972518920898, -0.11632600426673889, -0.44535520672798157, 0.30784663558006287, 0.84075552225112915, 0.0043934518471360207 },
				{ 0.53333333333333333, -0.14700996875762939, 0.17701339721679688, -0.2546711266040802, -0.5016821026802063, 0.044319808483123779, 0.82964241504669189, -0.24092394113540649 },
			 },			
		},
		
		light_attack_left = {
			uninterruptible = true,
			anim_event = "attack_swing_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			anim_time_scale = time_mod * 1.25,
			kind = "sweep",
			range_mod = 1.35,
			sweep_z_offset = 0.1,
			weapon_up_offset_mod = 0.15,
			width_mod = 25,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.7,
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
				start_time = 0.35,
				
				external_multiplier = 0.8,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_two_hold", start_time = 0.0, end_time = 0.15, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.55, action="action_two", sub_action = "default"},
				{ input="action_one", start_time = 0.8, action="action_one", sub_action = "default", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.8, action="action_one", sub_action = "default", release_required = "action_one_hold" },
				{ input="action_wield", start_time = 0.65, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			damage_window_start = 0.3,
			damage_window_end = 0.5,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_axes_2h",
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "medium_slashing_axe_linesman",


			baked_sweep = {
				{ 0.26666666666666666, 0.36079883575439453, 0.44127655029296875, -0.016510128974914551, -0.5330999493598938, -0.34721451997756958, 0.33584856986999512, -0.6945878267288208 },
				{ 0.31111111111111112, 0.25615167617797852, 0.53113079071044922, -0.070281028747558594, -0.41998997330665588, -0.39326861500740051, 0.27992141246795654, -0.76849991083145142 },
				{ 0.35555555555555557, 0.12045431137084961, 0.59841537475585938, -0.13571906089782715, -0.24350130558013916, -0.4333626925945282, 0.17312203347682953, -0.85025447607040405 },
				{ 0.40000000000000002, 0.030129432678222656, 0.62717008590698242, -0.19096708297729492, 0.057674568146467209, -0.45325121283531189, -0.028800619766116142, -0.88904869556427002 },
				{ 0.44444444444444442, -0.12524247169494629, 0.33704853057861328, -0.25216078758239746, 0.72234725952148438, -0.1262403279542923, -0.4558243453502655, -0.5044819712638855 },
				{ 0.48888888888888893, -0.21748983860015869, 0.24360084533691406, -0.27171993255615234, 0.80396956205368042, -0.0074045173823833466, -0.51901131868362427, -0.29018160700798035 },
				{ 0.53333333333333333, -0.235573410987854, 0.11566305160522461, -0.29914450645446777, 0.7950853705406189, -0.038367815315723419, -0.52948307991027832, -0.2932828962802887 },
			 },			
		},
		
		heavy_attack_down_first = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.5,
			anim_time_scale = time_mod * 0.95,
			kind = "sweep",
			range_mod = 1.2,
			sweep_z_offset = 0.0,
			weapon_up_offset_mod = 0.15,
			width_mod = 25,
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
				start_time = 0.5,
				
				external_multiplier = 0.8,
				end_time = 0.7,
				},
			},
			allowed_chain_actions = {
				{ input="action_two_hold", start_time = 0.0, end_time = 0.15, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.6, action="action_two", sub_action = "default"},
				{ input="action_one", start_time = 0.5, end_time = 1.0, action="action_one", sub_action = "heavy_attack_down_second" },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default"},
				{ input="action_one_hold", start_time = 1.0, action="action_one", sub_action = "default"},
				{ input="action_wield", start_time = 0.6, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.35,
			damage_window_end = 0.45,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "attack_hit_alt_effect",
			hit_shield_stop_anim = "attack_hit_shield",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_effect = "melee_hit_axes_2h",
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			
			damage_profile = "medium_slashing_smiter_upper",
			
			aim_assist_ramp_multiplier = 0.3, 
			aim_assist_max_ramp_multiplier = 0.6, 
			aim_assist_ramp_decay_delay = 0.1, 

			baked_sweep = {
				{ 0.31666666666666665, 0.19611883163452148, 0.51847219467163086, -0.19701969623565674, 0.17710578441619873, 0.78863066434860229, -0.38957783579826355, 0.44150239229202271 },
				{ 0.34444444444444444, 0.10736799240112305, 0.59987449645996094, -0.14147317409515381, 0.11110125482082367, 0.84859102964401245, -0.18718262016773224, 0.48219552636146545 },
				{ 0.37222222222222223, -0.0087847709655761719, 0.62502765655517578, -0.041373372077941895, 0.021947843953967094, 0.87953966856002808, 0.15461994707584381, 0.44946739077568054 },
				{ 0.40000000000000002, -0.17848873138427734, 0.46354174613952637, 0.097822904586791992, -0.088527120649814606, 0.7746349573135376, 0.53404498100280762, 0.32695508003234863 },
				{ 0.42777777777777776, -0.21059656143188477, 0.28152036666870117, 0.10556173324584961, -0.16834542155265808, 0.54943376779556274, 0.79181641340255737, 0.20690391957759857 },
				{ 0.45555555555555555, -0.18645000457763672, 0.12404966354370117, 0.024026751518249512, -0.22172272205352783, 0.31941822171211243, 0.91846334934234619, 0.072360791265964508 },
				{ 0.48333333333333334, -0.18043136596679688, -0.19847488403320313, 0.013289213180541992, -0.28457802534103394, 0.15287783741950989, 0.94631713628768921, -0.011296814307570457 },
			 },
			
		},
		
		heavy_attack_down_second = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_down",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.5,
			anim_time_scale = time_mod * 1.2,
			kind = "sweep",
			range_mod = 1.2,
			sweep_z_offset = 0.0,
			weapon_up_offset_mod = 0.15,
			width_mod = 25,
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
				start_time = 0.5,
				
				external_multiplier = 0.8,
				end_time = 0.7,
				},
			},
			allowed_chain_actions = {
				{ input="action_two_hold", start_time = 0.7, action="action_two", sub_action = "default"},
				{ input="action_one", start_time = 0.75, end_time = 1.8, action="action_one", sub_action = "default_right" },
				{ input="action_one", start_time = 1.5, action="action_one", sub_action = "default"},
				{ input="action_wield", start_time = 0.6, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.40,
			damage_window_end = 0.50,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "attack_hit_alt_effect",
			hit_shield_stop_anim = "attack_hit_shield",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_effect = "melee_hit_axes_2h",

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			
			damage_profile = "heavy_slashing_smiter_glaive",
			
			aim_assist_ramp_multiplier = 0.3, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 

			baked_sweep = {
				{ 0.3666666666666667, -0.14838123321533203, 0.29773497581481934, 0.11085736751556396, -0.53489333391189575, 0.26004379987716675, -0.055722180753946304, -0.80197346210479736 },
				{ 0.39444444444444449, -0.11351251602172852, 0.37759256362915039, 0.067352890968322754, -0.41782963275909424, 0.35273182392120361, -0.097982287406921387, -0.83150357007980347 },
				{ 0.42222222222222222, -0.069535255432128906, 0.4410243034362793, 0.011928796768188477, -0.27926331758499146, 0.34860172867774963, -0.049032345414161682, -0.8933558464050293 },
				{ 0.45000000000000001, 0.012660980224609375, 0.50029158592224121, -0.10267150402069092, 0.18109063804149628, 0.26049652695655823, 0.088617473840713501, -0.94419002532958984 },
				{ 0.4777777777777778, 0.12349653244018555, 0.36565494537353516, -0.33595180511474609, 0.77914345264434814, 0.10488156974315643, 0.094539418816566467, -0.61073529720306396 },
				{ 0.50555555555555554, 0.16841650009155273, 0.21871805191040039, -0.4404071569442749, 0.91986852884292603, 0.042233657091856003, 0.049136932939291, -0.3868381679058075 },
				{ 0.53333333333333333, 0.18946313858032227, 0.13559126853942871, -0.49615442752838135, 0.96770000457763672, 0.0014040670357644558, 0.017038220539689064, -0.2515241801738739 },
			 },			
		},
		
		light_attack_bopp = {
			uninterruptible = true,
			anim_event = "attack_swing_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			anim_time_scale = time_mod * 1.15,
			kind = "sweep",
			range_mod = 1.35,
			sweep_z_offset = 0.1,
			weapon_up_offset_mod = 0.15,
			width_mod = 25,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.7,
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
				start_time = 0.35,
				
				external_multiplier = 0.8,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, end_time = 1.2, action="action_one", sub_action = "default_left", release_required = "action_two_hold"  },
				{ input="action_one", start_time = 1.2, action="action_one", sub_action = "default_left"},
				{ input="action_two_hold", start_time = 0.65, action="action_two", sub_action = "default" },
				{ input="action_wield", start_time = 0.65, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			damage_window_start = 0.25,
			damage_window_end = 0.5,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_axes_2h",
			
			

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "medium_slashing_axe_linesman",

			baked_sweep = {
				{ 0.21666666666666667, 0.40782451629638672, 0.4013824462890625, 0.00018346309661865234, -0.5578729510307312, -0.30669981241226196, 0.37760797142982483, -0.67240267992019653 },
				{ 0.26944444444444443, 0.35484743118286133, 0.44676399230957031, -0.019459247589111328, -0.52732580900192261, -0.35095721483230591, 0.33259373903274536, -0.6986687183380127 },
				{ 0.32222222222222224, 0.22312688827514648, 0.55232334136962891, -0.085452675819396973, -0.38261646032333374, -0.40428277850151062, 0.25846463441848755, -0.78952908515930176 },
				{ 0.375, 0.076919794082641602, 0.62128543853759766, -0.15953648090362549, -0.13295450806617737, -0.45180115103721619, 0.098263747990131378, -0.87666589021682739 },
				{ 0.42777777777777781, -0.069375514984130859, 0.46783828735351563, -0.24853789806365967, 0.43734773993492126, -0.33699244260787964, -0.29216518998146057, -0.7808985710144043 },
				{ 0.48055555555555557, -0.20573830604553223, 0.26647853851318359, -0.26642143726348877, 0.8017241358757019, -0.011959453113377094, -0.51356083154678345, -0.30553352832794189 },
				{ 0.53333333333333333, -0.23548221588134766, 0.11690616607666016, -0.2989116907119751, 0.79514700174331665, -0.038078334182500839, -0.52940046787261963, -0.29330271482467651 },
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
				{ input="action_one_hold", start_time = 0.3, end_time = 0.8, action = "action_one", sub_action = "light_attack_bopp", doubleclick_window= 0.0, hold_required = {"action_two_hold","action_one_hold"} },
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
				
				external_multiplier = 0.75,
				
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
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.two_handed_melee_weapon
weapon_template.display_unit = "units/weapons/weapon_display/display_2h_axes"
weapon_template.wield_anim = "to_2h_axe_we"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/2h_axe_we"
weapon_template.buff_type = "MELEE_2H"
weapon_template.weapon_type = "AXE_2H"
weapon_template.max_fatigue_points = 6
weapon_template.dodge_count = 3
weapon_template.block_angle = 90
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.5
weapon_template.outer_block_fatigue_point_multiplier = 2
weapon_template.block_angle = 90
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.5
weapon_template.outer_block_fatigue_point_multiplier = 2
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.0 },
	change_dodge_speed = { external_optional_multiplier = 1.0 },
}


weapon_template.attack_meta_data = {
	tap_attack = {
		arc = 2,
	},
	hold_attack = {
		arc = 0,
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


weapon_template.wwise_dep_right_hand = { "wwise/two_handed_axes" }

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	3,
		[DamageTypes.CLEAVE] = 			5,
		[DamageTypes.SPEED] = 			3,
		[DamageTypes.STAGGER] = 		2,
		[DamageTypes.DAMAGE] = 			4,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	6,
		[DamageTypes.CLEAVE] = 			1,
		[DamageTypes.SPEED] = 			1,
		[DamageTypes.STAGGER] = 		3,
		[DamageTypes.DAMAGE] = 			6,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_high_damage",
	"weapon_keyword_armour_piercing",
	"weapon_keyword_fast_attacks",
}

weapon_template.tooltip_compare = {
	light = {
		action_name = "action_one",
		sub_action_name = "light_attack_left_upward",
	},
	heavy = {
		action_name = "action_one",
		sub_action_name = "heavy_attack_down_first",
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





return { ["two_handed_axes_template_2"] = weapon_template }



local push_radius = 2.75
local time_mod = 0.8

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
			kind = "melee_start",
			attack_hold_input = "action_one_hold",
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.85,
				end_time = 0.4,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.4,
				
				external_multiplier = 1.1,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.45, action="action_one", sub_action = "heavy_attack_left", force_release_input = "action_one_hold" },
				{ input="action_two_hold", start_time = 0.0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
			},
		},
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		default_left = {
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
				
				external_multiplier = 0.85,
				end_time = 0.4,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.4,
				
				external_multiplier = 1.1,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_tank", force_release_input = "action_one_hold" },
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.5, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.6, action="action_one", sub_action = "heavy_attack_tank"},
			},
		},
		default_last_1 = {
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
				
				external_multiplier = 0.85,
				end_time = 0.4,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.4,
				
				external_multiplier = 1.1,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_stab_1"},
				{ input="action_one_release", start_time = 0.45, action="action_one", sub_action = "heavy_attack_tank", force_release_input = "action_one_hold" },
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.5, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.6, action="action_one", sub_action = "heavy_attack_tank"},
			},
		},
		default_last_2 = {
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
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_stab_2"},
				{ input="action_one_release", start_time = 0.45, action="action_one", sub_action = "heavy_attack_tank", force_release_input = "action_one_hold" },
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.5, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.6, action="action_one", sub_action = "heavy_attack_tank"},
			},
		},
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		heavy_attack_tank = {
			anim_event = "attack_swing_heavy_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod * 1.0,
			kind = "sweep",
			range_mod = 1.35,
			range_mod_add = 0.5,
			weapon_up_offset_mod = -0.25,
			width_mod = 30,
			height_mod = 5,
			sweep_z_offset = 0.10,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.75,
				end_time = 0.3,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.5,
				end_time = 0.75,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.5, action="action_one", sub_action = "default", release_required = "action_one_hold", doubleclick_window = 0.0 },
				{ input="action_one_hold", start_time = 0.5, action="action_one", sub_action = "default", release_required = "action_one_hold", doubleclick_window = 0.0 },
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.15, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,

			
			
			
			damage_window_start = 0.19,
			damage_window_end = 0.27,
			push_radius = 3.0,
			hit_effect = "melee_hit_sword_1h",
			first_person_hit_anim = "hit_right_shake",
			
			
			hit_shield_stop_anim = "attack_hit",
			
			dedicated_target_range = 3,
			
			hit_mass_count = TANK_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.0,

			
			
			damage_profile = "heavy_slashing_tank",
			
			impact_sound_event = "stab_hit",
			no_damage_impact_sound_event = "stab_hit_armour",


			baked_sweep = {
				{ 0.15666666666666668, 0.77948486804962158, -0.0007534027099609375, -0.068325519561767578, -0.3141167163848877, -0.55252128839492798, 0.25650113821029663, -0.72818827629089355 },
				{ 0.18111111111111111, 0.73433363437652588, 0.0073871612548828125, -0.17690253257751465, -0.2667536735534668, -0.63409876823425293, 0.24134309589862823, -0.68448138236999512 },
				{ 0.20555555555555557, 0.29144442081451416, 0.82038497924804688, -0.17725253105163574, 0.32990065217018127, -0.63702982664108276, -0.24259202182292938, -0.65307557582855225 },
				{ 0.23000000000000001, -0.25031423568725586, 0.94070529937744141, -0.14596617221832275, -0.49835851788520813, 0.45024383068084717, 0.62009727954864502, 0.40546113252639771 },
				{ 0.25444444444444447, -0.51646685600280762, 0.58138370513916016, -0.15786886215209961, -0.60407781600952148, 0.28232312202453613, 0.72113633155822754, 0.18800553679466248 },
				{ 0.27888888888888891, -0.54560232162475586, 0.13760948181152344, -0.16015398502349854, -0.65945303440093994, 0.11889182776212692, 0.74213945865631104, -0.014682469889521599 },
				{ 0.30333333333333334, -0.54483789205551147, 0.033034324645996094, -0.17033588886260986, -0.67996102571487427, 0.085371449589729309, 0.72701621055603027, -0.042569920420646667 },
			 },
		},
		
		heavy_attack_left = {
			anim_event = "attack_swing_heavy_stab",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod * 1.05,
			kind = "sweep",
			range_mod = 1.35,
			range_mod_add = 1.0,
			weapon_up_offset_mod = -0.5,
			width_mod = 25,
			sweep_z_offset = 0.15,

			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.85,
				end_time = 0.3,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.5,
				end_time = 0.75,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.55, action="action_one", sub_action = "default_last_1", release_required = "action_one_hold", doubleclick_window = 0.0},
				{ input="action_one_hold", start_time = 0.55, action="action_one", sub_action = "default_last_1", release_required = "action_one_hold", doubleclick_window = 0.0 },
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.15, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			
			damage_window_start = 0.26,
			damage_window_end = 0.35,
			hit_effect = "melee_hit_sword_1h",
			first_person_hit_anim = "hit_left_shake",
			hit_stop_anim = "attack_hit",
			hit_armor_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit",
			
			dedicated_target_range = 2.8,
			
			

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "heavy_slashing_smiter_stab_polearm",
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			charge_value = "heavy_attack",

			baked_sweep = {
				{ 0.22666666666666668, -0.2676389217376709, -0.16475772857666016, -0.39521133899688721, 0.27798238396644592, -0.53691565990447998, -0.55821919441223145, -0.56818890571594238 },
				{ 0.25277777777777777, -0.19676637649536133, 0.57021617889404297, -0.25373589992523193, 0.49959737062454224, -0.4534851610660553, -0.43555310368537903, -0.59585833549499512 },
				{ 0.27888888888888891, -0.14124178886413574, 0.99717330932617188, -0.16448664665222168, 0.55128198862075806, -0.39347648620605469, -0.36949005722999573, -0.63619297742843628 },
				{ 0.30499999999999999, -0.13387119770050049, 1.0418834686279297, -0.16223740577697754, 0.50796818733215332, -0.43528670072555542, -0.41251456737518311, -0.618324875831604 },
				{ 0.33111111111111108, -0.13216924667358398, 1.0449895858764648, -0.1715928316116333, 0.46525958180427551, -0.48912665247917175, -0.46807006001472473, -0.57026231288909912 },
				{ 0.35722222222222222, -0.12306308746337891, 1.042515754699707, -0.18150365352630615, 0.41138091683387756, -0.54790359735488892, -0.52932184934616089, -0.50038564205169678 },
				{ 0.3833333333333333, -0.10934078693389893, 1.0376720428466797, -0.19166433811187744, -0.34862744808197021, 0.59731310606002808, 0.58557379245758057, 0.42282304167747498 },
			 },			
		},
		
		
		
		light_attack_left = {
			uninterruptible = true,
			anim_event = "attack_swing_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 0.95,
			total_time = 2.5,
			kind = "sweep",
			range_mod = 1.35,
			range_mod_add = 1.0,
			weapon_up_offset_mod = -0.5,
			width_mod = 30,
			height_mod = 5,
			sweep_z_offset = 0.05,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.3,
				end_time = 0.25,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.25,
				
				external_multiplier = 0.7,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.4, end_time = 1.1, action="action_one", sub_action = "default_last_1", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.4, end_time = 1.1, action="action_one", sub_action = "default_last_1", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.23,
			damage_window_end = 0.34,
			
			dedicated_target_range = 2.8,
			
			hit_effect = "melee_hit_sword_1h",
			
			
			hit_armor_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit",
			
			
			impact_sound_event = "stab_hit",
			no_damage_impact_sound_event = "stab_hit_armour",
			
			
			

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			
			damage_profile = "medium_spear_smiter_stab",
			
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 


			baked_sweep = {
				{ 0.19666666666666668, 0.0080286264419555664, 0.2489013671875, -0.30743026733398438, 0.67780172824859619, -0.045075405389070511, -0.035755392163991928, -0.73299020528793335 },
				{ 0.22611111111111112, -0.027055501937866211, 0.72450828552246094, -0.17972135543823242, 0.64776772260665894, -0.09821726381778717, -0.13964064419269562, -0.74246269464492798 },
				{ 0.25555555555555559, 0.024181604385375977, 1.0293130874633789, -0.13399064540863037, 0.63501733541488647, -0.19154173135757446, -0.18326234817504883, -0.72558921575546265 },
				{ 0.28500000000000003, 0.026083469390869141, 1.0446004867553711, -0.12580525875091553, 0.63140350580215454, -0.19628985226154327, -0.19093033671379089, -0.72549670934677124 },
				{ 0.31444444444444447, 0.029326438903808594, 1.0247249603271484, -0.11837542057037354, 0.6224663257598877, -0.19808459281921387, -0.19449755549430847, -0.73175740242004395 },
				{ 0.34388888888888891, 0.033881545066833496, 0.96315956115722656, -0.11820900440216064, 0.59887880086898804, -0.21428775787353516, -0.21448618173599243, -0.74122911691665649 },
				{ 0.37333333333333335, 0.036568403244018555, 0.87546730041503906, -0.13302850723266602, 0.56935840845108032, -0.23443123698234558, -0.24145931005477905, -0.75004690885543823 },
			 },			
		},
		
		
		light_attack_right = {
			uninterruptible = true,
			anim_event = "attack_swing_down_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.1,
			total_time = 2.5,
			kind = "sweep",
			range_mod = 1.35,
			range_mod_add = 0.25,
			weapon_up_offset_mod = 0,
			width_mod = 30,
			height_mod = 5,
			sweep_z_offset = 0.25,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.3,
				end_time = 0.25,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.25,
				
				external_multiplier = 0.7,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				
				{ input="action_one", start_time = 0.65, end_time = 1.35, action="action_one", sub_action = "default_last_2", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.65, end_time = 1.35, action="action_one", sub_action = "default_last_2", release_required = "action_one_hold"  },
				{ input="action_one", start_time = 1.30, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.15, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.35,
			damage_window_end = 0.40,
			
			dedicated_target_range = 2.8,
			
			
			hit_stop_anim = "attack_hit",
			hit_armor_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_effect = "melee_hit_sword_1h",
			
			
			

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "medium_slashing_linesman_spear",
			
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 


			baked_sweep = {
				{ 0.31666666666666665, 0.58239710330963135, 0.22487258911132813, 0.20524930953979492, -0.15105022490024567, -0.35181570053100586, 0.087578073143959045, -0.91964107751846313 },
				{ 0.33611111111111108, 0.59783565998077393, 0.28062248229980469, 0.1995004415512085, -0.1633412092924118, -0.38267874717712402, 0.089505240321159363, -0.90491187572479248 },
				{ 0.35555555555555557, 0.48498332500457764, 0.605743408203125, 0.060567140579223633, 0.10162675380706787, -0.41115441918373108, -0.058102231472730637, -0.90401780605316162 },
				{ 0.375, -0.053287506103515625, 0.83959579467773438, -0.21017980575561523, 0.54600030183792114, -0.28570768237113953, -0.3721582293510437, -0.69408434629440308 },
				{ 0.39444444444444443, -0.38806724548339844, 0.58498477935791016, -0.36552190780639648, 0.708229660987854, -0.17907062172889709, -0.52305907011032104, -0.4390372633934021 },
				{ 0.41388888888888886, -0.4282907247543335, 0.36131095886230469, -0.41774606704711914, 0.75336039066314697, -0.16944415867328644, -0.57173973321914673, -0.27721914649009705 },
				{ 0.43333333333333335, -0.49891388416290283, 0.29097366333007813, -0.4632033109664917, 0.75091862678527832, -0.065069250762462616, -0.58128440380096436, -0.30658718943595886 },
			 },			
		},
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
			
		
		
		
			
		
		
		
			
		
			
			
		

		

		
			
		
		
		
		
		
		
		
		light_attack_stab_1 = {
			uninterruptible = true,
			anim_event = "attack_swing_stab_lh",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 0.85,
			total_time = 2.5,
			kind = "sweep",
			range_mod = 1.35,
			range_mod_add = 1.0,
			weapon_up_offset_mod = -0.5,
			width_mod = 30,
			height_mod = 5,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.1,
				end_time = 0.25,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.25,
				
				external_multiplier = 0.6,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.425, end_time = 1.125, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.425, end_time = 1.125, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.425, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.2, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.3,
			damage_window_end = 0.35,
			
			dedicated_target_range = 2.8,
			
			
			
			hit_armor_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit",
			
			
			impact_sound_event = "stab_hit",
			no_damage_impact_sound_event = "stab_hit_armour",
			
			hit_effect = "melee_hit_sword_1h",
			
			
			

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			
			damage_profile = "medium_spear_smiter_stab",
			
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 


			baked_sweep = {
				{ 0.26666666666666666, -0.83847182989120483, -1.4760942459106445, 0.0011044740676879883, -0.073986902832984924, 0.70593947172164917, 0.6508823037147522, 0.26930972933769226 },
				{ 0.28611111111111109, -0.56700223684310913, -0.47643089294433594, -0.0056424140930175781, -0.08230125904083252, 0.70111566781997681, 0.6622886061668396, 0.25107210874557495 },
				{ 0.30555555555555552, -0.29829204082489014, 0.61444950103759766, -0.0021227598190307617, -0.098300978541374207, 0.69873642921447754, 0.66460275650024414, 0.24577952921390533 },
				{ 0.32499999999999996, -0.15347766876220703, 1.1020011901855469, -0.046198368072509766, -0.11474600434303284, 0.70674002170562744, 0.66359621286392212, 0.2167765349149704 },
				{ 0.34444444444444444, -0.13957774639129639, 1.1267356872558594, -0.04041290283203125, -0.11571420729160309, 0.69508963823318481, 0.671852707862854, 0.22819846868515015 },
				{ 0.36388888888888887, -0.12897884845733643, 1.1463298797607422, -0.062837958335876465, -0.11792200803756714, 0.68922543525695801, 0.67824655771255493, 0.22593003511428833 },
				{ 0.3833333333333333, -0.12687873840332031, 1.151026725769043, -0.074762225151062012, -0.11915021389722824, 0.68542349338531494, 0.68248838186264038, 0.22407048940658569 },
			},
		},
		
		
		light_attack_stab_2 = {
			uninterruptible = true,
			anim_event = "attack_swing_stab_02",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.0,
			total_time = 2.5,
			kind = "sweep",
			range_mod = 1.35,
			range_mod_add = 1.0,
			weapon_up_offset_mod = -0.5,
			width_mod = 30,
			height_mod = 5,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.1,
				end_time = 0.25,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.25,
				
				external_multiplier = 0.6,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one_hold", start_time = 0.45, action="action_one", sub_action = "default", release_required = "action_one_hold" },
				{ input="action_one", start_time = 0.45, action="action_one", sub_action = "default", release_required = "action_one_hold"},
				{ input="action_two_hold", start_time = 0.0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.18,
			damage_window_end = 0.23,
			
			dedicated_target_range = 2.8,
			
			
			
			hit_armor_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit",
			
			
			impact_sound_event = "stab_hit",
			no_damage_impact_sound_event = "stab_hit_armour",
			
			hit_effect = "melee_hit_sword_1h",
			
			
			

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			
			damage_profile = "medium_spear_smiter_stab",
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 


			baked_sweep = {
				{ 0.14666666666666667, -0.39311492443084717, -0.58565521240234375, -0.39368307590484619, -0.26863986253738403, 0.59203094244003296, 0.64297747611999512, 0.40486058592796326 },
				{ 0.16611111111111113, -0.30416023731231689, -0.059751510620117188, -0.32816815376281738, 0.33555269241333008, -0.53373891115188599, -0.53637146949768066, -0.5610995888710022 },
				{ 0.18555555555555556, -0.19621372222900391, 0.58269977569580078, -0.23983120918273926, 0.48632341623306274, -0.46581026911735535, -0.43701311945915222, -0.59626322984695435 },
				{ 0.20500000000000002, -0.13424444198608398, 0.96899509429931641, -0.15601778030395508, 0.54281836748123169, -0.39694678783416748, -0.36945769190788269, -0.64131307601928711 },
				{ 0.22444444444444445, -0.13471794128417969, 1.0272045135498047, -0.15884935855865479, 0.52853059768676758, -0.41146868467330933, -0.38817775249481201, -0.63298261165618896 },
				{ 0.24388888888888891, -0.13342607021331787, 1.0443286895751953, -0.16366326808929443, 0.49978163838386536, -0.4439685046672821, -0.42573896050453186, -0.60980051755905151 },
				{ 0.26333333333333336, -0.13266968727111816, 1.0452432632446289, -0.17048418521881104, 0.471110999584198, -0.4804118275642395, -0.46366602182388306, -0.57643109560012817 },
			},
		},
		
		light_attack_bopp = {
			anim_event = "attack_swing_heavy_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod * 1.0,
			kind = "sweep",
			range_mod = 1.35,
			range_mod_add = 0.5,
			weapon_up_offset_mod = -0.25,
			width_mod = 30,
			height_mod = 5,
			sweep_z_offset = 0.10,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.75,
				end_time = 0.3,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.5,
				end_time = 0.75,
				},
			},
			allowed_chain_actions = {
				{ input="action_one_hold", start_time = 0.45, action="action_one", sub_action = "default", release_required = "action_two_hold"  },
				{ input="action_one", start_time = 0.45, action="action_one", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_two_hold", start_time = 0.45, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.45, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,

			
			
			
			damage_window_start = 0.19,
			damage_window_end = 0.27,
			push_radius = 3.0,
			hit_effect = "melee_hit_sword_1h",
			first_person_hit_anim = "hit_right_shake",
			
			
			hit_shield_stop_anim = "attack_hit",
			
			dedicated_target_range = 3,
			
			hit_mass_count = TANK_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.0,

			
			
			damage_profile = "heavy_slashing_tank",
			
			impact_sound_event = "stab_hit",
			no_damage_impact_sound_event = "stab_hit_armour",


			baked_sweep = {
				{ 0.15666666666666668, 0.77911746501922607, 0.0023984909057617188, -0.065209627151489258, -0.31193208694458008, -0.55084073543548584, 0.25485214591026306, -0.73097419738769531 },
				{ 0.18111111111111111, 0.73538410663604736, 0.00592803955078125, -0.17639625072479248, -0.2673724889755249, -0.63371104001998901, 0.24208888411521912, -0.68433564901351929 },
				{ 0.20555555555555557, 0.28557443618774414, 0.82270145416259766, -0.1771775484085083, 0.33348575234413147, -0.63474792242050171, -0.24538750946521759, -0.65243184566497803 },
				{ 0.23000000000000001, -0.27466428279876709, 0.93519878387451172, -0.14795994758605957, -0.50223827362060547, 0.44495585560798645, 0.62668067216873169, 0.3962857723236084 },
				{ 0.25444444444444447, -0.51859050989151001, 0.56451606750488281, -0.15850496292114258, -0.6075025200843811, 0.27481767535209656, 0.7233586311340332, 0.17935532331466675 },
				{ 0.27888888888888891, -0.54517489671707153, 0.14356422424316406, -0.16047525405883789, -0.65907341241836548, 0.12081519514322281, 0.74220806360244751, -0.012375323101878166 },
				{ 0.30333333333333334, -0.54481500387191772, 0.032813072204589844, -0.17058002948760986, -0.68017339706420898, 0.085313931107521057, 0.72682446241378784, -0.042567074298858643 },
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
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.75,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.25, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window= 0.0},
				{ input="action_one_hold", start_time = 0.25, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window= 0.0},
				{ input="action_one_hold", start_time = 0.25, end_time = 0.8, action = "action_one", sub_action = "light_attack_bopp", doubleclick_window= 0.0, hold_required = {"action_two_hold","action_one_hold"} },
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
			},
			push_radius = push_radius,
			push_angle = 100,
			outer_push_angle = 180,
			dedicated_target_range = 2.8,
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
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.polearm
weapon_template.display_unit = "units/weapons/weapon_display/display_2h_heavy_spears"
weapon_template.wield_anim = "to_polearm"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/polearm"
weapon_template.buff_type = "MELEE_2H"
weapon_template.weapon_type = "POLEARM"
weapon_template.max_fatigue_points = 8
weapon_template.dodge_count = 3
weapon_template.block_angle = 180
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.5
weapon_template.outer_block_fatigue_point_multiplier = 2
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.0 },
	change_dodge_speed = { external_optional_multiplier = 1.0 },
}


weapon_template.attack_meta_data = {
	tap_attack = {
		arc = 0,
	},
	hold_attack = {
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
		[DamageTypes.CLEAVE] = 			2,
		[DamageTypes.SPEED] = 			3,
		[DamageTypes.STAGGER] = 		3,
		[DamageTypes.DAMAGE] = 			4,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	3,
		[DamageTypes.CLEAVE] = 			4,
		[DamageTypes.SPEED] = 			2,
		[DamageTypes.STAGGER] = 		3,
		[DamageTypes.DAMAGE] = 			4,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_fast_attacks",
	"weapon_keyword_versatile",
	"weapon_keyword_high_agility",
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


weapon_template.wwise_dep_right_hand = { "wwise/two_handed_axes" }





return { ["two_handed_heavy_spears_template"] = weapon_template }
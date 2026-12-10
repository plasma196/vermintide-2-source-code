


local push_radius = 2.5
local time_mod = 0.85

local weapon_template = {}
weapon_template.actions = {
	action_one = {
		default = {
			anim_event = "attack_swing_charge_stab",
			anim_event_3p = "attack_swing_stab_charge",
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
					external_multiplier = 0.8,
				},
			},
			allowed_chain_actions = {
				{ input = "action_one_release", start_time = 0.0, end_time = 0.3, action = "action_one", sub_action = "light_attack_stab" },
				{ input = "action_one_release", start_time = 0.5, action = "action_one", sub_action = "heavy_attack_stab", force_release_input = "action_one_hold" },
				{ input = "action_two_hold", start_time = 0, action = "action_two", sub_action = "default" },
				{ input = "action_wield", start_time = 0.0, action = "action_wield", sub_action = "default" },
				{ input = "action_three", start_time = 0.4, action = "action_three", sub_action = "default"},
				{ input = "action_one_hold", start_time = 0.3, end_time = 1.5, action = nil, sub_action = nil, blocker = true },
				{ auto_chain = true, start_time = 0.7, action = "action_one", sub_action = "heavy_attack_stab" },
			},
		},
		default_left = {
			anim_event = "attack_swing_charge_down",
			anim_event_3p = "attack_swing_charge_left_diagonal",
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
					external_multiplier = 0.8,
				},
			},
			allowed_chain_actions = {
				{ input = "action_one_release", start_time = 0.0, end_time = 0.3, action = "action_one", sub_action = "light_attack_left" },
				{ input = "action_one_release", start_time = 0.5, action = "action_one", sub_action = "heavy_attack_down", force_release_input = "action_one_hold" },
				{ input = "action_two_hold", start_time = 0, action = "action_two", sub_action = "default" },
				{ input = "action_wield", start_time = 0.0, action = "action_wield", sub_action = "default" },
				{ input = "action_three", start_time = 0.4, action = "action_three", sub_action = "default"},
				{ input = "action_one_hold", start_time = 0.3, end_time = 1.5, action = nil, sub_action = nil, blocker = true },
				{ auto_chain = true, start_time = 0.7, action = "action_one", sub_action = "heavy_attack_down" },
			},
		},
		default_stab = {
			anim_event = "attack_swing_charge_stab",
			anim_event_3p = "attack_swing_stab_charge",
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
					external_multiplier = 0.8,
				},
			},
			allowed_chain_actions = {
				{ input = "action_one_release", start_time = 0.0, end_time = 0.3, action = "action_one", sub_action = "light_attack_stab_2" },
				{ input = "action_one_release", start_time = 0.5, action = "action_one", sub_action = "heavy_attack_stab", force_release_input = "action_one_hold" },
				{ input = "action_two_hold", start_time = 0, action = "action_two", sub_action = "default" },
				{ input = "action_wield", start_time = 0.0, action = "action_wield", sub_action = "default" },
				{ input = "action_three", start_time = 0.4, action = "action_three", sub_action = "default" },
				{ input = "action_one_hold", start_time = 0.3, end_time = 1.5, action = nil, sub_action = nil, blocker = true },
				{ auto_chain = true, start_time = 0.7, action = "action_one", sub_action = "heavy_attack_stab" },
			},
		},
		
		heavy_attack_down = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_down",
			anim_event_3p = "attack_swing_heavy_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			anim_time_scale = time_mod*1.2,
			kind = "sweep",
			range_mod = 1.4,
			height_mod = 5,
			width_mod = 20,
			
			sweep_z_offset = 0.15,
			weapon_up_offset_mod = 0.45,
			buff_data =
			{
				{
					buff_name = "planted_decrease_movement",
					start_time = 0.0,
					external_multiplier = 0.8,
					end_time = 0.5,
				},
				{
					buff_name = "planted_fast_decrease_movement",
					start_time = 0.2,
					external_multiplier = 1.4,
					end_time = 0.45,
				},
				{
					buff_name = "planted_fast_decrease_movement",
					start_time = 0.45,
					external_multiplier = 0.7,
					end_time = 0.7,
				},
			},
			allowed_chain_actions = {
				{ input = "action_one", start_time = 0.5, end_time = 1.15, action = "action_one", sub_action = "default_stab", release_required = "action_one_hold", doubleclick_window = 0.0},
				{ input = "action_one_hold", start_time = 0.5, end_time = 1.15, action = "action_one", sub_action = "default_stab", release_required = "action_one_hold", doubleclick_window = 0.0},
				{ input = "action_one", start_time = 1.15, action = "action_one", sub_action = "default", doubleclick_window = 0.0 },
				{ input = "action_two_hold", start_time = 0.45, action = "action_two", sub_action = "default" },
				{ input = "action_two_hold", start_time = 0.0, end_time = 0.15, action = "action_two", sub_action = "default" },
				{ input = "action_three", start_time = 0.4, action = "action_three", sub_action = "default" },
				{ input = "action_wield", start_time = 0.45, action = "action_wield", sub_action = "default" },
			},
			enter_function = function(attacker_unit, input_extension)
				return input_extension:reset_release_input()
			end,
			
			
			damage_window_start = 0.18,
			damage_window_end = 0.28,
			push_radius = 3.0,
			hit_effect = "melee_hit_axes_2h",

			first_person_hit_anim = "attack_hit",
			
			
			hit_shield_stop_anim = "attack_hit_shield",
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			dedicated_target_range = 3.0,
			

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			
			damage_profile = "heavy_slashing_smiter_polearm",

			baked_sweep = {
				{ 0.14666666666666667, 0.1771848201751709, 0.24810409545898438, 0.22307729721069336, -0.27876171469688416, -0.1155630350112915, -0.14245769381523132, -0.94267857074737549 },
				{ 0.17444444444444446, 0.13579344749450684, 0.29143524169921875, 0.39464759826660156, -0.22756542265415192, -0.080053366720676422, -0.11432849615812302, -0.96370869874954224 },
				{ 0.20222222222222222, 0.095712184906005859, 0.55266857147216797, 0.42367458343505859, 0.056553598493337631, -0.04086994007229805, -0.050519689917564392, -0.99628263711929321 },
				{ 0.23000000000000001, 0.041138648986816406, 0.90865612030029297, -0.029797554016113281, 0.4824996292591095, -0.016688067466020584, -0.036240983754396439, -0.87498700618743896 },
				{ 0.25777777777777777, 0.014157295227050781, 0.9199066162109375, -0.43559002876281738, 0.70669835805892944, -0.021084006875753403, -0.020985612645745277, -0.70688933134078979 },
				{ 0.28555555555555556, 0.0059072971343994141, 0.91434860229492188, -0.61070919036865234, 0.76702803373336792, -0.022678034380078316, -0.013540406711399555, -0.64106965065002441 },
				{ 0.31333333333333335, 0.0087606906890869141, 0.90907573699951172, -0.65588474273681641, 0.77500951290130615, -0.023742914199829102, -0.013615727424621582, -0.63135659694671631 },
			 },					
		},
		
		heavy_attack_stab = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_stab",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			anim_time_scale = time_mod*1.4,
			kind = "sweep",
			range_mod = 1.4,
			width_mod = 35,
			height_mod = 5,
			sweep_z_offset = 0.5,
			range_mod_add = 0.45,

			buff_data =
			{
				{
					buff_name = "planted_fast_decrease_movement",
					start_time = 0.0,
					external_multiplier = 1.4,
					end_time = 0.3,
				},
				{
					buff_name = "planted_fast_decrease_movement",
					start_time = 0.3,
					external_multiplier = 0.7,
					end_time = 0.7,
				},
			},
			allowed_chain_actions = {
				{ input = "action_one", start_time = 0.6, action = "action_one", sub_action = "default_left", release_required = "action_one_hold", doubleclick_window = 0.0 },
				{ input = "action_one_hold", start_time = 0.6, action = "action_one", sub_action = "default_left", release_required = "action_one_hold", doubleclick_window = 0.0 },
				{ input = "action_two_hold", start_time = 0.5, action = "action_two", sub_action = "default" },
				{ input = "action_two_hold", start_time = 0.0, end_time = 0.15, action = "action_two", sub_action = "default" },
				{ input = "action_three", start_time = 0.6, action = "action_three", sub_action = "default" },
				{ input = "action_wield", start_time = 0.5, action = "action_wield", sub_action = "default" },
			},
			enter_function = function(attacker_unit, input_extension)
				return input_extension:reset_release_input()
			end,
			
			
			damage_window_start = 0.20,
			damage_window_end = 0.3,
			push_radius = 3.0,
			hit_effect = "melee_hit_axes_2h",
			first_person_hit_anim = "attack_hit",
			
			hit_shield_stop_anim = "attack_hit_shield",
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			dedicated_target_range = 3.0,
			

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "heavy_slashing_smiter_stab_polearm",

			baked_sweep = {
				{ 0.16666666666666669, -0.20826005935668945, -0.057293415069580078, -0.28750914335250854, 0.58890265226364136, -0.30966338515281677, -0.31328773498535156, -0.67760831117630005 },
				{ 0.19444444444444445, -0.11007189750671387, 0.70783233642578125, -0.18695050477981567, 0.57380574941635132, -0.32877734303474426, -0.370383620262146, -0.65227937698364258 },
				{ 0.22222222222222224, -0.045606136322021484, 1.0123782157897949, -0.12269061803817749, 0.54565513134002686, -0.37042933702468872, -0.39354071021080017, -0.64044380187988281 },
				{ 0.25, -0.040210723876953125, 0.98815298080444336, -0.12361657619476318, 0.5509302020072937, -0.36548939347267151, -0.39014893770217896, -0.64084100723266602 },
				{ 0.27777777777777779, -0.035817146301269531, 0.98742580413818359, -0.1215088963508606, 0.5513378381729126, -0.3642960786819458, -0.3892071545124054, -0.64174193143844604 },
				{ 0.30555555555555558, -0.036809444427490234, 0.98774242401123047, -0.1223178505897522, 0.55201232433319092, -0.36225196719169617, -0.38798540830612183, -0.64305770397186279 },
				{ 0.33333333333333331, -0.039580106735229492, 0.98757696151733398, -0.12470430135726929, 0.55274826288223267, -0.36020871996879578, -0.38671624660491943, -0.64433658123016357 },
			 },						
		},
		
		light_attack_stab = {
			uninterruptible = true,
			anim_event = "attack_swing_stab",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod*1.0,
			total_time = 2.5,
			kind = "sweep",
			range_mod = 1.2,
			range_mod_add = 0.45,
			sweep_z_offset = 0.4,
			width_mod = 25,
			buff_data =
			{
				{
					buff_name = "planted_fast_decrease_movement",
					start_time = 0.0,
					external_multiplier = 1.1,
					end_time = 0.3,
				},
				{
					buff_name = "planted_fast_decrease_movement",
					start_time = 0.3,
					external_multiplier = 0.75,
					end_time = 0.7,
				},
			},
			allowed_chain_actions = {
				{ input = "action_one", start_time = 0.5, end_time = 1.0, action = "action_one", sub_action = "default_left" },
				{ input = "action_one_hold", start_time = 0.5, end_time = 1.0, action = "action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input = "action_one", start_time = 1.0, action = "action_one", sub_action = "default" },
				{ input = "action_two_hold", start_time = 0.00, end_time = 0.15, action = "action_two", sub_action = "default" },
				{ input = "action_two_hold", start_time = 0.35, action = "action_two", sub_action = "default" },
				{ input = "action_wield", start_time = 0.45, action = "action_wield", sub_action = "default" },
				{ input = "action_three", start_time = 0.5, action = "action_three", sub_action = "default" },
			},
			damage_window_start = 0.15,
			damage_window_end = 0.35,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",
			hit_effect = "melee_hit_axes_2h",
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "medium_slashing_smiter_stab",
			
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 

			baked_sweep = {
				{ 0.11666666666666667, -0.23340988159179688, -1.019686222076416, -0.38261044025421143, 0.658061683177948, -0.14010041952133179, -0.13169695436954498, -0.72799909114837646 },
				{ 0.16111111111111109, -0.20256662368774414, -0.55759525299072266, -0.30137503147125244, 0.63373619318008423, -0.20582693815231323, -0.20511415600776672, -0.71689742803573608 },
				{ 0.20555555555555555, -0.050734043121337891, 0.86716699600219727, -0.13626396656036377, 0.5628085732460022, -0.32482954859733582, -0.33923441171646118, -0.68018543720245361 },
				{ 0.24999999999999997, -0.056370019912719727, 0.774200439453125, -0.14421987533569336, 0.56594711542129517, -0.32265990972518921, -0.34075745940208435, -0.67784863710403442 },
				{ 0.2944444444444444, -0.053323030471801758, 0.71895837783813477, -0.15109544992446899, 0.56687343120574951, -0.32255756855010986, -0.34519299864768982, -0.67487251758575439 },
				{ 0.3388888888888888, -0.054024934768676758, 0.66526603698730469, -0.17336750030517578, 0.56149965524673462, -0.32443681359291077, -0.34794440865516663, -0.6770477294921875 },
				{ 0.3833333333333333, -0.066165685653686523, 0.6080622673034668, -0.22345799207687378, 0.53832453489303589, -0.33550688624382019, -0.34849947690963745, -0.69006514549255371 },
			 },			
		},
		
		light_attack_left = {
			uninterruptible = true,
			anim_event = "attack_swing_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod*1.0,
			total_time = 2.5,
			kind = "sweep",
			range_mod = 1.2,
			weapon_up_offset_mod = 0.45,
			sweep_z_offset = 0.15,
			width_mod = 25,
			height_mod = 5,
			buff_data =
			{
				{
					buff_name = "planted_decrease_movement",
					start_time = 0.0,
					external_multiplier = 0.75,
					end_time = 0.3,
				},
				{
					buff_name = "planted_fast_decrease_movement",
					start_time = 0.3,
					external_multiplier = 1.2,
					end_time = 0.5,
				},
				{
					buff_name = "planted_decrease_movement",
					start_time = 0.5,
					external_multiplier = 0.75,
					end_time = 0.6,
				},
			},
			allowed_chain_actions = {
				{ input = "action_one", start_time = 0.6, end_time = 1.0, action = "action_one", sub_action = "default_stab" },
				{ input = "action_one_hold", start_time = 0.6, end_time = 1.0, action = "action_one", sub_action = "default_stab", release_required = "action_one_hold"  },
				{ input = "action_one", start_time = 1.0, action = "action_one", sub_action = "default" },
				{ input = "action_two_hold", start_time = 0.45, action = "action_two", sub_action = "default" },
				{ input = "action_wield", start_time = 0.45, action = "action_wield", sub_action = "default" },
				{ input = "action_three", start_time = 0.6, action = "action_three", sub_action = "default" },
			},
			damage_window_start = 0.22,
			damage_window_end = 0.30,
			
			dedicated_target_range = 2,
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,
			first_person_hit_anim = "attack_hit",
			
			hit_shield_stop_anim = "attack_hit_shield",

			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_axes_2h",

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "medium_slashing_linesman_spear",
			
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 

			baked_sweep = {
				{ 0.18666666666666668, 0.48894214630126953, 0.22974443435668945, 0.23005729913711548, -0.19514806568622589, -0.26107141375541687, 0.10891412198543549, -0.93909358978271484 },
				{ 0.21111111111111111, 0.55107688903808594, 0.26809549331665039, 0.21851187944412231, -0.16188536584377289, -0.32012689113616943, 0.098565168678760529, -0.9282224178314209 },
				{ 0.23555555555555555, 0.59148716926574707, 0.37277412414550781, 0.16976302862167358, -0.12081477791070938, -0.41237488389015198, 0.076633855700492859, -0.89970993995666504 },
				{ 0.26000000000000001, 0.030561685562133789, 0.81919717788696289, -0.15786367654800415, 0.47677567601203918, -0.31740137934684753, -0.34722697734832764, -0.74254614114761353 },
				{ 0.28444444444444444, -0.35588335990905762, 0.56305742263793945, -0.37356698513031006, 0.71763676404953003, -0.20181490480899811, -0.54479765892028809, -0.38401022553443909 },
				{ 0.30888888888888888, -0.46110677719116211, 0.33093881607055664, -0.43021458387374878, 0.75536590814590454, -0.13133779168128967, -0.57418447732925415, -0.28720188140869141 },
				{ 0.33333333333333331, -0.53310346603393555, 0.25893497467041016, -0.48944336175918579, 0.74389100074768066, -0.022364933043718338, -0.58460491895675659, -0.32305282354354858 },
			 },			
		},
		
		light_attack_stab_2 = {
			anim_event = "attack_swing_stab_02",
			anim_event_3p = "attack_swing_stab",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod*1.0,
			total_time = 2.5,
			kind = "sweep",
			range_mod = 1.2,
			range_mod_add = 0.45,
			sweep_z_offset = 0.15,
			width_mod = 25,
			height_mod = 5,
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
					external_multiplier = 0.75,
					end_time = 0.75,
				},
			},
			allowed_chain_actions = {
				{ input = "action_one", start_time = 0.5, end_time = 1.8, action = "action_one", sub_action = "default_left" },
				{ input = "action_one_hold", start_time = 0.5, end_time = 1.8, action = "action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input = "action_one", start_time = 1.8, action = "action_one", sub_action = "default" },
				{ input = "action_two_hold", start_time = 0.45, action = "action_two", sub_action = "default" },
				{ input = "action_wield", start_time = 0.45, action = "action_wield", sub_action = "default" },
				{ input = "action_three", start_time = 0.45, action = "action_three", sub_action = "default" },
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			headshot_multiplier = 1.5,
			
			
			damage_window_start = 0.15,
			damage_window_end = 0.35,
			push_radius = 3.0,
			hit_effect = "melee_hit_axes_2h",
			first_person_hit_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",
			
			dedicated_target_range = 2.8,
			
			additional_critical_strike_chance = 0.0,
			
			use_precision_sweep = true,
			
			damage_profile = "medium_slashing_smiter_stab",
			
			impact_sound_event = "stab_hit",
			no_damage_impact_sound_event = "stab_hit_armour",

			baked_sweep = {
				{ 0.11666666666666667, -0.34378194808959961, -0.46683979034423828, -0.311015784740448, 0.4621850848197937, -0.38948732614517212, -0.35345244407653809, -0.71397197246551514 },
				{ 0.16111111111111109, -0.28123736381530762, 0.075029373168945313, -0.097570538520812988, 0.44255924224853516, -0.51598250865936279, -0.4778362512588501, -0.55639553070068359 },
				{ 0.20555555555555555, -0.1593024730682373, 0.84826278686523438, -0.054481446743011475, -0.36569175124168396, 0.5791548490524292, 0.53786206245422363, 0.49148106575012207 },
				{ 0.24999999999999997, -0.16116118431091309, 0.77076292037963867, -0.05580437183380127, -0.37156680226325989, 0.57664376497268677, 0.5411497950553894, 0.48639178276062012 },
				{ 0.2944444444444444, -0.15718269348144531, 0.7204442024230957, -0.062959253787994385, -0.37340351939201355, 0.57361924648284912, 0.54274553060531616, 0.48678344488143921 },
				{ 0.3388888888888888, -0.15926599502563477, 0.66625070571899414, -0.083491802215576172, -0.37074819207191467, 0.57225340604782104, 0.5518953800201416, 0.48008668422698975 },
				{ 0.3833333333333333, -0.17290306091308594, 0.60976982116699219, -0.13294517993927002, -0.35421720147132874, 0.56450092792510986, 0.56433707475662231, 0.48722940683364868 },
			 },			
		},
		
		light_attack_bopp = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_left",
			anim_event_3p = "attack_swing_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.25,
			anim_time_scale = time_mod * 1.15,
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
				
				external_multiplier = 1.4,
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
				{ input="action_one", start_time = 0.5, action="action_one", sub_action = "default_left", release_required = "action_two_hold"},
				{ input="action_one_hold", start_time = 0.5, action="action_one", sub_action = "default_left", release_required = "action_two_hold" },
				{ input="action_two_hold", start_time = 0.8, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
				{ input="action_three", start_time = 0.5, action="action_three", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,
			damage_window_start = 0.3,
			damage_window_end = 0.41,
			hit_effect = "melee_hit_sword_1h",
			
			hit_stop_anim = "attack_hit",
			hit_armor_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit",
			
			dedicated_target_range = 2.8,

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "medium_slashing_linesman_spear",
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			charge_value = "heavy_attack",

			baked_sweep = {
				{ 0.26666666666666666, -0.37908482551574707, 0.26669073104858398, 0.018985271453857422, -0.27753597497940063, 0.55125939846038818, -0.065872550010681152, -0.78405851125717163 },
				{ 0.2961111111111111, -0.34456467628479004, 0.33277177810668945, 0.0093850493431091309, -0.18649183213710785, 0.56197339296340942, -0.023879669606685638, -0.80550390481948853 },
				{ 0.32555555555555554, -0.26266217231750488, 0.48588037490844727, 0.013748586177825928, -0.0018038649577647448, 0.55226343870162964, 0.069239571690559387, -0.83078742027282715 },
				{ 0.35499999999999998, 0.14976716041564941, 0.77892255783081055, -0.07999110221862793, 0.45843833684921265, 0.40212211012840271, 0.29991868138313293, -0.7336081862449646 },
				{ 0.38444444444444442, 0.58730077743530273, 0.65619039535522461, -0.28511273860931396, 0.75211822986602783, 0.16233544051647186, 0.42594653367996216, -0.47595685720443726 },
				{ 0.41388888888888886, 0.61858201026916504, 0.6223902702331543, -0.31180775165557861, 0.75746357440948486, 0.15866993367671967, 0.42762768268585205, -0.46712669730186462 },
				{ 0.4433333333333333, 0.61504554748535156, 0.60407161712646484, -0.32566440105438232, 0.75360506772994995, 0.16510675847530365, 0.42466956377029419, -0.47378787398338318 },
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
				{ input = "action_one", start_time = 0.25, action = "action_one", sub_action = "default", release_required = "action_two_hold"},
				{ input = "action_one_hold", start_time = 0.25, action = "action_one", sub_action = "default", release_required = "action_two_hold"},
				{ input = "action_one_hold", start_time = 0.25, end_time = 0.8, action = "action_one", sub_action = "light_attack_bopp", doubleclick_window = 0.0, hold_required = {"action_two_hold","action_one_hold"} },
				{ input = "action_two_hold", start_time = 0.45, action = "action_two", sub_action = "default" },
				{ input = "action_wield", start_time = 0.4, action = "action_wield", sub_action = "default" },
				{ input = "action_three", start_time = 0.25, action = "action_three", sub_action = "default" },
			},
			push_radius = push_radius,
			push_angle = 100,
			outer_push_angle = 180,
			dedicated_target_range = 2,
			damage_window_start = 0.05,
			damage_window_end = 0.2,
			hit_effect = "melee_hit_sword_1h",
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			chain_condition_func = function(attacker_unit, input_extension)
				local status_extension = ScriptUnit.extension(attacker_unit, "status_system")

				return not status_extension:fatigued()
			end,
			
			damage_profile_inner = "billhook_medium_push",
			damage_profile_outer = "billhook_light_push",
			
			charge_value = "action_push",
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
				{ input = "action_wield", start_time = 0.2, action = "action_wield", sub_action = "default" },
				{ input = "action_one", start_time = 0.2, action = "action_one", sub_action = "push", hold_required = {"action_two_hold" }, doubleclick_window = 0.0 },
				{ input = "action_one", start_time = 0.2, action = "action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window = 0.0 },
			},
		},
	},
	
	action_three = {
		default = {
			anim_event = "attack_swing_down",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			
			
			
			
			total_time = 1.5,
			anim_time_scale = time_mod*1.4,
			hit_time = 0.2,
			kind = "sweep",
			range_mod = 1.35,
			weapon_up_offset_mod = 0.25,
			width_mod = 20,
			height_mod = 4,
			sweep_z_offset = 0.10,
			buff_data =
			{
				{
					buff_name = "planted_decrease_movement",
					start_time = 0.0,
					external_multiplier = 0.8,
					end_time = 0.2,
				},
				{
					buff_name = "planted_fast_decrease_movement",
					start_time = 0.2,
					external_multiplier = 1.4,
					end_time = 0.7,
				},
				{
					buff_name = "planted_fast_decrease_movement",
					start_time = 0.45,
					external_multiplier = 0.7,
					end_time = 0.7,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.5, action="action_one", sub_action = "default_left"},
				{ input="action_three", start_time = 0.8, action="action_three", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.8, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.8, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			chain_condition_func = function(attacker_unit, input_extension)
				local status_extension = ScriptUnit.extension(attacker_unit, "status_system")

				return not status_extension:fatigued()
			end,
			add_fatigue_on_hit = true,
			fatigue_cost = "action_stun_push",
			headshot_multiplier = 1.5,
			
			damage_window_start = 0.23,
			damage_window_end = 0.33,
			push_radius = 3.0,
			hit_effect = "melee_hit_axes_2h",
			first_person_hit_anim = "attack_hit_pull",
			
			
			dedicated_target_range = 4.8,
			
			additional_critical_strike_chance = 0.0,
			
			use_precision_sweep = true,
			
			damage_profile = "light_slashing_smiter_pull",
			
			impact_sound_event = "Play_weapon_billhook_grab",
			no_damage_impact_sound_event = "stab_hit_armour",

			baked_sweep = {
				{ 0.19666666666666668, 0.040376424789428711, 0.73071718215942383, -0.057839095592498779, 0.41215899586677551, -0.21872210502624512, -0.18176718056201935, -0.86559015512466431 },
				{ 0.22444444444444445, 0.0071482658386230469, 0.81771135330200195, -0.12067407369613647, 0.40599960088729858, -0.21409426629543304, -0.17874522507190704, -0.87027472257614136 },
				{ 0.25222222222222224, -0.041771650314331055, 0.90853977203369141, -0.22181558609008789, 0.50854635238647461, -0.18908983469009399, -0.17493049800395966, -0.82159906625747681 },
				{ 0.28000000000000003, -0.060883283615112305, 0.97851276397705078, -0.27232158184051514, 0.60856837034225464, -0.18310496211051941, -0.1598314493894577, -0.75536155700683594 },
				{ 0.30777777777777782, -0.13125514984130859, 1.0190706253051758, -0.34999299049377441, 0.68303906917572021, -0.13202022016048431, -0.14885218441486359, -0.70275974273681641 },
				{ 0.33555555555555561, -0.18783974647521973, 1.0281105041503906, -0.39269477128982544, 0.7099837064743042, -0.10108481347560883, -0.13878694176673889, -0.68296653032302856 },
				{ 0.36333333333333334, -0.23166179656982422, 1.0253267288208008, -0.42014390230178833, 0.72224122285842896, -0.09295160323381424, -0.13708274066448212, -0.67151767015457153 },
			 },			
		},
	},
	
    action_inspect = ActionTemplates.action_inspect,
    action_wield = ActionTemplates.wield,
}

weapon_template.right_hand_unit = "units/weapons/player/wpn_empire_short_sword/wpn_empire_short_sword"
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.polearm
weapon_template.display_unit = "units/weapons/weapon_display/display_2h_billhooks"
weapon_template.wield_anim = "to_2h_billhook"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/2h_billhook"
weapon_template.buff_type = "MELEE_2H"
weapon_template.weapon_type = "POLEARM"
weapon_template.max_fatigue_points = 6
weapon_template.dodge_count = 3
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
		[DamageTypes.ARMOR_PIERCING] = 	2,
		[DamageTypes.CLEAVE] = 			4,
		[DamageTypes.SPEED] = 			3,
		[DamageTypes.STAGGER] = 		1,
		[DamageTypes.DAMAGE] = 			2,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	3,
		[DamageTypes.CLEAVE] = 			0,
		[DamageTypes.SPEED] = 			2,
		[DamageTypes.STAGGER] = 		3,
		[DamageTypes.DAMAGE] = 			5,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_wide_sweeps",
	"weapon_keyword_armour_piercing",
	"weapon_keyword_versatile",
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

weapon_template.tooltip_special_action_description = "special_action_billhook"


weapon_template.wwise_dep_right_hand = { "wwise/two_handed_axes" }





return { ["two_handed_billhooks_template"] = weapon_template }
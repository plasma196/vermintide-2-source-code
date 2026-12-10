



local push_radius = 2.5 
local time_mod = 0.9

local weapon_template = {}
weapon_template.actions = {
	action_one = {
		default = {
			anim_event = "attack_swing_charge_left_diagonal",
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
				
				external_multiplier = 0.25,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_last"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.2, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.8, action="action_one", sub_action = "heavy_attack"},
			},
		},
		default_right = {
			anim_event = "attack_swing_charge_left_pose",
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
				
				external_multiplier = 0.25,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_upper"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_right_up"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.2, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.8, action="action_one", sub_action = "heavy_attack_right_up"},
			},
		},
		default_left = {
			anim_event = "attack_swing_charge_right_pose",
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
				
				external_multiplier = 0.25,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.2, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.8, action="action_one", sub_action = "heavy_attack_left"},
			},
		},
		default_last = {
			anim_event = "attack_swing_charge_left_pose",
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
				
				external_multiplier = 0.25,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_right_up"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.2, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.8, action="action_one", sub_action = "heavy_attack_right_up"},
			},
		},
		
		heavy_attack = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_down",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.20,
			anim_time_scale = time_mod * 1.3,
			kind = "sweep",
			range_mod = 1.37,
			width_mod = 25,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				

				external_multiplier = 0.5, 
				end_time = 0.2,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, action="action_one", sub_action = "default_right", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.6, action="action_one", sub_action = "default_right", release_required = "action_one_hold" },
				{ input="action_two_hold", start_time = 0.55, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.2,
			damage_window_end = 0.28,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",

			use_precision_sweep = true,
			

			damage_profile = "mace_1h_heavy_smiter_vertical", 

			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.6, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			baked_sweep = {
				{ 0.16666666666666669, 0.21458780765533447, 0.43455886840820313, 0.18754076957702637, -0.68622314929962158, -0.14708790183067322, 0.057407639920711517, -0.71004742383956909 },
				{ 0.19111111111111112, 0.17167961597442627, 0.50800418853759766, 0.15794229507446289, -0.5611456036567688, -0.13911658525466919, 0.014922440052032471, -0.81580603122711182 },
				{ 0.21555555555555558, 0.11244094371795654, 0.61758995056152344, 0.060847043991088867, -0.27217692136764526, -0.11460765451192856, -0.026804253458976746, -0.95502161979675293 },
				{ 0.24000000000000002, 0.056808114051818848, 0.66941642761230469, -0.1325376033782959, 0.17774415016174316, -0.074435412883758545, -0.041372325271368027, -0.98038500547409058 },
				{ 0.26444444444444448, -0.015893101692199707, 0.61613655090332031, -0.35719060897827148, 0.67466908693313599, -0.026273583993315697, -0.060172006487846375, -0.73519432544708252 },
				{ 0.28888888888888892, -0.060749411582946777, 0.45755672454833984, -0.57207036018371582, 0.92443561553955078, -0.017770435661077499, -0.13520181179046631, -0.35612279176712036 },
				{ 0.31333333333333335, -0.053920865058898926, 0.22417068481445313, -0.62840127944946289, 0.97847628593444824, -0.023168889805674553, -0.20452655851840973, -0.014707032591104507 },
			 },			
		},
		
		
		heavy_attack_left = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_right_up",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.20,
			anim_time_scale = time_mod * 1.3,
			kind = "sweep",
			range_mod = 1.37,
			width_mod = 25,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				

				external_multiplier = 0.7, 
				end_time = 0.2,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, action="action_one", sub_action = "default_last", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.6, action="action_one", sub_action = "default_last", release_required = "action_one_hold" },
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.45,
			damage_window_end = 0.60,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			

			impact_sound_event = "hammer_2h_hit", 
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_mass_count = TANK_HIT_MASS_COUNT,
			
			hit_effect = "melee_hit_hammers_1h",
			slide_armour_hit = true, 
			use_precision_sweep = false,
			

			damage_profile = "mace_1h_heavy_tank_diag", 
			
			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.6, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			baked_sweep = {
				{ 0.41666666666666669, -0.18067562580108643, 0.47675323486328125, -0.1889808177947998, -0.28625547885894775, 0.79835116863250732, -0.3163127601146698, -0.42501702904701233 },
				{ 0.45277777777777778, 0.016138315200805664, 0.52004432678222656, -0.095281839370727539, -0.18111515045166016, 0.86375683546066284, -0.090223029255867004, -0.46149897575378418 },
				{ 0.48888888888888887, 0.17859053611755371, 0.47287273406982422, -0.04346013069152832, -0.02185196615755558, 0.86515426635742188, 0.21175472438335419, -0.45408204197883606 },
				{ 0.52500000000000002, 0.26116418838500977, 0.41361141204833984, -0.023511648178100586, 0.17924632132053375, 0.70116341114044189, 0.60428059101104736, -0.33329501748085022 },
				{ 0.56111111111111112, 0.36661219596862793, 0.42451381683349609, -0.038444757461547852, 0.31247645616531372, 0.45819973945617676, 0.79161369800567627, -0.25643554329872131 },
				{ 0.59722222222222221, 0.41482925415039063, 0.31106376647949219, -0.1164085865020752, 0.49021989107131958, 0.2197524756193161, 0.83806198835372925, -0.095107525587081909 },
				{ 0.6333333333333333, 0.40698754787445068, 0.18103408813476563, -0.37777400016784668, 0.56184762716293335, 0.08191739022731781, 0.82114702463150024, -0.057743862271308899 },
			 },			
		},
		
		
		heavy_attack_right_up = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_left_up",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.20,
			anim_time_scale = time_mod * 1.3,
			kind = "sweep",
			range_mod = 1.37,
			width_mod = 25,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				

				external_multiplier = 0.7, 
				end_time = 0.2,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.6, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.35,
			damage_window_end = 0.48,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			

			impact_sound_event = "hammer_2h_hit", 
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_mass_count = TANK_HIT_MASS_COUNT,
			
			hit_effect = "melee_hit_hammers_1h",
			slide_armour_hit = true, 

			use_precision_sweep = false,
			

			damage_profile = "mace_1h_heavy_tank_diag", 
			
			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.6, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			baked_sweep = {
				{ 0.31666666666666665, 0.50028008222579956, 0.50584316253662109, -0.24350106716156006, -0.18271173536777496, -0.776508629322052, 0.27854213118553162, -0.53485053777694702 },
				{ 0.34944444444444445, 0.40379360318183899, 0.60677051544189453, -0.19517326354980469, -0.10408088564872742, -0.82934176921844482, 0.13875885307788849, -0.53113603591918945 },
				{ 0.38222222222222219, 0.18211853504180908, 0.61983966827392578, -0.13387322425842285, 0.015684394165873528, 0.84128046035766602, 0.21016494929790497, 0.49782714247703552 },
				{ 0.41499999999999998, -0.030119001865386963, 0.56839179992675781, -0.09688115119934082, -0.10499835759401321, 0.73098534345626831, 0.56394845247268677, 0.36959162354469299 },
				{ 0.44777777777777772, -0.19824910163879395, 0.39790248870849609, -0.032163858413696289, -0.27015671133995056, 0.54557561874389648, 0.76239365339279175, 0.21935947239398956 },
				{ 0.48055555555555551, -0.31687158346176147, 0.17598628997802734, -0.014933586120605469, -0.45303875207901001, 0.2620689868927002, 0.8294142484664917, 0.19531445205211639 },
				{ 0.51333333333333331, -0.30558228492736816, -0.010802268981933594, -0.08144688606262207, -0.52455419301986694, 0.030169205740094185, 0.81253629922866821, 0.25242328643798828 },
			 },			
		},
		
		light_attack_left = {
			anim_event = "attack_swing_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod * 0.95,
			range_mod = 1.37,
			width_mod = 25,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.8,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.85, end_time = 1.25, action="action_one", sub_action = "default" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.33,
			damage_window_end = 0.42,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_mass_count = TANK_HIT_MASS_COUNT,
			
			hit_effect = "melee_hit_hammers_1h",

			use_precision_sweep = false,
			
			damage_profile = "light_blunt_tank",

			baked_sweep = {
				{ 0.29666666666666669, 0.29688936471939087, 0.49871730804443359, -0.024688959121704102, -0.49300989508628845, -0.379343181848526, 0.25456848740577698, -0.7404288649559021 },
				{ 0.32277777777777777, 0.20303428173065186, 0.55541038513183594, -0.080805301666259766, -0.35616031289100647, -0.41125431656837463, 0.18346385657787323, -0.8187556266784668 },
				{ 0.34888888888888892, 0.10077089071273804, 0.59718704223632813, -0.1559135913848877, -0.090769462287425995, -0.41988343000411987, 0.087102018296718597, -0.89881700277328491 },
				{ 0.375, -0.071437597274780273, 0.47631740570068359, -0.2433021068572998, 0.4690452516078949, -0.31005394458770752, -0.29639589786529541, -0.77201849222183228 },
				{ 0.40111111111111108, -0.18122345209121704, 0.36538219451904297, -0.26127099990844727, 0.76020240783691406, -0.11286941170692444, -0.51119959354400635, -0.38474380970001221 },
				{ 0.42722222222222217, -0.24335390329360962, 0.3079376220703125, -0.28750157356262207, 0.78705865144729614, -0.067508339881896973, -0.54621511697769165, -0.27862226963043213 },
				{ 0.45333333333333331, -0.2928769588470459, 0.23108196258544922, -0.31189322471618652, 0.78795903921127319, -0.065949670970439911, -0.54303640127182007, -0.28263536095619202 },
			 },			
		},
		
		light_attack_right = {
			anim_event = "attack_swing_right_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod * 1.1,
			range_mod = 1.37,
			width_mod = 25,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.8,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, end_time = 1.25, action="action_one", sub_action = "default_last" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.36,
			damage_window_end = 0.49,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_mass_count = TANK_HIT_MASS_COUNT,
			
			hit_effect = "melee_hit_hammers_1h",

			use_precision_sweep = false,
			
			damage_profile = "light_blunt_tank",

			baked_sweep = {
				{ 0.32666666666666666, -0.15179634094238281, 0.36910486221313477, -0.085828661918640137, -0.38675689697265625, 0.39321428537368774, -0.23680485785007477, -0.7998281717300415 },
				{ 0.35944444444444446, -0.042584419250488281, 0.43310546875, -0.096850275993347168, -0.22751112282276154, 0.46541821956634521, -0.12680691480636597, -0.84589868783950806 },
				{ 0.39222222222222219, 0.074113845825195313, 0.47009801864624023, -0.12025332450866699, -0.016115574166178703, 0.49403548240661621, 0.0044846618548035622, -0.86928081512451172 },
				{ 0.42499999999999999, 0.12717533111572266, 0.44898748397827148, -0.14241981506347656, 0.1855521947145462, 0.47525185346603394, 0.11657372862100601, -0.85212481021881104 },
				{ 0.45777777777777773, 0.28962612152099609, 0.30338001251220703, -0.22996854782104492, 0.56212234497070313, 0.32805109024047852, 0.37001258134841919, -0.66294175386428833 },
				{ 0.49055555555555552, 0.42591762542724609, 0.097223281860351563, -0.35876893997192383, 0.73597174882888794, 0.14370180666446686, 0.50204610824584961, -0.43086561560630798 },
				{ 0.52333333333333332, 0.46581554412841797, -0.041691780090332031, -0.40539073944091797, 0.78524476289749146, 0.098300307989120483, 0.55020207166671753, -0.2664685845375061 },
			 },			
		},
		
		light_attack_last = {
			anim_event = "attack_swing_down",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod * 1.15,
			width_mod = 37,
			kind = "sweep",
			range_mod = 1.25,
			sweep_z_offset = 0.05,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.8,
				end_time = 0.25,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.25,
				
				external_multiplier = 1.1,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.50, end_time = 1.25, action="action_one", sub_action = "default_right" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.35,
			damage_window_end = 0.5,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",

			use_precision_sweep = true,
			

			damage_profile = "mace_1h_light_smiter_vertical", 
			
			aim_assist_ramp_multiplier = 0.6, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 
			

			baked_sweep = {
				{ 0.31666666666666665, 0.18311974406242371, 0.43997859954833984, 0.080106973648071289, -0.62367087602615356, -0.12322568893432617, 0.17928785085678101, -0.75080353021621704 },
				{ 0.35277777777777775, 0.13547354936599731, 0.57361888885498047, -0.029468774795532227, -0.43458235263824463, -0.10321971774101257, 0.16886903345584869, -0.87861663103103638 },
				{ 0.3888888888888889, 0.058131575584411621, 0.57233619689941406, -0.23548603057861328, 0.082186803221702576, -0.0903492271900177, 0.074493438005447388, -0.98971360921859741 },
				{ 0.42499999999999999, 0.0028592944145202637, 0.49876499176025391, -0.34173870086669922, 0.59422445297241211, -0.056656740605831146, -0.048450782895088196, -0.80083698034286499 },
				{ 0.46111111111111114, -0.11521852016448975, 0.30874824523925781, -0.43164098262786865, 0.85028976202011108, -0.032851524651050568, -0.13741916418075562, -0.50699520111083984 },
				{ 0.49722222222222223, -0.22674185037612915, 0.079235076904296875, -0.50170612335205078, 0.95498031377792358, -0.013496215455234051, -0.18144139647483826, -0.2343277633190155 },
				{ 0.53333333333333333, -0.22739368677139282, 0.025782585144042969, -0.48672056198120117, 0.97739118337631226, -0.013860198669135571, -0.18533112108707428, -0.1008303314447403 },
			 },
		},
		light_attack_upper = {
			anim_event = "attack_swing_left_diagonal_last",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod * 1.4,
			range_mod = 1.37,
			width_mod = 30,
			sweep_z_offset = 0.05,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.6,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.75, end_time = 1.25, action="action_one", sub_action = "default_left" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.38,
			damage_window_end = 0.52,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			
			
			
			impact_sound_event = "blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",

			use_precision_sweep = false,
			

			damage_profile = "mace_1h_light_smiter_vertical", 

			hit_mass_count = TANK_HIT_MASS_COUNT,
			
			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			baked_sweep = {
				{ 0.34666666666666668, 0.45410615205764771, 0.55045127868652344, -0.33908343315124512, 0.1267274022102356, 0.82483094930648804, -0.34155404567718506, 0.4323597252368927 },
				{ 0.38111111111111112, 0.11531221866607666, 0.7142486572265625, -0.23909521102905273, -0.21459168195724487, 0.86871188879013062, -0.045858141034841537, 0.44405761361122131 },
				{ 0.41555555555555557, -0.1141851544380188, 0.62171745300292969, -0.077461719512939453, -0.22842346131801605, 0.73125958442687988, 0.55005878210067749, 0.33244171738624573 },
				{ 0.45000000000000001, -0.25894802808761597, 0.45292949676513672, 0.050142526626586914, -0.37184014916419983, 0.37780353426933289, 0.8283352255821228, 0.1812736839056015 },
				{ 0.48444444444444446, -0.37387019395828247, 0.21571159362792969, 0.097117424011230469, -0.33939811587333679, 0.14121007919311523, 0.89524471759796143, 0.25180467963218689 },
				{ 0.51888888888888896, -0.36918234825134277, -0.23071479797363281, 0.087837934494018555, -0.46237212419509888, -0.014604327268898487, 0.85212194919586182, 0.24471808969974518 },
				{ 0.55333333333333334, -0.28013324737548828, -0.48129463195800781, -0.0028548240661621094, -0.51042407751083374, -0.084073647856712341, 0.82861596345901489, 0.21399642527103424 },
			 },			
		},
		
		light_attack_bopp = {
			anim_event = "attack_swing_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod * 1.2,
			range_mod = 1.37,
			width_mod = 25,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.6,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.75, end_time = 1.8, action="action_one", sub_action = "default_left" },
				{ input="action_one", start_time = 1.8, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.7, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.31,
			damage_window_end = 0.47,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_mass_count = TANK_HIT_MASS_COUNT,
			
			hit_effect = "melee_hit_hammers_1h",
			slide_armour_hit = true, 

			use_precision_sweep = false,
			

			damage_profile = "mace_1h_light_tank_horizontal", 
			

			baked_sweep = {
				{ 0.27666666666666667, 0.28147774934768677, 0.62268161773681641, -0.15244650840759277, -0.42113059759140015, -0.62376976013183594, 0.29830464720726013, -0.5870048999786377 },
				{ 0.31444444444444442, 0.088396787643432617, 0.63928127288818359, -0.18016982078552246, -0.25328981876373291, -0.66714352369308472, 0.17245395481586456, -0.67898702621459961 },
				{ 0.35222222222222221, -0.09179532527923584, 0.54552555084228516, -0.18488717079162598, 0.0035706288181245327, -0.6853293776512146, -0.082151509821414948, -0.7235758900642395 },
				{ 0.39000000000000001, -0.091045022010803223, 0.19211387634277344, -0.15971469879150391, -0.4902234673500061, 0.43399593234062195, 0.62612617015838623, 0.42343178391456604 },
				{ 0.42777777777777776, -0.065698504447937012, 0.15018844604492188, -0.1592562198638916, -0.59018754959106445, 0.23909620940685272, 0.74142897129058838, 0.21164771914482117 },
				{ 0.4655555555555555, -0.10715401172637939, 0.10743236541748047, -0.16434526443481445, -0.57744079828262329, 0.22261996567249298, 0.76345181465148926, 0.1847803145647049 },
				{ 0.5033333333333333, -0.11633217334747314, 0.088829994201660156, -0.18531203269958496, -0.5753210186958313, 0.19050499796867371, 0.78439211845397949, 0.13207031786441803 },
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
				{ input="action_one", start_time = 0.3, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window = 0.0},
				{ input="action_one_hold", start_time = 0.3, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window = 0.0},
				{ input="action_one_hold", start_time = 0.25, end_time = 0.8, action="action_one", sub_action = "light_attack_bopp", doubleclick_window = 0.0, hold_required = {"action_two_hold","action_one_hold"} },
				{ input="action_two_hold", start_time = 0.45, action="action_two", sub_action = "default"},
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
				{ input="action_one", start_time = 0.2, action="action_one", sub_action = "push", hold_required = {"action_two_hold"}, doubleclick_window = 0.0},
				{ input="action_one", start_time = 0.2, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window = 0.0},
				{ input="action_wield", start_time = 0.2, action="action_wield", sub_action = "default"},
			},
		},
	},
	
    action_inspect = ActionTemplates.action_inspect,
    action_wield = ActionTemplates.wield,
}

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	3,
		[DamageTypes.CLEAVE] = 			3,
		[DamageTypes.SPEED] = 			2,
		[DamageTypes.STAGGER] = 		3,
		[DamageTypes.DAMAGE] = 			5,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	3,
		[DamageTypes.CLEAVE] = 			4,
		[DamageTypes.SPEED] = 			2,
		[DamageTypes.STAGGER] = 		4,
		[DamageTypes.DAMAGE] = 			5,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_high_damage",
	"weapon_keyword_armour_piercing",
	"weapon_keyword_wide_sweeps",
}

weapon_template.tooltip_compare = {
	light = {
		action_name = "action_one",
		sub_action_name = "light_attack_last",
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

weapon_template.attack_meta_data = {
	tap_attack = {
		arc = 1,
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
	vertical_only = true,
	breed_scalars = {
		skaven_storm_vermin = 1,
		skaven_slave = 1,  
		skaven_clan_rat = 1,
	},
}
weapon_template.right_hand_unit = "units/weapons/player/wpn_empire_short_sword/wpn_empire_short_sword"
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.brw_hammer
weapon_template.display_unit = "units/weapons/weapon_display/display_1h_hammer_wizard"
weapon_template.wield_anim = "to_brw_hammer"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/brw_hammer"
weapon_template.buff_type = "MELEE_1H"
weapon_template.weapon_type = "MACE_1H"

weapon_template.max_fatigue_points = 8 

weapon_template.dodge_count = 3 

weapon_template.block_angle = 120 
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.5
weapon_template.outer_block_fatigue_point_multiplier = 2







weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.1 },
	change_dodge_speed = { external_optional_multiplier = 1.1 },
}




weapon_template.wwise_dep_right_hand = { "wwise/one_handed_hammers" }





return { ["one_handed_hammer_wizard_template_1"] = weapon_template }
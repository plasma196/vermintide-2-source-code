


local push_radius = 2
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
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_01"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_01"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.7, end_time = 1.2, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.8, action="action_one", sub_action = "heavy_attack_01"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_02 = {
			anim_event = "attack_swing_charge_right_diagonal_pose",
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
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_02"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_02"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.7, end_time = 1.2, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.8, action="action_one", sub_action = "heavy_attack_02"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_03 = {
			anim_event = "attack_swing_charge_left_diagonal_pose",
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
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_03"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_01"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.7, end_time = 1.2, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.8, action="action_one", sub_action = "heavy_attack_01"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_04 = {
			anim_event = "attack_swing_charge_right_diagonal_pose",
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
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_04"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_02"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.7, end_time = 1.2, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.8, action="action_one", sub_action = "heavy_attack_02"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		
		heavy_attack_01 = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_down",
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
				{ input="action_one", start_time = 0.5, action="action_one", sub_action = "default_02", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.5, action="action_one", sub_action = "default_02", release_required = "action_one_hold" },
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default"},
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


			baked_sweep = {
				{ 0.18666666666666668, 0.19051647186279297, 0.36061668395996094, 0.20305824279785156, -0.60185933113098145, -0.12416155636310577, 0.024430898949503899, -0.78851282596588135 },
				{ 0.21444444444444444, 0.14274454116821289, 0.53643798828125, 0.174041748046875, -0.31440839171409607, -0.11749488115310669, -0.026520555838942528, -0.94161510467529297 },
				{ 0.24222222222222223, 0.0668487548828125, 0.71870136260986328, -0.046875476837158203, 0.214589923620224, -0.072879329323768616, -0.04244709387421608, -0.97305601835250854 },
				{ 0.27000000000000002, -0.056291580200195313, 0.69583415985107422, -0.45090007781982422, 0.77078193426132202, -0.0073905885219573975, -0.087943308055400848, -0.63095694780349731 },
				{ 0.29777777777777781, -0.10600805282592773, 0.41540145874023438, -0.71804118156433105, 0.96090984344482422, -0.019633352756500244, -0.16517719626426697, -0.22132165729999542 },
				{ 0.3255555555555556, -0.079649448394775391, 0.10249042510986328, -0.73859381675720215, 0.96989232301712036, -0.036546677350997925, -0.20453011989593506, 0.12704594433307648 },
				{ 0.35333333333333333, -0.073247909545898438, -0.0093736648559570313, -0.69995546340942383, 0.9412844181060791, -0.047480124980211258, -0.22240032255649567, 0.24953442811965942 },
			},
		},
		heavy_attack_02 = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_down_right",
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
				{ input="action_one", start_time = 0.5, action="action_one", sub_action = "default_03", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.5, action="action_one", sub_action = "default_03", release_required = "action_one_hold" },
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			additional_critical_strike_chance = 0.0,
			critical_strike = {
			},
			damage_window_start = 0.20,
			damage_window_end = 0.26,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			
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


			baked_sweep = {
				{ 0.16666666666666669, -0.21280956268310547, 0.3200458288192749, 0.17691993713378906, -0.71161377429962158, 0.23184987902641296, -0.20937302708625793, -0.62929683923721313 },
				{ 0.18777777777777779, -0.17109012603759766, 0.42360603809356689, 0.17266511917114258, -0.61623114347457886, 0.2480379194021225, -0.12307403981685638, -0.73728501796722412 },
				{ 0.2088888888888889, -0.10233211517333984, 0.58682632446289063, 0.10930275917053223, -0.30219042301177979, 0.25478392839431763, -0.08365737646818161, -0.91474997997283936 },
				{ 0.23000000000000001, -0.03907012939453125, 0.63532829284667969, 0.014926552772521973, 0.12373876571655273, 0.17406484484672546, -0.018115168437361717, -0.97676098346710205 },
				{ 0.25111111111111112, 0.11181354522705078, 0.73890340328216553, -0.42977583408355713, 0.63085538148880005, 0.15983915328979492, 0.0682964026927948, -0.7561802864074707 },
				{ 0.27222222222222225, 0.38818264007568359, 0.52062714099884033, -0.69310855865478516, 0.78484851121902466, 0.16771809756755829, 0.18679384887218475, -0.56656122207641602 },
				{ 0.29333333333333333, 0.69174671173095703, 0.2174384593963623, -0.75371456146240234, 0.74303483963012695, 0.36294528841972351, 0.38047996163368225, -0.41401085257530212 },
			 },			
		},
		
		light_attack_01 = {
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
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.9,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.55, end_time = 1.25, action="action_one", sub_action = "default_02" },
				{ input="action_one_hold", start_time = 0.55, end_time = 1.25, action="action_one", sub_action = "default_02" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.38,
			damage_window_end = 0.52,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",

			use_precision_sweep = false,
			
			hit_mass_count = TANK_HIT_MASS_COUNT,
			damage_profile = "light_blunt_tank_diag",

			baked_sweep = {
				{ 0.34666666666666668, 0.48388433456420898, 0.47476673126220703, 0.0647430419921875, -0.66460591554641724, -0.27101939916610718, 0.1380850076675415, -0.68248081207275391 },
				{ 0.38111111111111112, 0.39070510864257813, 0.58441257476806641, 0.05847930908203125, -0.49775287508964539, -0.34602248668670654, 0.13695508241653442, -0.78342443704605103 },
				{ 0.41555555555555557, 0.17077445983886719, 0.72176647186279297, -0.039945125579833984, -0.12362814694643021, -0.40281978249549866, 0.018047966063022614, -0.90671193599700928 },
				{ 0.45000000000000001, -0.19178485870361328, 0.69856166839599609, -0.22709846496582031, 0.51311641931533813, -0.29415768384933472, -0.26335909962654114, -0.7621186375617981 },
				{ 0.48444444444444446, -0.38520574569702148, 0.37096595764160156, -0.42032575607299805, 0.90003889799118042, -0.093278251588344574, -0.36778801679611206, -0.21438556909561157 },
				{ 0.51888888888888896, -0.38056468963623047, 0.096141815185546875, -0.50841808319091797, 0.93778765201568604, -0.053429488092660904, -0.31316718459129333, 0.14009246230125427 },
				{ 0.55333333333333334, -0.34738254547119141, -0.019014358520507813, -0.4913487434387207, 0.92495155334472656, -0.043343961238861084, -0.27455076575279236, 0.25924471020698547 },
			},
		},
		
		light_attack_02 = {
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
				{ input="action_one", start_time = 0.50, end_time = 1.25, action="action_one", sub_action = "default_03" },
				{ input="action_one_hold", start_time = 0.50, end_time = 1.25, action="action_one", sub_action = "default_03" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.33,
			damage_window_end = 0.47,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			
			use_precision_sweep = false,
			
			hit_mass_count = TANK_HIT_MASS_COUNT,
			damage_profile = "light_blunt_tank_diag",


			baked_sweep = {
				{ 0.29666666666666669, -0.35729217529296875, 0.14952468872070313, 0.045088768005371094, 0.79943382740020752, -0.12080780416727066, 0.44008868932723999, 0.39068272709846497 },
				{ 0.33111111111111113, -0.30220127105712891, 0.20639801025390625, 0.064533710479736328, 0.81668156385421753, -0.11303877830505371, 0.35718944668769836, 0.43894103169441223 },
				{ 0.36555555555555558, -0.22674751281738281, 0.39142227172851563, 0.063239574432373047, -0.72576361894607544, 0.24781136214733124, -0.17700500786304474, -0.61686789989471436 },
				{ 0.40000000000000002, -0.091753482818603516, 0.61373043060302734, -0.0051641464233398438, -0.33651274442672729, 0.40556076169013977, -0.043903160840272903, -0.84873563051223755 },
				{ 0.43444444444444441, 0.30226993560791016, 0.71462631225585938, -0.26445770263671875, 0.4230009913444519, 0.36118578910827637, 0.29545539617538452, -0.7767375111579895 },
				{ 0.46888888888888891, 0.7512049674987793, 0.41493606567382813, -0.50812149047851563, 0.68556851148605347, 0.28809845447540283, 0.49541294574737549, -0.44895565509796143 },
				{ 0.5033333333333333, 0.85676288604736328, 0.16735649108886719, -0.61011576652526855, 0.63035964965820313, 0.44660735130310059, 0.53048211336135864, -0.34896612167358398 },
			},
		},
		
		light_attack_03 = {
			anim_event = "attack_swing_left_diagonal_last",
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
				{ input="action_one", start_time = 0.50, end_time = 1.25, action="action_one", sub_action = "default_04" },
				{ input="action_one_hold", start_time = 0.50, end_time = 1.25, action="action_one", sub_action = "default_04" },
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
			additional_critical_strike_chance = 0.1,
			
			hit_mass_count = TANK_HIT_MASS_COUNT,
			
			damage_profile = "light_blunt_smiter",


			baked_sweep = {
				{ 0.34666666666666668, 0.47807025909423828, 0.49995326995849609, -0.4391322135925293, 0.22451664507389069, 0.84753936529159546, -0.31038641929626465, 0.36732771992683411 },
				{ 0.38111111111111112, 0.20599699020385742, 0.71510887145996094, -0.28249597549438477, -0.12265936285257339, 0.92448878288269043, -0.022318921983242035, 0.36024594306945801 },
				{ 0.41555555555555557, -0.042040348052978516, 0.67960453033447266, -0.0020046234130859375, -0.13457554578781128, 0.74069702625274658, 0.60123163461685181, 0.26791399717330933 },
				{ 0.45000000000000001, -0.20464468002319336, 0.50106716156005859, 0.20026063919067383, -0.19949780404567719, 0.43725952506065369, 0.86555582284927368, 0.14077605307102203 },
				{ 0.48444444444444446, -0.28924846649169922, 0.24627971649169922, 0.28715753555297852, -0.16494247317314148, 0.16612783074378967, 0.9334176778793335, 0.27189522981643677 },
				{ 0.51888888888888896, -0.32498311996459961, -0.20368766784667969, 0.25271701812744141, -0.27698910236358643, 0.006954491138458252, 0.91978174448013306, 0.27790340781211853 },
				{ 0.55333333333333334, -0.23968410491943359, -0.46266746520996094, 0.15036869049072266, -0.30653935670852661, -0.059747528284788132, 0.91873753070831299, 0.24163030087947845 },
			},
		},
		
		light_attack_04 = {
			anim_event = "attack_swing_down_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod *1.35,
			range_mod = 1.3,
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
				{ input="action_one", start_time = 0.85, end_time = 1.25, action="action_one", sub_action = "default" },
				{ input="action_one_hold", start_time = 0.85, end_time = 1.25, action="action_one", sub_action = "default" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.35,
			damage_window_end = 0.45,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			
			use_precision_sweep = true,
			
			damage_profile = "light_blunt_smiter",

			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 


			baked_sweep = {
				{ 0.31666666666666665, -0.22872543334960938, 0.28882694244384766, 0.16430282592773438, -0.66497033834457397, 0.28201654553413391, -0.31107330322265625, -0.61766862869262695 },
				{ 0.34444444444444444, -0.21445143222808838, 0.29942703247070313, 0.17752838134765625, -0.70235258340835571, 0.22251720726490021, -0.24395546317100525, -0.63061296939849854 },
				{ 0.37222222222222223, -0.17972981929779053, 0.45033454895019531, 0.18200445175170898, -0.58453083038330078, 0.21713466942310333, -0.16134311258792877, -0.76494747400283813 },
				{ 0.40000000000000002, -0.089436769485473633, 0.65627479553222656, 0.11636877059936523, -0.20325642824172974, 0.20186173915863037, -0.09140421450138092, -0.95372110605239868 },
				{ 0.42777777777777776, 0.033964753150939941, 0.77429294586181641, -0.15497064590454102, 0.47607538104057312, 0.11304154247045517, 0.053959399461746216, -0.87043797969818115 },
				{ 0.45555555555555555, 0.37826311588287354, 0.34211635589599609, -0.81495189666748047, 0.84265279769897461, 0.1876683235168457, 0.1232571080327034, -0.48941248655319214 },
				{ 0.48333333333333334, 0.78946375846862793, 0.25659275054931641, -0.65011167526245117, 0.65057682991027832, 0.4082399308681488, 0.48321756720542908, -0.42022702097892761 },
			 },			
		},
		
		light_attack_bopp = {
			anim_event = "attack_swing_right",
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
				{ input="action_one", start_time = 0.50, end_time = 1.25, action="action_one", sub_action = "default" },
				{ input="action_one_hold", start_time = 0.50, end_time = 1.25, action="action_one", sub_action = "default" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			damage_window_start = 0.33,
			damage_window_end = 0.47,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			
			use_precision_sweep = false,
			
			hit_mass_count = TANK_HIT_MASS_COUNT,
			damage_profile = "light_blunt_tank",

			baked_sweep = {
				{ 0.29666666666666669, -0.39964580535888672, 0.49522876739501953, -0.097347259521484375, -0.50469034910202026, 0.55059486627578735, -0.19880267977714539, -0.63451594114303589 },
				{ 0.33111111111111113, -0.29406547546386719, 0.61274623870849609, -0.097965240478515625, -0.37052768468856812, 0.63196367025375366, -0.13404719531536102, -0.66735488176345825 },
				{ 0.36555555555555558, -0.085240364074707031, 0.69840240478515625, -0.11264896392822266, -0.11474612355232239, 0.69429761171340942, 0.083002611994743347, -0.70561659336090088 },
				{ 0.40000000000000002, 0.18744421005249023, 0.66975784301757813, -0.13355827331542969, 0.26509734988212585, 0.6017005443572998, 0.45074042677879333, -0.60374915599822998 },
				{ 0.43444444444444441, 0.47224998474121094, 0.53952121734619141, -0.14186477661132813, 0.50165271759033203, 0.38402730226516724, 0.65597015619277954, -0.41300228238105774 },
				{ 0.46888888888888891, 0.62873744964599609, 0.37209606170654297, -0.15684604644775391, 0.59525889158248901, 0.30412709712982178, 0.71749663352966309, -0.1958882063627243 },
				{ 0.5033333333333333, 0.7189946174621582, 0.19403839111328125, -0.18490982055664063, 0.63289880752563477, 0.27407664060592651, 0.72372788190841675, -0.023218171671032906 },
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
			fatigue_cost = "action_stun_push",
			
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
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.one_handed_melee_weapon.right
weapon_template.display_unit = "units/weapons/weapon_display/display_1h_axes"
weapon_template.wield_anim = "to_1h_hammer"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/1h_hammer"
weapon_template.buff_type = "MELEE_1H"
weapon_template.weapon_type = "MACE_1H"
weapon_template.max_fatigue_points = 9

weapon_template.dodge_count = 4 

weapon_template.block_angle = 120 
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.5
weapon_template.outer_block_fatigue_point_multiplier = 2
weapon_template.sound_event_block_within_arc = "weapon_foley_blunt_1h_block_wood"
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.2 },
	change_dodge_speed = { external_optional_multiplier = 1.2 },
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
	vertical_only = true,
	breed_scalars = {
		skaven_storm_vermin = 1,
		skaven_slave = 1,  
		skaven_clan_rat = 1,
	},
}

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	2,
		[DamageTypes.CLEAVE] = 			3,
		[DamageTypes.SPEED] = 			3,
		[DamageTypes.STAGGER] = 		4,
		[DamageTypes.DAMAGE] = 			2,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	5,
		[DamageTypes.CLEAVE] = 			0,
		[DamageTypes.SPEED] = 			3,
		[DamageTypes.STAGGER] = 		3,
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
		sub_action_name = "light_attack_01",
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


weapon_template.wwise_dep_right_hand = { "wwise/one_handed_hammers" }





return { ["one_handed_hammer_priest_template"] = weapon_template }
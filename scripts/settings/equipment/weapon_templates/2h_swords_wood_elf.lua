


local push_radius = 2
local time_mod = 0.9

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
				
				external_multiplier = 0.85,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left_upward"},
				{ input="action_one_release", start_time = 0.60, action="action_one", sub_action = "heavy_attack_down_first"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.60, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.75, action="action_one", sub_action = "heavy_attack_down_first"},
			},
			
			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.2, 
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
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right_upward"},
				{ input="action_one_release", start_time = 0.6, action="action_one", sub_action = "heavy_attack_down_first"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.6, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.95, action="action_one", sub_action = "heavy_attack_down_first"},
			},
		},
		default_right = {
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
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left_upward"},
				{ input="action_one_release", start_time = 0.6, action="action_one", sub_action = "heavy_attack_down_first"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.6, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.95, action="action_one", sub_action = "heavy_attack_down_first"},
			},
			
			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.2, 
		},
		
		light_attack_right_upward = {
			uninterruptible = true,
			anim_event = "attack_swing_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			anim_time_scale = time_mod * 1.26,
			kind = "sweep",
			range_mod = 1.45,
			sweep_z_offset = -0.05,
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
				
				external_multiplier = 1.5,
				end_time = 0.4,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.4,
				
				external_multiplier = 0.8,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.75, action="action_one", sub_action = "default_right", release_required = "action_one_hold"},
				{ input="action_one_hold", start_time = 0.75, action="action_one", sub_action = "default_right", release_required = "action_one_hold"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.55, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.38,
			damage_window_end = 0.51,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
				
			hit_effect = "melee_hit_sword_2h",
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,
			
			additional_critical_strike_chance = 0.1,

			use_precision_sweep = false,
			
			damage_profile = "medium_slashing_linesman",

			baked_sweep = {
				{ 0.34666666666666668, -0.27681064605712891, 0.31408309936523438, -0.29002571105957031, -0.49060952663421631, 0.69893008470535278, -0.25627574324607849, -0.45290377736091614 },
				{ 0.37944444444444447, -0.240570068359375, 0.39216995239257813, -0.26018047332763672, -0.40260598063468933, 0.76607602834701538, -0.20327085256576538, -0.45794865489006042 },
				{ 0.41222222222222221, -0.16373920440673828, 0.49975013732910156, -0.19935894012451172, -0.20761671662330627, 0.83355957269668579, 0.019319284707307816, -0.5115668773651123 },
				{ 0.44500000000000001, -0.011408805847167969, 0.57913589477539063, -0.13093662261962891, 0.085809260606765747, 0.82940268516540527, 0.32823798060417175, -0.4438331127166748 },
				{ 0.47777777777777775, 0.25683784484863281, 0.57325553894042969, 0.049530982971191406, 0.30420219898223877, 0.53485536575317383, 0.74176174402236938, -0.26679641008377075 },
				{ 0.51055555555555554, 0.51246166229248047, 0.45144271850585938, 0.084444999694824219, 0.44812712073326111, 0.2831154465675354, 0.81139039993286133, -0.24631975591182709 },
				{ 0.54333333333333333, 0.60485219955444336, 0.39980888366699219, 0.033438682556152344, 0.49935802817344666, 0.19684930145740509, 0.78711849451065063, -0.30386912822723389 },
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
			anim_time_scale = time_mod * 1.26,
			kind = "sweep",
			range_mod = 1.45,
			sweep_z_offset = -0.05,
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
				
				external_multiplier = 1.5,
				end_time = 0.4,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.4,
				
				external_multiplier = 0.8,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.75, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.75, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.55, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			damage_window_start = 0.4,
			damage_window_end = 0.5,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_effect = "melee_hit_sword_2h",
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,
			
			additional_critical_strike_chance = 0.1,

			use_precision_sweep = false,
			
			damage_profile = "medium_slashing_linesman",

			baked_sweep = {
				{ 0.3666666666666667, 0.35308647155761719, 0.25059700012207031, -0.24934864044189453, 0.13524614274501801, 0.84381228685379028, -0.22844965755939484, 0.46636903285980225 },
				{ 0.39444444444444449, 0.31166744232177734, 0.36354637145996094, -0.23523807525634766, 0.078857779502868652, 0.85098260641098022, -0.19577372074127197, 0.48091861605644226 },
				{ 0.42222222222222222, 0.17101573944091797, 0.53261184692382813, -0.16828250885009766, 0.0090413559228181839, -0.85655218362808228, 0.115984708070755, -0.50277656316757202 },
				{ 0.45000000000000001, -0.0048704147338867188, 0.62265777587890625, -0.073805809020996094, 0.079745307564735413, -0.83712279796600342, -0.13545785844326019, -0.52394413948059082 },
				{ 0.4777777777777778, -0.078952789306640625, 0.57935523986816406, -0.010544776916503906, -0.20882377028465271, 0.70599818229675293, 0.59195756912231445, 0.3279414176940918 },
				{ 0.50555555555555554, -0.29985809326171875, 0.37780380249023438, 0.065800666809082031, -0.32389330863952637, 0.41381138563156128, 0.83958613872528076, 0.13765339553356171 },
				{ 0.53333333333333333, -0.32100391387939453, 0.10742950439453125, 0.080637931823730469, -0.31379520893096924, 0.17101192474365234, 0.92483103275299072, 0.13028845191001892 },
			 },

		},
		
		heavy_attack_down_first = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod * 1.5,
			kind = "sweep",
			range_mod = 1.55,
			sweep_z_offset = 0.0,
			buff_data =
			{
















				
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.7,
				end_time = 0.3,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 1.3,
				end_time = 0.4,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.4,
				
				external_multiplier = 0.9,
				end_time = 0.5,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.5,
				
				external_multiplier = 0.5,
				end_time = 0.7,
				},
				
			},
			allowed_chain_actions = {

				{ input="action_one_hold", start_time = 0.9, action="action_one", release_required = "action_one_hold", sub_action = "default_right"}, 
				{ input="action_one_hold", start_time = 0.50, end_time = 1.5, action = nil, sub_action = nil,  blocker = true},
				{ input="action_one_release", start_time = 0.6, action="action_one", release_required = "action_one_hold",sub_action = "heavy_attack_down_second" },
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.6, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.6, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.35,
			damage_window_end = 0.45,
			
			dedicated_target_range = 3,
			
			hit_shield_stop_anim = "attack_hit_shield",
			
			enter_function = function( attacker_unit, input_extension )
				input_extension:clear_input_buffer()
				return input_extension:reset_release_input()
			end,
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_effect = "melee_hit_sword_2h",
			
			
			
			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "heavy_slashing_smiter_stab",
			
			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			baked_sweep = {
				{ 0.31666666666666665, 0.097792625427246094, -0.48055648803710938, -0.058379173278808594, 0.36559405922889709, 0.60247820615768433, 0.58263272047042847, -0.40484589338302612 },
				{ 0.34444444444444444, 0.095253944396972656, -0.43736648559570313, -0.080189704895019531, 0.40851658582687378, 0.56987136602401733, 0.55802547931671143, -0.44381123781204224 },
				{ 0.37222222222222223, 0.10346031188964844, -0.19890785217285156, -0.088183403015136719, 0.47759354114532471, 0.50644826889038086, 0.4948737621307373, -0.52011007070541382 },
				{ 0.40000000000000002, 0.083897590637207031, 0.119110107421875, -0.082224845886230469, 0.54601240158081055, 0.42825496196746826, 0.40796425938606262, -0.59332388639450073 },
				{ 0.42777777777777776, 0.084995269775390625, 0.44806098937988281, -0.063940048217773438, 0.61461764574050903, 0.30536013841629028, 0.27773994207382202, -0.67220598459243774 },
				{ 0.45555555555555555, 0.08237457275390625, 0.73486137390136719, -0.061694145202636719, 0.65634095668792725, 0.19926528632640839, 0.16505208611488342, -0.70870846509933472 },
				{ 0.48333333333333334, 0.059971809387207031, 0.79110527038574219, -0.092885971069335938, 0.66224831342697144, 0.14530359208583832, 0.13121803104877472, -0.72325366735458374 },
			 },

		},
		
		heavy_attack_down_second = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.5,
			anim_time_scale = time_mod * 1.2,
			kind = "sweep",
			range_mod = 1.45,
			sweep_z_offset = -0.05,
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
				{ input="action_one", start_time = 0.8, end_time = 1.8, action="action_one", sub_action = "default_right" },
				{ input="action_one", start_time = 1.5, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.7, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.6, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.55,
			damage_window_end = 0.68,
			
			dedicated_target_range = 3,
			
			hit_shield_stop_anim = "attack_hit_shield",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_effect = "melee_hit_sword_2h",
			

			hit_mass_count = HEAVY_LINESMAN_HIT_MASS_COUNT, 
			
			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			slide_armour_hit = true, 

			damage_profile = "elven_2h_sword_heavy_linesman_horizontal", 


			baked_sweep = {
				{ 0.51666666666666672, -0.28178501129150391, 0.32818794250488281, -0.22033405303955078, -0.48036560416221619, 0.5922272801399231, -0.39387264847755432, -0.51320576667785645 },
				{ 0.54944444444444451, -0.25324726104736328, 0.36465835571289063, -0.21105480194091797, -0.4530932605266571, 0.5585484504699707, -0.40501391887664795, -0.56452983617782593 },
				{ 0.58222222222222231, -0.19567394256591797, 0.46316146850585938, -0.18404006958007813, -0.38491266965866089, 0.60447567701339722, -0.20942786335945129, -0.66527551412582397 },
				{ 0.61499999999999999, -0.015248298645019531, 0.59139633178710938, -0.11822700500488281, 0.052297670394182205, 0.73639822006225586, 0.16483396291732788, -0.65407365560531616 },
				{ 0.64777777777777779, 0.37458181381225586, 0.57055282592773438, -0.089227676391601563, 0.53430044651031494, 0.43476864695549011, 0.61460882425308228, -0.38438957929611206 },
				{ 0.68055555555555558, 0.5785069465637207, 0.45707893371582031, -0.13115024566650391, 0.67015069723129272, 0.12394323199987411, 0.63383644819259644, -0.36576980352401733 },
				{ 0.71333333333333337, 0.68326807022094727, 0.38039016723632813, -0.26501560211181641, 0.72840821743011475, 0.036285106092691422, 0.584522545337677, -0.35558173060417175 },
			 },

		},
		
		light_attack_bopp = {
			uninterruptible = true,
			anim_event = "attack_swing_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			anim_time_scale = time_mod * 1.5,
			kind = "sweep",
			range_mod = 1.45,
			sweep_z_offset = -0.05,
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
				{ input="action_one", start_time = 0.50, end_time = 1.15, action="action_one", sub_action = "default", release_required = "action_two_hold" },
				{ input="action_one", start_time = 1.15, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_two_hold", start_time = 0.6, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.6, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			damage_window_start = 0.4,
			damage_window_end = 0.5,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_effect = "melee_hit_sword_2h",
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,
			
			additional_critical_strike_chance = 0.25,

			use_precision_sweep = false,
			
			damage_profile = "medium_slashing_linesman",

			baked_sweep = {
				{ 0.3666666666666667, -0.2605133056640625, 0.35042572021484375, -0.27688980102539063, -0.45568636059761047, 0.73018074035644531, -0.24175389111042023, -0.44804137945175171 },
				{ 0.39444444444444449, -0.22621250152587891, 0.41748237609863281, -0.25127887725830078, -0.36360996961593628, 0.78589099645614624, -0.17520271241664886, -0.46847331523895264 },
				{ 0.42222222222222222, -0.12055206298828125, 0.53068161010742188, -0.17479610443115234, -0.10658127814531326, 0.84550493955612183, 0.13039456307888031, -0.50671398639678955 },
				{ 0.45000000000000001, 0.07161712646484375, 0.59494781494140625, -0.099457740783691406, 0.18310874700546265, 0.77903097867965698, 0.46322059631347656, -0.38079991936683655 },
				{ 0.4777777777777778, 0.26174354553222656, 0.57198333740234375, 0.053730964660644531, 0.30601879954338074, 0.52844488620758057, 0.74586629867553711, -0.26604893803596497 },
				{ 0.50555555555555554, 0.47337913513183594, 0.48069190979003906, 0.089730262756347656, 0.41356828808784485, 0.32919183373451233, 0.81633496284484863, -0.23279033601284027 },
				{ 0.53333333333333333, 0.58243274688720703, 0.40505599975585938, 0.062731742858886719, 0.49666157364845276, 0.20669333636760712, 0.78691524267196655, -0.30227398872375488 },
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
				{ input="action_one_hold", start_time = 0.4, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window= 0.0},
				{ input="action_one_hold", start_time = 0.25, end_time = 0.8, action = "action_one", sub_action = "light_attack_bopp", doubleclick_window= 0.0, hold_required = {"action_two_hold","action_one_hold"} },
				{ input="action_two_hold", start_time = 0.35, action="action_two", sub_action = "default", send_buffer = true},
				{ input="action_wield", start_time = 0.35, action="action_wield", sub_action = "default"},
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
weapon_template.display_unit = "units/weapons/weapon_display/display_2h_swords_wood_elf"
weapon_template.wield_anim = "to_2h_sword_we"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/2h_sword_we"
weapon_template.max_fatigue_points = 6
weapon_template.dodge_count = 6
weapon_template.buff_type = "MELEE_2H"
weapon_template.weapon_type = "SWORD_2H"
weapon_template.block_angle = 90
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.5
weapon_template.outer_block_fatigue_point_multiplier = 2
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.1 },
	change_dodge_speed = { external_optional_multiplier = 1.1 },
}


weapon_template.attack_meta_data = {
	tap_attack = {
		arc = 1,
	},
	hold_attack = {
		arc = 0,
	}
}

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	0,
		[DamageTypes.CLEAVE] = 			6,
		[DamageTypes.SPEED] = 			3,
		[DamageTypes.STAGGER] = 		1,
		[DamageTypes.DAMAGE] = 			3,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	4,
		[DamageTypes.CLEAVE] = 			0,
		[DamageTypes.SPEED] = 			1,
		[DamageTypes.STAGGER] = 		3,
		[DamageTypes.DAMAGE] = 			5,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_fast_attacks",
	"weapon_keyword_wide_sweeps",
	"weapon_keyword_versatile",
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

weapon_template.aim_assist_settings = {
	base_multiplier = 0,
	no_aim_input_multiplier = 0,
	max_range = 5,
	effective_max_range = 4,
	target_node = "j_neck",
	breed_scalars = {
		skaven_storm_vermin = 1,
		skaven_slave = 1,  
		skaven_clan_rat = 1,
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


weapon_template.wwise_dep_right_hand = { "wwise/two_handed_swords" }





return { ["two_handed_swords_wood_elf_template"] = weapon_template }
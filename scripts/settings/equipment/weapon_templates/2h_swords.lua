


local push_radius = 2.25
local time_mod = 0.9

local weapon_template = {}
weapon_template.actions = {
	action_one = {
		default = {
			anim_event = "attack_swing_charge_diagonal",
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
				
				external_multiplier = 0.6,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.65, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.6, end_time = 1.2, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.9, action="action_one", sub_action = "heavy_attack_left"},
			},
			aim_assist_ramp_multiplier = 0.1, 
			aim_assist_max_ramp_multiplier = 0.3, 
		},
		default_right = {
			anim_event = "attack_swing_charge_diagonal_right",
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
				
				external_multiplier = 0.6,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right"},
				{ input="action_one_release", start_time = 0.65, action="action_one", sub_action = "heavy_attack_right"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.6, end_time = 1.2, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.9, action="action_one", sub_action = "heavy_attack_right"},
			},
			aim_assist_ramp_multiplier = 0.1, 
			aim_assist_max_ramp_multiplier = 0.3, 
		},
		default_left = {
			
			anim_event = "attack_swing_charge_diagonal_left",
			total_time = math.huge,
			kind = "melee_start",
			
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
				{ input="action_one_release", start_time = 0.65, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.6, end_time = 1.2, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.9, action="action_one", sub_action = "heavy_attack_left"},
			},
			aim_assist_ramp_multiplier = 0.1, 
			aim_assist_max_ramp_multiplier = 0.3, 
		},
		
		heavy_attack_left = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.33,
			kind = "sweep",
			range_mod = 1.65,
			sweep_z_offset = 0.1,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.5,
				end_time = 0.3,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, action="action_one", sub_action = "default_right", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.6, action="action_one", sub_action = "default_right", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.05, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.65, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.18,
			damage_window_end = 0.30,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_effect = "melee_hit_sword_2h",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_mass_count = HEAVY_LINESMAN_HIT_MASS_COUNT,
			
			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			slide_armour_hit = true,
			
			damage_profile = "heavy_slashing_linesman",

			baked_sweep = {
				{ 0.14666666666666667, 0.35219383239746094, 0.39265346527099609, -0.034797549247741699, -0.1936408132314682, -0.5117003321647644, 0.21216970682144165, -0.80972224473953247 },
				{ 0.17777777777777778, 0.22225761413574219, 0.50633859634399414, -0.064702987670898438, 0.10098171979188919, -0.52829575538635254, 0.051958981901407242, -0.84143131971359253 },
				{ 0.20888888888888887, 0.011560440063476563, 0.60516500473022461, -0.12985646724700928, 0.30119702219963074, -0.53438848257064819, -0.086197540163993835, -0.78503459692001343 },
				{ 0.23999999999999999, -0.34893989562988281, 0.49311113357543945, -0.1329185962677002, 0.55279111862182617, -0.42573776841163635, -0.46034547686576843, -0.54886382818222046 },
				{ 0.27111111111111108, -0.4456329345703125, 0.30289125442504883, -0.27388632297515869, 0.7371177077293396, -0.21506017446517944, -0.54532402753829956, -0.33619698882102966 },
				{ 0.30222222222222217, -0.45386314392089844, 0.11864948272705078, -0.34852063655853271, 0.7549285888671875, -0.064835026860237122, -0.61332589387893677, -0.22295881807804108 },
				{ 0.33333333333333331, -0.39167594909667969, 0.043133735656738281, -0.37567412853240967, 0.76031386852264404, 0.00089487654622644186, -0.63166892528533936, -0.15138167142868042 },
			 },			
		},
		
		heavy_attack_right = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_right_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.33,
			kind = "sweep",
			range_mod = 1.65,
			sweep_z_offset = 0.1,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.5,
				end_time = 0.3,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.8, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.05, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.85, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.18,
			damage_window_end = 0.30,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_effect = "melee_hit_sword_2h",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_mass_count = HEAVY_LINESMAN_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			slide_armour_hit = true,
			
			damage_profile = "heavy_slashing_linesman",

			baked_sweep = {
				{ 0.14666666666666667, -0.13609886169433594, 0.47755956649780273, -0.095942854881286621, -0.23254390060901642, 0.47752049565315247, -0.13504809141159058, -0.8364565372467041 },
				{ 0.17777777777777778, -0.070532798767089844, 0.53342437744140625, -0.12225711345672607, -0.17297036945819855, 0.49908173084259033, -0.030576949939131737, -0.84856563806533813 },
				{ 0.20888888888888887, 0.048569679260253906, 0.60104751586914063, -0.15884435176849365, -0.044084109365940094, 0.51739335060119629, 0.055491961538791656, -0.85280793905258179 },
				{ 0.23999999999999999, 0.40606689453125, 0.44586992263793945, -0.26690948009490967, 0.46151310205459595, 0.42280891537666321, 0.40773299336433411, -0.66482484340667725 },
				{ 0.27111111111111108, 0.59825706481933594, 0.066212177276611328, -0.36090636253356934, 0.74060827493667603, 0.2083282470703125, 0.59209418296813965, -0.23983998596668243 },
				{ 0.30222222222222217, 0.65953826904296875, -0.070695877075195313, -0.40878951549530029, 0.73646432161331177, 0.27569901943206787, 0.6000981330871582, -0.14660374820232391 },
				{ 0.33333333333333331, 0.64955043792724609, -0.13558197021484375, -0.44215846061706543, 0.78482586145401001, 0.28949463367462158, 0.52876603603363037, -0.14369328320026398 },
			 },			
		},
		
		light_attack_left = {
			uninterruptible = true,
			anim_event = "attack_swing_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.8,
			anim_time_scale = time_mod * 1.35,
			forced_interpolation = 1/120,
			kind = "sweep",
			range_mod = 1.5,
			sweep_z_offset = 0.1,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.8,
				end_time = 0.6,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.85, end_time = 1.3, action="action_one", sub_action = "default_right" },
				{ input="action_one", start_time = 1.3, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.65, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.65, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.53,
			damage_window_end = 0.80,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_effect = "melee_hit_sword_2h",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,
			
			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "medium_slashing_linesman_2h",

			baked_sweep = {
				{ 0.4966666666666667, 0.40213394165039063, 0.28986835479736328, 0.030147790908813477, -0.48356983065605164, -0.30989235639572144, 0.43910938501358032, -0.69087618589401245 },
				{ 0.55277777777777781, 0.32449150085449219, 0.37606239318847656, -0.0023645162582397461, -0.2578868567943573, -0.40595710277557373, 0.30756953358650208, -0.82103240489959717 },
				{ 0.60888888888888892, 0.16967010498046875, 0.51737403869628906, -0.022518396377563477, 0.015656959265470505, -0.41016882658004761, 0.023640627041459084, -0.91156870126724243 },
				{ 0.66500000000000004, -0.19570064544677734, 0.54003095626831055, -0.19039249420166016, 0.56434500217437744, -0.40092805027961731, -0.38192281126976013, -0.61229604482650757 },
				{ 0.72111111111111115, -0.36516094207763672, 0.14651918411254883, -0.28978526592254639, 0.75983089208602905, 0.36723795533180237, -0.50442826747894287, 0.18260735273361206 },
				{ 0.77722222222222226, -0.32574653625488281, 0.14552211761474609, -0.32992386817932129, 0.76038169860839844, 0.28594774007797241, -0.5778009295463562, 0.078737862408161163 },
				{ 0.83333333333333337, -0.30807590484619141, 0.11429882049560547, -0.34620261192321777, 0.76883727312088013, 0.22009891271591187, -0.59908604621887207, 0.039263397455215454 },
			 },			
		},
		
		light_attack_right = {
			uninterruptible = true,
			anim_event = "attack_swing_right_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.86,
			anim_time_scale = time_mod * 1.35,
			kind = "sweep",
			range_mod = 1.5,
			sweep_z_offset = 0.1,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.8,
				end_time = 0.6,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.85, end_time = 1.15, action="action_one", sub_action = "default_left" },
				{ input="action_one", start_time = 1.15, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.7, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.75, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.5,
			damage_window_end = 0.80,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_effect = "melee_hit_sword_2h",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,

			damage_profile = "medium_slashing_linesman_2h",

			baked_sweep = {
				{ 0.46666666666666667, -0.27582263946533203, 0.17136430740356445, -0.011824488639831543, -0.44250118732452393, 0.37471580505371094, -0.62354230880737305, -0.52438127994537354 },
				{ 0.52777777777777779, -0.24154472351074219, 0.35687923431396484, -0.0071711540222167969, -0.4529234766960144, 0.39192238450050354, -0.47936281561851501, -0.64145815372467041 },
				{ 0.58888888888888891, -0.11064434051513672, 0.50129032135009766, -0.036751389503479004, -0.23956990242004395, 0.42699792981147766, -0.15247838199138641, -0.85850417613983154 },
				{ 0.65000000000000002, 0.19419193267822266, 0.51071071624755859, -0.14734292030334473, 0.36277395486831665, 0.47427651286125183, 0.34459039568901062, -0.72437167167663574 },
				{ 0.71111111111111114, 0.40021038055419922, 0.36143112182617188, -0.29905295372009277, 0.76678913831710815, 0.12125606834888458, 0.45078012347221375, -0.44060045480728149 },
				{ 0.77222222222222225, 0.49817371368408203, 0.25184774398803711, -0.33691287040710449, 0.80485659837722778, 0.081200823187828064, 0.55469566583633423, -0.19474349915981293 },
				{ 0.83333333333333337, 0.47010707855224609, 0.19222021102905273, -0.37858498096466064, 0.82335126399993896, 0.056898623704910278, 0.55486434698104858, -0.10478942096233368 },
			 },			
		},
		
		light_attack_bopp = {
			uninterruptible = true,
			anim_event = "attack_swing_down_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.86,
			anim_time_scale = time_mod * 1.35,
			kind = "sweep",
			range_mod = 1.5,
			sweep_z_offset = 0.1,
			width_mod = 30,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.8,
				end_time = 0.6,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.85, end_time = 1.15, action="action_one", sub_action = "default", release_required = "action_two_hold" },
				{ input="action_one", start_time = 1.15, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.75, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.65, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.32,
			damage_window_end = 0.40,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_effect = "melee_hit_sword_2h",
			
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "heavy_slashing_smiter",

			baked_sweep = {
				{ 0.28666666666666668, -0.11056613922119141, 0.47023916244506836, 0.08699500560760498, -0.49528601765632629, 0.20697079598903656, 0.051950607448816299, -0.84211403131484985 },
				{ 0.31111111111111112, -0.053295135498046875, 0.47967290878295898, 0.036703824996948242, -0.35673272609710693, 0.25508439540863037, 0.072165533900260925, -0.89580464363098145 },
				{ 0.33555555555555555, 0.0266876220703125, 0.47807455062866211, -0.062510848045349121, -0.10860314965248108, 0.2874903678894043, 0.091056399047374725, -0.94723987579345703 },
				{ 0.35999999999999999, 0.11115074157714844, 0.44983148574829102, -0.1896970272064209, 0.24243053793907166, 0.26858627796173096, 0.12761464715003967, -0.9234735369682312 },
				{ 0.38444444444444448, 0.17303752899169922, 0.40045881271362305, -0.30175888538360596, 0.62935709953308105, 0.19661277532577515, 0.14131194353103638, -0.73843348026275635 },
				{ 0.40888888888888891, 0.23185539245605469, 0.28702163696289063, -0.47696769237518311, 0.85725849866867065, 0.070121586322784424, 0.080632671713829041, -0.50367581844329834 },
				{ 0.43333333333333335, 0.28940105438232422, 0.12784576416015625, -0.58296942710876465, 0.92803990840911865, 0.016390031203627586, 0.04140448197722435, -0.36980944871902466 },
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
				{ input="action_one_hold", start_time = 0.4, end_time = 0.8, action = "action_one", sub_action = "light_attack_bopp", doubleclick_window= 0.0, hold_required = {"action_two_hold","action_one_hold"} },
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default", send_buffer = true},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
			},
			
			enter_function = function(attacker_unit, input_extension)
				return input_extension:reset_release_input()
			end,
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
				
				external_multiplier = 0.5,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.2, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.2, action="action_one", sub_action = "push", hold_required = {"action_two_hold"}, doubleclick_window = 0.0},
				{ input="action_one", start_time = 0.2, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window = 0.0},
			}
		},
	},
	
    action_inspect = ActionTemplates.action_inspect,
    action_wield = ActionTemplates.wield,
}

weapon_template.right_hand_unit = "units/weapons/player/wpn_greatsword/wpn_greatsword"
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.two_handed_melee_weapon
weapon_template.display_unit = "units/weapons/weapon_display/display_2h_swords"
weapon_template.wield_anim = "to_2h_sword"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/2h_sword"
weapon_template.max_fatigue_points = 6
weapon_template.dodge_count = 3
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
		arc = 2,
	}
}

weapon_template.aim_assist_settings = {
	base_multiplier = 0.025,
	no_aim_input_multiplier = 0,
	max_range = 5,
	effective_max_range = 3,
	vertical_only = true,
	breed_scalars = {
		skaven_storm_vermin = 0.25,
		skaven_slave = 1,  
		skaven_clan_rat = 1,
	},
}

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	0,
		[DamageTypes.CLEAVE] = 			6,
		[DamageTypes.SPEED] = 			2,
		[DamageTypes.STAGGER] = 		1,
		[DamageTypes.DAMAGE] = 			3,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	2,
		[DamageTypes.CLEAVE] = 			7,
		[DamageTypes.SPEED] = 			1,
		[DamageTypes.STAGGER] = 		1,
		[DamageTypes.DAMAGE] = 			4,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_high_damage",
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


weapon_template.wwise_dep_right_hand = { "wwise/two_handed_swords" }





return { ["two_handed_swords_template_1"] = table.clone(weapon_template) }
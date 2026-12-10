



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
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.7, end_time = 1.2, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.8, action="action_one", sub_action = "heavy_attack_left"},

			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_right = {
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
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_last"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.7, end_time = 1.2, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.8, action="action_one", sub_action = "heavy_attack_left"},

			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_left = {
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
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_right"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.7, end_time = 1.2, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.8, action="action_one", sub_action = "heavy_attack_right"},

			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_last = {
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
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_down"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_right"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.7, end_time = 1.2, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.8, action="action_one", sub_action = "heavy_attack_right"},

			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		
		heavy_attack_left = {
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
				{ input="action_one", start_time = 0.5, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.5, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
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
				{ 0.18666666666666668, 0.19494342803955078, 0.32766246795654297, 0.19522404670715332, -0.64131301641464233, -0.12424245476722717, 0.036429561674594879, -0.75627666711807251 },
				{ 0.21444444444444444, 0.15386199951171875, 0.4913792610168457, 0.19536566734313965, -0.40436828136444092, -0.11895259469747543, -0.023840313777327538, -0.90651434659957886 },
				{ 0.24222222222222223, 0.070840835571289063, 0.71056890487670898, -0.026578187942504883, 0.17714859545230865, -0.074967101216316223, -0.043399296700954437, -0.98036468029022217 },
				{ 0.27000000000000002, -0.039134979248046875, 0.71731805801391602, -0.39658379554748535, 0.72162520885467529, -0.01544339582324028, -0.072504326701164246, -0.68830347061157227 },
				{ 0.29777777777777781, -0.094069480895996094, 0.49031877517700195, -0.68585944175720215, 0.94036722183227539, -0.019671512767672539, -0.14244000613689423, -0.3082750141620636 },
				{ 0.3255555555555556, -0.085668563842773438, 0.1243746280670166, -0.74231219291687012, 0.97256952524185181, -0.03329131007194519, -0.20668262243270874, 0.10140256583690643 },
				{ 0.35333333333333333, -0.075908660888671875, 0.0062439441680908203, -0.70581603050231934, 0.9456360936164856, -0.044891458004713058, -0.22179779410362244, 0.23358699679374695 },
			 },			
		},
		heavy_attack_right = {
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
				{ input="action_one", start_time = 0.5, action="action_one", sub_action = "default_right", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.5, action="action_one", sub_action = "default_right", release_required = "action_one_hold" },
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
			damage_window_end = 0.28,
			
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
				{ 0.16666666666666669, -0.21459007263183594, 0.31487584114074707, 0.17580187320709229, -0.70752501487731934, 0.23821651935577393, -0.22463320195674896, -0.62625974416732788 },
				{ 0.19111111111111112, -0.17630195617675781, 0.4107201099395752, 0.17464208602905273, -0.6320229172706604, 0.24503409862518311, -0.1287061870098114, -0.72383707761764526 },
				{ 0.21555555555555558, -0.098073959350585938, 0.5921320915222168, 0.10444915294647217, -0.27627596259117126, 0.25180098414421082, -0.081477455794811249, -0.92392063140869141 },
				{ 0.24000000000000002, -0.028269767761230469, 0.64904642105102539, -0.0098695755004882813, 0.18438854813575745, 0.16500763595104218, -0.0018233595183119178, -0.96890145540237427 },
				{ 0.26444444444444448, 0.19480991363525391, 0.66993677616119385, -0.57588505744934082, 0.7354743480682373, 0.14777015149593353, 0.08898589015007019, -0.65522748231887817 },
				{ 0.28888888888888892, 0.55764389038085938, 0.36478090286254883, -0.74735736846923828, 0.77268046140670776, 0.25599992275238037, 0.29408085346221924, -0.50094461441040039 },
				{ 0.31333333333333335, 0.83493518829345703, 0.20276212692260742, -0.63513350486755371, 0.64649790525436401, 0.42900180816650391, 0.51089024543762207, -0.37012031674385071 },
			 },			
		},
		
		light_attack_left = {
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
				{ input="action_one", start_time = 0.55, end_time = 1.25, action="action_one", sub_action = "default_left" },
				{ input="action_one_hold", start_time = 0.55, end_time = 1.25, action="action_one", sub_action = "default_left" },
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
				{ 0.34666666666666668, 0.48855209350585938, 0.4679558277130127, 0.064712762832641602, -0.6736188530921936, -0.26538953185081482, 0.13745751976966858, -0.67595237493515015 },
				{ 0.38111111111111112, 0.39832592010498047, 0.57725930213928223, 0.060155749320983887, -0.51065641641616821, -0.34161445498466492, 0.1386006772518158, -0.77673643827438354 },
				{ 0.41555555555555557, 0.20271873474121094, 0.70847463607788086, -0.023415327072143555, -0.17738527059555054, -0.40113234519958496, 0.041364569216966629, -0.89772844314575195 },
				{ 0.45000000000000001, -0.13530349731445313, 0.72809493541717529, -0.1989368200302124, 0.4065392017364502, -0.33075085282325745, -0.2201131284236908, -0.82272714376449585 },
				{ 0.48444444444444446, -0.37901210784912109, 0.43095183372497559, -0.38844764232635498, 0.87393003702163696, -0.10680823773145676, -0.36875864863395691, -0.29808616638183594 },
				{ 0.51888888888888896, -0.38176059722900391, 0.10535335540771484, -0.51030731201171875, 0.93835771083831787, -0.054721977561712265, -0.31594955921173096, 0.12909761071205139 },
				{ 0.55333333333333334, -0.35121917724609375, -0.0098276138305664063, -0.49216961860656738, 0.9259192943572998, -0.04427545890212059, -0.27810096740722656, 0.25173991918563843 },
			 },			
		},
		
		light_attack_right = {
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
				{ input="action_one", start_time = 0.50, end_time = 1.25, action="action_one", sub_action = "default_right" },
				{ input="action_one_hold", start_time = 0.50, end_time = 1.25, action="action_one", sub_action = "default_right" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},

			},
			damage_window_start = 0.37,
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
				{ 0.33666666666666667, -0.30158329010009766, 0.20798635482788086, 0.064739823341369629, 0.81671732664108276, -0.11386890709400177, 0.35492727160453796, 0.44049212336540222 },
				{ 0.36444444444444446, -0.24884128570556641, 0.34107017517089844, 0.067032814025878906, -0.76755994558334351, 0.20887048542499542, -0.21025682985782623, -0.56834572553634644 },
				{ 0.39222222222222219, -0.14381980895996094, 0.55272173881530762, 0.028610944747924805, -0.49988579750061035, 0.36797869205474854, -0.091716587543487549, -0.77864879369735718 },
				{ 0.41999999999999998, 0.011074066162109375, 0.68540096282958984, -0.074783682823181152, -0.10053820908069611, 0.43241780996322632, 0.059004716575145721, -0.89410591125488281 },
				{ 0.44777777777777777, 0.49943351745605469, 0.62831711769104004, -0.37764662504196167, 0.65352052450180054, 0.26729655265808105, 0.37946856021881104, -0.59788554906845093 },
				{ 0.47555555555555551, 0.76240444183349609, 0.40090703964233398, -0.51459115743637085, 0.68070262670516968, 0.29766547679901123, 0.50136452913284302, -0.44347813725471497 },
				{ 0.5033333333333333, 0.85691928863525391, 0.17746353149414063, -0.60657477378845215, 0.62518161535263062, 0.44634023308753967, 0.53275042772293091, -0.35511323809623718 },
			 },			
		},
		
		light_attack_last = {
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
				{ input="action_one", start_time = 0.50, end_time = 1.25, action="action_one", sub_action = "default_last" },
				{ input="action_one_hold", start_time = 0.50, end_time = 1.25, action="action_one", sub_action = "default_last" },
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
				{ 0.34666666666666668, 0.47882461547851563, 0.49876165390014648, -0.43939602375030518, 0.22543755173683167, 0.84715193510055542, -0.31082168221473694, 0.3672892153263092 },
				{ 0.38111111111111112, 0.22082614898681641, 0.70793020725250244, -0.29735732078552246, -0.11071814596652985, 0.92287135124206543, -0.056557811796665192, 0.36448764801025391 },
				{ 0.41555555555555557, -0.029570579528808594, 0.6876910924911499, -0.014702081680297852, -0.13267849385738373, 0.7573058009147644, 0.57665985822677612, 0.27631115913391113 },
				{ 0.45000000000000001, -0.19774341583251953, 0.51166558265686035, 0.18982267379760742, -0.20348705351352692, 0.45185661315917969, 0.85634315013885498, 0.14524142444133759 },
				{ 0.48444444444444446, -0.28605270385742188, 0.2703096866607666, 0.28581774234771729, -0.16425818204879761, 0.18509663641452789, 0.93294727802276611, 0.26147249341011047 },
				{ 0.51888888888888896, -0.33072757720947266, -0.14343047142028809, 0.25295877456665039, -0.26197251677513123, 0.016284294426441193, 0.92038232088088989, 0.28983038663864136 },
				{ 0.55333333333333334, -0.254119873046875, -0.44881582260131836, 0.17182016372680664, -0.31001773476600647, -0.064820028841495514, 0.91879075765609741, 0.23560774326324463 },
			 },			
		},
		
		light_attack_down = {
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
			damage_window_start = 0.38,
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
				{ 0.34666666666666668, -0.21555995941162109, 0.2979586124420166, 0.17695772647857666, -0.69961076974868774, 0.22854512929916382, -0.25077167153358459, -0.62882864475250244 },
				{ 0.36944444444444446, -0.18748378753662109, 0.41606450080871582, 0.1811835765838623, -0.60918170213699341, 0.21570880711078644, -0.17163197696208954, -0.74357903003692627 },
				{ 0.39222222222222225, -0.12880611419677734, 0.58709621429443359, 0.16123104095458984, -0.4042046070098877, 0.21779610216617584, -0.12262416630983353, -0.87985610961914063 },
				{ 0.41500000000000004, -0.05316925048828125, 0.71780252456665039, 0.038548946380615234, 0.051250312477350235, 0.17500180006027222, -0.041084922850131989, -0.98237460851669312 },
				{ 0.43777777777777777, 0.10090541839599609, 0.77022147178649902, -0.3026658296585083, 0.61621546745300293, 0.1098581999540329, 0.082606889307498932, -0.77549070119857788 },
				{ 0.46055555555555555, 0.40266704559326172, 0.32186722755432129, -0.81959319114685059, 0.84116953611373901, 0.19860783219337463, 0.13755077123641968, -0.48380634188652039 },
				{ 0.48333333333333334, 0.77464675903320313, 0.25507259368896484, -0.66754758358001709, 0.66380691528320313, 0.40127646923065186, 0.46785926818847656, -0.42360985279083252 },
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
				{ 0.29666666666666669, -0.40277194976806641, 0.48967480659484863, -0.097505927085876465, -0.50915062427520752, 0.54686188697814941, -0.20141266286373138, -0.63335675001144409 },
				{ 0.33111111111111113, -0.30017471313476563, 0.60764336585998535, -0.097968101501464844, -0.37770026922225952, 0.62865167856216431, -0.13852091133594513, -0.66554605960845947 },
				{ 0.36555555555555558, -0.11081981658935547, 0.69490766525268555, -0.10968446731567383, -0.14913177490234375, 0.6919703483581543, 0.050288889557123184, -0.70456218719482422 },
				{ 0.40000000000000002, 0.16746616363525391, 0.67488300800323486, -0.13327240943908691, 0.24105255305767059, 0.61483460664749146, 0.42798429727554321, -0.61701017618179321 },
				{ 0.43444444444444441, 0.45091819763183594, 0.55565714836120605, -0.13955807685852051, 0.48617297410964966, 0.40079790353775024, 0.64525538682937622, -0.43202120065689087 },
				{ 0.46888888888888891, 0.61929130554199219, 0.38524699211120605, -0.15521931648254395, 0.59117871522903442, 0.30636364221572876, 0.71532434225082397, -0.21203793585300446 },
				{ 0.5033333333333333, 0.71349143981933594, 0.21032524108886719, -0.18308770656585693, 0.63018798828125, 0.27971175312995911, 0.72355186939239502, -0.033124316483736038 },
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
weapon_template.display_unit = "units/weapons/weapon_display/display_1h_hammer"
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
		[DamageTypes.ARMOR_PIERCING] = 	4,
		[DamageTypes.CLEAVE] = 			1,
		[DamageTypes.SPEED] = 			2,
		[DamageTypes.STAGGER] = 		4,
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







weapon_template.wwise_dep_right_hand = { "wwise/one_handed_hammers" }





local one_handed_hammer_template_1 = weapon_template
local one_handed_hammer_template_2 = table.clone(weapon_template)

local inspect_table = table.clone(ActionTemplates.action_inspect)
inspect_table.action_inspect_hold.anim_event = "inspect_start_2"
one_handed_hammer_template_2.actions.action_inspect = inspect_table

return {
	["one_handed_hammer_template_1"] = one_handed_hammer_template_1,
	["one_handed_hammer_template_2"] = one_handed_hammer_template_2
}
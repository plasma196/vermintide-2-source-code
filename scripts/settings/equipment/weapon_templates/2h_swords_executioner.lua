


local push_radius = 2.25
local time_mod = 0.75

local weapon_template = {}
weapon_template.actions = {
	action_one = {
		default = {
			anim_event = "attack_swing_charge_left_down",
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
				{ input="action_one_release", start_time = 0.0, end_time = 0.4, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.8, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.6, end_time = 1.7, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.9, action="action_one", sub_action = "heavy_attack_left"},
			},
			aim_assist_ramp_multiplier = 0.1, 
			aim_assist_max_ramp_multiplier = 0.3, 
		},
		default_right = {
			anim_event = "attack_swing_charge_right_down",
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
				
				external_multiplier = 0.2,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.4, action="action_one", sub_action = "light_attack_right"},
				{ input="action_one_release", start_time = 0.8, action="action_one", sub_action = "heavy_attack_right"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.6, end_time = 1.7, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.9, action="action_one", sub_action = "heavy_attack_right"},
			},
			aim_assist_ramp_multiplier = 0.1, 
			aim_assist_max_ramp_multiplier = 0.3, 
		},
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		default_left_diagonal = {
			
			anim_event = "attack_swing_charge_left_down",
			total_time = math.huge,
			kind = "melee_start",
			
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.2,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.4, action="action_one", sub_action = "light_attack_left_diagonal"},
				{ input="action_one_release", start_time = 0.8, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.6, end_time = 1.7, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.9, action="action_one", sub_action = "heavy_attack_left"},
			},
			aim_assist_ramp_multiplier = 0.1, 
			aim_assist_max_ramp_multiplier = 0.3, 
		},
		default_left_diagonal_other_left = {
			
			anim_event = "attack_swing_charge_right_down",
			total_time = math.huge,
			kind = "melee_start",
			
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.2,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.4, action="action_one", sub_action = "light_attack_left_diagonal"},
				{ input="action_one_release", start_time = 0.8, action="action_one", sub_action = "heavy_attack_right"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.6, end_time = 1.2, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.9, action="action_one", sub_action = "heavy_attack_right"},
			},
			aim_assist_ramp_multiplier = 0.1, 
			aim_assist_max_ramp_multiplier = 0.3, 
		},
		
		heavy_attack_left = {
			uninterruptible = true,
			anim_event = "attack_swing_down_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.33,
			kind = "sweep",
			range_mod = 1.4,
			sweep_z_offset = 0.1,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.2,
				end_time = 0.2,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.15,
				
				external_multiplier = 2.0,
				end_time = 0.45,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.45,
				
				external_multiplier = 0.5,
				end_time = 0.65,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.8, action="action_one", sub_action = "default_left_diagonal_other_left", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.8, action="action_one", sub_action = "default_left_diagonal_other_left", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.05, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.65, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.35,
			damage_window_end = 0.43,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_effect = "melee_hit_sword_2h",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",

			additional_critical_strike_chance = 0.2,

			use_precision_sweep = true,
			
			damage_profile = "heavy_slashing_smiter_executioner",

			baked_sweep = {
				{ 0.31666666666666665, 0.18550229072570801, 0.4430084228515625, 0.095039844512939453, -0.46458864212036133, -0.17775124311447144, 0.1987147182226181, -0.84443730115890503 },
				{ 0.34111111111111109, 0.13036245107650757, 0.54042243957519531, 0.022530555725097656, -0.35915857553482056, -0.10796545445919037, 0.12580035626888275, -0.91843503713607788 },
				{ 0.36555555555555552, 0.082420051097869873, 0.58046817779541016, -0.11921000480651855, 0.015351179987192154, -0.10719998180866241, 0.056145776063203812, -0.99253219366073608 },
				{ 0.39000000000000001, 0.028069496154785156, 0.56538295745849609, -0.24318814277648926, 0.44002947211265564, -0.10574673116207123, -0.038755428045988083, -0.89089268445968628 },
				{ 0.41444444444444445, -0.014983952045440674, 0.55254936218261719, -0.40579795837402344, 0.69558095932006836, -0.11643338948488235, -0.077874071896076202, -0.70466023683547974 },
				{ 0.43888888888888888, -0.083000898361206055, 0.46739864349365234, -0.52732515335083008, 0.83978968858718872, -0.1286398321390152, -0.11149157583713531, -0.51553338766098022 },
				{ 0.46333333333333332, -0.16899079084396362, 0.27949333190917969, -0.5451514720916748, 0.92707407474517822, -0.090566597878932953, -0.2016330361366272, -0.30277955532073975 },
			 },			
		},
		
		heavy_attack_right = {
			uninterruptible = true,
			anim_event = "attack_swing_down_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.33,
			kind = "sweep",
			range_mod = 1.4,
			sweep_z_offset = 0.1,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.2,
				end_time = 0.15,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.15,
				
				external_multiplier = 2.0,
				end_time = 0.45,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.45,
				
				external_multiplier = 0.5,
				end_time = 0.65,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.8, action="action_one", sub_action = "default_left_diagonal", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.8, action="action_one", sub_action = "default_left_diagonal", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.05, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.85, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.32,
			damage_window_end = 0.41,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_effect = "melee_hit_sword_2h",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",

			additional_critical_strike_chance = 0.2,

			use_precision_sweep = true,
			
			damage_profile = "heavy_slashing_smiter_executioner",

			baked_sweep = {
				{ 0.28666666666666668, -0.10517215728759766, 0.47179412841796875, 0.082459449768066406, -0.48313286900520325, 0.21299496293067932, 0.053794369101524353, -0.84753876924514771 },
				{ 0.31277777777777777, -0.040350019931793213, 0.48026847839355469, 0.023421764373779297, -0.32108071446418762, 0.26360839605331421, 0.075556859374046326, -0.90648162364959717 },
				{ 0.33888888888888891, 0.043874204158782959, 0.47486209869384766, -0.085773944854736328, -0.05025235190987587, 0.28489693999290466, 0.098124861717224121, -0.95219743251800537 },
				{ 0.36499999999999999, 0.13209033012390137, 0.43498325347900391, -0.22798347473144531, 0.38522350788116455, 0.25876584649085999, 0.13400945067405701, -0.87560522556304932 },
				{ 0.39111111111111108, 0.19430911540985107, 0.37689113616943359, -0.35071563720703125, 0.71485167741775513, 0.15706786513328552, 0.13313569128513336, -0.66827517747879028 },
				{ 0.41722222222222216, 0.25762414932250977, 0.21601963043212891, -0.53664445877075195, 0.90388286113739014, 0.031948588788509369, 0.0575820691883564, -0.42268115282058716 },
				{ 0.4433333333333333, 0.3149837851524353, 0.0108642578125, -0.61570215225219727, 0.94226908683776855, 0.0045600533485412598, 0.024661753326654434, -0.33391615748405457 },
			 },			
		},
		
		light_attack_left = {
			uninterruptible = true,
			anim_event = "attack_swing_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.3,
			anim_time_scale = time_mod * 1.3,
			kind = "sweep",
			range_mod = 1.5,
			width_mod = 25,
			
			
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.6,
				end_time = 0.6,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.8, end_time = 1.7, action="action_one", sub_action = "default_right" },
				{ input="action_one", start_time = 1.7, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.7, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.4, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.75, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.58,
			damage_window_end = 0.70,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_armor_anim = "attack_hit_shield",
			hit_effect = "melee_hit_sword_2h",
			
			
			impact_sound_event = "slashing_hit",
			
			hit_mass_count = TANK_HIT_MASS_COUNT,
			slide_armour_hit = true,

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "medium_slashing_linesman_executioner",

			baked_sweep = {
				{ 0.54666666666666663, 0.35126382112503052, 0.31190013885498047, -0.10907506942749023, -0.45279631018638611, -0.41958162188529968, 0.30722808837890625, -0.72424972057342529 },
				{ 0.57777777777777772, 0.30508285760879517, 0.41301059722900391, -0.088679790496826172, -0.38232150673866272, -0.54196524620056152, 0.078353643417358398, -0.74428802728652954 },
				{ 0.60888888888888881, 0.11650228500366211, 0.62318515777587891, -0.087818622589111328, -0.037528056651353836, -0.75039833784103394, -0.063830800354480743, -0.65682542324066162 },
				{ 0.6399999999999999, -0.25064551830291748, 0.5313720703125, -0.12810540199279785, 0.45760712027549744, -0.52131599187850952, -0.43386915326118469, -0.57496345043182373 },
				{ 0.6711111111111111, -0.3621668815612793, 0.2553558349609375, -0.12228059768676758, -0.63243496417999268, 0.076529905200004578, 0.75202298164367676, 0.16920608282089233 },
				{ 0.70222222222222219, -0.36407744884490967, 0.12503719329833984, -0.13394594192504883, -0.60871410369873047, -0.20016287267208099, 0.76367312669754028, -0.078773602843284607 },
				{ 0.73333333333333328, -0.31010723114013672, -0.066064834594726563, -0.14595818519592285, -0.65929692983627319, -0.19017186760902405, 0.72210025787353516, -0.087939813733100891 },
			 },			
		},
		
		light_attack_right = {
			uninterruptible = true,
			anim_event = "attack_swing_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.86,
			anim_time_scale = time_mod * 1.3,
			kind = "sweep",
			range_mod = 1.5,
			width_mod = 25,
			
			
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.6,
				end_time = 0.6,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.95, end_time = 1.30, action="action_one", sub_action = "default_left_diagonal" },
				{ input="action_one", start_time = 1.30, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.7, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.4, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.75, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.52,
			damage_window_end = 0.70,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_armor_anim = "attack_hit_shield",
			hit_effect = "melee_hit_sword_2h",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_mass_count = TANK_HIT_MASS_COUNT,
			slide_armour_hit = true,

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "medium_slashing_linesman_executioner",

			baked_sweep = {
				{ 0.48666666666666669, -0.32261562347412109, 0.31243801116943359, -0.11644744873046875, -0.54535281658172607, 0.54498124122619629, -0.30783882737159729, -0.55751323699951172 },
				{ 0.52777777777777779, -0.31770873069763184, 0.37665843963623047, -0.10734724998474121, -0.55388796329498291, 0.56558585166931152, -0.2855345606803894, -0.54017668962478638 },
				{ 0.56888888888888889, -0.17669904232025146, 0.49799537658691406, -0.13710451126098633, -0.33599039912223816, 0.67092049121856689, -0.12438745051622391, -0.64923334121704102 },
				{ 0.60999999999999999, 0.29726678133010864, 0.53778362274169922, -0.10179424285888672, 0.3403913676738739, 0.57234042882919312, 0.5147702693939209, -0.53997385501861572 },
				{ 0.65111111111111108, 0.42071384191513062, 0.38109874725341797, -0.11468982696533203, 0.61047333478927612, 0.25423780083656311, 0.73759990930557251, -0.13649848103523254 },
				{ 0.69222222222222218, 0.46857708692550659, 0.22693252563476563, -0.12983131408691406, 0.66117393970489502, 0.14206188917160034, 0.73575323820114136, -0.036532625555992126 },
				{ 0.73333333333333328, 0.51954513788223267, 0.085195541381835938, -0.17573738098144531, 0.70989680290222168, 0.085057318210601807, 0.69585585594177246, -0.067796781659126282 },
			 },			
		},
		
		light_attack_left_diagonal = {
			uninterruptible = true,
			anim_event = "attack_swing_left_diagonal_last",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.8,
			anim_time_scale = time_mod * 1.1,
			kind = "sweep",
			range_mod = 1.6,
			width_mod = 25,
			sweep_z_offset = 0.1,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.6,
				end_time = 0.6,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, end_time = 1.3, action="action_one", sub_action = "default" },
				{ input="action_one", start_time = 1.3, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.7, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.4, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.75, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.25,
			damage_window_end = 0.5,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_armor_anim = "attack_hit_shield",
			hit_effect = "melee_hit_sword_2h",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_mass_count = TANK_HIT_MASS_COUNT,
			slide_armour_hit = true,

			additional_critical_strike_chance = 0.1,

			use_precision_sweep = false,
			
			damage_profile = "medium_slashing_linesman_executioner",

			baked_sweep = {
				{ 0.21666666666666667, 0.45366477966308594, 0.18328714370727539, -0.28292393684387207, 0.58289247751235962, 0.60911399126052856, -0.34931352734565735, 0.408896803855896 },
				{ 0.26944444444444443, 0.43660545349121094, 0.2398686408996582, -0.25370872020721436, 0.53135961294174194, 0.63149720430374146, -0.33526134490966797, 0.4543876051902771 },
				{ 0.32222222222222224, 0.36527919769287109, 0.40726971626281738, -0.25016021728515625, -0.32109412550926208, -0.74140435457229614, 0.27681410312652588, -0.52018469572067261 },
				{ 0.375, 0.2422332763671875, 0.58218216896057129, -0.18648362159729004, -0.023175129666924477, -0.83027029037475586, -0.04033222422003746, -0.55541646480560303 },
				{ 0.42777777777777781, -0.10345554351806641, 0.52961897850036621, -0.062098264694213867, -0.37515097856521606, 0.54700195789337158, 0.62574964761734009, 0.41047292947769165 },
				{ 0.48055555555555557, -0.31339836120605469, 0.25897693634033203, -0.044901728630065918, -0.47153300046920776, 0.26002645492553711, 0.83892112970352173, 0.079083733260631561 },
				{ 0.53333333333333333, -0.31500244140625, 0.18358254432678223, -0.16269946098327637, -0.4549470841884613, -0.060721278190612793, 0.8366360068321228, -0.29895859956741333 },
			 },					
		},
		
		light_attack_bopp = {
			uninterruptible = true,
			anim_event = "attack_swing_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.86,
			anim_time_scale = time_mod * 1.4,
			kind = "sweep",
			range_mod = 1.45,
			width_mod = 25,
			sweep_z_offset = 0.1,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.6,
				end_time = 0.6,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.85, end_time = 1.15, action="action_one", sub_action = "default_right", release_required = "action_two_hold" },
				{ input="action_one", start_time = 1.15, action="action_one", sub_action = "default"},
				
				{ input="action_two_hold", start_time = 0.85, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.85, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.5,
			damage_window_end = 0.875,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_armor_anim = "attack_hit_shield",
			hit_effect = "melee_hit_sword_2h",
			
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			
			impact_sound_event = "slashing_hit",
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,
			slide_armour_hit = true,

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "medium_slashing_linesman_executioner",

			baked_sweep = {
				{ 0.46666666666666667, 0.39985877275466919, 0.29317855834960938, 0.025169134140014648, -0.49836018681526184, -0.2977844774723053, 0.43548551201820374, -0.68797814846038818 },
				{ 0.54027777777777775, 0.35620486736297607, 0.34660148620605469, 0.0063066482543945313, -0.32390508055686951, -0.38496571779251099, 0.35597258806228638, -0.78750896453857422 },
				{ 0.61388888888888893, 0.14313161373138428, 0.54193782806396484, -0.035772800445556641, 0.060937099158763885, -0.41469094157218933, -0.016034742817282677, -0.90777808427810669 },
				{ 0.6875, -0.32109761238098145, 0.28733444213867188, -0.24201536178588867, 0.80365544557571411, -0.0090046785771846771, -0.56320196390151978, -0.1919906884431839 },
				{ 0.76111111111111107, -0.34763610363006592, 0.14382076263427734, -0.31408214569091797, 0.75124573707580566, 0.33823585510253906, -0.5497778058052063, 0.13773438334465027 },
				{ 0.83472222222222225, -0.30660581588745117, 0.11167812347412109, -0.34678363800048828, 0.76961851119995117, 0.21772821247577667, -0.59899222850799561, 0.038601674139499664 },
				{ 0.90833333333333333, -0.25392323732376099, 0.043681144714355469, -0.37449479103088379, 0.80730432271957397, 0.16697242856025696, -0.56595140695571899, -0.0088896723464131355 },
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
weapon_template.display_unit = "units/weapons/weapon_display/display_2h_swords_executioner"
weapon_template.wield_anim = "to_2h_sword"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/2h_sword"
weapon_template.buff_type = "MELEE_2H"
weapon_template.max_fatigue_points = 6
weapon_template.dodge_count = 3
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
		[DamageTypes.ARMOR_PIERCING] = 	3,
		[DamageTypes.CLEAVE] = 			2,
		[DamageTypes.SPEED] = 			2,
		[DamageTypes.STAGGER] = 		2,
		[DamageTypes.DAMAGE] = 			3,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	4,
		[DamageTypes.CLEAVE] = 			3,
		[DamageTypes.SPEED] = 			1,
		[DamageTypes.STAGGER] = 		3,
		[DamageTypes.DAMAGE] = 			5,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_headshotting",
	"weapon_keyword_wide_sweeps",
	"weapon_keyword_high_damage",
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





return { ["two_handed_swords_executioner_template_1"] = table.clone(weapon_template) }
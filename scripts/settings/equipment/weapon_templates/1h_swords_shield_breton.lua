


local push_radius = 3.0
local time_mod = 0.8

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
			uninterruptible = true,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.5,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_left = {
			anim_event = "attack_swing_charge",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "melee_start",
			uninterruptible = true,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.3,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_right"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_right"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_left_heavy = {
			anim_event = "attack_swing_charge",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "melee_start",
			uninterruptible = true,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.3,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right"},
				{ input="action_one_release", start_time = 0.7, action="action_one", sub_action = "heavy_attack_right"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_right"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_stab_heavy = {
			anim_event = "attack_swing_charge_stab",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "melee_start",
			uninterruptible = true,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.6,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_shield"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_stab"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_stab"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		
		heavy_attack = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_down",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1,
			anim_time_scale = time_mod * 1.1,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.1,
				end_time = 0.2,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, action="action_one", sub_action = "default_left_heavy", release_required = "action_one_hold"},
				{ input="action_one_hold", start_time = 0.6, action="action_one", sub_action = "default_left_heavy", release_required = "action_one_hold"},
				{ input="action_two_hold", start_time = 0.6, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.6, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.30,
			damage_window_end = 0.37,
			
			dedicated_target_range = 2.5,
			hit_effect = "melee_hit_sword_1h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "medium_slashing_smiter_1h",
			
			hit_time = 0.2,
			charge_value = "heavy_attack",
			weapon_action_hand = "right",
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 

			baked_sweep = {
				{ 0.26666666666666666, 0.1896660327911377, 0.34788799285888672, 0.26230573654174805, -0.57031559944152832, -0.11049903929233551, 0.01106640137732029, -0.81388431787490845 },
				{ 0.28944444444444445, 0.16121864318847656, 0.46512031555175781, 0.23298788070678711, -0.4378204345703125, -0.11499302089214325, -0.024826811626553535, -0.89133244752883911 },
				{ 0.31222222222222223, 0.10916268825531006, 0.63507080078125, 0.097355842590332031, -0.076410911977291107, -0.097384132444858551, -0.03146037831902504, -0.99181044101715088 },
				{ 0.33499999999999996, 0.043031215667724609, 0.7451019287109375, -0.15699338912963867, 0.39050915837287903, -0.066795468330383301, -0.040353119373321533, -0.91728544235229492 },
				{ 0.35777777777777775, -0.059872984886169434, 0.68507575988769531, -0.46301054954528809, 0.78194284439086914, -0.0083068935200572014, -0.089916281402111053, -0.61677509546279907 },
				{ 0.38055555555555554, -0.098367571830749512, 0.48115062713623047, -0.68444037437438965, 0.94018560647964478, -0.013605229556560516, -0.15008190274238586, -0.30551820993423462 },
				{ 0.40333333333333332, -0.10862851142883301, 0.19610023498535156, -0.74678659439086914, 0.97653412818908691, -0.027198471128940582, -0.21264676749706268, 0.02055978961288929 },
			 },			
		},
		
		heavy_attack_right = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			kind = "shield_slam",
			range_mod = 1.35,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.25,
				end_time = 0.25,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.5, end_time = 1.05, action="action_one", sub_action = "default_stab_heavy", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.5, end_time = 1.05, action="action_one", sub_action = "default_stab_heavy", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.05, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			chain_condition_func = function( attacker_unit, input_extension )
				input_extension:reset_release_input()
				return true
			end,
			push_radius = 2.5,
			dedicated_target_range = 3.5,
			forward_offset = 0.75,
			damage_window_start = 0.2,
			damage_window_end = 0.25,
			hit_effect = "melee_hit_hammers_2h",
			
			
			impact_sound_event = "shield_hit",
			no_damage_impact_sound_event = "shield_hit_armour",
			armor_impact_sound_event = "shield_hit_armour",
			
			damage_profile_target = "shield_slam_target",
			damage_profile = "shield_slam",
			damage_profile_aoe =  "shield_slam_aoe",

			additional_critical_strike_chance = 0.0,
			
			hit_time = 0.2,
			charge_value = "heavy_attack",
			weapon_action_hand = "left",
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		
		heavy_attack_stab = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_stab",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.15,
			total_time = 2.25,
			kind = "sweep",
			range_mod = 1.4,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.5,
				end_time = 0.3,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.75,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, end_time = 1.05, action="action_one", sub_action = "default", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.65, end_time = 1.05, action="action_one", sub_action = "default", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.05, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			chain_condition_func = function( attacker_unit, input_extension )
				input_extension:reset_release_input()
				return true
			end,
			damage_window_start = 0.22,
			damage_window_end = 0.32,
			
			dedicated_target_range = 2.75,
			hit_effect = "melee_hit_sword_1h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "stab_hit",
			no_damage_impact_sound_event = "stab_hit_armour",
			
			

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			
			damage_profile = "medium_slashing_smiter_stab_1h",

			baked_sweep = {
				{ 0.18666666666666668, 0.29055231809616089, -0.62356853485107422, -0.065124988555908203, 0.2873588502407074, 0.69836771488189697, 0.57812869548797607, -0.30898964405059814 },
				{ 0.21444444444444444, 0.2866169810295105, -0.59478282928466797, -0.053020000457763672, 0.26600268483161926, 0.69248247146606445, 0.59313267469406128, -0.31289634108543396 },
				{ 0.24222222222222223, 0.32273775339126587, -0.58216667175292969, -0.044670581817626953, 0.24851180613040924, 0.68110948801040649, 0.61095291376113892, -0.31791234016418457 },
				{ 0.27000000000000002, 0.37518125772476196, -0.52878952026367188, -0.030035972595214844, 0.23409251868724823, 0.65783149003982544, 0.63297784328460693, -0.33436125516891479 },
				{ 0.29777777777777781, 0.36173135042190552, 0.14924716949462891, -0.041407585144042969, 0.24280552566051483, 0.62578040361404419, 0.62511312961578369, -0.39834386110305786 },
				{ 0.3255555555555556, 0.1566508412361145, 0.547454833984375, -0.030037879943847656, 0.26854225993156433, 0.63024044036865234, 0.61223554611206055, -0.39477801322937012 },
				{ 0.35333333333333333, 0.18035560846328735, 0.5822601318359375, -0.033796787261962891, 0.26875331997871399, 0.63569849729537964, 0.61554360389709473, -0.3804800808429718 },
			 },			
		},
		
		light_attack_left = {
			anim_event = "attack_swing_up_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.15,
			total_time = 2.1,
			kind = "sweep",
			range_mod = 1.2,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.7,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one_hold", start_time = 0.6, end_time = 1.2, action="action_one", sub_action = "default_left" },
				{ input="action_one", start_time = 0.6, end_time = 1.2, action="action_one", sub_action = "default_left" },
				{ input="action_one", start_time = 1.2, action="action_one", sub_action = "default"},
				{ input="action_one_hold", start_time = 1.2, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.34,
			damage_window_end = 0.50,
			
			dedicated_target_range = 2.5,
			hit_effect = "melee_hit_hammers_2h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "light_slashing_linesman",

			baked_sweep = {
				{ 0.3066666666666667, 0.5904727578163147, 0.37156200408935547, -0.29036974906921387, 0.21798111498355865, 0.79233956336975098, -0.27366968989372253, 0.49978712201118469 },
				{ 0.34444444444444444, 0.5699649453163147, 0.54278469085693359, -0.25157356262207031, 0.10498888045549393, 0.84895318746566772, -0.18592894077301025, 0.48341110348701477 },
				{ 0.38222222222222224, 0.35177308320999146, 0.66636943817138672, -0.17214107513427734, -0.00056009297259151936, 0.86583983898162842, 0.16143409907817841, 0.47356113791465759 },
				{ 0.42000000000000004, 0.047861754894256592, 0.69270992279052734, -0.063935279846191406, -0.12836629152297974, 0.72695291042327881, 0.58156734704971313, 0.3418201208114624 },
				{ 0.45777777777777778, -0.19513541460037231, 0.49171829223632813, 0.085969448089599609, -0.25501701235771179, 0.5243571400642395, 0.79307204484939575, 0.17621748149394989 },
				{ 0.49555555555555553, -0.32380574941635132, 0.22433948516845703, 0.12271451950073242, -0.37716639041900635, 0.26799458265304565, 0.87481892108917236, 0.14358365535736084 },
				{ 0.53333333333333333, -0.31291228532791138, -0.021579742431640625, 0.037074565887451172, -0.46157440543174744, 0.02776743471622467, 0.86539828777313232, 0.19303834438323975 },
			 },			
		},
		
		light_attack_right = {
			anim_event = "attack_swing_down_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.2,
			total_time = 2.1,
			kind = "sweep",
			range_mod = 1.2,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.7,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.75, end_time = 1.2, action="action_one", sub_action = "default_stab_heavy" },
				
				{ input="action_one", start_time = 1.2, action="action_one", sub_action = "default"},
				{ input="action_one_hold", start_time = 1.2, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.30,
			damage_window_end = 0.35,
			
			dedicated_target_range = 2.5,
			hit_effect = "melee_hit_sword_1h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "light_slashing_smiter",

			baked_sweep = {
				{ 0.26666666666666666, -0.19136452674865723, 0.42472934722900391, 0.18347597122192383, -0.64396423101425171, 0.26978778839111328, -0.086730971932411194, -0.71063512563705444 },
				{ 0.28611111111111109, -0.12416315078735352, 0.58332061767578125, 0.12373161315917969, -0.35448244214057922, 0.32344275712966919, -0.014489032328128815, -0.87722122669219971 },
				{ 0.30555555555555552, -0.054711341857910156, 0.627197265625, 0.027805328369140625, 0.0048785097897052765, 0.26389306783676147, 0.0067841843701899052, -0.9645158052444458 },
				{ 0.32499999999999996, 0.026395797729492188, 0.69863319396972656, -0.19577836990356445, 0.37503930926322937, 0.23272481560707092, 0.079835012555122375, -0.89376229047775269 },
				{ 0.34444444444444444, 0.2617344856262207, 0.52774429321289063, -0.68106579780578613, 0.76345723867416382, 0.24717018008232117, 0.11226745694875717, -0.58603411912918091 },
				{ 0.36388888888888887, 0.51529669761657715, 0.36826133728027344, -0.73204660415649414, 0.74967962503433228, 0.31345176696777344, 0.25950688123703003, -0.52190488576889038 },
				{ 0.3833333333333333, 0.77157735824584961, 0.17724609375, -0.68443870544433594, 0.66266238689422607, 0.47191756963729858, 0.45798316597938538, -0.35836264491081238 },
			},
		},
		
		light_attack_shield = {
			anim_event = "attack_swing_heavy_breton",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.25,
			total_time = 1.1,
			kind = "shield_slam",
			range_mod = 1.2,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.1,
				end_time = 0.4,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, end_time = 1.2, action="action_one", sub_action = "default" },
				{ input="action_one_hold", start_time = 0.65, end_time = 1.2, action="action_one", sub_action = "default" },
				{ input="action_one", start_time = 1.2, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			push_radius = 2.5,
			dedicated_target_range = 3.5,
			forward_offset = 0.75,
			damage_window_start = 0.25,
			damage_window_end = 0.3,
			hit_effect = "melee_hit_hammers_2h",
			
			
			impact_sound_event = "shield_hit",
			no_damage_impact_sound_event = "shield_hit_armour",
			armor_impact_sound_event = "shield_hit_armour",
			
			damage_profile_target = "shield_slam_target",
			damage_profile = "shield_slam_shotgun",
			damage_profile_aoe =  "shield_slam_shotgun_aoe",
			
			

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			attack_direction ="up",
			
			hit_time = 0.21,
			charge_value = "heavy_attack",
			weapon_action_hand = "left",
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		
		light_attack_stab_postpush = {
			anim_event = "attack_swing_stab",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.25,
			total_time = 1.1,
			kind = "sweep",

			range_mod = 1.5,
			range_mod_add = 0.25,
			sweep_z_offset = -0.035,

			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.5,
				end_time = 0.3,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.75,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.45, action="action_one", sub_action = "default_stab_heavy", release_required = "action_two_hold"  },
				{ input="action_one_hold", start_time = 0.45, action="action_one", sub_action = "default_stab_heavy", release_required = "action_two_hold"  },
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.45, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.22,
			damage_window_end = 0.32,

			
			dedicated_target_range = 2.8,
			hit_effect = "melee_hit_hammers_2h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			
			damage_profile = "light_slashing_smiter_stab",
			ignore_armour_hit = true,
			attack_direction ="up",
			

			baked_sweep = {
				{ 0.14666666666666667, 0.23765403032302856, -0.72742080688476563, -0.066167354583740234, 0.49976718425750732, 0.59011030197143555, 0.49856501817703247, -0.39170849323272705 },
				{ 0.17444444444444446, 0.26593190431594849, -0.75989913940429688, -0.016384124755859375, 0.47520670294761658, 0.58174353837966919, 0.54058998823165894, -0.37883424758911133 },
				{ 0.20222222222222222, 0.30137306451797485, -0.79221630096435547, 0.0089845657348632813, 0.42650169134140015, 0.57840389013290405, 0.57766592502593994, -0.38710102438926697 },
				{ 0.23000000000000001, 0.33211666345596313, -0.72220993041992188, -0.00058412551879882813, 0.35194680094718933, 0.61218589544296265, 0.59868651628494263, -0.37806916236877441 },
				{ 0.25777777777777777, 0.3742637038230896, -0.57725620269775391, -0.021677017211914063, 0.25807544589042664, 0.65491044521331787, 0.62000948190689087, -0.34652209281921387 },
				{ 0.28555555555555556, 0.47123867273330688, -0.16944408416748047, 0.096403598785400391, 0.21930405497550964, 0.68626385927200317, 0.61873853206634521, -0.31322562694549561 },
				{ 0.31333333333333335, 0.23306173086166382, 0.49493026733398438, -0.040906429290771484, 0.26912271976470947, 0.61162328720092773, 0.60539406538009644, -0.43242093920707703 },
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
				{ input="action_one", start_time = 0.2, end_time = 0.8, action="action_one", sub_action = "light_attack_shield", release_required = "action_two_hold"},
				{ input="action_one_hold", start_time = 0.2, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window= 0.0},
				{ input="action_one_hold", start_time = 0.2, end_time = 0.8, action = "action_one", sub_action = "light_attack_stab_postpush", doubleclick_window= 0.0, hold_required = {"action_two_hold","action_one_hold"} },
				{ input="action_two_hold", start_time = 0.3, action="action_two", sub_action = "default", send_buffer = true},
				{ input="action_wield", start_time = 0.2, action="action_wield", sub_action = "default"},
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
			
			damage_profile_inner = "shield_push",
			damage_profile_outer = "medium_push",
			
			
			charge_value = "action_push",
			weapon_action_hand = "right",
			
			fatigue_regen_delay = 0.75,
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
			weapon_action_hand = "left",
		},
	},
	
    action_inspect = ActionTemplates.action_inspect,
    action_wield = ActionTemplates.wield,
}

weapon_template.right_hand_unit = "units/weapons/player/wpn_empire_short_sword/wpn_empire_short_sword"
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.one_handed_melee_weapon.right
weapon_template.left_hand_unit = "units/weapons/player/wpn_empire_shield_01_t1/wpn_emp_shield_01_t1"
weapon_template.left_hand_attachment_node_linking = AttachmentNodeLinking.shield
weapon_template.display_unit = "units/weapons/weapon_display/display_shield_sword"
weapon_template.wield_anim = "to_1h_sword_shield_breton"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/1h_sword_shield_breton"
weapon_template.buff_type = "MELEE_1H"
weapon_template.weapon_type = "SWORD_1H_SHIELD"
weapon_template.shield_block = true
weapon_template.max_fatigue_points = 10
weapon_template.dodge_count = 4
weapon_template.can_block_ranged_attacks = true
weapon_template.block_angle = 120
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.2
weapon_template.outer_block_fatigue_point_multiplier = 2
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.00 },
	change_dodge_speed = { external_optional_multiplier = 1.00 },
}


weapon_template.attack_meta_data = {
	tap_attack = {
		arc = 1,
	},
	hold_attack = {
		arc = 0,
	}
}

weapon_template.defense_meta_data = {
	push = "heavy"
}


weapon_template.aim_assist_settings = {
	base_multiplier = 0,
	no_aim_input_multiplier = 0,
	max_range = 5,
	effective_max_range = 4,
	
	breed_scalars = {
		skaven_storm_vermin = 1,
		skaven_slave = 1,  
		skaven_clan_rat = 1,
	},
}

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	3,
		[DamageTypes.CLEAVE] = 			3,
		[DamageTypes.SPEED] = 			3,
		[DamageTypes.STAGGER] = 		3,
		[DamageTypes.DAMAGE] = 			4,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	5,
		[DamageTypes.CLEAVE] = 			2,
		[DamageTypes.SPEED] = 			2,
		[DamageTypes.STAGGER] = 		5,
		[DamageTypes.DAMAGE] = 			5,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_fast_attacks",
	"weapon_keyword_wide_sweeps",
	"weapon_keyword_powerful_blocks",
}

weapon_template.tooltip_compare = {
	light = {
		action_name = "action_one",
		sub_action_name = "light_attack_left",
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


weapon_template.wwise_dep_right_hand = { "wwise/two_handed_swords" }


return { ["one_handed_sword_shield_template_2"] = weapon_template }
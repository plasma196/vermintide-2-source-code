


local push_radius = 3.0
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
		default_right = {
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
				
				external_multiplier = 0.5,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_last"},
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
		default_left = {
			anim_event = "attack_swing_charge_right_pose",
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
			anim_event = "attack_swing_charge_right_pose",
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
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left"},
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
			anim_event = "attack_swing_heavy",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1,
			anim_time_scale = time_mod * 1.1,
			kind = "shield_slam",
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
				{ input="action_one", start_time = 0.4, action="action_one", sub_action = "default_stab_heavy", release_required = "action_one_hold"},
				{ input="action_one_hold", start_time = 0.4, action="action_one", sub_action = "default_stab_heavy", release_required = "action_one_hold"},
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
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
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
			
		
		
		
			
		

		

		
			
		
		
		
		heavy_attack_right = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			kind = "sweep",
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
				{ input="action_one", start_time = 0.5, end_time = 1.05, action="action_one", sub_action = "default", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.5, end_time = 1.05, action="action_one", sub_action = "default", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.05, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			chain_condition_func = function( attacker_unit, input_extension )
				input_extension:reset_release_input()
				return true
			end,
			damage_window_start = 0.15,
			damage_window_end = 0.3,
			
			dedicated_target_range = 2.5,
			hit_effect = "melee_hit_sword_1h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "medium_slashing_tank_1h",


			baked_sweep = {
				{ 0.11666666666666667, -0.3208252489566803, 0.34785556793212891, -0.14985513687133789, -0.46664953231811523, 0.61072230339050293, -0.27594611048698425, -0.57715702056884766 },
				{ 0.15277777777777779, -0.26038768887519836, 0.46031570434570313, -0.13486433029174805, -0.36738601326942444, 0.6571846604347229, -0.17090967297554016, -0.63555151224136353 },
				{ 0.18888888888888888, 0.00089997053146362305, 0.67051792144775391, -0.094331741333007813, 0.13344594836235046, 0.67263305187225342, 0.32882550358772278, -0.64933103322982788 },
				{ 0.22499999999999998, 0.62806469202041626, 0.37818527221679688, -0.10424613952636719, 0.56234884262084961, 0.29114651679992676, 0.72449409961700439, -0.27222374081611633 },
				{ 0.26111111111111107, 0.81259024143218994, -0.028603553771972656, -0.12557792663574219, 0.64821070432662964, 0.081071130931377411, 0.74655705690383911, -0.12610675394535065 },
				{ 0.29722222222222217, 0.84111535549163818, -0.15735149383544922, -0.13607454299926758, 0.67341446876525879, 0.035691794008016586, 0.72547656297683716, -0.13756026327610016 },
				{ 0.33333333333333331, 0.85083210468292236, -0.20702457427978516, -0.14632081985473633, 0.68780398368835449, 0.050702635198831558, 0.69076591730117798, -0.21724973618984222 },
			},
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
				{ input="action_one", start_time = 0.5, end_time = 1.05, action="action_one", sub_action = "default_left_heavy", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.5, end_time = 1.05, action="action_one", sub_action = "default_left_heavy", release_required = "action_one_hold" },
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
				{ 0.18666666666666668, 0.29036307334899902, -0.62184524536132813, -0.064957618713378906, 0.2863747775554657, 0.69887715578079224, 0.57771205902099609, -0.3095303475856781 },
				{ 0.21444444444444444, 0.28753629326820374, -0.59337997436523438, -0.05324554443359375, 0.26236927509307861, 0.69150674343109131, 0.59349006414413452, -0.31741201877593994 },
				{ 0.24222222222222223, 0.31641644239425659, -0.58398342132568359, -0.042554855346679688, 0.24284090101718903, 0.6852792501449585, 0.60492223501205444, -0.32479181885719299 },
				{ 0.27000000000000002, 0.3594815731048584, -0.53214263916015625, -0.0278167724609375, 0.22719457745552063, 0.66228795051574707, 0.62321972846984863, -0.34835970401763916 },
				{ 0.29777777777777781, 0.32491439580917358, 0.14609622955322266, -0.02324676513671875, 0.2298300564289093, 0.62486726045608521, 0.61915284395217896, -0.41637605428695679 },
				{ 0.3255555555555556, 0.091152936220169067, 0.54673004150390625, -0.010390758514404297, 0.26132801175117493, 0.6371338963508606, 0.60469889640808105, -0.40013408660888672 },
				{ 0.35333333333333333, 0.11415636539459229, 0.57457828521728516, -0.015202522277832031, 0.26143300533294678, 0.64276647567749023, 0.60289126634597778, -0.39373359084129333 },
			},
		},
		
		light_attack_left = {
			anim_event = "attack_swing_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.25,
			total_time = 2.1,
			kind = "sweep",
			range_mod = 1.2,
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
				{ input="action_one", start_time = 0.55, end_time = 1.2, action="action_one", sub_action = "default_left" },
				{ input="action_one_hold", start_time = 0.55, end_time = 1.2, action="action_one", sub_action = "default_left" },
				{ input="action_one", start_time = 1.2, action="action_one", sub_action = "default"},
				{ input="action_one_hold", start_time = 1.2, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.38,
			damage_window_end = 0.52,
			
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
				{ 0.34666666666666668, 0.48905032873153687, 0.46721935272216797, 0.064712047576904297, -0.67458754777908325, -0.26477181911468506, 0.13738501071929932, -0.67524290084838867 },
				{ 0.38111111111111112, 0.39373290538787842, 0.58159637451171875, 0.059181690216064453, -0.50288748741149902, -0.34429934620857239, 0.13763104379177094, -0.78078156709671021 },
				{ 0.41555555555555557, 0.21925109624862671, 0.70073413848876953, -0.015008926391601563, -0.20527523756027222, -0.39960131049156189, 0.053154002875089645, -0.89182710647583008 },
				{ 0.45000000000000001, -0.1432136595249176, 0.724609375, -0.20283603668212891, 0.42152482271194458, -0.32617181539535522, -0.2262042909860611, -0.81532841920852661 },
				{ 0.48444444444444446, -0.38017502427101135, 0.42287731170654297, -0.39297389984130859, 0.87777072191238403, -0.10491940379142761, -0.36883461475372314, -0.28717857599258423 },
				{ 0.51888888888888896, -0.38174882531166077, 0.10524272918701172, -0.51028299331665039, 0.93835121393203735, -0.054705861955881119, -0.31591731309890747, 0.1292305588722229 },
				{ 0.55333333333333334, -0.35169729590415955, -0.0086269378662109375, -0.49230384826660156, 0.92606079578399658, -0.044381286948919296, -0.27854278683662415, 0.25071027874946594 },
			},
		},
		
		light_attack_right = {
			anim_event = "attack_swing_right_diagonal",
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
				
				external_multiplier = 0.6,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, end_time = 1.2, action="action_one", sub_action = "default_right" },
				{ input="action_one_hold", start_time = 0.6, end_time = 1.2, action="action_one", sub_action = "default_right" },
				{ input="action_one", start_time = 1.2, action="action_one", sub_action = "default"},
				{ input="action_one_hold", start_time = 1.2, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.38,
			damage_window_end = 0.52,
			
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
			
			damage_profile = "light_slashing_linesman",

			baked_sweep = {
				{ 0.34666666666666668, -0.28399369120597839, 0.25701618194580078, 0.069718360900878906, 0.81247520446777344, -0.14461937546730042, 0.28346237540245056, 0.48848581314086914 },
				{ 0.38111111111111112, -0.19568243622779846, 0.46523857116699219, 0.056174278259277344, -0.64931869506835938, 0.30069652199745178, -0.13806203007698059, -0.68476694822311401 },
				{ 0.41555555555555557, -0.024214565753936768, 0.66607666015625, -0.049497127532958984, -0.17537879943847656, 0.43004435300827026, 0.026085669174790382, -0.88522523641586304 },
				{ 0.45000000000000001, 0.51545548439025879, 0.61826324462890625, -0.38611555099487305, 0.6664193868637085, 0.25685083866119385, 0.38538056612014771, -0.58428996801376343 },
				{ 0.48444444444444446, 0.82521319389343262, 0.31049823760986328, -0.54990816116333008, 0.62229126691818237, 0.38725194334983826, 0.53719210624694824, -0.41738978028297424 },
				{ 0.51888888888888896, 0.83057957887649536, 0.066381454467773438, -0.63803386688232422, 0.70825022459030151, 0.42626646161079407, 0.48983380198478699, -0.27702242136001587 },
				{ 0.55333333333333334, 0.70221233367919922, -0.10740184783935547, -0.65443229675292969, 0.88582515716552734, 0.29809525609016418, 0.33926233649253845, -0.1065555065870285 },
			},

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

			range_mod = 1.3,
			range_mod_add = 0.2,
			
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
				{ 0.14666666666666667, 0.41380581259727478, -0.75356101989746094, -0.23134326934814453, 0.4791877269744873, 0.4094158411026001, 0.74717426300048828, -0.21092265844345093 },
				{ 0.17444444444444446, 0.44203031063079834, -0.79920291900634766, -0.085540294647216797, 0.41981473565101624, 0.62127339839935303, 0.59729194641113281, -0.28463548421859741 },
				{ 0.20222222222222222, 0.48705312609672546, -0.71659374237060547, -0.019828319549560547, 0.31689473986625671, 0.67290079593658447, 0.54879277944564819, -0.38158726692199707 },
				{ 0.23000000000000001, 0.44419699907302856, -0.30637359619140625, 0.0032472610473632813, 0.28908553719520569, 0.63140577077865601, 0.54669922590255737, -0.4678422212600708 },
				{ 0.25777777777777777, 0.26958173513412476, 0.31725311279296875, 0.0084867477416992188, 0.32415902614593506, 0.57213014364242554, 0.57765805721282959, -0.48363134264945984 },
				{ 0.28555555555555556, 0.1014677882194519, 0.63881778717041016, -0.0385589599609375, 0.30459797382354736, 0.61824017763137817, 0.58163940906524658, -0.43208196759223938 },
				{ 0.31333333333333335, 0.11796984076499939, 0.59012603759765625, -0.043141365051269531, 0.30605998635292053, 0.61622530221939087, 0.58048474788665771, -0.43546643853187561 },
			},
		},
		
		light_attack_last = {
			anim_event = "attack_swing_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.25,
			total_time = 1.1,
			kind = "sweep",
			range_mod = 1.2,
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
				{ input="action_one", start_time = 0.75, end_time = 1.2, action="action_one", sub_action = "default" },
				{ input="action_one", start_time = 1.2, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.38,
			damage_window_end = 0.47,
			
			dedicated_target_range = 2.5,
			hit_effect = "melee_hit_hammers_2h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "light_slashing_linesman_flat",
			

			baked_sweep = {
				{ 0.34666666666666668, 0.47069698572158813, 0.52338218688964844, 0.020588397979736328, -0.36368739604949951, -0.54458868503570557, 0.33107203245162964, -0.67937183380126953 },
				{ 0.37277777777777776, 0.39218041300773621, 0.58064365386962891, 0.011724472045898438, -0.29193615913391113, -0.5825536847114563, 0.26964372396469116, -0.70901113748550415 },
				{ 0.3988888888888889, 0.25563544034957886, 0.65172767639160156, -0.0041790008544921875, -0.13786914944648743, -0.6217384934425354, 0.1297885924577713, -0.75999230146408081 },
				{ 0.42499999999999999, 0.081135362386703491, 0.70665740966796875, -0.035985946655273438, 0.094398438930511475, -0.61902594566345215, -0.076216183602809906, -0.77594262361526489 },
				{ 0.45111111111111107, -0.20910564064979553, 0.64627265930175781, -0.11395645141601563, 0.43758836388587952, -0.45505666732788086, -0.44369730353355408, -0.63606017827987671 },
				{ 0.47722222222222221, -0.37667116522789001, 0.47913932800292969, -0.2032012939453125, -0.6302875280380249, 0.22755634784698486, 0.64025717973709106, 0.37553492188453674 },
				{ 0.5033333333333333, -0.42695501446723938, 0.35831737518310547, -0.28674411773681641, -0.65376514196395874, 0.098621346056461334, 0.70358961820602417, 0.26043546199798584 },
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
				{ input="action_one", start_time = 0.2, action="action_one", sub_action = "default", release_required = "action_two_hold"},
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
weapon_template.wield_anim = "to_1h_sword_shield"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/1h_sword_shield"
weapon_template.buff_type = "MELEE_1H"
weapon_template.weapon_type = "SWORD_1H_SHIELD"
weapon_template.shield_block = true
weapon_template.max_fatigue_points = 10
weapon_template.dodge_count = 2
weapon_template.can_block_ranged_attacks = true
weapon_template.block_angle = 120
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.2
weapon_template.outer_block_fatigue_point_multiplier = 2
weapon_template.sound_event_block_within_arc = "shield_block"
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.00 },
	change_dodge_speed = { external_optional_multiplier = 1.00 },
}


weapon_template.attack_meta_data = {
	tap_attack = {
		arc = 2,
	},
	hold_attack = {
		arc = 1,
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
		[DamageTypes.ARMOR_PIERCING] = 	1,
		[DamageTypes.CLEAVE] = 			4,
		[DamageTypes.SPEED] = 			4,
		[DamageTypes.STAGGER] = 		1,
		[DamageTypes.DAMAGE] = 			2,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	3,
		[DamageTypes.CLEAVE] = 			3,
		[DamageTypes.SPEED] = 			2,
		[DamageTypes.STAGGER] = 		4,
		[DamageTypes.DAMAGE] = 			3,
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


weapon_template.wwise_dep_right_hand = { "wwise/one_handed_swords" }
weapon_template.wwise_dep_left_hand = { "wwise/two_handed_hammers" }

return { ["one_handed_sword_shield_template_1"] = weapon_template }
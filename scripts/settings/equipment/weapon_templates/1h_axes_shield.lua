


local push_radius = 2.5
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
			uninterruptible = true,
			attack_hold_input = "action_one_hold",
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
				{ input="action_one_release", start_time = 0.4, action="action_one", sub_action = "heavy_attack"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.6, action="action_one", sub_action = "heavy_attack"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_right_heavy = {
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
				
				external_multiplier = 0.5,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right"},
				{ input="action_one_release", start_time = 0.4, action="action_one", sub_action = "heavy_attack_right"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.6, action="action_one", sub_action = "heavy_attack_right"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_left_heavy = {
			anim_event = "attack_swing_charge_left_diagonal_pose",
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
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.45, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_left"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_right = {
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
				
				external_multiplier = 0.5,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right"},
				{ input="action_one_release", start_time = 0.45, action="action_one", sub_action = "heavy_attack_right"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_right"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_left = {
			anim_event = "attack_swing_charge_left_pose",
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
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_last"},
				{ input="action_one_release", start_time = 0.45, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_left"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		
		heavy_attack = {
			anim_event = "attack_swing_heavy",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1,
			anim_time_scale = time_mod * 1.1,
			kind = "shield_slam",
			uninterruptible = true,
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
				{ input="action_one", start_time = 0.4, action="action_one", sub_action = "default_right_heavy", release_required = "action_one_hold"},
				{ input="action_one_hold", start_time = 0.4, action="action_one", sub_action = "default_right_heavy", release_required = "action_one_hold"},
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
			hit_effect = "melee_hit_axes_1h",
			
			
			impact_sound_event = "shield_hit",
			no_damage_impact_sound_event = "shield_hit_armour",
			armor_impact_sound_event = "shield_hit_armour",

			additional_critical_strike_chance = 0.0,
			
			damage_profile_target = "shield_slam_target",
			damage_profile = "shield_slam",
			damage_profile_aoe =  "shield_slam_aoe",
			
			hit_time = 0.18,
			charge_value = "heavy_attack",
			weapon_action_hand = "left",
			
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
			total_time = 1.25,
			anim_time_scale = time_mod *1.35,
			kind = "sweep",
			
			range_mod = 1.1,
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
				{ input="action_one", start_time = 0.65, action="action_one", sub_action = "default_right_heavy", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.65, action="action_one", sub_action = "default_right_heavy", release_required = "action_one_hold" },
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.27,
			damage_window_end = 0.36,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_effect = "melee_hit_axes_1h",
			charge_value = "heavy_attack",
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",

			use_precision_sweep = true,
			

			damage_profile = "axe_shield_heavy_smiter_vertical", 
			
			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.6, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			baked_sweep = {
				{ 0.23666666666666669, 0.20311355590820313, 0.17465734481811523, 0.28113389015197754, -0.66931051015853882, -0.072230666875839233, 0.0019624931737780571, -0.73946082592010498 },
				{ 0.26277777777777778, 0.19386482238769531, 0.31312155723571777, 0.2648460865020752, -0.59708613157272339, -0.10696926712989807, 0.016170261427760124, -0.79484856128692627 },
				{ 0.28888888888888892, 0.16570758819580078, 0.4461519718170166, 0.2414238452911377, -0.46484068036079407, -0.11416622251272202, -0.020942896604537964, -0.87775319814682007 },
				{ 0.315, 0.11612033843994141, 0.61992192268371582, 0.11514413356781006, -0.11737078428268433, -0.10105865448713303, -0.029594054445624352, -0.98748952150344849 },
				{ 0.34111111111111109, 0.037150382995605469, 0.74781107902526855, -0.184059739112854, 0.43360599875450134, -0.063689716160297394, -0.039646372199058533, -0.89797419309616089 },
				{ 0.36722222222222223, -0.077898025512695313, 0.64808869361877441, -0.52423584461212158, 0.83119082450866699, -0.001812414382584393, -0.10942237079143524, -0.54511022567749023 },
				{ 0.39333333333333331, -0.10489940643310547, 0.37335491180419922, -0.73004448413848877, 0.9693758487701416, -0.021405693143606186, -0.17147418856620789, -0.1744958758354187 },
			 },
		},
		
		heavy_attack_right = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.25,
			anim_time_scale = time_mod *1.25,
			kind = "sweep",
			
			range_mod = 1.1,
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
				{ input="action_one", start_time = 0.65, action="action_one", sub_action = "default_left_heavy", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.65, action="action_one", sub_action = "default_left_heavy", release_required = "action_one_hold" },
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.17,
			damage_window_end = 0.26,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_effect = "melee_hit_axes_1h",
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			charge_value = "heavy_attack",

			headshot_multiplier = 2.5,

			use_precision_sweep = true,
			hit_mass_count = TANK_HIT_MASS_COUNT,
			
			damage_profile = "medium_slashing_tank_1h",
			
			
			
			
			

			baked_sweep = {
				{ 0.13666666666666669, -0.29730415344238281, 0.39932537078857422, -0.14411604404449463, -0.43759214878082275, 0.63707894086837769, -0.22848814725875854, -0.59197694063186646 },
				{ 0.1627777777777778, -0.22699546813964844, 0.50961017608642578, -0.12814199924468994, -0.2898523211479187, 0.67436957359313965, -0.10552926361560822, -0.67087620496749878 },
				{ 0.18888888888888891, -0.000644683837890625, 0.6700739860534668, -0.094542920589447021, 0.13117891550064087, 0.67339795827865601, 0.32661938667297363, -0.65011310577392578 },
				{ 0.21500000000000002, 0.49878597259521484, 0.53576564788818359, -0.10148388147354126, 0.50522202253341675, 0.3875812292098999, 0.68538641929626465, -0.35323792695999146 },
				{ 0.24111111111111111, 0.75120925903320313, 0.1597747802734375, -0.094604611396789551, 0.60624140501022339, 0.17324399948120117, 0.754608154296875, -0.18172635138034821 },
				{ 0.26722222222222225, 0.81619834899902344, -0.048210382461547852, -0.12869846820831299, 0.65255552530288696, 0.072609715163707733, 0.74405264854431152, -0.12363148480653763 },
				{ 0.29333333333333333, 0.83570480346679688, -0.13906979560852051, -0.13602173328399658, 0.66983383893966675, 0.039483733475208282, 0.7301374077796936, -0.1290852427482605 },
			 },			
		},
		
		light_attack_left = {
			anim_event = "attack_swing_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.2,
			total_time = 1.5,
			kind = "sweep",
			range_mod = 1.0,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				

				external_multiplier = 0.7, 
				end_time = 0.3,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				

				external_multiplier = 0.95, 
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.7, end_time = 1.2, action="action_one", sub_action = "default_right" },
				{ input="action_one", start_time = 1.2, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.38,
			damage_window_end = 0.5,
			
			dedicated_target_range = 2.5,
			hit_effect = "melee_hit_axes_1h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",

			use_precision_sweep = false,
			

			damage_profile = "axe_shield_light_smiter_diag", 


			baked_sweep = {
				{ 0.34666666666666668, 0.49003505706787109, 0.46576118469238281, 0.06471097469329834, -0.67650032043457031, -0.26354598999023438, 0.13724134862422943, -0.67383646965026855 },
				{ 0.37777777777777777, 0.40960788726806641, 0.56623673439025879, 0.062047600746154785, -0.52967381477355957, -0.33462521433830261, 0.14066250622272491, -0.76660662889480591 },
				{ 0.40888888888888891, 0.264434814453125, 0.67629671096801758, 0.0076251029968261719, -0.28228750824928284, -0.39263999462127686, 0.083774998784065247, -0.87128031253814697 },
				{ 0.44, -0.042943954467773438, 0.75442767143249512, -0.15496432781219482, 0.23769760131835938, -0.37172704935073853, -0.14631572365760803, -0.88538724184036255 },
				{ 0.47111111111111109, -0.30899143218994141, 0.58579730987548828, -0.28829735517501831, 0.7467772364616394, -0.17674717307090759, -0.35205000638961792, -0.53585916757583618 },
				{ 0.50222222222222224, -0.39815521240234375, 0.24299860000610352, -0.48824280500411987, 0.93240875005722046, -0.070294708013534546, -0.35311147570610046, -0.031383518129587173 },
				{ 0.53333333333333333, -0.37201309204101563, 0.056485176086425781, -0.50276368856430054, 0.93441992998123169, -0.049533721059560776, -0.30032345652580261, 0.18496386706829071 },
			 },			
		},
		
		light_attack_right = {
			anim_event = "attack_swing_right_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.25,
			total_time = 1.5,
			kind = "sweep",
			range_mod = 1.0,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				

				external_multiplier = 0.7, 
				end_time = 0.3,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				

				external_multiplier = 0.95, 
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.7, end_time = 1.2, action="action_one", sub_action = "default_left" },
				{ input="action_one", start_time = 1.2, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.38,
			damage_window_end = 0.5,
			
			dedicated_target_range = 2.5,
			hit_effect = "melee_hit_axes_1h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",

			use_precision_sweep = false,
			

			damage_profile = "axe_shield_light_smiter_diag", 
			

			baked_sweep = {
				{ 0.34666666666666668, -0.28481101989746094, 0.25472521781921387, 0.069568157196044922, 0.81310075521469116, -0.14297236502170563, 0.28632119297981262, 0.48625737428665161 },
				{ 0.37777777777777777, -0.19461154937744141, 0.46745014190673828, 0.05577540397644043, -0.64662569761276245, 0.30225691199302673, -0.13698220252990723, -0.68684202432632446 },
				{ 0.40888888888888891, -0.056568145751953125, 0.6439659595489502, -0.02773749828338623, -0.24899879097938538, 0.41990005970001221, -0.0068847876973450184, -0.87271767854690552 },
				{ 0.44, 0.37616252899169922, 0.69085121154785156, -0.30698776245117188, 0.52092009782791138, 0.33833387494087219, 0.33325961232185364, -0.70930278301239014 },
				{ 0.47111111111111109, 0.73843002319335938, 0.43040370941162109, -0.50035768747329712, 0.69046396017074585, 0.27752089500427246, 0.48899796605110168, -0.45510733127593994 },
				{ 0.50222222222222224, 0.8560333251953125, 0.19602775573730469, -0.59955549240112305, 0.6167944073677063, 0.44514498114585876, 0.53606718778610229, -0.36611837148666382 },
				{ 0.53333333333333333, 0.78291606903076172, -0.015638828277587891, -0.65047621726989746, 0.79156482219696045, 0.38002601265907288, 0.43254640698432922, -0.20471693575382233 },
			 },			
		},
		
		light_attack_last = {
			anim_event = "attack_swing_down",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.35,
			total_time = 1.5,
			kind = "sweep",
			range_mod = 1.0,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				

				external_multiplier = 1.0, 
				end_time = 0.35,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.35,
				

				external_multiplier = 0.5, 
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.75, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.38,
			damage_window_end = 0.5,
			
			dedicated_target_range = 2.5,
			hit_effect = "melee_hit_axes_1h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",

			use_precision_sweep = true,
			

			damage_profile = "axe_shield_light_smiter_vertical", 

			baked_sweep = {
				{ 0.34666666666666668, 0.21750259399414063, 0.24790787696838379, 0.31728386878967285, -0.65275281667709351, -0.095582336187362671, 0.029304904863238335, -0.75094544887542725 },
				{ 0.37777777777777777, 0.18672847747802734, 0.39393329620361328, 0.28411746025085449, -0.52412939071655273, -0.10971654206514359, -0.0091175427660346031, -0.84449249505996704 },
				{ 0.40888888888888891, 0.12429428100585938, 0.59008121490478516, 0.14907491207122803, -0.21054622530937195, -0.10597342252731323, -0.044606592506170273, -0.97079873085021973 },
				{ 0.44, 0.036577224731445313, 0.74320435523986816, -0.16040164232254028, 0.43702486157417297, -0.04637724906206131, -0.031871490180492401, -0.89768737554550171 },
				{ 0.47111111111111109, -0.074235916137695313, 0.63547849655151367, -0.55555450916290283, 0.85045748949050903, -0.010175985284149647, -0.11475666612386703, -0.51327335834503174 },
				{ 0.50222222222222224, -0.100250244140625, 0.20006465911865234, -0.74629020690917969, 0.9775993824005127, -0.029797933995723724, -0.20719732344150543, 0.021926362067461014 },
				{ 0.53333333333333333, -0.078183174133300781, 0.026646137237548828, -0.71384131908416748, 0.95132195949554443, -0.042060025036334991, -0.21877878904342651, 0.2129632979631424 },
			 },			
		},
		
		light_attack_bopp = {
			anim_event = "attack_swing_up_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.2,
			total_time = 1.5,
			kind = "sweep",
			range_mod = 1.0,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.5,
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
				{ input="action_one", start_time = 0.7, end_time = 1.2, action="action_one", sub_action = "default_right", release_required = "action_two_hold" },
				
				{ input="action_two_hold", start_time = 0.35, action="action_two", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			damage_window_start = 0.18,
			damage_window_end = 0.35,
			
			dedicated_target_range = 2.5,
			hit_effect = "melee_hit_axes_1h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",

			use_precision_sweep = false,
			

			damage_profile = "axe_shield_light_smiter_diag", 

			additional_critical_strike_chance = 0.2, 
			

			baked_sweep = {
				{ 0.14666666666666667, 0.54788875579833984, 0.39962649345397949, -0.33213901519775391, -0.053539387881755829, -0.78223425149917603, 0.36359027028083801, -0.5030360221862793 },
				{ 0.18611111111111112, 0.5843505859375, 0.5122377872467041, -0.27812445163726807, 0.10541959851980209, 0.83835762739181519, -0.236880823969841, 0.47951090335845947 },
				{ 0.22555555555555556, 0.40540409088134766, 0.64576005935668945, -0.17281293869018555, -0.016175510361790657, -0.85898065567016602, -0.081594057381153107, -0.50520598888397217 },
				{ 0.26500000000000001, 0.086083412170410156, 0.70626950263977051, -0.088365733623504639, -0.21129651367664337, 0.72795456647872925, 0.48400020599365234, 0.43724110722541809 },
				{ 0.30444444444444441, -0.19560527801513672, 0.51502013206481934, 0.076116681098937988, -0.35303822159767151, 0.47316443920135498, 0.75759249925613403, 0.27844762802124023 },
				{ 0.34388888888888891, -0.32006931304931641, 0.23284077644348145, 0.12751996517181396, -0.42817994952201843, 0.21101053059101105, 0.85969895124435425, 0.18180802464485168 },
				{ 0.3833333333333333, -0.31060123443603516, -0.02899479866027832, 0.030684351921081543, -0.48018255829811096, -0.0031252820044755936, 0.85267716646194458, 0.20580726861953735 },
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
weapon_template.display_unit = "units/weapons/weapon_display/display_shield"
weapon_template.wield_anim = "to_1h_axe_shield"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/1h_axe_shield"
weapon_template.buff_type = "MELEE_1H"
weapon_template.weapon_type = "AXE_1H_SHIELD"
weapon_template.max_fatigue_points = 10
weapon_template.dodge_count = 2
weapon_template.can_block_ranged_attacks = true
weapon_template.block_angle = 180
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.2
weapon_template.outer_block_fatigue_point_multiplier = 2
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.00 },
	change_dodge_speed = { external_optional_multiplier = 1.00 },
}


weapon_template.attack_meta_data = {
	tap_attack = {
		arc = 0,
	},
	hold_attack = {
		arc = 2,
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
		[DamageTypes.ARMOR_PIERCING] = 	4,
		[DamageTypes.CLEAVE] = 			1,
		[DamageTypes.SPEED] = 			3,
		[DamageTypes.STAGGER] = 		2,
		[DamageTypes.DAMAGE] = 			5,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	4,
		[DamageTypes.CLEAVE] = 			4,
		[DamageTypes.SPEED] = 			2,
		[DamageTypes.STAGGER] = 		5,
		[DamageTypes.DAMAGE] = 			2,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_high_damage",
	"weapon_keyword_armour_piercing",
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


weapon_template.wwise_dep_right_hand = { "wwise/one_handed_axes" }
weapon_template.wwise_dep_left_hand = { "wwise/two_handed_hammers" }






return { ["one_hand_axe_shield_template_1"] = weapon_template }
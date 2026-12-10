


local push_radius = 2.0
local time_mod = 0.95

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
				
				external_multiplier = 0.65,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.6, action="action_one", sub_action = "heavy_attack", force_release_input = "action_one_hold" },
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.2, action = nil, sub_action = nil, blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack"},
			},
		},
		default_right = {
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
				
				external_multiplier = 0.65,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right"},
				{ input="action_one_release", start_time = 0.6, action="action_one", sub_action = "heavy_attack_2", force_release_input = "action_one_hold"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.2, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_2"},
			},
		},
		default_down = {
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
				
				external_multiplier = 0.65,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_down"},
				{ input="action_one_release", start_time = 0.6, action="action_one", sub_action = "heavy_attack", force_release_input = "action_one_hold"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.2, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack"},
			},
		},
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		heavy_attack = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.25,
			anim_time_scale = time_mod * 1.1,
			kind = "sweep",
			range_mod = 1.2,
			width_mod = 20,
			sweep_z_offset = 0.00,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.25,
				end_time = 0.25,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.4, end_time = 1.05, action="action_one", sub_action = "default_right", release_required = "action_one_hold", doubleclick_window = 0.0},
				{ input="action_one_hold", start_time = 0.4, end_time = 1.05, action="action_one", sub_action = "default_right", release_required = "action_one_hold", doubleclick_window = 0.0 },
				{ input="action_one", start_time = 1.05, action="action_one", sub_action = "default", doubleclick_window = 0.0 },
				{ input="action_two_hold", start_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.15,
			damage_window_end = 0.30,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_effect = "melee_hit_axes_1h",
			hit_stop_anim = "attack_hit",

			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			use_precision_sweep = false,
			
			damage_profile = "medium_slashing_smiter_1h",

			baked_sweep = {
				{ 0.11666666666666667, 0.32865667343139648, 0.38442182540893555, 0.15373265743255615, -0.22785641252994537, -0.38962307572364807, 0.17433500289916992, -0.87514722347259521 },
				{ 0.15277777777777779, 0.21822237968444824, 0.43960762023925781, 0.06386721134185791, 0.15448358654975891, -0.42459359765052795, -0.032814271748065948, -0.89150345325469971 },
				{ 0.18888888888888888, -0.012676715850830078, 0.50740337371826172, -0.063161611557006836, 0.52471911907196045, -0.34674754738807678, -0.22564420104026794, -0.74398976564407349 },
				{ 0.22499999999999998, -0.28140592575073242, 0.52178382873535156, -0.19621086120605469, 0.69323551654815674, -0.24881912767887115, -0.32964172959327698, -0.59063518047332764 },
				{ 0.26111111111111107, -0.50078368186950684, 0.32271099090576172, -0.31740677356719971, 0.78061801195144653, -0.19367828965187073, -0.44331476092338562, -0.39572247862815857 },
				{ 0.29722222222222217, -0.59272122383117676, 0.14726734161376953, -0.35321223735809326, 0.80107653141021729, -0.17805458605289459, -0.51705485582351685, -0.24336664378643036 },
				{ 0.33333333333333331, -0.54344558715820313, 0.067004680633544922, -0.39969885349273682, 0.81204980611801147, -0.16839116811752319, -0.53285551071166992, -0.16818012297153473 },
			 },			
		},
		
		heavy_attack_2 = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_right_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.25,
			anim_time_scale = time_mod * 1.1,
			kind = "sweep",
			range_mod = 1.2,
			width_mod = 20,
			sweep_z_offset = 0.00,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.25,
				end_time = 0.25,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.45, end_time = 1.05, action="action_one", sub_action = "default", release_required = "action_one_hold", doubleclick_window = 0.0 },
				{ input="action_one_hold", start_time = 0.45, end_time = 1.05, action="action_one", sub_action = "default", release_required = "action_one_hold", doubleclick_window = 0.0 },
				{ input="action_one", start_time = 1.05, action="action_one", sub_action = "default", doubleclick_window = 0.0 },
				{ input="action_two_hold", start_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.15,
			damage_window_end = 0.30,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_effect = "melee_hit_axes_1h",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			use_precision_sweep = false,
			
			damage_profile = "medium_slashing_smiter_1h",

			baked_sweep = {
				{ 0.11666666666666667, -0.25451040267944336, 0.27829360961914063, 0.11283540725708008, -0.52168512344360352, 0.25411659479141235, -0.14820538461208344, -0.80081498622894287 },
				{ 0.15277777777777779, -0.18799638748168945, 0.45483160018920898, 0.062925219535827637, -0.22307394444942474, 0.41466546058654785, -0.099098831415176392, -0.87662422657012939 },
				{ 0.18888888888888888, -0.04425811767578125, 0.62893056869506836, -0.031099557876586914, 0.21385866403579712, 0.46963018178939819, 0.0845828577876091, -0.85238355398178101 },
				{ 0.22499999999999998, 0.21789097785949707, 0.66506433486938477, -0.14887845516204834, 0.62245136499404907, 0.31054913997650146, 0.3532450795173645, -0.62556487321853638 },
				{ 0.26111111111111107, 0.43033552169799805, 0.60529088973999023, -0.25656676292419434, 0.74930363893508911, 0.22511769831180573, 0.40261590480804443, -0.47514891624450684 },
				{ 0.29722222222222217, 0.64518570899963379, 0.31666278839111328, -0.33372020721435547, 0.76299494504928589, 0.27703174948692322, 0.48815169930458069, -0.32062461972236633 },
				{ 0.33333333333333331, 0.75226211547851563, 0.050200462341308594, -0.36887276172637939, 0.7538682222366333, 0.31586551666259766, 0.52890604734420776, -0.22840787470340729 },
			 },
			
		},
		
		light_attack_left = {
			uninterruptible = true,
			anim_event = "attack_swing_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod * 1.15,
			range_mod = 1.15,
			width_mod = 30,
			sweep_z_offset = 0.20,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.2,
				end_time = 0.25,
				},
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.25,
				
				external_multiplier = 0.8,
				end_time = 0.55,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, end_time = 1.25, action="action_one", sub_action = "default_right", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.6, end_time = 1.25, action="action_one", sub_action = "default_right", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.55, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.38,
			damage_window_end = 0.47,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_armor_anim = "attack_hit_shield",
			hit_effect = "melee_hit_sword_1h",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			use_precision_sweep = false,
			
			damage_profile = "light_slashing_axe_linesman",

			baked_sweep = {
				{ 0.34666666666666668, 0.49399924278259277, 0.45985555648803711, 0.064721822738647461, -0.68420279026031494, -0.25853422284126282, 0.13666175305843353, -0.6680944561958313 },
				{ 0.37277777777777776, 0.43119311332702637, 0.54342746734619141, 0.064233779907226563, -0.56643968820571899, -0.3196052610874176, 0.14324046671390533, -0.74597638845443726 },
				{ 0.3988888888888889, 0.31936907768249512, 0.64017343521118164, 0.033847451210021973, -0.37737557291984558, -0.37734305858612061, 0.1147889718413353, -0.837868332862854 },
				{ 0.42499999999999999, 0.12935590744018555, 0.73638725280761719, -0.062826037406921387, -0.053085107356309891, -0.40270125865936279, -0.012449553236365318, -0.91370606422424316 },
				{ 0.45111111111111107, -0.17588281631469727, 0.70798301696777344, -0.219124436378479, 0.48338189721107483, -0.30536115169525146, -0.25116840004920959, -0.7810320258140564 },
				{ 0.47722222222222221, -0.35765600204467773, 0.50597238540649414, -0.34137964248657227, 0.83022314310073853, -0.12905086576938629, -0.36554211378097534, -0.40056765079498291 },
				{ 0.5033333333333333, -0.39666366577148438, 0.21341800689697266, -0.50046789646148682, 0.93547302484512329, -0.067428767681121826, -0.34688609838485718, 0.0036959322169423103 },
			 },			
		},
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
			
		
		
		
			
		

		
			
		
		
		
		light_attack_right = {
			uninterruptible = true,
			anim_event = "attack_swing_right_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod * 1.25,
			range_mod = 1.15,
			width_mod = 30,
			sweep_z_offset = 0.15,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.2,
				end_time = 0.25,
				},
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.25,
				
				external_multiplier = 0.8,
				end_time = 0.55,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, end_time = 1.25, action="action_one", sub_action = "default_down", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.6, end_time = 1.25, action="action_one", sub_action = "default_down", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.55, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.4,
			damage_window_end = 0.47,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_armor_anim = "attack_hit_shield",
			hit_effect = "melee_hit_sword_1h",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			use_precision_sweep = false,
			
			damage_profile = "light_slashing_axe_linesman",

			baked_sweep = {
				{ 0.3666666666666667, -0.23061680793762207, 0.38203907012939453, 0.063768506050109863, -0.73437237739562988, 0.24056816101074219, -0.18290375173091888, -0.60775858163833618 },
				{ 0.38944444444444448, -0.14942240715026855, 0.5445704460144043, 0.032294750213623047, -0.51913189888000488, 0.361085444688797, -0.096275672316551208, -0.76866799592971802 },
				{ 0.41222222222222221, -0.04363560676574707, 0.65340614318847656, -0.036274075508117676, -0.21883073449134827, 0.42477378249168396, 0.0066049615852534771, -0.87842857837677002 },
				{ 0.435, 0.2490684986114502, 0.72481775283813477, -0.23397958278656006, 0.34248641133308411, 0.37335816025733948, 0.25992855429649353, -0.82203644514083862 },
				{ 0.45777777777777778, 0.60505437850952148, 0.55438852310180664, -0.42865252494812012, 0.71235531568527222, 0.21618635952472687, 0.42352777719497681, -0.51617598533630371 },
				{ 0.48055555555555551, 0.81231474876403809, 0.33331108093261719, -0.54130685329437256, 0.63773131370544434, 0.36340472102165222, 0.53066486120223999, -0.4238286018371582 },
				{ 0.5033333333333333, 0.85692262649536133, 0.17516088485717773, -0.60739719867706299, 0.62633132934570313, 0.44641754031181335, 0.53226226568222046, -0.35371941328048706 },
			 },
			
		},
		
		light_attack_down = {
			anim_event = "attack_swing_down",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod * 1.3,
			width_mod = 15,
			range_mod = 1.2,
			sweep_z_offset = 0.2,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.2,
				end_time = 0.25,
				},
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.25,
				
				external_multiplier = 0.8,
				end_time = 0.55,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, action="action_one", sub_action = "default", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.6, action="action_one", sub_action = "default", release_required = "action_one_hold" },
				{ input="action_two_hold", start_time = 0.0, action="action_two", sub_action = "default" },
				{ input="action_wield", start_time = 0.55, action="action_wield", sub_action = "default" },
			},
			damage_window_start = 0.38,
			damage_window_end = 0.5,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_effect = "melee_hit_sword_1h",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			use_precision_sweep = false,
			
			damage_profile = "medium_slashing_smiter_1h",

			baked_sweep = {
				{ 0.34666666666666668, 0.21557140350341797, 0.26052474975585938, 0.31518840789794922, -0.64327502250671387, -0.097601152956485748, 0.026322241872549057, -0.75893247127532959 },
				{ 0.37777777777777777, 0.18022561073303223, 0.418182373046875, 0.27490818500518799, -0.49719056487083435, -0.10988546162843704, -0.015279554761946201, -0.86051923036575317 },
				{ 0.40888888888888891, 0.12532854080200195, 0.58710241317749023, 0.15217733383178711, -0.2178935706615448, -0.10642500221729279, -0.044760163873434067, -0.96911954879760742 },
				{ 0.44, 0.022722721099853516, 0.74741888046264648, -0.20616459846496582, 0.50467813014984131, -0.040759846568107605, -0.03638869896531105, -0.86157673597335815 },
				{ 0.47111111111111109, -0.08340907096862793, 0.58430194854736328, -0.61572778224945068, 0.89303910732269287, -0.014335322193801403, -0.12749531865119934, -0.43130108714103699 },
				{ 0.50222222222222224, -0.098047256469726563, 0.17070770263671875, -0.74571418762207031, 0.97583591938018799, -0.030366793274879456, -0.20999050140380859, 0.052212152630090714 },
				{ 0.53333333333333333, -0.076810359954833984, 0.0097103118896484375, -0.70743119716644287, 0.94656831026077271, -0.045254521071910858, -0.22046200931072235, 0.23099148273468018 },
			 },
			
		},
		
		light_attack_bopp = {
			uninterruptible = true,
			anim_event = "attack_swing_up",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod * 1.35,
			range_mod = 1.15,
			width_mod = 30,
			sweep_z_offset = 0.15,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.2,
				end_time = 0.25,
				},
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.25,
				
				external_multiplier = 0.8,
				end_time = 0.55,
				},
			},
			allowed_chain_actions = {

				{ input="action_one", start_time = 0.55, action="action_one", sub_action = "default", release_required = "action_two_hold" }, 
				{ input="action_one_hold", start_time = 0.75, action="action_one", sub_action = "default", release_required = "action_two_hold" },
				{ input="action_two_hold", start_time = 0.55, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.55, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.32,
			damage_window_end = 0.47,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_armor_anim = "attack_hit_shield",
			hit_effect = "melee_hit_sword_1h",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			use_precision_sweep = false,
			
			damage_profile = "light_slashing_axe_linesman_upper",

			baked_sweep = {
				{ 0.28666666666666668, -0.41350293159484863, 0.48445272445678711, -0.25623118877410889, -0.35652849078178406, 0.73009002208709717, -0.076812125742435455, -0.57788920402526855 },
				{ 0.32277777777777777, -0.24625730514526367, 0.62897968292236328, -0.15109312534332275, -0.084114104509353638, 0.82353967428207397, 0.088393881916999817, -0.55397999286651611 },
				{ 0.35888888888888887, -0.01707768440246582, 0.7289881706237793, -0.065126299858093262, 0.14864933490753174, 0.71970731019973755, 0.43928894400596619, -0.51667207479476929 },
				{ 0.39500000000000002, 0.21272587776184082, 0.7487025260925293, 0.017190933227539063, 0.35783877968788147, 0.50506150722503662, 0.6767236590385437, -0.39863458275794983 },
				{ 0.43111111111111111, 0.45523858070373535, 0.64048480987548828, 0.11985599994659424, 0.36065769195556641, 0.44715806841850281, 0.78282243013381958, -0.23909156024456024 },
				{ 0.46722222222222221, 0.7496340274810791, 0.46806859970092773, 0.065185546875, 0.53012651205062866, 0.26427510380744934, 0.80567646026611328, -0.0031827588099986315 },
				{ 0.5033333333333333, 0.89664363861083984, 0.19035005569458008, -0.04712677001953125, 0.5857776403427124, 0.077549085021018982, 0.80663931369781494, 0.013556430116295815 },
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
				{ input="action_one", start_time = 0.25, action="action_one", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_one_hold", start_time = 0.25, action="action_one", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_one_hold", start_time = 0.25, end_time = 0.8, action = "action_one", sub_action = "light_attack_bopp", doubleclick_window= 0.0, hold_required = {"action_two_hold","action_one_hold"} },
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
			fatigue_cost = "action_stun_push",
			
			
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
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.one_handed_melee_weapon.right
weapon_template.display_unit = "units/weapons/weapon_display/display_1h_falchions"
weapon_template.wield_anim = "to_1h_sword"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/1h_sword"
weapon_template.buff_type = "MELEE_1H"
weapon_template.weapon_type = "SWORD_1H"
weapon_template.max_fatigue_points = 6

weapon_template.dodge_count = 6 
weapon_template.block_angle = 90
weapon_template.block_angle = 90
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.5
weapon_template.outer_block_fatigue_point_multiplier = 2
weapon_template.buffs = {


	change_dodge_distance = { external_optional_multiplier = 1.3 }, 
	change_dodge_speed = { external_optional_multiplier = 1.3 }, 
}


weapon_template.attack_meta_data = {
	tap_attack = {
		max_range = 2.25,
		arc = 1,
	},
	hold_attack = {
		max_range = 2.25,
		arc = 1,
	}
}

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	3,
		[DamageTypes.CLEAVE] = 			4,
		[DamageTypes.SPEED] = 			3,
		[DamageTypes.STAGGER] = 		1,
		[DamageTypes.DAMAGE] = 			4,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	5,
		[DamageTypes.CLEAVE] = 			0,
		[DamageTypes.SPEED] = 			3,
		[DamageTypes.STAGGER] = 		3,
		[DamageTypes.DAMAGE] = 			5,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_headshotting",
	"weapon_keyword_high_damage",
	"weapon_keyword_versatile",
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

weapon_template.compare_statistics = {
	attacks = {
		light_attack = {
			damage 				= (3)/7,
			speed 				= 0.6,
			targets 			= 0.4,
			stagger 			= 0.4,
		},
		heavy_attack = {
			damage 				= 5/8,
			speed 				= 0.4,
			targets 			= 0.2,
			stagger 			= 0.4,
		}
	},
	perks = {
		light_attack = {
			"head_shot",
			"armor_penetration",
		},
		heavy_attack = {
			"head_shot",
			"armor_penetration",
		},
	},
}

weapon_template.wwise_dep_right_hand = { "wwise/one_handed_swords" }

return { ["one_hand_falchion_template_1"] = weapon_template }
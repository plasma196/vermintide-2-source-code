


local push_radius = 2
local time_mod = 0.95

local weapon_template = {}
weapon_template.actions = {
	action_one = {
		default = {
			anim_event = "attack_swing_charge_left",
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
				
				external_multiplier = 0.5,
				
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
				
				external_multiplier = 0.5,
				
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
				
				external_multiplier = 0.5,
				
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
				
				external_multiplier = 0.5,
				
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
			anim_event = "attack_swing_heavy_left_up",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod * 1.2,
			kind = "sweep",
			range_mod = 1.25,
			width_mod = 25,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.8,
				end_time = 0.3,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 1.2,
				end_time = 0.5,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.5,
				
				external_multiplier = 0.75,
				end_time = 0.75,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.55, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.55, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_two_hold", start_time = 0.0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function(attacker_unit, input_extension)
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.35,
			damage_window_end = 0.48,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "crowbill_stab_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",

			use_precision_sweep = true,
			

			damage_profile = "crowbill_1h_heavy_smiter", 
			
			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.6, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			baked_sweep = {
				{ 0.31666666666666665, 0.60477542877197266, 0.43387132883071899, -0.28192412853240967, 0.17932593822479248, 0.81115961074829102, -0.26979559659957886, 0.48690110445022583 },
				{ 0.34944444444444445, 0.52797412872314453, 0.57946646213531494, -0.2377392053604126, 0.075859569013118744, 0.86366003751754761, -0.1240837499499321, 0.48263853788375854 },
				{ 0.38222222222222219, 0.33451747894287109, 0.66918683052062988, -0.15857326984405518, 0.0040357047691941261, 0.85955357551574707, 0.1969643235206604, 0.47154685854911804 },
				{ 0.41499999999999998, 0.084324836730957031, 0.70036005973815918, -0.079141855239868164, -0.11350636184215546, 0.74843615293502808, 0.54174864292144775, 0.36533293128013611 },
				{ 0.44777777777777772, -0.15227794647216797, 0.54979950189590454, 0.057507514953613281, -0.22814658284187317, 0.57116419076919556, 0.76184982061386108, 0.20323759317398071 },
				{ 0.48055555555555551, -0.30916023254394531, 0.29385408759117126, 0.13400542736053467, -0.34734848141670227, 0.33637732267379761, 0.86412721872329712, 0.13958351314067841 },
				{ 0.51333333333333331, -0.32556247711181641, 0.070765390992164612, 0.078347325325012207, -0.43110102415084839, 0.12043090909719467, 0.87763321399688721, 0.17148828506469727 },
			 },
		},
		
		heavy_attack_left = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod * 1.15,
			kind = "sweep",
			range_mod = 1.25,
			width_mod = 25,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.8,
				end_time = 0.1,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.1,
				
				external_multiplier = 1.2,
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
				{ input="action_one", start_time = 0.55, action="action_one", sub_action = "default_last", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.55, action="action_one", sub_action = "default_last", release_required = "action_one_hold" },
				{ input="action_two_hold", start_time = 0.0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function(attacker_unit, input_extension)
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.15,
			damage_window_end = 0.3,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "crowbill_stab_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			
			
			hit_effect = "melee_hit_hammers_1h",

			use_precision_sweep = false,
			

			damage_profile = "crowbill_1h_heavy_smiter", 
			
			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.6, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			baked_sweep = {
				{ 0.11666666666666667, -0.28195953369140625, 0.30215013027191162, -0.14356851577758789, -0.2730390727519989, 0.44555622339248657, -0.42320206761360168, -0.7401549220085144 },
				{ 0.15277777777777779, -0.21535301208496094, 0.4633171558380127, -0.14217638969421387, -0.1613822728395462, 0.58634686470031738, -0.19229593873023987, -0.77017879486083984 },
				{ 0.18888888888888888, -0.04059600830078125, 0.65145629644393921, -0.1267094612121582, 0.10744262486696243, 0.66500413417816162, 0.23192980885505676, -0.70173656940460205 },
				{ 0.22499999999999998, 0.22847175598144531, 0.67298400402069092, -0.12115013599395752, 0.41556066274642944, 0.51674348115921021, 0.56666696071624756, -0.48905438184738159 },
				{ 0.26111111111111107, 0.43527984619140625, 0.59246706962585449, -0.15010738372802734, 0.56353336572647095, 0.33773744106292725, 0.65665179491043091, -0.37036734819412231 },
				{ 0.29722222222222217, 0.64410400390625, 0.37667441368103027, -0.19012176990509033, 0.62476670742034912, 0.26130399107933044, 0.63254904747009277, -0.37585702538490295 },
				{ 0.33333333333333331, 0.73924064636230469, 0.1343645453453064, -0.20357716083526611, 0.65408068895339966, 0.20555374026298523, 0.61402899026870728, -0.39101725816726685 },
			 },			
		},
		
		heavy_attack_right_up = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod * 1.0,
			kind = "sweep",
			range_mod = 1.25,
			width_mod = 25,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.8,
				end_time = 0.1,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.1,
				
				external_multiplier = 1.2,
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
				{ input="action_one", start_time = 0.55, action="action_one", sub_action = "default", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.55, action="action_one", sub_action = "default", release_required = "action_one_hold" },
				{ input="action_two_hold", start_time = 0.0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function(attacker_unit, input_extension)
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.15,
			damage_window_end = 0.28,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "crowbill_stab_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			
			
			hit_effect = "melee_hit_hammers_1h",

			use_precision_sweep = false,
			

			damage_profile = "crowbill_1h_heavy_smiter_diag", 
			
			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.6, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			baked_sweep = {
				{ 0.11666666666666667, 0.32696342468261719, 0.38717865943908691, 0.15226542949676514, -0.22085578739643097, -0.39078617095947266, 0.17122706770896912, -0.87703490257263184 },
				{ 0.14944444444444444, 0.21515083312988281, 0.44000124931335449, 0.061739563941955566, 0.1630861908197403, -0.42469236254692078, -0.038091402500867844, -0.88971251249313354 },
				{ 0.18222222222222223, 0.002117156982421875, 0.5006873607635498, -0.056124091148376465, 0.51096844673156738, -0.35425126552581787, -0.21949551999568939, -0.75182384252548218 },
				{ 0.21500000000000002, -0.21495819091796875, 0.53539299964904785, -0.17058765888214111, 0.66632050275802612, -0.2634490430355072, -0.30184370279312134, -0.62888950109481812 },
				{ 0.24777777777777779, -0.46518802642822266, 0.38943839073181152, -0.29517114162445068, 0.76584970951080322, -0.19963917136192322, -0.41587284207344055, -0.44796007871627808 },
				{ 0.28055555555555556, -0.57378578186035156, 0.20391225814819336, -0.34527957439422607, 0.79874789714813232, -0.18177901208400726, -0.49332007765769958, -0.29256361722946167 },
				{ 0.31333333333333335, -0.58123207092285156, 0.09217524528503418, -0.37393695116043091, 0.80629748106002808, -0.17405438423156738, -0.53011095523834229, -0.19639702141284943 },
			 },			
		},
		
		light_attack_left = {
			anim_event = "attack_swing_stab",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod * 0.95,
			range_mod = 1.25,
			width_mod = 25,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.85,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.5, end_time = 1.25, action="action_one", sub_action = "default" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.20,
			damage_window_end = 0.32,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "fire_hit",
			no_damage_impact_sound_event = "fire_hit_armour",
			armor_impact_sound_event = "fire_hit",
			
			
			
			
			
			hit_effect = "melee_hit_hammers_1h",

			use_precision_sweep = true,
			
			damage_profile = "light_blunt_smiter_stab_burn",

			baked_sweep = {
				{ 0.16666666666666669, 0.43405246734619141, -0.80191683769226074, -0.09420478343963623, 0.43258914351463318, 0.60594499111175537, 0.61348676681518555, -0.26330834627151489 },
				{ 0.1977777777777778, 0.48987865447998047, -0.73508334159851074, -0.026601433753967285, 0.32434695959091187, 0.67168658971786499, 0.54949796199798584, -0.376414954662323 },
				{ 0.22888888888888889, 0.43580722808837891, -0.25738668441772461, -0.00047183036804199219, 0.29460754990577698, 0.62274461984634399, 0.54564595222473145, -0.47714358568191528 },
				{ 0.26000000000000001, 0.19326686859130859, 0.46862530708312988, -0.00031113624572753906, 0.32087552547454834, 0.58206868171691895, 0.57484155893325806, -0.47727590799331665 },
				{ 0.2911111111111111, 0.10194110870361328, 0.63487160205841064, -0.039988994598388672, 0.30247840285301208, 0.61821800470352173, 0.58263421058654785, -0.43226245045661926 },
				{ 0.32222222222222219, 0.12216377258300781, 0.57651662826538086, -0.045000672340393066, 0.30633208155632019, 0.61792558431625366, 0.57968294620513916, -0.43393129110336304 },
				{ 0.35333333333333333, 0.12209892272949219, 0.57995998859405518, -0.042743921279907227, 0.30739656090736389, 0.61746513843536377, 0.57879847288131714, -0.43501326441764832 },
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
			range_mod = 1.25,
			width_mod = 25,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.85,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.5, end_time = 1.25, action="action_one", sub_action = "default_last" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.34,
			damage_window_end = 0.47,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "crowbill_stab_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			
			
			hit_effect = "melee_hit_hammers_1h",

			use_precision_sweep = false,
			

			damage_profile = "crowbill_1h_light_smiter_diag", 
			

			baked_sweep = {
				{ 0.3066666666666667, -0.336273193359375, 0.15421867370605469, 0.052134394645690918, 0.80495995283126831, -0.10340581834316254, 0.43201330304145813, 0.39333343505859375 },
				{ 0.33944444444444444, -0.29287910461425781, 0.23176026344299316, 0.067563176155090332, 0.81673389673233032, -0.12749771773815155, 0.31867691874504089, 0.46382659673690796 },
				{ 0.37222222222222223, -0.21208477020263672, 0.4279332160949707, 0.060911059379577637, -0.69045621156692505, 0.27448445558547974, -0.15659795701503754, -0.65069633722305298 },
				{ 0.40500000000000003, -0.066463470458984375, 0.63614892959594727, -0.021313071250915527, -0.2728191614151001, 0.41571709513664246, -0.017378978431224823, -0.86743700504302979 },
				{ 0.43777777777777777, 0.38612747192382813, 0.6868361234664917, -0.31285679340362549, 0.53332781791687012, 0.33400598168373108, 0.33746254444122314, -0.70008611679077148 },
				{ 0.4705555555555555, 0.74821186065673828, 0.41865372657775879, -0.50632035732269287, 0.6866757869720459, 0.28568962216377258, 0.49389564990997314, -0.45047178864479065 },
				{ 0.5033333333333333, 0.85651588439941406, 0.16257452964782715, -0.61173176765441895, 0.63292980194091797, 0.44668400287628174, 0.52927529811859131, -0.3460361659526825 },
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
			width_mod = 25,
			kind = "sweep",
			range_mod = 1.25,
			sweep_z_offset = 0.05,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.85,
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
				{ input="action_one", start_time = 0.55, end_time = 1.25, action="action_one", sub_action = "default_right" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.35,
			damage_window_end = 0.5,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "crowbill_stab_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",

			use_precision_sweep = true,
			
			damage_profile = "light_pointy_smiter",
			
			aim_assist_ramp_multiplier = 0.6, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 
			

			baked_sweep = {
				{ 0.31666666666666665, 0.2296905517578125, 0.13440179824829102, 0.34136521816253662, -0.71468698978424072, -0.076610490679740906, 0.052504841238260269, -0.69325077533721924 },
				{ 0.35277777777777775, 0.21047878265380859, 0.29169464111328125, 0.30971765518188477, -0.61892062425613403, -0.1020062044262886, 0.019093038514256477, -0.7785676121711731 },
				{ 0.3888888888888889, 0.15975093841552734, 0.48514866828918457, 0.23782658576965332, -0.40919163823127747, -0.11035661399364471, -0.032252196222543716, -0.90517592430114746 },
				{ 0.42499999999999999, 0.070308685302734375, 0.71012496948242188, -0.035061359405517578, 0.19696846604347229, -0.071073375642299652, -0.03455863893032074, -0.97721940279006958 },
				{ 0.46111111111111114, -0.065463066101074219, 0.66085338592529297, -0.51409155130386353, 0.81956267356872559, -0.011313991621136665, -0.10264736413955688, -0.56360679864883423 },
				{ 0.49722222222222223, -0.10063457489013672, 0.21611547470092773, -0.74597585201263428, 0.97834455966949463, -0.029417667537927628, -0.20482130348682404, 0.0049749193713068962 },
				{ 0.53333333333333333, -0.076510429382324219, 0.00556182861328125, -0.70578563213348389, 0.94535350799560547, -0.046049915254116058, -0.22091424465179443, 0.23533608019351959 },
			 },			
		},
		light_attack_upper = {
			anim_event = "attack_swing_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod * 1.15,
			range_mod = 1.25,
			width_mod = 30,
			sweep_z_offset = 0.05,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.85,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.55, end_time = 1.25, action="action_one", sub_action = "default_left" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.38,
			damage_window_end = 0.52,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "crowbill_stab_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",

			use_precision_sweep = false,
			

			damage_profile = "crowbill_1h_light_smiter_flat", 
			
			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			baked_sweep = {
				{ 0.34666666666666668, 0.46544265747070313, 0.52757167816162109, 0.020778059959411621, -0.3595196008682251, -0.54704004526138306, 0.32689037919044495, -0.68164175748825073 },
				{ 0.38111111111111112, 0.34296989440917969, 0.60854673385620117, 0.0047371387481689453, -0.2408079206943512, -0.60022485256195068, 0.22552202641963959, -0.72861611843109131 },
				{ 0.41555555555555557, 0.13385581970214844, 0.69627082347869873, -0.025140047073364258, 0.026236662641167641, -0.62734460830688477, -0.012756641022861004, -0.77819514274597168 },
				{ 0.45000000000000001, -0.25005912780761719, 0.61877977848052979, -0.12957489490509033, 0.48508140444755554, -0.41226774454116821, -0.49573510885238647, -0.59074366092681885 },
				{ 0.48444444444444446, -0.40295124053955078, 0.42295575141906738, -0.23765766620635986, -0.6610027551651001, 0.16670157015323639, 0.66541647911071777, 0.30414935946464539 },
				{ 0.51888888888888896, -0.43580532073974609, 0.29650402069091797, -0.34126150608062744, -0.61369448900222778, 0.040566906332969666, 0.74399727582931519, 0.26115411520004272 },
				{ 0.55333333333333334, -0.41727638244628906, 0.22050571441650391, -0.41180616617202759, -0.61644327640533447, -0.066155590116977692, 0.74228519201278687, 0.25423184037208557 },
			 },			
		},
		
		light_attack_bopp = {
			anim_event = "attack_swing_up_left",
			anim_event_3p = "attack_swing_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod * 1.0,
			range_mod = 1.25,
			width_mod = 25,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.85,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.4, end_time = 1.8, action="action_one", sub_action = "default_left" },
				{ input="action_one", start_time = 1.8, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.3, action="action_two", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.17,
			damage_window_end = 0.32,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "crowbill_stab_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			
			
			hit_effect = "melee_hit_hammers_1h",

			use_precision_sweep = false,
			

			damage_profile = "crowbill_1h_light_smiter_upper", 


			baked_sweep = {
				{ 0.13666666666666669, 0.53799819946289063, 0.36898112297058105, -0.35834372043609619, -0.055878937244415283, -0.75771260261535645, 0.34776312112808228, -0.54937249422073364 },
				{ 0.17277777777777781, 0.58702468872070313, 0.48831701278686523, -0.30336511135101318, 0.09347543865442276, 0.8312261700630188, -0.27384039759635925, 0.47469660639762878 },
				{ 0.2088888888888889, 0.50538730621337891, 0.59589111804962158, -0.21205723285675049, 0.075770415365695953, 0.86258339881896973, -0.072422884404659271, 0.49493807554244995 },
				{ 0.245, 0.22563648223876953, 0.69506967067718506, -0.12507712841033936, -0.1146358847618103, 0.80457025766372681, 0.32540065050125122, 0.48336297273635864 },
				{ 0.28111111111111109, -0.052334785461425781, 0.65891540050506592, -0.022829890251159668, -0.28385376930236816, 0.62213170528411865, 0.62558168172836304, 0.37553530931472778 },
				{ 0.31722222222222218, -0.26475906372070313, 0.40024113655090332, 0.12477076053619385, -0.38668590784072876, 0.36642861366271973, 0.81745797395706177, 0.21901276707649231 },
				{ 0.35333333333333333, -0.32576179504394531, 0.16600239276885986, 0.11011993885040283, -0.44326961040496826, 0.15434442460536957, 0.86416882276535034, 0.18138931691646576 },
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
			fatigue_cost = "action_stun_push",

			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			chain_condition_func = function(attacker_unit, input_extension)
				local status_extension = ScriptUnit.extension(attacker_unit, "status_system")

				return not status_extension:fatigued()
			end,
			hit_time = 0.1,
			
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
				{ input="action_wield", start_time = 0.2, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.2, action="action_one", sub_action = "push", hold_required = {"action_two_hold"}, doubleclick_window = 0.0},
				{ input="action_one", start_time = 0.2, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window = 0.0},
			},
		},
	},
    action_inspect = ActionTemplates.action_inspect,
    action_wield = ActionTemplates.wield,
}

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	4,
		[DamageTypes.CLEAVE] = 			0,
		[DamageTypes.SPEED] = 			3,
		[DamageTypes.STAGGER] = 		1,
		[DamageTypes.DAMAGE] = 			3,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	6,

		[DamageTypes.CLEAVE] = 			1, 
		[DamageTypes.SPEED] = 			3,
		[DamageTypes.STAGGER] = 		4,
		[DamageTypes.DAMAGE] = 			5,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_high_damage",
	"weapon_keyword_damage_over_time",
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
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.one_handed_melee_weapon.right
weapon_template.display_unit = "units/weapons/weapon_display/display_1h_crowbills"
weapon_template.wield_anim = "to_1h_crowbill"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/1h_crowbill"
weapon_template.buff_type = "MELEE_1H"
weapon_template.weapon_type = "MACE_1H"
weapon_template.max_fatigue_points = 6
weapon_template.dodge_count = 3
weapon_template.block_angle = 90
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.5
weapon_template.outer_block_fatigue_point_multiplier = 2
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.25 },
	change_dodge_speed = { external_optional_multiplier = 1.25 },
}



weapon_template.wwise_dep_right_hand = { "wwise/one_handed_crowbills" }





return { ["one_handed_crowbill"] = weapon_template }
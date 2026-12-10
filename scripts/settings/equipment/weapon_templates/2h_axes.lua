


local push_radius = 2.5
local extra_range_add = 1.1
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
				
				external_multiplier = 0.7,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.6, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.6, end_time = 1.5, action = nil, sub_action = nil, blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_left"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_left = {
			anim_event = "attack_swing_charge_right",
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
				{ input="action_one_release", start_time = 0.6, action="action_one", sub_action = "heavy_attack_right"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.6, end_time = 1.5, action = nil, sub_action = nil, blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_right"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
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
				
				external_multiplier = 0.6,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_up"},
				{ input="action_one_release", start_time = 0.6, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.6, end_time = 1.5, action = nil, sub_action = nil, blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_left"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		
		heavy_attack_right = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_right_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			anim_time_scale = time_mod * 1.1,
			width_mod = 30,
			kind = "sweep",
			range_mod = extra_range_add * 1.4,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.0,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, action="action_one", sub_action = "default_right", release_required = "action_one_hold"},
				{ input="action_one_hold", start_time = 0.6, action="action_one", sub_action = "default_right", release_required = "action_one_hold"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.75, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.3,
			damage_window_end = 0.5,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "axe_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
				
			hit_effect = "melee_hit_axes_2h",
			
			

			use_precision_sweep = false,
			charge_value = "heavy_attack",

			
			damage_profile = "heavy_slashing_axe_linesman",
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			baked_sweep = {
				{ 0.26666666666666666, -0.057622328400611877, 0.57983016967773438, -0.15185457468032837, -0.31808760762214661, 0.42660868167877197, -0.36981943249702454, -0.76161593198776245 },
				{ 0.31111111111111112, 0.070213451981544495, 0.57132053375244141, -0.15393716096878052, -0.1660228967666626, 0.49580875039100647, -0.26196950674057007, -0.81116098165512085 },
				{ 0.35555555555555557, 0.2157563716173172, 0.44979476928710938, -0.1681026816368103, 0.086713716387748718, 0.54380339384078979, -0.037429444491863251, -0.83388108015060425 },
				{ 0.40000000000000002, 0.1989717036485672, 0.37445354461669922, -0.13258647918701172, 0.45107725262641907, 0.45090273022651672, 0.29785636067390442, -0.71028000116348267 },
				{ 0.44444444444444442, 0.37599760293960571, 0.31995773315429688, -0.24055391550064087, 0.6970970630645752, 0.20345087349414825, 0.52601361274719238, -0.44268858432769775 },
				{ 0.48888888888888893, 0.31394553184509277, -0.0360870361328125, -0.29147958755493164, 0.78974229097366333, 0.026705937460064888, 0.56215262413024902, -0.2440866082906723 },
				{ 0.53333333333333333, 0.27986907958984375, -0.21616840362548828, -0.30798697471618652, 0.82834625244140625, -0.077023476362228394, 0.53961014747619629, -0.12934766709804535 },
			 },			
		},
		
		heavy_attack_left = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			anim_time_scale = time_mod * 1.1,
			width_mod = 30,
			kind = "sweep",
			range_mod = extra_range_add *  1.4,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.0,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.6, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.75, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			damage_window_start = 0.3,
			damage_window_end = 0.5,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "axe_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_axes_2h",
			
			
			charge_value = "heavy_attack",


			use_precision_sweep = false,
			
			damage_profile = "heavy_slashing_axe_linesman",
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			baked_sweep = {
				{ 0.26666666666666666, 0.18670998513698578, 0.5835418701171875, -0.14976328611373901, -0.24445274472236633, -0.46554121375083923, 0.25613892078399658, -0.81111472845077515 },
				{ 0.31111111111111112, 0.12075044214725494, 0.60490226745605469, -0.19719892740249634, -0.15645739436149597, -0.39414376020431519, 0.21906764805316925, -0.8787384033203125 },
				{ 0.35555555555555557, 0.0090826600790023804, 0.53821849822998047, -0.35321691632270813, 0.13000276684761047, -0.35657358169555664, 0.067913278937339783, -0.92268216609954834 },
				{ 0.40000000000000002, -0.16498573124408722, 0.34510898590087891, -0.27720898389816284, 0.52313721179962158, -0.39593082666397095, -0.24004261195659637, -0.71550387144088745 },
				{ 0.44444444444444442, -0.21715383231639862, 0.19631385803222656, -0.32031470537185669, 0.74726051092147827, -0.25125795602798462, -0.39671939611434937, -0.47019672393798828 },
				{ 0.48888888888888893, -0.17070598900318146, -0.19514942169189453, -0.47926706075668335, 0.75005817413330078, -0.1623392254114151, -0.54958754777908325, -0.33017003536224365 },
				{ 0.53333333333333333, -0.049155667424201965, -0.4153594970703125, -0.5514635443687439, 0.74141454696655273, -0.093703292310237885, -0.60177266597747803, -0.28176909685134888 },
			 },			
		},
		
		light_attack_left = {
			anim_event = "attack_swing_down_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.5,
			
			kind = "sweep",
			range_mod = extra_range_add *  1.3,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.4,
				end_time = 0.2,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.2,
				
				external_multiplier = 1.4,
				end_time = 0.35,
				},
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.35,
				
				external_multiplier = 0.4,
				end_time = 0.8,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, end_time = 1.8, action="action_one", sub_action = "default_left" },
				{ input="action_one", start_time = 1.5, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.6, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.6, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.30,
			damage_window_end = 0.45,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "attack_hit_alt_effect",
			
			
			impact_sound_event = "axe_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_axes_2h",

			use_precision_sweep = false,
			
			damage_profile = "medium_slashing_smiter_2h",

			baked_sweep = {
				{ 0.26666666666666666, 0.20331715047359467, 0.55977725982666016, 0.11409705877304077, -0.68324273824691772, -0.15025894343852997, 0.17411415278911591, -0.69302666187286377 },
				{ 0.30277777777777776, 0.17770589888095856, 0.61079883575439453, 0.048751890659332275, -0.63052886724472046, -0.11620468646287918, 0.15816064178943634, -0.75094282627105713 },
				{ 0.33888888888888891, 0.1243259459733963, 0.71364498138427734, -0.079384148120880127, -0.51904034614562988, -0.095386065542697906, 0.14139622449874878, -0.83755940198898315 },
				{ 0.375, 0.0052166730165481567, 0.63822460174560547, -0.37328946590423584, -0.11704179644584656, -0.099628917872905731, 0.068546466529369354, -0.98573660850524902 },
				{ 0.41111111111111109, -0.047799393534660339, 0.34166622161865234, -0.42165803909301758, 0.43950501084327698, -0.096338115632534027, -0.053808070719242096, -0.89143651723861694 },
				{ 0.44722222222222224, -0.056772306561470032, 0.23909187316894531, -0.30266875028610229, 0.77833431959152222, -0.08927464485168457, -0.12972219288349152, -0.60778117179870605 },
				{ 0.48333333333333334, -0.14983333647251129, 0.079492568969726563, -0.28071904182434082, 0.93662959337234497, -0.068813562393188477, -0.18122653663158417, -0.29179906845092773 },
			 },
			
		},
		
		light_attack_right = {
			anim_event = "attack_swing_down_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.5,
			
			kind = "sweep",
			range_mod = extra_range_add *  1.3,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.4,
				end_time = 0.2,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.2,
				
				external_multiplier = 1.4,
				end_time = 0.35,
				},
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.5,
				
				external_multiplier = 0.4,
				end_time = 0.8,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, end_time = 1.8, action="action_one", sub_action = "default_right" },
				{ input="action_one", start_time = 1.5, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.6, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.60, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.35,
			damage_window_end = 0.53,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "attack_hit_alt_effect",
			
			
			impact_sound_event = "axe_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_axes_2h",

			use_precision_sweep = false,
			
			damage_profile = "medium_slashing_smiter_2h",

			baked_sweep = {
				{ 0.31666666666666665, -0.16621433198451996, 0.43121433258056641, 0.10932296514511108, -0.64346396923065186, -0.022707128897309303, 0.068723969161510468, -0.76204699277877808 },
				{ 0.35777777777777775, -0.093167707324028015, 0.51688861846923828, 0.05175703763961792, -0.57440245151519775, 0.15425559878349304, -0.026245959103107452, -0.80347883701324463 },
				{ 0.3988888888888889, 0.020173743367195129, 0.59423542022705078, -0.05918651819229126, -0.41124880313873291, 0.31437182426452637, -0.093626029789447784, -0.85045808553695679 },
				{ 0.44, 0.1277024894952774, 0.51846122741699219, -0.2606804370880127, -0.086647965013980865, 0.29093968868255615, 0.033964652568101883, -0.95220410823822021 },
				{ 0.48111111111111116, 0.079088941216468811, 0.10233402252197266, -0.25781780481338501, 0.80932456254959106, 0.10058873146772385, 0.22728990018367767, -0.53217947483062744 },
				{ 0.52222222222222225, 0.15162800252437592, -0.066869735717773438, -0.37699490785598755, 0.90511214733123779, 0.0415530726313591, 0.22379927337169647, -0.35910895466804504 },
				{ 0.56333333333333335, 0.2252761572599411, -0.21916103363037109, -0.51092875003814697, 0.88889330625534058, 0.018169466406106949, 0.17789582908153534, -0.4217720627784729 },
			 },
			
		},
		
		light_attack_up = {
			anim_event = "attack_swing_up",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.5,
			anim_time_scale = time_mod * 0.9,
			kind = "sweep",
			range_mod = extra_range_add *  1.3,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.4,
				end_time = 0.2,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.2,
				
				external_multiplier = 1.4,
				end_time = 0.35,
				},
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.5,
				
				external_multiplier = 0.4,
				end_time = 0.8,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, end_time = 1.8, action="action_one", sub_action = "default" },
				{ input="action_one", start_time = 1.5, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.6, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.6, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.35,
			damage_window_end = 0.53,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "attack_hit_alt_effect",
			
			
			impact_sound_event = "axe_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_axes_2h",

			additional_critical_strike_chance = 0.1,

			use_precision_sweep = false,
			
			damage_profile = "medium_slashing_smiter_2h",

			baked_sweep = {
				{ 0.31666666666666665, 0.34104853868484497, 0.5840301513671875, -0.22279965877532959, 0.30368274450302124, 0.77008575201034546, -0.2891467809677124, 0.48076903820037842 },
				{ 0.35777777777777775, 0.19208559393882751, 0.63104152679443359, -0.13822615146636963, -0.12568192183971405, -0.839030921459198, 0.12545709311962128, -0.51428765058517456 },
				{ 0.3988888888888889, 0.029516562819480896, 0.56990718841552734, -0.029718756675720215, -0.061611708253622055, 0.81669402122497559, 0.34673035144805908, 0.45715755224227905 },
				{ 0.44, -0.20194730162620544, 0.35007286071777344, -0.009007573127746582, -0.31926998496055603, 0.53211557865142822, 0.70120233297348022, 0.35104849934577942 },
				{ 0.48111111111111116, -0.20821604132652283, 0.18941211700439453, -0.13049930334091187, -0.44991093873977661, 0.20664292573928833, 0.86458611488342285, 0.085847027599811554 },
				{ 0.52222222222222225, -0.14423149824142456, 0.17698097229003906, -0.2437167763710022, -0.49311155080795288, 0.070613078773021698, 0.83968478441238403, -0.21629691123962402 },
				{ 0.56333333333333335, -0.14446181058883667, 0.16588687896728516, -0.27930498123168945, -0.52367609739303589, 0.023325001820921898, 0.78983080387115479, -0.31841260194778442 },
			 },			
		},
		
		light_attack_bopp = {
			anim_event = "attack_swing_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod * 1.1,
			kind = "sweep",
			range_mod = extra_range_add *  1.4,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.4,
				end_time = 0.2,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.2,
				
				external_multiplier = 1.4,
				end_time = 0.35,
				},
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.5,
				
				external_multiplier = 0.4,
				end_time = 0.8,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.75, action="action_one", sub_action = "default_left", release_required = "action_two_hold"  },
				{ input="action_one_hold", start_time = 0.75, action="action_one", sub_action = "default_left", release_required = "action_two_hold"  },
				
				{ input="action_two_hold", start_time = 0.65, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.65, action="action_wield", sub_action = "default"},
			},
			
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			damage_window_start = 0.33,
			damage_window_end = 0.50,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit_alt_effect",
			
			
			impact_sound_event = "axe_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_axes_2h",

			use_precision_sweep = false,
			
			damage_profile = "medium_slashing_axe_linesman",
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			baked_sweep = {
				{ 0.29666666666666669, 0.21077193319797516, 0.62210464477539063, -0.1839979887008667, -0.33847460150718689, -0.63407731056213379, 0.26912575960159302, -0.64105558395385742 },
				{ 0.33611111111111114, -0.0071980506181716919, 0.57571601867675781, -0.17947584390640259, -0.15742217004299164, -0.68282055854797363, 0.088791064918041229, -0.70787745714187622 },
				{ 0.37555555555555559, -0.12727214395999908, 0.29560565948486328, -0.16419607400894165, 0.22681403160095215, -0.6349596381187439, -0.34904390573501587, -0.65080726146697998 },
				{ 0.41500000000000004, -0.035101816058158875, 0.13601875305175781, -0.15848535299301147, -0.58759826421737671, 0.26894539594650269, 0.71306174993515015, 0.27191838622093201 },
				{ 0.45444444444444443, -0.079257264733314514, 0.099788665771484375, -0.1642041802406311, -0.60853838920593262, 0.19425241649150848, 0.72675544023513794, 0.25253444910049438 },
				{ 0.49388888888888893, -0.11346744000911713, 0.059521675109863281, -0.17968767881393433, -0.62053573131561279, 0.16474968194961548, 0.72618931531906128, 0.24584966897964478 },
				{ 0.53333333333333333, -0.098727121949195862, 0.080666542053222656, -0.20998507738113403, -0.63538956642150879, 0.13595740497112274, 0.74559217691421509, 0.14794556796550751 },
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
			},
		},
	},
	
    action_inspect = ActionTemplates.action_inspect,
    action_wield = ActionTemplates.wield,
}

weapon_template.right_hand_unit = "units/weapons/player/wpn_empire_short_sword/wpn_empire_short_sword"
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.two_handed_melee_weapon
weapon_template.display_unit = "units/weapons/weapon_display/display_2h_axes"
weapon_template.wield_anim = "to_2h_hammer"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/2h_hammer"
weapon_template.buff_type = "MELEE_2H"
weapon_template.weapon_type = "AXE_2H"
weapon_template.max_fatigue_points = 6
weapon_template.dodge_count = 2
weapon_template.block_angle = 90
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.5
weapon_template.outer_block_fatigue_point_multiplier = 2
weapon_template.sound_event_block_within_arc = "weapon_foley_blunt_2h_block_wood"
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.00 },
	change_dodge_speed = { external_optional_multiplier = 1.00 },
}


weapon_template.attack_meta_data = {
	tap_attack = {
		arc = 0,
	},
	hold_attack = {
		arc = 1,
	}
}

weapon_template.aim_assist_settings = {
	base_multiplier = 0,
	no_aim_input_multiplier = 0,
	max_range = 5,
	effective_max_range = 4,
	breed_scalars = {
		skaven_storm_vermin = 1,
		skaven_slave = 0.5,  
		skaven_clan_rat = 0.5,
	},
}

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	5,
		[DamageTypes.CLEAVE] = 			2,
		[DamageTypes.SPEED] = 			2,
		[DamageTypes.STAGGER] = 		4,
		[DamageTypes.DAMAGE] = 			6,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	6,
		[DamageTypes.CLEAVE] = 			5,
		[DamageTypes.SPEED] = 			2,
		[DamageTypes.STAGGER] = 		6,
		[DamageTypes.DAMAGE] = 			5,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_high_damage",
	"weapon_keyword_shield_breaking",
	"weapon_keyword_armour_piercing",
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


weapon_template.wwise_dep_right_hand = { "wwise/two_handed_axes" }





return { ["two_handed_axes_template_1"] = weapon_template }
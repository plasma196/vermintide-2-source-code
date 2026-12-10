


local push_radius = 2.0
local time_mod = 0.9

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
				
				external_multiplier = 0.35,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left_diagonal"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack"},
			},
		},
		default_right = {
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
				
				external_multiplier = 0.35,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_2"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 1.0, action="action_one", sub_action = "heavy_attack_2"},
			},
		},
		default_left = {
			anim_event = "attack_swing_charge_left",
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
				
				external_multiplier = 0.35,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right_diagonal"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack"},
			},
		},
		default_right_heavy = {
			anim_event = "attack_swing_charge_left",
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
				
				external_multiplier = 0.35,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 1.0, action="action_one", sub_action = "heavy_attack"},
			},
		},
		
		heavy_attack = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			kind = "sweep",
			anim_time_scale = time_mod *1.15,
			range_mod = 1.1,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.1,
				end_time = 0.15,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, end_time = 1.1, action="action_one", sub_action = "default_right", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.6, end_time = 1.1, action="action_one", sub_action = "default_right", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.1, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
			},
			enter_function = function(attacker_unit, input_extension)
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.30,
			damage_window_end = 0.44,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			dual_hit_stop_anims = {
				left = "shake_hit",
				right = "attack_hit",
			},
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_dagger",
			
			weapon_action_hand = "both",
			
			use_precision_sweep = false,

			additional_critical_strike_chance = 0.0,
			
			damage_profile_left = "medium_slashing_axe_linesman_1h",
			damage_profile_right = "medium_slashing_axe_linesman_1h",
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			baked_sweep_right = {
				{ 0.26666666666666666, 0.50247097015380859, 0.34731629490852356, 0.15231549739837646, -0.54295897483825684, -0.19376872479915619, 0.11197318881750107, -0.80938947200775146 },
				{ 0.30111111111111111, 0.45421409606933594, 0.47781264781951904, 0.1164853572845459, -0.39553207159042358, -0.256662517786026, -0.0035643845330923796, -0.88185375928878784 },
				{ 0.33555555555555555, 0.37749767303466797, 0.5819547176361084, 0.054719805717468262, -0.23363937437534332, -0.31548330187797546, -0.11095798760652542, -0.91300123929977417 },
				{ 0.37, 0.26685142517089844, 0.64304763078689575, -0.0014030933380126953, -0.017243146896362305, -0.3588116466999054, -0.23092406988143921, -0.90422952175140381 },
				{ 0.40444444444444444, 0.12823200225830078, 0.61404752731323242, -0.12559604644775391, 0.27760636806488037, -0.39757978916168213, -0.28702163696289063, -0.82612568140029907 },
				{ 0.43888888888888888, -0.074575424194335938, 0.61610496044158936, -0.2221832275390625, 0.57529771327972412, -0.36108431220054626, -0.36223074793815613, -0.63830983638763428 },
				{ 0.47333333333333333, -0.26562976837158203, 0.40721336007118225, -0.28548502922058105, 0.80514872074127197, -0.23400887846946716, -0.43463310599327087, -0.3287392258644104 },
			 },
			baked_sweep_left = {
				{ 0.26666666666666666, 0.29321479797363281, 0.41212388873100281, 0.042321205139160156, -0.7051384449005127, -0.28034746646881104, 0.33095726370811462, -0.56093883514404297 },
				{ 0.30111111111111111, 0.17574119567871094, 0.59546548128128052, -0.0090532302856445313, -0.4090518057346344, -0.42756316065788269, 0.20540092885494232, -0.77953630685806274 },
				{ 0.33555555555555555, -0.13808059692382813, 0.74778443574905396, -0.19047892093658447, 0.32538345456123352, -0.4549897313117981, -0.12043701112270355, -0.82012492418289185 },
				{ 0.37, -0.38794898986816406, 0.58830052614212036, -0.35110855102539063, 0.59183686971664429, -0.30095681548118591, -0.32652467489242554, -0.67270779609680176 },
				{ 0.40444444444444444, -0.52632045745849609, 0.2288392186164856, -0.44991183280944824, 0.70193874835968018, -0.25400561094284058, -0.38552650809288025, -0.54233980178833008 },
				{ 0.43888888888888888, -0.54757595062255859, 0.0040862634778022766, -0.49236273765563965, 0.78347057104110718, -0.21541985869407654, -0.38337844610214233, -0.43907755613327026 },
				{ 0.47333333333333333, -0.55691146850585938, -0.041228331625461578, -0.51850342750549316, 0.81990653276443481, -0.1884930431842804, -0.37409725785255432, -0.39022418856620789 },
			 },
			
		},
		
		heavy_attack_2= {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_right_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			kind = "sweep",
			anim_time_scale = time_mod *1.15,
			range_mod = 1.1,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.85,
				end_time = 0.15,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.75, end_time = 1.1, action="action_one", sub_action = "default_right_heavy", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.7, end_time = 1.1, action="action_one", sub_action = "default_right_heavy", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.1, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
			},
			enter_function = function(attacker_unit, input_extension)
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.30,
			damage_window_end = 0.42,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			dual_hit_stop_anims = {
				left ="attack_hit",
				right = "shake_hit",
			},
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_sword_1h",
			weapon_action_hand = "both",
			
			use_precision_sweep = false,

			additional_critical_strike_chance = 0.0,
			
			damage_profile_left = "medium_slashing_axe_linesman_1h",
			damage_profile_right = "medium_slashing_axe_linesman_1h",
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			baked_sweep_right = {
				{ 0.26666666666666666, -0.26097679138183594, 0.26538544893264771, 0.022240161895751953, -0.67320775985717773, 0.22980032861232758, -0.37855672836303711, -0.59218060970306396 },
				{ 0.29777777777777775, -0.15958499908447266, 0.51954632997512817, -0.0029100179672241211, -0.4143504798412323, 0.32835116982460022, -0.22981996834278107, -0.81711810827255249 },
				{ 0.3288888888888889, 0.12395000457763672, 0.68617671728134155, -0.14121127128601074, 0.22858288884162903, 0.48652103543281555, 0.17600151896476746, -0.82466399669647217 },
				{ 0.35999999999999999, 0.42108631134033203, 0.63802444934844971, -0.24139904975891113, 0.56084227561950684, 0.42093554139137268, 0.39876794815063477, -0.59097665548324585 },
				{ 0.39111111111111108, 0.60291099548339844, 0.5078437328338623, -0.29600608348846436, 0.6385037899017334, 0.34659737348556519, 0.46002581715583801, -0.51045018434524536 },
				{ 0.42222222222222217, 0.69898414611816406, 0.39588174223899841, -0.318886399269104, 0.683341383934021, 0.27399948239326477, 0.50966924428939819, -0.44520342350006104 },
				{ 0.45333333333333331, 0.73872089385986328, 0.28744232654571533, -0.32827353477478027, 0.70896530151367188, 0.21349902451038361, 0.54007130861282349, -0.40013673901557922 },
			 },
			baked_sweep_left = {
				{ 0.26666666666666666, -0.50901222229003906, 0.35444667935371399, -0.066814541816711426, -0.35903063416481018, 0.23282240331172943, -0.17552779614925385, -0.8866119384765625 },
				{ 0.29777777777777775, -0.44085597991943359, 0.42113286256790161, -0.015891313552856445, -0.40651604533195496, 0.25339218974113464, -0.17011484503746033, -0.86116087436676025 },
				{ 0.3288888888888889, -0.3589630126953125, 0.49491974711418152, 0.021994352340698242, -0.40802726149559021, 0.28619387745857239, -0.14404073357582092, -0.85490298271179199 },
				{ 0.35999999999999999, -0.25952529907226563, 0.57184696197509766, 0.031677007675170898, -0.29595080018043518, 0.31884762644767761, -0.051953207701444626, -0.89891612529754639 },
				{ 0.39111111111111108, -0.13152599334716797, 0.63265842199325562, -0.02780604362487793, 0.01797664538025856, 0.33788922429084778, 0.13116556406021118, -0.93182796239852905 },
				{ 0.42222222222222217, 0.090147018432617188, 0.6208309531211853, -0.16676974296569824, 0.4631633460521698, 0.33347281813621521, 0.36299452185630798, -0.73655319213867188 },
				{ 0.45333333333333331, 0.39824485778808594, 0.45075759291648865, -0.31255447864532471, 0.71053493022918701, 0.31579974293708801, 0.51580488681793213, -0.3596610426902771 },
			 },			
		},
		
		light_attack_left_diagonal = {
			anim_event = "attack_swing_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod *1.05,
			kind = "sweep",
			range_mod = 1.15,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.25,
				end_time = 0.3,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.9,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.45, end_time = 1.2, action="action_one", sub_action = "default_right" },
				{ input="action_one", start_time = 1.2, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.22,
			damage_window_end = 0.35,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			weapon_action_hand = "right",
			
			
			
			
			additional_critical_strike_chance = 0.0,
			
			damage_profile = "light_blunt_tank_diag",

			baked_sweep = {
				{ 0.18666666666666668, 0.47095012664794922, 0.50784653425216675, 0.20737504959106445, -0.35407257080078125, -0.29047214984893799, 0.1357073038816452, -0.87854540348052979 },
				{ 0.21944444444444444, 0.43325710296630859, 0.55226719379425049, 0.16913259029388428, -0.32037049531936646, -0.33885052800178528, 0.12059621512889862, -0.87635588645935059 },
				{ 0.25222222222222224, 0.32910537719726563, 0.61835354566574097, 0.10492241382598877, -0.18038322031497955, -0.40769720077514648, 0.059110891073942184, -0.89316898584365845 },
				{ 0.28500000000000003, 0.065630912780761719, 0.68622785806655884, -0.02003014087677002, 0.21956753730773926, -0.45292657613754272, -0.16507814824581146, -0.84817266464233398 },
				{ 0.31777777777777777, -0.27778816223144531, 0.59259247779846191, -0.2014230489730835, 0.70646870136260986, -0.28691908717155457, -0.4240926206111908, -0.48859477043151855 },
				{ 0.35055555555555551, -0.38736343383789063, 0.36153313517570496, -0.28612339496612549, 0.83593535423278809, -0.074531547725200653, -0.49874934554100037, -0.21657845377922058 },
				{ 0.3833333333333333, -0.41391277313232422, 0.16608518362045288, -0.30995213985443115, 0.85970574617385864, 0.06276983767747879, -0.5040319561958313, -0.054016657173633575 },
			 },			
		},
		
		light_attack_right = {
			anim_event = "attack_swing_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod *1.15,
			kind = "sweep",
			range_mod = 1.15,
			width_mod = 30,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.25,
				end_time = 0.3,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.9,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, end_time = 1.0, action="action_one", sub_action = "default_left"},
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.35,
			damage_window_end = 0.47,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			weapon_action_hand = "right",
			
			
			
			
			additional_critical_strike_chance = 0.0,
			
			damage_profile = "light_blunt_tank_diag",

			baked_sweep = {
				{ 0.31666666666666665, -0.34784698486328125, 0.57507550716400146, -0.097878813743591309, -0.43243736028671265, 0.59828722476959229, -0.16446538269519806, -0.65421825647354126 },
				{ 0.34777777777777774, -0.21555328369140625, 0.66775023937225342, -0.10085403919219971, -0.27560654282569885, 0.66871112585067749, -0.067791678011417389, -0.68721961975097656 },
				{ 0.37888888888888889, 0.0083150863647460938, 0.70138883590698242, -0.11786413192749023, 0.034073609858751297, 0.68379980325698853, 0.2323441207408905, -0.69084954261779785 },
				{ 0.40999999999999998, 0.28508186340332031, 0.63880884647369385, -0.12927854061126709, 0.36034420132637024, 0.52931928634643555, 0.54339420795440674, -0.54285907745361328 },
				{ 0.44111111111111106, 0.51500129699707031, 0.49939039349555969, -0.14833259582519531, 0.53439044952392578, 0.35291105508804321, 0.67511910200119019, -0.36618971824645996 },
				{ 0.47222222222222221, 0.63524246215820313, 0.33981892466545105, -0.16513121128082275, 0.60109233856201172, 0.30073103308677673, 0.71986913681030273, -0.17331258952617645 },
				{ 0.5033333333333333, 0.69227313995361328, 0.17956447601318359, -0.18902385234832764, 0.63540518283843994, 0.27084341645240784, 0.72280973196029663, -0.021221263334155083 },
			 },			
		},
		
		light_attack_right_diagonal = {
			anim_event = "attack_swing_right_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod *1.15,
			kind = "sweep",
			range_mod = 1.1,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.25,
				end_time = 0.2,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.75,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.45, end_time = 1.0, action="action_one", sub_action = "default_right_heavy"},
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.28,
			damage_window_end = 0.4,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_effect = "melee_hit_sword_1h",
			weapon_action_hand = "left",
			
			
			
			
			additional_critical_strike_chance = 0.0,
			
			damage_profile = "light_slashing_linesman",
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			baked_sweep = {
				{ 0.2466666666666667, -0.36617183685302734, 0.42363610863685608, 0.098876953125, -0.47784614562988281, 0.36917346715927124, -0.13273917138576508, -0.78597348928451538 },
				{ 0.27777777777777779, -0.349853515625, 0.47288075089454651, 0.082704782485961914, -0.44731363654136658, 0.38639047741889954, -0.13387559354305267, -0.79541832208633423 },
				{ 0.30888888888888894, -0.26691913604736328, 0.56937301158905029, 0.046326279640197754, -0.19945691525936127, 0.41983866691589355, 0.0026503000408411026, -0.88540691137313843 },
				{ 0.34000000000000002, 0.095821380615234375, 0.65204989910125732, -0.15227067470550537, 0.5241541862487793, 0.32823249697685242, 0.35721379518508911, -0.69994586706161499 },
				{ 0.37111111111111111, 0.4583740234375, 0.39761418104171753, -0.3064960241317749, 0.73920047283172607, 0.2580413818359375, 0.51726227998733521, -0.34559670090675354 },
				{ 0.40222222222222226, 0.544403076171875, 0.2585999071598053, -0.37462329864501953, 0.80567812919616699, 0.22968274354934692, 0.53065747022628784, -0.12857383489608765 },
				{ 0.43333333333333335, 0.52231788635253906, 0.22423717379570007, -0.3970026969909668, 0.83355486392974854, 0.19285039603710175, 0.51729333400726318, -0.020064875483512878 },
			 },					
		},
		
		light_attack_left = {
			anim_event = "attack_swing_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod *1,
			kind = "sweep",
			range_mod = 1.1,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.25,
				end_time = 0.2,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.75,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, end_time = 1.1, action="action_one", sub_action = "default" },
				{ input="action_one", start_time = 1.1, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.30,
			damage_window_end = 0.40,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_effect = "melee_hit_sword_1h",
			weapon_action_hand = "left",
			
			
			
			
			additional_critical_strike_chance = 0.0,
			
			damage_profile = "light_slashing_linesman",
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			baked_sweep = {
				{ 0.26666666666666666, 0.25247478485107422, 0.4150330126285553, 0.025866150856018066, -0.7108885645866394, -0.28660008311271667, 0.30422854423522949, -0.56563502550125122 },
				{ 0.29444444444444445, 0.17407035827636719, 0.54743337631225586, 0.00024664402008056641, -0.51803833246231079, -0.39448106288909912, 0.22680869698524475, -0.72427809238433838 },
				{ 0.32222222222222224, -0.058320045471191406, 0.71622598171234131, -0.13895869255065918, 0.12089146673679352, -0.47435835003852844, 0.0097190607339143753, -0.87193751335144043 },
				{ 0.34999999999999998, -0.33512783050537109, 0.63931286334991455, -0.25159680843353271, 0.53692525625228882, -0.37527471780776978, -0.28372728824615479, -0.70027071237564087 },
				{ 0.37777777777777777, -0.55885601043701172, 0.28438112139701843, -0.31303989887237549, 0.69806545972824097, -0.324249267578125, -0.4630301296710968, -0.43951126933097839 },
				{ 0.40555555555555556, -0.59967803955078125, 0.069279611110687256, -0.418723464012146, 0.75386029481887817, -0.2656727135181427, -0.43291184306144714, -0.4167734682559967 },
				{ 0.43333333333333335, -0.56339263916015625, -0.0021838843822479248, -0.51242387294769287, 0.7741122841835022, -0.21392087638378143, -0.38938134908676147, -0.45096594095230103 },
			 },			
		},
		
		light_attack_bopp = {
			anim_event = "attack_swing_down",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod *1.0,
			kind = "sweep",
			range_mod = 1.15,
			width_mod = 30,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.25,
				end_time = 0.3,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.9,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.55, end_time = 1.35, action="action_one", sub_action = "default_left" },
				{ input="action_one_hold", start_time = 0.55, end_time = 1.35, action="action_one", sub_action = "default_left" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.15,
			damage_window_end = 0.35,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			dual_hit_stop_anims = {
				left = "shake_hit",
				right = "attack_hit",
			},
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_sword_1h",
			weapon_action_hand = "both",
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,
			
			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile_left = "light_slashing_axe_linesman",
			damage_profile_right = "light_blunt_tank_spiked",

			baked_sweep_right = {
				{ 0.11666666666666667, -0.324127197265625, 0.24265050888061523, 0.022113204002380371, -0.57968515157699585, 0.28292897343635559, -0.057398021221160889, -0.76198548078536987 },
				{ 0.16111111111111109, -0.30165004730224609, 0.33581352233886719, 0.0014865398406982422, -0.40494787693023682, 0.37689116597175598, -0.13430024683475494, -0.82215183973312378 },
				{ 0.20555555555555555, -0.25454330444335938, 0.4330437183380127, 0.013390719890594482, -0.22515290975570679, 0.44204312562942505, -0.10098119080066681, -0.86238443851470947 },
				{ 0.24999999999999997, -0.0971221923828125, 0.5809319019317627, -0.056990265846252441, 0.073249049484729767, 0.50333845615386963, 0.062818586826324463, -0.85868436098098755 },
				{ 0.2944444444444444, 0.28813362121582031, 0.67267990112304688, -0.20935893058776855, 0.48286470770835876, 0.45647647976875305, 0.33693957328796387, -0.66704005002975464 },
				{ 0.3388888888888888, 0.50191211700439453, 0.50360655784606934, -0.29847133159637451, 0.64071458578109741, 0.33765622973442078, 0.46194526553153992, -0.51193702220916748 },
				{ 0.3833333333333333, 0.59156417846679688, 0.34930205345153809, -0.3272671103477478, 0.6934083104133606, 0.2421138733625412, 0.51925939321517944, -0.43696179986000061 },
			 },
			baked_sweep_left = {
				{ 0.11666666666666667, 0.27130413055419922, 0.24312448501586914, 0.029151499271392822, 0.22024892270565033, -0.58519434928894043, 0.66875910758972168, 0.40224283933639526 },
				{ 0.16111111111111109, 0.25957012176513672, 0.27005958557128906, 0.031650841236114502, 0.22973991930484772, -0.57211869955062866, 0.66900986433029175, 0.41512131690979004 },
				{ 0.20555555555555555, 0.26686763763427734, 0.38071107864379883, 0.031165480613708496, 0.28748345375061035, -0.48851683735847473, 0.67551368474960327, 0.47157788276672363 },
				{ 0.24999999999999997, 0.12764549255371094, 0.60286784172058105, -0.046617388725280762, 0.40909639000892639, -0.16462603211402893, 0.84591579437255859, 0.29994136095046997 },
				{ 0.2944444444444444, -0.24372291564941406, 0.73555088043212891, -0.23871755599975586, 0.37130972743034363, 0.45633122324943542, 0.78667753934860229, -0.18716146051883698 },
				{ 0.3388888888888888, -0.38034152984619141, 0.53908276557922363, -0.35219377279281616, 0.24113336205482483, 0.58463776111602783, 0.76170945167541504, -0.14089804887771606 },
				{ 0.3833333333333333, -0.49925136566162109, 0.1087336540222168, -0.44828683137893677, 0.22718054056167603, 0.77901893854141235, 0.40303429961204529, -0.42318058013916016 },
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
				{ input="action_one_hold", start_time = 0.225, end_time = 0.8, action = "action_one", sub_action = "light_attack_bopp", doubleclick_window= 0.0, hold_required = {"action_two_hold","action_one_hold"} },
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.3, action="action_two", sub_action = "default", send_buffer = true},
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
			
			chain_condition_func = function(attacker_unit, input_extension)
				local status_extension = ScriptUnit.extension(attacker_unit, "status_system")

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
				
				external_multiplier = 0.85,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.2, action="action_one", sub_action = "push", hold_required = {"action_two_hold"}, doubleclick_window = 0.0},
				{ input="action_one", start_time = 0.2, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window = 0.0},
				{ input="action_wield", start_time = 0.2, action="action_wield", sub_action = "default"},
			},
		},
	},

    action_inspect = ActionTemplates.action_inspect,
    action_wield = ActionTemplates.wield,
}

weapon_template.right_hand_unit = "units/weapons/player/wpn_emp_mace_04_t1/wpn_emp_mace_04_t1"
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.one_handed_melee_weapon.right
weapon_template.left_hand_unit = "units/weapons/player/wpn_empire_short_sword/wpn_empire_short_sword"
weapon_template.left_hand_attachment_node_linking = AttachmentNodeLinking.one_handed_melee_weapon.left
weapon_template.display_unit = "units/weapons/weapon_display/display_dual_weapons"
weapon_template.buff_type = "MELEE_1H"
weapon_template.weapon_type = "AXE_1H"
weapon_template.max_fatigue_points = 6
weapon_template.dodge_count = 3
weapon_template.block_angle = 90
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.5
weapon_template.outer_block_fatigue_point_multiplier = 2
weapon_template.sound_event_block_within_arc = "weapon_foley_blunt_1h_block_wood"
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.15 },
	change_dodge_speed = { external_optional_multiplier = 1.15 },
}


weapon_template.wield_anim = "to_dual_hammer_sword_es"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/dual_hammer_sword_es"

weapon_template.attack_meta_data = {
	tap_attack = {
		arc = 0,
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
	target_node = "j_neck",
	breed_scalars = {
		skaven_storm_vermin = 1,
		skaven_slave = 0.5,  
		skaven_clan_rat = 0.5,
	},
}

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	1,
		[DamageTypes.CLEAVE] = 			4,
		[DamageTypes.SPEED] = 			5,
		[DamageTypes.STAGGER] = 		3,
		[DamageTypes.DAMAGE] = 			4,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	3,
		[DamageTypes.CLEAVE] = 			5,
		[DamageTypes.SPEED] = 			3,
		[DamageTypes.STAGGER] = 		5,
		[DamageTypes.DAMAGE] = 			5,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_high_damage",
	"weapon_keyword_fast_attacks",
	"weapon_keyword_crowd_control",
}

weapon_template.tooltip_compare = {
	light = {
		action_name = "action_one",
		sub_action_name = "light_attack_left",
	},
	heavy = {
		action_name = "action_one",
		sub_action_name = "heavy_attack_2",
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


weapon_template.wwise_dep_left_hand = { "wwise/one_handed_swords" }
weapon_template.wwise_dep_right_hand = { "wwise/one_handed_hammers" }





return { ["dual_wield_hammer_sword_template"] = weapon_template }
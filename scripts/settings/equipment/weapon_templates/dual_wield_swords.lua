


local push_radius = 2.0
local time_mod = 1.0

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
				
				external_multiplier = 0.5,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack"},
			},
		},
		default_right = {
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
				
				external_multiplier = 0.5,
				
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
		default_last = {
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
				
				external_multiplier = 0.5,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_up_right"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 1.0, action="action_one", sub_action = "heavy_attack"},
			},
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
				
				external_multiplier = 0.5,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_up_left"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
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
			total_time = 2.25,
			kind = "sweep",
			anim_time_scale = time_mod * 1.15,
			range_mod = 1.15,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.25,
				end_time = 0.25,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.25,
				
				external_multiplier = 0.9,
				end_time = 0.4,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, end_time = 0.75, action="action_one", sub_action = "default_right", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 1.0, action="action_one", sub_action = "default_right", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.15,
			damage_window_end = 0.4,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_effect = "melee_hit_dagger",
			weapon_action_hand = "both",
			
			hit_mass_count = HEAVY_LINESMAN_HIT_MASS_COUNT,
			
			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			slide_armour_hit = true,
			
			damage_profile_left = "light_slashing_linesman_dual_medium",
			damage_profile_right = "light_slashing_linesman_dual_medium",

			baked_sweep_right = {
				{ 0.11666666666666667, -0.32823085784912109, 0.20677566528320313, 0.031351089477539063, -0.63162660598754883, 0.24598079919815063, -0.013909889385104179, -0.73508352041244507 },
				{ 0.16944444444444445, -0.30876398086547852, 0.31081962585449219, 0.0063524246215820313, -0.45903399586677551, 0.35220608115196228, -0.12365122884511948, -0.8061942458152771 },
				{ 0.22222222222222221, -0.25835275650024414, 0.42730331420898438, 0.013180732727050781, -0.23631347715854645, 0.44057917594909668, -0.10266878455877304, -0.85994482040405273 },
				{ 0.27500000000000002, -0.095023155212402344, 0.58269309997558594, -0.057844161987304688, 0.075162917375564575, 0.50384479761123657, 0.064438015222549438, -0.85810184478759766 },
				{ 0.32777777777777778, 0.36984634399414063, 0.63738059997558594, -0.24372577667236328, 0.54662919044494629, 0.42489650845527649, 0.38117629289627075, -0.61266976594924927 },
				{ 0.38055555555555554, 0.56051921844482422, 0.41599464416503906, -0.31817817687988281, 0.67604917287826538, 0.28079968690872192, 0.50050187110900879, -0.46217641234397888 },
				{ 0.43333333333333335, 0.61994457244873047, 0.25125503540039063, -0.33178138732910156, 0.70479792356491089, 0.18917699158191681, 0.54080015420913696, -0.41833856701850891 },
			 },
			baked_sweep_left = {
				{ 0.11666666666666667, 0.27337121963500977, 0.25042343139648438, 0.02742767333984375, -0.57624387741088867, -0.22574582695960999, 0.39847055077552795, -0.6769070029258728 },
				{ 0.16944444444444445, 0.26330089569091797, 0.25400352478027344, 0.031526565551757813, -0.58246695995330811, -0.2253025621175766, 0.40995880961418152, -0.66475921869277954 },
				{ 0.22222222222222221, 0.26789665222167969, 0.37261009216308594, 0.031313896179199219, -0.49487802386283875, -0.28419491648674011, 0.47217464447021484, -0.67184829711914063 },
				{ 0.27500000000000002, 0.12757444381713867, 0.60424423217773438, -0.048719406127929688, -0.16017627716064453, -0.41084575653076172, 0.30151388049125671, -0.8453630805015564 },
				{ 0.32777777777777778, -0.29271411895751953, 0.69915771484375, -0.27341842651367188, 0.50190198421478271, -0.32290217280387878, -0.17774398624897003, -0.7824549674987793 },
				{ 0.38055555555555554, -0.47046613693237305, 0.25203514099121094, -0.42945098876953125, 0.73996180295944214, -0.22900113463401794, -0.34043747186660767, -0.53302675485610962 },
				{ 0.43333333333333335, -0.52300882339477539, -0.01889801025390625, -0.45622158050537109, 0.78855139017105103, -0.22514516115188599, -0.47341233491897583, -0.32152324914932251 },
			 },

		},
		
		heavy_attack_2= {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			kind = "sweep",
			anim_time_scale = time_mod * 1.15,
			range_mod = 1.15,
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
				
				external_multiplier = 0.7,
				end_time = 0.4,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.75, end_time = 1.25, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 1.25, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.15,
			damage_window_end = 0.4,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_effect = "melee_hit_sword_1h",
			weapon_action_hand = "both",
			
			hit_mass_count = HEAVY_LINESMAN_HIT_MASS_COUNT,
			
			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			slide_armour_hit = true,
			
			damage_profile_left = "light_slashing_linesman_dual_medium",
			damage_profile_right = "light_slashing_linesman_dual_medium",

			baked_sweep_right = {
				{ 0.11666666666666667, -0.29720592498779297, 0.26106834411621094, -0.16389560699462891, -0.31379365921020508, 0.48058435320854187, -0.44860169291496277, -0.68507575988769531 },
				{ 0.16944444444444445, -0.19837284088134766, 0.49260330200195313, -0.15217781066894531, -0.1559285968542099, 0.65659385919570923, -0.12691980600357056, -0.72695410251617432 },
				{ 0.22222222222222221, 0.072478771209716797, 0.68461227416992188, -0.12174892425537109, 0.25622794032096863, 0.62513267993927002, 0.40295770764350891, -0.61739897727966309 },
				{ 0.27500000000000002, 0.43343544006347656, 0.59177780151367188, -0.14892768859863281, 0.56655800342559814, 0.33799129724502563, 0.65611332654953003, -0.36645504832267761 },
				{ 0.32777777777777778, 0.67705345153808594, 0.31476402282714844, -0.20180034637451172, 0.63392311334609985, 0.2437775731086731, 0.625327467918396, -0.3842911422252655 },
				{ 0.38055555555555554, 0.77850961685180664, -0.021661758422851563, -0.225372314453125, 0.66931027173995972, 0.17691323161125183, 0.57810795307159424, -0.43187588453292847 },
				{ 0.43333333333333335, 0.7899627685546875, -0.17728996276855469, -0.23154354095458984, 0.68894565105438232, 0.13714167475700378, 0.55639803409576416, -0.44381001591682434 },
			 },
			baked_sweep_left = {
				{ 0.11666666666666667, 0.15451669692993164, 0.43071937561035156, -0.31691551208496094, -0.24535758793354034, -0.70734655857086182, 0.25265061855316162, -0.61288511753082275 },
				{ 0.16944444444444445, 0.0818939208984375, 0.57131767272949219, -0.28692150115966797, -0.096950933337211609, -0.76516079902648926, 0.0087115336209535599, -0.63643825054168701 },
				{ 0.22222222222222221, -0.033473014831542969, 0.62619972229003906, -0.20781707763671875, 0.2328002005815506, -0.67115873098373413, -0.31333163380622864, -0.63021683692932129 },
				{ 0.27500000000000002, -0.3629450798034668, 0.54353141784667969, -0.18272686004638672, -0.51858335733413696, 0.38098397850990295, 0.61979854106903076, 0.44919076561927795 },
				{ 0.32777777777777778, -0.61866664886474609, 0.34217643737792969, -0.20731925964355469, -0.56386160850524902, 0.15883035957813263, 0.7635960578918457, 0.27157709002494812 },
				{ 0.38055555555555554, -0.70303678512573242, 0.019561767578125, -0.25238800048828125, -0.5422089695930481, -0.063412018120288849, 0.83344894647598267, 0.085738867521286011 },
				{ 0.43333333333333335, -0.67885017395019531, -0.098798751831054688, -0.26977348327636719, -0.51903414726257324, -0.16913142800331116, 0.83778911828994751, -0.010371075011789799 },
			 },

		},
		
		light_attack_left = {
			anim_event = "attack_swing_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod * 1.1,
			kind = "sweep",
			range_mod = 1.15,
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
				{ input="action_one", start_time = 0.45, end_time = 1.0, action="action_one", sub_action = "default_right" },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.30,
			damage_window_end = 0.42,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_effect = "melee_hit_sword_1h",
			weapon_action_hand = "left",
			impact_axis = Vector3Box(0,0,1),
			
			additional_critical_strike_chance = 0.0,
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			use_precision_sweep = false,
			slide_armour_hit = true,
			
			damage_profile = "light_slashing_linesman_dual_swords",

			baked_sweep = {
				{ 0.26666666666666666, 0.28556537628173828, 0.38002586364746094, 0.033875465393066406, -0.61509716510772705, -0.30860540270805359, 0.29441165924072266, -0.66312891244888306 },
				{ 0.29777777777777775, 0.2384185791015625, 0.43223381042480469, 0.030068397521972656, -0.64161771535873413, -0.33117082715034485, 0.28158676624298096, -0.63195061683654785 },
				{ 0.3288888888888889, 0.032384872436523438, 0.70148468017578125, -0.077822685241699219, -0.10341503471136093, -0.44864726066589355, 0.06023082509636879, -0.88565975427627563 },
				{ 0.35999999999999999, -0.23469257354736328, 0.705535888671875, -0.21743392944335938, 0.42151716351509094, -0.42015349864959717, -0.20133428275585175, -0.77798384428024292 },
				{ 0.39111111111111108, -0.56100320816040039, 0.27842521667480469, -0.31088638305664063, 0.70128178596496582, -0.32443997263908386, -0.466938316822052, -0.4300130307674408 },
				{ 0.42222222222222217, -0.60072612762451172, 0.0583343505859375, -0.41704750061035156, 0.75724488496780396, -0.26666480302810669, -0.43454462289810181, -0.40821701288223267 },
				{ 0.45333333333333331, -0.56225872039794922, -0.0070056915283203125, -0.51757526397705078, 0.77270966768264771, -0.20450586080551147, -0.38386526703834534, -0.46232524514198303 },
			 },

		},
		
		light_attack_right = {
			anim_event = "attack_swing_right_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod * 1.25,
			kind = "sweep",
			range_mod = 1.15,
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
				{ input="action_one", start_time = 0.45, end_time = 1.0, action="action_one", sub_action = "default_left" },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.30,
			damage_window_end = 0.44,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_effect = "melee_hit_sword_1h",
			impact_axis = Vector3Box(0,0,1),
			
			additional_critical_strike_chance = 0.0,
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			use_precision_sweep = false,
			slide_armour_hit = true,
			
			damage_profile = "light_slashing_linesman_dual_swords",

			baked_sweep = {
				{ 0.26666666666666666, -0.26312828063964844, 0.1905670166015625, 0.037928581237792969, -0.62813025712966919, 0.27056536078453064, -0.42300376296043396, -0.59440279006958008 },
				{ 0.30111111111111111, -0.19673967361450195, 0.41270637512207031, 0.036063194274902344, -0.60135841369628906, 0.29610973596572876, -0.40099403262138367, -0.62441247701644897 },
				{ 0.33555555555555555, 0.088007450103759766, 0.67323493957519531, -0.079573631286621094, 0.19781437516212463, 0.46084704995155334, 0.1797642707824707, -0.84627079963684082 },
				{ 0.37, 0.35327816009521484, 0.64962959289550781, -0.18432712554931641, 0.58736467361450195, 0.35608407855033875, 0.4373035728931427, -0.58049333095550537 },
				{ 0.40444444444444444, 0.59321212768554688, 0.51643180847167969, -0.29065799713134766, 0.64054858684539795, 0.33952176570892334, 0.45547115802764893, -0.51669001579284668 },
				{ 0.43888888888888888, 0.70440101623535156, 0.38946914672851563, -0.32994174957275391, 0.68876218795776367, 0.28734704852104187, 0.47897151112556458, -0.46219554543495178 },
				{ 0.47333333333333333, 0.64847373962402344, 0.24375534057617188, -0.39485454559326172, 0.7639240026473999, 0.14945347607135773, 0.57311946153640747, -0.25615999102592468 },
			 },

		},
		
		light_attack_up_left = {
			anim_event = "attack_swing_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod * 1.1,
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
				{ input="action_one", start_time = 0.55, end_time = 1.0, action="action_one", sub_action = "default_last" },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.34,
			damage_window_end = 0.42,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_effect = "melee_hit_sword_1h",
			charge_value = "light_attack",
			impact_axis = Vector3Box(0,0,1),
			
			additional_critical_strike_chance = 0.25,
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			use_precision_sweep = false,
			slide_armour_hit = true,
			
			damage_profile = "light_slashing_linesman_dual_swords",

			baked_sweep = {
				{ 0.3066666666666667, 0.50812339782714844, 0.54169082641601563, -0.19194602966308594, -0.17339780926704407, -0.80235344171524048, 0.2626725435256958, -0.50711464881896973 },
				{ 0.33111111111111113, 0.45122718811035156, 0.63956260681152344, -0.18300342559814453, 0.13020437955856323, 0.84305042028427124, -0.18478478491306305, 0.48802396655082703 },
				{ 0.35555555555555557, 0.29778337478637695, 0.72534370422363281, -0.14298248291015625, 0.0051461490802466869, -0.85931295156478882, -0.017738137394189835, -0.51111650466918945 },
				{ 0.38, 0.10315227508544922, 0.74181175231933594, -0.085994720458984375, 0.19641278684139252, -0.77653664350509644, -0.27448543906211853, -0.53204387426376343 },
				{ 0.40444444444444444, -0.20593357086181641, 0.57543754577636719, 0.040026664733886719, -0.37634015083312988, 0.53745096921920776, 0.66651767492294312, 0.35393336415290833 },
				{ 0.42888888888888888, -0.32798957824707031, 0.39297103881835938, 0.079421043395996094, -0.39974156022071838, 0.35723960399627686, 0.83188945055007935, 0.1433403491973877 },
				{ 0.45333333333333331, -0.36368417739868164, 0.14899253845214844, 0.0180511474609375, -0.39347711205482483, 0.10022995620965958, 0.91189801692962646, -0.059764161705970764 },
			 },

		},
		
		light_attack_up_right = {
			anim_event = "attack_swing_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod * 1.0,
			kind = "sweep",
			range_mod = 1.15,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.15,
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
				{ input="action_one", start_time = 0.5, end_time = 1.0, action="action_one", sub_action = "default" },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.30,
			damage_window_end = 0.43,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_effect = "melee_hit_sword_1h",
			weapon_action_hand = "left",
			impact_axis = Vector3Box(0,0,1),
			
			additional_critical_strike_chance = 0.5,
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			use_precision_sweep = false,
			slide_armour_hit = true,
			
			damage_profile = "light_slashing_linesman_dual_swords",

			baked_sweep = {
				{ 0.26666666666666666, -0.47304153442382813, 0.52671241760253906, -0.20757293701171875, -0.21145631372928619, 0.67526400089263916, -0.057890303432941437, -0.7042396068572998 },
				{ 0.29944444444444446, -0.41898584365844727, 0.60234832763671875, -0.21958351135253906, -0.035476606339216232, 0.78219223022460938, 0.012951408512890339, -0.62189149856567383 },
				{ 0.3322222222222222, -0.27749872207641602, 0.70046234130859375, -0.16951751708984375, 0.25460094213485718, 0.8214384913444519, 0.18771356344223022, -0.47453224658966064 },
				{ 0.36499999999999999, -0.14664268493652344, 0.73472213745117188, -0.0954132080078125, 0.27660930156707764, 0.7147752046585083, 0.38246524333953857, -0.51604652404785156 },
				{ 0.39777777777777779, 0.14229249954223633, 0.68843841552734375, 0.0039386749267578125, 0.20129722356796265, 0.64652574062347412, 0.66672253608703613, -0.31139194965362549 },
				{ 0.43055555555555552, 0.52368497848510742, 0.31722640991210938, 0.0047321319580078125, 0.50212079286575317, 0.22152172029018402, 0.83352553844451904, 0.063545264303684235 },
				{ 0.46333333333333332, 0.47876167297363281, -0.011991500854492188, 0.000621795654296875, 0.48687499761581421, -0.16250517964363098, 0.73865014314651489, 0.43696770071983337 },
			 },

		},
		
		push_stab = {
			uninterruptible = true,
			anim_event = "push_stab",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod * 1.6,
			kind = "sweep",
			range_mod = 1.25,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.25,
				end_time = 0.1,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.5, action="action_one", sub_action = "default", release_required = "action_two_hold" },
				{ input="action_two_hold", start_time = 0.45, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.26,
			damage_window_end = 0.35,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_effect = "melee_hit_sword_1h",
			
			additional_critical_strike_chance = 0.1,

			use_precision_sweep = true,
			ignore_armour_hit = true,
			
			damage_profile = "light_slashing_smiter_stab",
			attack_direction ="up",
			
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			baked_sweep = {
				{ 0.22666666666666668, 0.36988973617553711, -0.10310554504394531, 0.0030603408813476563, 0.25992849469184875, 0.65272730588912964, 0.62879687547683716, -0.33316478133201599 },
				{ 0.25277777777777777, 0.26204729080200195, 0.23770713806152344, -0.0035572052001953125, 0.26845642924308777, 0.64752811193466187, 0.63317453861236572, -0.32822045683860779 },
				{ 0.27888888888888891, 0.16387653350830078, 0.52245903015136719, -0.016826629638671875, 0.26781916618347168, 0.65246731042861938, 0.62274712324142456, -0.33874073624610901 },
				{ 0.30499999999999999, 0.1439356803894043, 0.58120346069335938, -0.023076057434082031, 0.26808559894561768, 0.65122443437576294, 0.62164831161499023, -0.34291449189186096 },
				{ 0.33111111111111108, 0.14406633377075195, 0.5863800048828125, -0.021928787231445313, 0.26902401447296143, 0.64576041698455811, 0.61933708190917969, -0.35642844438552856 },
				{ 0.35722222222222222, 0.1415104866027832, 0.587890625, -0.020032882690429688, 0.27055573463439941, 0.64212536811828613, 0.61724728345870972, -0.36534985899925232 },
				{ 0.3833333333333333, 0.13469409942626953, 0.59467506408691406, -0.020479202270507813, 0.26946714520454407, 0.64150726795196533, 0.61437040567398071, -0.37202811241149902 },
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
				{ input="action_one_hold", start_time = 0.3, end_time = 0.8, action = "action_one", sub_action = "push_stab", doubleclick_window= 0.0, hold_required = {"action_two_hold","action_one_hold"} },
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default"},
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



weapon_template.right_hand_unit = "units/weapons/player/wpn_empire_short_sword/wpn_empire_short_sword"
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.one_handed_melee_weapon.right
weapon_template.left_hand_unit = "units/weapons/player/wpn_empire_short_sword/wpn_empire_short_sword"
weapon_template.left_hand_attachment_node_linking = AttachmentNodeLinking.one_handed_melee_weapon.left
weapon_template.display_unit = "units/weapons/weapon_display/display_dual_weapons"
weapon_template.buff_type = "MELEE_1H"
weapon_template.weapon_type = "DUAL_SWORD_1H"
weapon_template.max_fatigue_points = 6
weapon_template.dodge_count = 6
weapon_template.block_angle = 90
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.5
weapon_template.outer_block_fatigue_point_multiplier = 1
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.25 },
	change_dodge_speed = { external_optional_multiplier = 1.25 },
}


weapon_template.wield_anim = "to_dual_swords"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/dual_swords"

weapon_template.attack_meta_data = {
	tap_attack = {
		arc = 1,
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
	target_node = "j_neck",
	breed_scalars = {
		skaven_storm_vermin = 1,
		skaven_slave = 0.5,  
		skaven_clan_rat = 0.5,
	},
}

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	0,
		[DamageTypes.CLEAVE] = 			5,
		[DamageTypes.SPEED] = 			5,
		[DamageTypes.STAGGER] = 		0,
		[DamageTypes.DAMAGE] = 			2,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	1,
		[DamageTypes.CLEAVE] = 			6,
		[DamageTypes.SPEED] = 			5,
		[DamageTypes.STAGGER] = 		0,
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
		sub_action_name = "heavy_attack",
	},
}

weapon_template.tooltip_detail = {
	light = {
		action_name = "action_one",
		sub_action_name = "light_attack_left",
	},
	heavy = {
		action_name = "action_one",
		sub_action_name = "heavy_attack",
	},
	push = {
		action_name = "action_one",
		sub_action_name = "push",
	},
}


weapon_template.wwise_dep_left_hand = { "wwise/one_handed_swords" }
weapon_template.wwise_dep_right_hand = { "wwise/one_handed_swords" }





return { ["dual_wield_swords_template_1"] = table.clone(weapon_template) }
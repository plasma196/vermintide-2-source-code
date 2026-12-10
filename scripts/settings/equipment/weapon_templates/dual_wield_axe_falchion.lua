


local push_radius = 2.0
local time_mod = 0.9

local weapon_template = {}
weapon_template.actions = {
	action_one = {
		default = {
			anim_event = "attack_swing_charge_down",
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
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack"},
			},
		},
		default_down = {
			anim_event = "attack_swing_charge_down",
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
				{ auto_chain=true, start_time = 1.0, action="action_one", sub_action = "heavy_attack"},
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
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left_diagonal"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_2"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_2"},
			},
		},
		default_down_heavy = {
			anim_event = "attack_swing_charge_down",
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
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_down_left"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 1.0, action="action_one", sub_action = "heavy_attack"},
			},
		},
		
		heavy_attack = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_down",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			kind = "sweep",
			anim_time_scale = time_mod *1.15,
			range_mod = 1.15,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.05,
				end_time = 0.15,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.4, end_time = 1.1, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.4, end_time = 1.1, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.1, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
			},
			enter_function = function(attacker_unit, input_extension)
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.23,
			damage_window_end = 0.30,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			dual_hit_stop_anims = {
				left = "attack_hit",
				right = "shake_hit",
			},
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_effect = "melee_hit_dagger",
			
			weapon_action_hand = "both",
			
			use_precision_sweep = false,

			additional_critical_strike_chance = 0.0,
			
			damage_profile_left = "light_slashing_smiter_dual",
			damage_profile_right = "light_slashing_smiter_dual",



			baked_sweep_right = {
				{ 0.19666666666666668, 0.26557254791259766, 0.059322834014892578, 0.29338860511779785, -0.57792282104492188, 0.025037126615643501, 0.086312688887119293, -0.81112790107727051 },
				{ 0.21944444444444444, 0.25285625457763672, 0.22136044502258301, 0.24657106399536133, -0.49013957381248474, -0.0097358468919992447, 0.12910974025726318, -0.86197400093078613 },
				{ 0.24222222222222223, 0.22965812683105469, 0.43882417678833008, 0.1032567024230957, -0.28392946720123291, -0.044129174202680588, 0.1570790559053421, -0.94486129283905029 },
				{ 0.26500000000000001, 0.12766647338867188, 0.6270594596862793, -0.017919540405273438, 0.0089803850278258324, 0.0031548910774290562, 0.12489563971757889, -0.99212425947189331 },
				{ 0.2877777777777778, 0.082955360412597656, 0.70072603225708008, -0.19167733192443848, 0.54557037353515625, -0.002411325927823782, 0.0026722534094005823, -0.83805733919143677 },
				{ 0.31055555555555553, 0.072464942932128906, 0.66921710968017578, -0.36230993270874023, 0.79103851318359375, -0.054899085313081741, -0.052991341799497604, -0.60698944330215454 },
				{ 0.33333333333333331, 0.058037757873535156, 0.60351085662841797, -0.51858258247375488, 0.82726466655731201, -0.021216718479990959, -0.059605609625577927, -0.5582384467124939 },
			},
			baked_sweep_left = {
				{ 0.19666666666666668, -0.24672698974609375, 0.13502383232116699, 0.26956868171691895, -0.53334891796112061, 0.1733519434928894, -0.11567510664463043, -0.81982153654098511 },
				{ 0.21944444444444444, -0.24451255798339844, 0.23991966247558594, 0.19414734840393066, -0.48055174946784973, 0.21136897802352905, -0.11536373198032379, -0.84325820207595825 },
				{ 0.24222222222222223, -0.21167087554931641, 0.39634132385253906, 0.12131810188293457, -0.35469281673431396, 0.17559926211833954, -0.06206095963716507, -0.91624581813812256 },
				{ 0.26500000000000001, -0.14678764343261719, 0.61170053482055664, -0.047074794769287109, -0.0072045424021780491, 0.10048730671405792, 0.057066850364208221, -0.9932742714881897 },
				{ 0.2877777777777778, -0.15306949615478516, 0.67716598510742188, -0.3465278148651123, 0.6477363109588623, 0.053182270377874374, 0.060448057949542999, -0.75759845972061157 },
				{ 0.31055555555555553, -0.17348861694335938, 0.57260847091674805, -0.54817545413970947, 0.86415541172027588, -0.032233666628599167, 0.024011842906475067, -0.50161731243133545 },
				{ 0.33333333333333331, -0.19335079193115234, 0.37963628768920898, -0.65763676166534424, 0.86177593469619751, -0.10114569216966629, 0.035488702356815338, -0.49583497643470764 },
			},
		},
		
		heavy_attack_2= {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			kind = "sweep",
			anim_time_scale = time_mod *1.15,
			range_mod = 1.15,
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
				{ input="action_one", start_time = 0.5, end_time = 1.1, action="action_one", sub_action = "default_down_heavy", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.5, end_time = 1.1, action="action_one", sub_action = "default_down_heavy", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.1, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.35, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
			},
			enter_function = function(attacker_unit, input_extension)
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.28,
			damage_window_end = 0.38,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			dual_hit_stop_anims = {
				left = "shake_hit",
				right = "attack_hit",
			},
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_effect = "melee_hit_sword_1h",
			weapon_action_hand = "both",
			
			use_precision_sweep = false,

			additional_critical_strike_chance = 0.0,

			damage_profile_left = "light_slashing_smiter_dual",
			damage_profile_right = "light_slashing_smiter_dual",


			baked_sweep_right = {
				{ 0.2466666666666667, 0.48314094543457031, 0.48698723316192627, 0.07365715503692627, -0.21013687551021576, -0.34822684526443481, 0.15649719536304474, -0.90004956722259521 },
				{ 0.27444444444444449, 0.45025730133056641, 0.53814220428466797, 0.039531826972961426, -0.1930287629365921, -0.36281093955039978, 0.13808147609233856, -0.90113353729248047 },
				{ 0.30222222222222223, 0.39219379425048828, 0.59933078289031982, -0.0050060749053955078, -0.12373680621385574, -0.38217628002166748, 0.094009816646575928, -0.91092956066131592 },
				{ 0.33000000000000002, 0.19265270233154297, 0.67718648910522461, -0.08213496208190918, 0.13626362383365631, -0.38444599509239197, -0.096921965479850769, -0.90787643194198608 },
				{ 0.35777777777777781, -0.096398353576660156, 0.60886406898498535, -0.21333599090576172, 0.55758613348007202, -0.27138891816139221, -0.37125587463378906, -0.6910969614982605 },
				{ 0.38555555555555554, -0.26140594482421875, 0.45535075664520264, -0.27567732334136963, 0.77233844995498657, -0.11809723824262619, -0.49190616607666016, -0.38415458798408508 },
				{ 0.41333333333333333, -0.35877037048339844, 0.28137421607971191, -0.29154598712921143, 0.84733313322067261, 0.042392831295728683, -0.52352750301361084, -0.07841183990240097 },
			 },
			baked_sweep_left = {
				{ 0.2466666666666667, -0.34295463562011719, 0.49334442615509033, 0.097178459167480469, -0.46794736385345459, 0.46329325437545776, -0.13110584020614624, -0.74107754230499268 },
				{ 0.27444444444444449, -0.25568866729736328, 0.60127973556518555, 0.047374129295349121, -0.18335023522377014, 0.50109541416168213, -0.03076697513461113, -0.84518605470657349 },
				{ 0.30222222222222223, 0.015298843383789063, 0.66683506965637207, -0.096504569053649902, 0.35194927453994751, 0.43757390975952148, 0.19289909303188324, -0.80464327335357666 },
				{ 0.33000000000000002, 0.374725341796875, 0.47258687019348145, -0.27901756763458252, 0.75225383043289185, 0.25724813342094421, 0.38708499073982239, -0.46701478958129883 },
				{ 0.35777777777777781, 0.52460384368896484, 0.26518368721008301, -0.35896146297454834, 0.84040719270706177, 0.19755867123603821, 0.44412335753440857, -0.2396681010723114 },
				{ 0.38555555555555554, 0.53986740112304688, 0.24686002731323242, -0.37237095832824707, 0.85189014673233032, 0.18182983994483948, 0.47309231758117676, -0.13192720711231232 },
				{ 0.41333333333333333, 0.51197910308837891, 0.23988008499145508, -0.38613665103912354, 0.85633641481399536, 0.15323446691036224, 0.49148973822593689, -0.0405593141913414 },
			 },			
		},
		
		light_attack_right = {
			anim_event = "attack_swing_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod *1.3,
			kind = "sweep",
			range_mod = 1.15,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.15,
				end_time = 0.3,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.85,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.5, end_time = 1.2, action="action_one", sub_action = "default_down" },
				{ input="action_one", start_time = 1.2, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.35,
			damage_window_end = 0.47,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_effect = "melee_hit_sword_1h",
			weapon_action_hand = "right",
			impact_axis = Vector3Box(0,0,1),
			
			use_precision_sweep = false,
			
			additional_critical_strike_chance = 0.0,
			

			damage_profile = "axe_falchion_light_smiter_horizontal", 


			baked_sweep = {
				{ 0.31666666666666665, -0.33536720275878906, 0.57142829895019531, -0.10617935657501221, -0.37929874658584595, 0.61205339431762695, -0.2036232054233551, -0.66337072849273682 },
				{ 0.34777777777777774, -0.21204566955566406, 0.66643333435058594, -0.10270965099334717, -0.25602257251739502, 0.6697077751159668, -0.079381547868251801, -0.69256234169006348 },
				{ 0.37888888888888889, 0.008647918701171875, 0.69713878631591797, -0.12360084056854248, 0.050762344151735306, 0.69000846147537231, 0.19173069298267365, -0.69609689712524414 },
				{ 0.40999999999999998, 0.27868843078613281, 0.63940310478210449, -0.13223624229431152, 0.35729697346687317, 0.53754472732543945, 0.53180688619613647, -0.54823893308639526 },
				{ 0.44111111111111106, 0.50338935852050781, 0.51072120666503906, -0.14569723606109619, 0.5249556303024292, 0.36303314566612244, 0.67051583528518677, -0.37820234894752502 },
				{ 0.47222222222222221, 0.63743686676025391, 0.34931790828704834, -0.16871488094329834, 0.60068368911743164, 0.29958155751228333, 0.71511965990066528, -0.1950228363275528 },
				{ 0.5033333333333333, 0.71029472351074219, 0.18900692462921143, -0.18686997890472412, 0.63451391458511353, 0.27092629671096802, 0.72344940900802612, -0.02473771944642067 },
			 },			
		},
		
		light_attack_right_diagonal = {
			anim_event = "attack_swing_right_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod *1.3,
			kind = "sweep",
			range_mod = 1.15,
			width_mod = 30,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.15,
				end_time = 0.3,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.85,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, end_time = 1.0, action="action_one", sub_action = "default_left"},
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.30,
			damage_window_end = 0.37,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_effect = "melee_hit_sword_1h",
			weapon_action_hand = "left",
			impact_axis = Vector3Box(0,0,1),
			
			
			
			additional_critical_strike_chance = 0.0,
			
			damage_profile = "light_slashing_axe_linesman",

			baked_sweep = {
				{ 0.26666666666666666, -0.35760688781738281, 0.45550262928009033, 0.092025279998779297, -0.50400030612945557, 0.36701962351799011, -0.11676408350467682, -0.77307599782943726 },
				{ 0.28944444444444445, -0.33327579498291016, 0.50201714038848877, 0.075827479362487793, -0.440347820520401, 0.39044824242591858, -0.080973796546459198, -0.80441737174987793 },
				{ 0.31222222222222223, -0.24107646942138672, 0.59161388874053955, 0.035406589508056641, -0.17863890528678894, 0.42810720205307007, 0.07025088369846344, -0.883106529712677 },
				{ 0.33499999999999996, 0.018951416015625, 0.66465353965759277, -0.099495291709899902, 0.35271430015563965, 0.39913302659988403, 0.3350602388381958, -0.7771872878074646 },
				{ 0.35777777777777775, 0.29746818542480469, 0.54958391189575195, -0.2387927770614624, 0.62873625755310059, 0.36505421996116638, 0.45089498162269592, -0.51780283451080322 },
				{ 0.38055555555555554, 0.51930809020996094, 0.32736706733703613, -0.33706152439117432, 0.75006532669067383, 0.3313823938369751, 0.5126766562461853, -0.25446102023124695 },
				{ 0.40333333333333332, 0.54509258270263672, 0.2434464693069458, -0.39273405075073242, 0.80027496814727783, 0.3081529438495636, 0.49568033218383789, -0.1374872624874115 },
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
				{ input="action_one", start_time = 0.4, end_time = 1.0, action="action_one", sub_action = "default_down_heavy"},
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.30,
			damage_window_end = 0.38,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_effect = "melee_hit_sword_1h",
			weapon_action_hand = "left",
			impact_axis = Vector3Box(0,0,1),
			
			
			
			additional_critical_strike_chance = 0.0,
			
			damage_profile = "light_slashing_axe_linesman",

			baked_sweep = {
				{ 0.26666666666666666, 0.25084686279296875, 0.41237306594848633, 0.026973485946655273, -0.72441083192825317, -0.27276939153671265, 0.30582743883132935, -0.55434232950210571 },
				{ 0.2911111111111111, 0.19698047637939453, 0.50672721862792969, 0.013120651245117188, -0.60439956188201904, -0.35581928491592407, 0.24485780298709869, -0.66943144798278809 },
				{ 0.31555555555555553, 0.0111083984375, 0.691314697265625, -0.088854074478149414, -0.095300480723381042, -0.45749771595001221, 0.037812229245901108, -0.88328021764755249 },
				{ 0.33999999999999997, -0.22087860107421875, 0.70959329605102539, -0.21419954299926758, 0.4009239673614502, -0.42791494727134705, -0.18707007169723511, -0.78813296556472778 },
				{ 0.36444444444444446, -0.47029018402099609, 0.49729061126708984, -0.28662872314453125, 0.62965202331542969, -0.33749330043792725, -0.38428151607513428, -0.5847771167755127 },
				{ 0.3888888888888889, -0.58682346343994141, 0.18195295333862305, -0.33621382713317871, 0.72567039728164673, -0.29696640372276306, -0.46274289488792419, -0.4136212170124054 },
				{ 0.41333333333333333, -0.59313297271728516, 0.037035226821899414, -0.45930802822113037, 0.74853193759918213, -0.23069009184837341, -0.40222883224487305, -0.47401899099349976 },
			 },			
		},
		
		light_attack_down_left = {
			anim_event = "attack_swing_down_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod *1.3,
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
				{ input="action_one", start_time = 0.6, end_time = 1.1, action="action_one", sub_action = "default" },
				{ input="action_one", start_time = 1.1, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.39,
			damage_window_end = 0.49,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_effect = "melee_hit_sword_1h",
			weapon_action_hand = "right",
			impact_axis = Vector3Box(0,0,1),
			
			use_precision_sweep = false,
			
			additional_critical_strike_chance = 0.0,
			
			damage_profile = "light_slashing_smiter",

			baked_sweep = {
				{ 0.35666666666666669, 0.20609283447265625, 0.3132634162902832, 0.30582284927368164, -0.60095459222793579, -0.103630430996418, 0.012732947245240211, -0.79243433475494385 },
				{ 0.38444444444444448, 0.16718864440917969, 0.46249008178710938, 0.25232458114624023, -0.4419122040271759, -0.11127779632806778, -0.026424463838338852, -0.88973742723464966 },
				{ 0.41222222222222221, 0.10378170013427734, 0.64372730255126953, 0.088674545288085938, -0.065996021032333374, -0.096264392137527466, -0.040906701236963272, -0.99232274293899536 },
				{ 0.44, 0.0097332000732421875, 0.74415683746337891, -0.26381850242614746, 0.5779915452003479, -0.038723427802324295, -0.04013897106051445, -0.81413459777832031 },
				{ 0.46777777777777779, -0.077183723449707031, 0.59202337265014648, -0.59768295288085938, 0.88361620903015137, -0.015903878957033157, -0.12095557898283005, -0.45203897356987 },
				{ 0.49555555555555553, -0.092550277709960938, 0.22076940536499023, -0.73780941963195801, 0.978790283203125, -0.025657802820205688, -0.20324519276618958, -0.0016082015354186296 },
				{ 0.52333333333333332, -0.073409080505371094, 0.033935546875, -0.70616698265075684, 0.95241075754165649, -0.045905627310276031, -0.2197699099779129, 0.20617373287677765 },
			 },			
		},
		
		light_attack_bopp = {
			anim_event = "attack_swing_down",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod *1.3,
			kind = "sweep",
			range_mod = 1.15,
			width_mod = 30,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.20,
				end_time = 0.3,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.85,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.45, end_time = 1.35, action="action_one", sub_action = "default_down" },
				{ input="action_one_hold", start_time = 0.45, end_time = 1.35, action="action_one", sub_action = "default_down" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.27,
			damage_window_end = 0.40,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_effect = "melee_hit_sword_1h",
			weapon_action_hand = "left",
			impact_axis = Vector3Box(0,0,1),
			
			
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,
			slide_armour_hit = true,
			
			additional_critical_strike_chance = 0.0,
			
			damage_profile = "light_slashing_axe_linesman",

			baked_sweep = {
				{ 0.23666666666666669, 0.28518462181091309, 0.36307048797607422, 0.021503686904907227, -0.72178137302398682, -0.23399050533771515, 0.34381824731826782, -0.55323511362075806 },
				{ 0.26944444444444449, 0.24208199977874756, 0.421722412109375, 0.026513814926147461, -0.7187914252281189, -0.28221988677978516, 0.29901483654975891, -0.56060779094696045 },
				{ 0.30222222222222223, 0.12086224555969238, 0.61280059814453125, -0.025953054428100586, -0.37690621614456177, -0.42150521278381348, 0.15507335960865021, -0.81007862091064453 },
				{ 0.33500000000000002, -0.16468477249145508, 0.72733592987060547, -0.1896207332611084, 0.30449604988098145, -0.45183038711547852, -0.13602286577224731, -0.82742327451705933 },
				{ 0.36777777777777776, -0.52254009246826172, 0.40029335021972656, -0.29923844337463379, 0.66312915086746216, -0.33039107918739319, -0.42803248763084412, -0.51758062839508057 },
				{ 0.40055555555555555, -0.60272955894470215, 0.094080924987792969, -0.39368844032287598, 0.74214160442352295, -0.2618756890296936, -0.43974259495735168, -0.43275094032287598 },
				{ 0.43333333333333335, -0.56554961204528809, 0.0060901641845703125, -0.51685547828674316, 0.73814922571182251, -0.19610351324081421, -0.33423587679862976, -0.55223679542541504 },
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
				
				external_multiplier = 1.15,
				end_time = 0.2,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.3, action="action_one", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_one_hold", start_time = 0.3, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window= 0.0},
				{ input="action_one_hold", start_time = 0.3, end_time = 0.8, action = "action_one", sub_action = "light_attack_bopp", doubleclick_window= 0.0, hold_required = {"action_two_hold","action_one_hold"} },
				{ input="action_two_hold", start_time = 0.3, action="action_two", sub_action = "default", send_buffer = true},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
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
weapon_template.left_hand_unit = "units/weapons/player/wpn_empire_short_sword/wpn_empire_short_sword"
weapon_template.left_hand_attachment_node_linking = AttachmentNodeLinking.one_handed_melee_weapon.left
weapon_template.display_unit = "units/weapons/weapon_display/dual_wield_axe_falchion"
weapon_template.buff_type = "MELEE_1H"
weapon_template.weapon_type = "AXE_1H"
weapon_template.max_fatigue_points = 6
weapon_template.dodge_count = 4
weapon_template.block_angle = 90
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.5
weapon_template.outer_block_fatigue_point_multiplier = 2
weapon_template.sound_event_block_within_arc = "weapon_foley_blunt_1h_block_wood"
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.2 },
	change_dodge_speed = { external_optional_multiplier = 1.2 },
}


weapon_template.wield_anim = "to_dual_axe_sword_wh"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/dual_axe_sword_wh"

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
		[DamageTypes.ARMOR_PIERCING] = 	3,
		[DamageTypes.CLEAVE] = 			3,
		[DamageTypes.SPEED] = 			5,
		[DamageTypes.STAGGER] = 		1,
		[DamageTypes.DAMAGE] = 			5,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	4,
		[DamageTypes.CLEAVE] = 			2,
		[DamageTypes.SPEED] = 			3,
		[DamageTypes.STAGGER] = 		1,
		[DamageTypes.DAMAGE] = 			6,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_high_damage",
	"weapon_keyword_fast_attacks",
	"weapon_keyword_armour_piercing",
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
weapon_template.wwise_dep_right_hand = { "wwise/one_handed_axes" }





return { ["dual_wield_axe_falchion_template"] = weapon_template }
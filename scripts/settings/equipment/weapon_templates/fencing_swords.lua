


local push_radius = 2.0
local time_mod = 0.8

local weapon_template = {}
weapon_template.actions = {
	action_one = {
		default = {
			anim_event = "attack_swing_stab_charge", 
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
				
				external_multiplier = 0.75,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.25, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.35, end_time = 0.7, action="action_one", sub_action = "heavy_attack"},
				{ input="action_one_release", start_time = 0.7, end_time = 1.0, action="action_one", sub_action = "heavy_attack_charged"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_three", start_time = 0.4, action="action_three", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.35, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				
				{ auto_chain=true, start_time = 1.0, action="action_one", sub_action = "heavy_attack_charged"},
			},

			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.2, 
		},
		default_right = {
			anim_event = "attack_swing_stab_charge", 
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
				
				external_multiplier = 0.75,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.25, action="action_one", sub_action = "light_attack_right"},
				{ input="action_one_release", start_time = 0.35, end_time = 0.7, action="action_one", sub_action = "heavy_attack"},
				{ input="action_one_release", start_time = 0.7, end_time = 1.0, action="action_one", sub_action = "heavy_attack_charged"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_three", start_time = 0.4, action="action_three", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.35, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				
				{ auto_chain=true, start_time = 1.0, action="action_one", sub_action = "heavy_attack_charged"},
			},

			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 02, 
		},
		default_left = {
			anim_event = "attack_swing_stab_charge", 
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
				
				external_multiplier = 0.75,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.25, action="action_one", sub_action = "light_attack_left_last"},
				{ input="action_one_release", start_time = 0.35, end_time = 0.7, action="action_one", sub_action = "heavy_attack"},
				{ input="action_one_release", start_time = 0.7, end_time = 1.0, action="action_one", sub_action = "heavy_attack_charged"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_three", start_time = 0.4, action="action_three", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.35, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				
				{ auto_chain=true, start_time = 1.0, action="action_one", sub_action = "heavy_attack_charged"},
			},

			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.2, 
		},
		
		heavy_attack = {
			uninterruptible = true,
			anim_event = "attack_swing_stab",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.25,
			total_time = 2.25,
			kind = "sweep",
			range_mod = 1.3,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.75,
				end_time = 0.15,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.2,
				
				external_multiplier = 0.25,
				end_time = 0.25,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.3, action="action_one", sub_action = "default_left", release_required = "action_one_hold", doubleclick_window = 0.05 },
				{ input="action_one_hold", start_time = 0.3, action="action_one", sub_action = "default_left", release_required = "action_one_hold", doubleclick_window = 0.05 },
				{ input="action_one", start_time = 0.5, action="action_one", sub_action = "default", release_required = "action_one_hold", doubleclick_window = 0.05 },
				{ input="action_two_hold", start_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_three", start_time = 0.5, action="action_three", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,

			damage_window_start = 0.03,
			damage_window_end = 0.15,
			
			dedicated_target_range = 3.0,

			
			first_person_hit_anim = "attack_hit",
			hit_effect = "melee_hit_sword_1h",

			
			impact_sound_event = "stab_hit",
			no_damage_impact_sound_event = "stab_hit_armour",

			charge_value = "heavy_attack",
			impact_axis = Vector3Box(0,0,1),

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,

			damage_profile = "medium_fencer_stab",

			attack_direction = "up",

			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			baked_sweep = {
				{ 0, 0.22241711616516113, 0.34888982772827148, -0.21132373809814453, 0.02946777455508709, -0.045402660965919495, -0.19760824739933014, -0.97878563404083252 },
				{ 0.030555555555555555, 0.32950127124786377, 0.074448108673095703, -0.13337421417236328, 0.41508722305297852, 0.53297942876815796, 0.48705285787582397, -0.55354773998260498 },
				{ 0.061111111111111109, 0.29500961303710938, 0.43221426010131836, -0.12971663475036621, 0.41359144449234009, 0.53360849618911743, 0.48352989554405212, -0.55713820457458496 },
				{ 0.09166666666666666, 0.212615966796875, 0.71710348129272461, -0.11727797985076904, 0.42581957578659058, 0.52641314268112183, 0.48747587203979492, -0.55130231380462646 },
				{ 0.12222222222222222, 0.13776731491088867, 0.73508644104003906, -0.14108157157897949, 0.42580795288085938, 0.5208173394203186, 0.51625651121139526, -0.53001534938812256 },
				{ 0.15277777777777776, 0.13748848438262939, 0.73622894287109375, -0.13967239856719971, 0.41334864497184753, 0.52204221487045288, 0.52497082948684692, -0.53011369705200195 },
				{ 0.18333333333333332, 0.13071167469024658, 0.73616695404052734, -0.13888251781463623, 0.41202375292778015, 0.5195612907409668, 0.53111749887466431, -0.52745294570922852 },
			 },			
		},
		
		heavy_attack_charged = {
			uninterruptible = true,
			anim_event = "attack_swing_stab",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.25,
			total_time = 2.25,
			kind = "sweep",
			range_mod = 1.25,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.75,
				end_time = 0.15,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.2,
				
				external_multiplier = 0.25,
				end_time = 0.25,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.3, action="action_one", sub_action = "default_left", release_required = "action_one_hold", doubleclick_window = 0.05 },
				{ input="action_one_hold", start_time = 0.3, action="action_one", sub_action = "default_left", release_required = "action_one_hold", doubleclick_window = 0.05 },
				{ input="action_one", start_time = 0.5, action="action_one", sub_action = "default", release_required = "action_one_hold", doubleclick_window = 0.05 },
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_three", start_time = 0.5, action="action_three", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,

			damage_window_start = 0.03,
			damage_window_end = 0.15,
			
			dedicated_target_range = 3.0,

			
			first_person_hit_anim = "attack_hit",
			hit_effect = "melee_hit_sword_1h",

			
			impact_sound_event = "stab_hit",
			no_damage_impact_sound_event = "stab_hit_armour",

			charge_value = "heavy_attack",
			impact_axis = Vector3Box(0,0,1),

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,

			damage_profile = "medium_fencer_stab_charged",

			attack_direction = "up",

			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			baked_sweep = {
				{ 0, 0.22227513790130615, 0.34910917282104492, -0.20858204364776611, 0.031685374677181244, -0.034413274377584457, -0.19560781121253967, -0.97956591844558716 },
				{ 0.030555555555555555, 0.3312685489654541, 0.11005353927612305, -0.13305187225341797, 0.41325393319129944, 0.53264117240905762, 0.48634296655654907, -0.55586415529251099 },
				{ 0.061111111111111109, 0.29860270023345947, 0.41562318801879883, -0.13114464282989502, 0.4128061830997467, 0.53367078304290771, 0.48369386792182922, -0.55751824378967285 },
				{ 0.09166666666666666, 0.20735764503479004, 0.72350788116455078, -0.1203157901763916, 0.42594623565673828, 0.52742356061935425, 0.48837989568710327, -0.54943519830703735 },
				{ 0.12222222222222222, 0.13877630233764648, 0.73490667343139648, -0.14107131958007813, 0.42592990398406982, 0.52098727226257324, 0.51537632942199707, -0.53060632944107056 },
				{ 0.15277777777777776, 0.13783645629882813, 0.73620367050170898, -0.13974428176879883, 0.41418352723121643, 0.52191203832626343, 0.52475172281265259, -0.52980673313140869 },
				{ 0.18333333333333332, 0.13077819347381592, 0.73616933822631836, -0.13888716697692871, 0.41199809312820435, 0.51959210634231567, 0.53107196092605591, -0.52748829126358032 },
			 },			
		},
		
		light_attack_left = {
			anim_event = "attack_swing_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.4,
			total_time = 1.5,
			kind = "sweep",
			range_mod = 1.3,
			width_mod = 30,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.85,
				end_time = 0.3,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.4, action="action_one", sub_action = "default_right", doubleclick_window = 0.15},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
				{ input="action_three", start_time = 0.4, action="action_three", sub_action = "default"},
				{ auto_chain = true, start_time = 1.3, action="idle", sub_action = "default"},
			},
			damage_window_start = 0.20,
			damage_window_end = 0.3,
			
			dedicated_target_range = 3.0,

			
			
			hit_effect = "melee_hit_sword_1h",

			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",

			additional_critical_strike_chance = 0.0,

			

			damage_profile = "light_slashing_linesman_fencer",

			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0, 

			baked_sweep = {
				{ 0.16666666666666669, 0.39563941955566406, 0.41383504867553711, 0.069149017333984375, -0.60805380344390869, -0.35844060778617859, 0.02768627367913723, -0.70783072710037231 },
				{ 0.19444444444444445, 0.32870721817016602, 0.47357988357543945, 0.030809402465820313, -0.6252751350402832, -0.28098979592323303, 0.084216058254241943, -0.72317588329315186 },
				{ 0.22222222222222224, 0.26054787635803223, 0.56077194213867188, -0.020837068557739258, -0.48801657557487488, -0.28615939617156982, 0.076987013220787048, -0.82099062204360962 },
				{ 0.25, 0.14045035839080811, 0.64939546585083008, -0.10353493690490723, -0.00023159536067396402, -0.35115045309066772, -0.064949922263622284, -0.9340636134147644 },
				{ 0.27777777777777779, -0.030713558197021484, 0.62470388412475586, -0.22078561782836914, 0.63624197244644165, -0.17314238846302032, -0.25236135721206665, -0.70818907022476196 },
				{ 0.30555555555555558, -0.12667828798294067, 0.55027627944946289, -0.33730399608612061, 0.80444556474685669, 0.044455930590629578, -0.34781503677368164, -0.47949522733688354 },
				{ 0.33333333333333331, -0.15193349123001099, 0.40532922744750977, -0.54611563682556152, 0.69267874956130981, 0.48007217049598694, -0.20958080887794495, -0.49578487873077393 },
			 },			
		},
		
		light_attack_right = {
			anim_event = "attack_swing_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.5,
			total_time = 1.5,
			kind = "sweep",
			range_mod = 1.3,
			width_mod = 30,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.85,
				end_time = 0.3,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.4, action="action_one", sub_action = "default_left", doubleclick_window = 0.15},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
				{ input="action_three", start_time = 0.4, action="action_three", sub_action = "default"},
				{ auto_chain = true, start_time = 1.3, action="idle", sub_action = "default"},
			},
			damage_window_start = 0.20,
			damage_window_end = 0.3,
			
			dedicated_target_range = 3.0,

			
			
			hit_effect = "melee_hit_sword_1h",

			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",

			additional_critical_strike_chance = 0.0,

			

			damage_profile = "light_slashing_linesman_fencer",

			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0, 

			baked_sweep = {
				{ 0.16666666666666669, -0.061348319053649902, 0.61013078689575195, -0.099407196044921875, -0.53198516368865967, 0.36057451367378235, -0.2227901965379715, -0.73303645849227905 },
				{ 0.19444444444444445, 0.00053513050079345703, 0.64532566070556641, -0.11277091503143311, -0.39574903249740601, 0.3633236289024353, -0.14484715461730957, -0.83090192079544067 },
				{ 0.22222222222222224, 0.082284450531005859, 0.67745304107666016, -0.14895546436309814, -0.20517966151237488, 0.39330530166625977, -0.0088508594781160355, -0.89617741107940674 },
				{ 0.25, 0.19383955001831055, 0.69231081008911133, -0.21972405910491943, 0.086890906095504761, 0.40157061815261841, 0.1215236708521843, -0.9035612940788269 },
				{ 0.27777777777777779, 0.34030687808990479, 0.67986726760864258, -0.34061992168426514, 0.46369069814682007, 0.36792546510696411, 0.22600503265857697, -0.77365589141845703 },
				{ 0.30555555555555558, 0.47332179546356201, 0.57022190093994141, -0.46686887741088867, 0.72790712118148804, 0.25024473667144775, 0.32616063952445984, -0.54876935482025146 },
				{ 0.33333333333333331, 0.52620959281921387, 0.41461992263793945, -0.5679442286491394, 0.81351548433303833, 0.18721790611743927, 0.39775946736335754, -0.38069608807563782 },
			 },			
		},
		
		light_attack_left_last = {
			anim_event = "attack_swing_right_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.4,
			total_time = 1.5,
			kind = "sweep",
			range_mod = 1.3,
			width_mod = 30,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.85,
				end_time = 0.3,
				},
			},
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.6, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.6, action="action_one", sub_action = "default_right", doubleclick_window = 0.15 },
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_three", start_time = 0.6, action="action_three", sub_action = "default"},
				{ auto_chain = true, start_time = 1.3, action="idle", sub_action = "default"},

			},
			damage_window_start = 0.30,
			damage_window_end = 0.42,
			
			dedicated_target_range = 3.0,

			
			
			hit_effect = "melee_hit_sword_1h",

			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",

			additional_critical_strike_chance = 0.0,

			

			damage_profile = "light_slashing_linesman_fencer",

			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0, 

			baked_sweep = {
				{ 0.26666666666666666, 0.49179327487945557, 0.26891756057739258, -0.28555214405059814, 0.25714555382728577, 0.82801133394241333, -0.142573282122612, 0.47743719816207886 },
				{ 0.29777777777777775, 0.44671225547790527, 0.37824916839599609, -0.23448371887207031, -0.1537812203168869, -0.8407893180847168, 0.091159917414188385, -0.51099395751953125 },
				{ 0.3288888888888889, 0.28437554836273193, 0.56230354309082031, -0.18510770797729492, -0.11384466290473938, -0.83488643169403076, -0.038409773260354996, -0.53714883327484131 },
				{ 0.35999999999999999, 0.0755767822265625, 0.695831298828125, -0.1100308895111084, -0.051724784076213837, 0.77887564897537231, 0.43770754337310791, 0.44619441032409668 },
				{ 0.39111111111111108, -0.24117672443389893, 0.59815740585327148, -0.06722569465637207, -0.43631309270858765, 0.42290720343589783, 0.73515176773071289, 0.30055314302444458 },
				{ 0.42222222222222217, -0.46766507625579834, 0.29035472869873047, -0.097052812576293945, -0.48845800757408142, -0.16319598257541656, 0.77883130311965942, 0.35804712772369385 },
				{ 0.45333333333333331, -0.4761127233505249, 0.061994552612304688, -0.093973875045776367, -0.50220000743865967, -0.10334611684083939, 0.79485994577407837, 0.3245188295841217 },
			 },			
		},
		
		light_attack_bopp = {
			anim_event = "attack_swing_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.7,
			total_time = 1.5,
			kind = "sweep",
			range_mod = 1.3,
			width_mod = 30,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.85,
				end_time = 0.3,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.35, end_time = 1.2, action="action_one", sub_action = "default", release_required = "action_two_hold"  },
				{ input="action_one", start_time = 0.55, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.35, action="action_two", sub_action = "default" },
				{ input="action_three", start_time = 0.4, action="action_three", sub_action = "default"},
				{ input="action_wield", start_time = 0.35, action="action_wield", sub_action = "default"},
				{ auto_chain = true, start_time = 1.3, action="idle", sub_action = "default"},
			},
			damage_window_start = 0.20,
			damage_window_end = 0.3,
			
			dedicated_target_range = 3.0,

			
			
			hit_effect = "melee_hit_sword_1h",

			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,

			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",

			additional_critical_strike_chance = 0.0,

			

			damage_profile = "light_slashing_linesman_fencer",

			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0, 

			baked_sweep = {
				{ 0.16666666666666669, -0.060725927352905273, 0.61048078536987305, -0.099408984184265137, -0.53118789196014404, 0.36026206612586975, -0.22234281897544861, -0.73390352725982666 },
				{ 0.19444444444444445, 0.0066264867782592773, 0.64838266372680664, -0.1150813102722168, -0.38114434480667114, 0.36463263630867004, -0.13575920462608337, -0.83865457773208618 },
				{ 0.22222222222222224, 0.082477331161499023, 0.67751359939575195, -0.14906799793243408, -0.20468749105930328, 0.39337572455406189, -0.0085760485380887985, -0.89626169204711914 },
				{ 0.25, 0.20877909660339355, 0.69080543518066406, -0.22991526126861572, 0.12588620185852051, 0.39997401833534241, 0.13740473985671997, -0.89738142490386963 },
				{ 0.27777777777777779, 0.34733450412750244, 0.67823600769042969, -0.34615051746368408, 0.47960716485977173, 0.36432567238807678, 0.22951832413673401, -0.76456862688064575 },
				{ 0.30555555555555558, 0.48608994483947754, 0.53933000564575195, -0.49203765392303467, 0.75315207242965698, 0.23301407694816589, 0.34388694167137146, -0.51010626554489136 },
				{ 0.33333333333333331, 0.5301508903503418, 0.40446090698242188, -0.57206153869628906, 0.81487095355987549, 0.18570573627948761, 0.40161365270614624, -0.37443980574607849 },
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
				{ input="action_one_hold", start_time = 0.2, end_time = 0.8, action = "action_one", sub_action = "light_attack_bopp", doubleclick_window= 0.0, hold_required = {"action_two_hold","action_one_hold"} },
				{ input="action_two_hold", start_time = 0.2, action="action_two", sub_action = "default", send_buffer = true},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
			},
			push_radius = push_radius,
			push_angle = 100,
			outer_push_angle = 180,
			dedicated_target_range = 3.0,
			damage_window_start = 0.05,
			damage_window_end = 0.2,
			hit_effect = "melee_hit_sword_1h",

			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",

			chain_condition_func = function( attacker_unit, input_extension )
				local status_extension = ScriptUnit.extension( attacker_unit, "status_system" )

				return not status_extension:fatigued()
			end,

			damage_profile_inner = "light_push",
			damage_profile_outer = "light_push",
			fatigue_cost = "action_stun_push",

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
				
				external_multiplier = 0.9,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.2, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.2, end_time = math.huge, action="action_one", sub_action = "default", release_required="action_two_hold", doubleclick_window = 0.0},
				{ input="action_one", start_time = 0.2, end_time = math.huge, action="action_one", sub_action = "push", hold_required = {"action_two_hold"}, doubleclick_window = 0.0},
				{ input="action_three", start_time = 0.2, action="action_three", sub_action = "block_shot"},
			},
		},
	},
	action_three = {
		default = {
			anim_event = "attack_shoot",
			total_time = 0.9,
			kind = "handgun",
			anim_time_scale = time_mod * 2.0,
			cooldown = 1.25,
			cooldown_from_start = true,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.85,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.8, action="action_one", sub_action = "default"},
				{ input="action_three", start_time = 0.8, action="action_three", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.8, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.8, action="action_wield", sub_action = "default"},
			},
			fire_time = 0.12,
			ammo_usage = 0,
			

			damage_profile = "shot_carbine_rapier",
			hit_effect = "bullet_impact",
			charge_value = "bullet_hit",
			alert_sound_range_fire = 12,
			alert_sound_range_hit = 2,
			apply_recoil = true,
			recoil_settings = {
				vertical_climb = 0.25,
				horizontal_climb = 0,
				climb_duration = 0.1,
				restore_duration = 0.25,
				climb_function = math.easeInCubic,
				restore_function = math.ease_out_quad,
			},

			headshot_multiplier = 2,

			aim_assist_ramp_multiplier = 0.1, 
			aim_assist_max_ramp_multiplier = 0.3, 
			aim_assist_auto_hit_chance = 0.5,
			aim_assist_ramp_decay_delay = 0.2, 
		},
		block_shot = {
			anim_event = "attack_shoot",
			total_time = 0.9,
			kind = "handgun",
			anim_time_scale = time_mod * 2.0,
			cooldown = 1.25,
			cooldown_from_start = true,
			keep_block = true, 
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.85,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.8, action="action_one", sub_action = "default"},
				{ input="action_three", start_time = 0.8, action="action_three", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.8, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.8, action="action_wield", sub_action = "default"},
				{ auto_chain=true, start_time = 0.8, action="action_two", sub_action = "default"},
			},
			fire_time = 0.12,
			ammo_usage = 0,
			

			damage_profile = "shot_carbine_rapier",
			hit_effect = "bullet_impact",
			charge_value = "bullet_hit",
			alert_sound_range_fire = 12,
			alert_sound_range_hit = 2,
			apply_recoil = true,
			recoil_settings = {
				vertical_climb = 0.25,
				horizontal_climb = 0,
				climb_duration = 0.1,
				restore_duration = 0.25,
				climb_function = math.easeInCubic,
				restore_function = math.ease_out_quad,
			},

			headshot_multiplier = 2,

			aim_assist_ramp_multiplier = 0.1, 
			aim_assist_max_ramp_multiplier = 0.3, 
			aim_assist_auto_hit_chance = 0.5,
			aim_assist_ramp_decay_delay = 0.2, 
		},
	},

    action_inspect = ActionTemplates.action_inspect,
    action_wield = ActionTemplates.wield,
	idle = {
		default = {
			anim_event = "front_idle_exit",
			total_time = 0.5,
			kind = "dummy",
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
			},
		},
	},
}

weapon_template.ammo_data = {
	reload_time = 1.25,
	max_ammo = 16,
	ammo_immediately_available = true,
	ammo_hand = "left",
	single_clip = true,
}
weapon_template.default_spread_template = "brace_of_pistols"

weapon_template.attack_meta_data = {
	tap_attack = {
		arc = 1,
	},
	hold_attack = {
		arc = 0,
	},
}

weapon_template.aim_assist_settings = {
	base_multiplier = 0,
	no_aim_input_multiplier = 0,
	max_range = 5,
	effective_max_range = 4,
	target_node = "j_neck",
	breed_scalars = {
		skaven_storm_vermin = 1,
		skaven_slave = 1,  
		skaven_clan_rat = 1,
	},
}

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	0,
		[DamageTypes.CLEAVE] = 			4,
		[DamageTypes.SPEED] = 			4,
		[DamageTypes.STAGGER] = 		0,
		[DamageTypes.DAMAGE] = 			3,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	2,
		[DamageTypes.CLEAVE] = 			0,
		[DamageTypes.SPEED] = 			3,
		[DamageTypes.STAGGER] = 		0,
		[DamageTypes.DAMAGE] = 			4,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_fast_attacks",
	"weapon_keyword_headshotting",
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

weapon_template.right_hand_unit = "units/weapons/player/wpn_fencingsword_t1/wpn_fencingsword_t1"
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.one_handed_melee_weapon.right
weapon_template.left_hand_unit = "units/weapons/player/wpn_emp_pistol_01_t1/wpn_emp_pistol_01_t1"
weapon_template.left_hand_attachment_node_linking = AttachmentNodeLinking.pistol.left
weapon_template.display_unit = "units/weapons/weapon_display/display_fencing_swords"
weapon_template.wield_anim = "to_fencing_sword"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/fencing_sword"
weapon_template.reload_event = "reload"
weapon_template.buff_type = "MELEE_1H"
weapon_template.weapon_type = "FENCING_SWORD_1H"
weapon_template.max_fatigue_points = 6
weapon_template.dodge_count = 6
weapon_template.block_angle = 90
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.25
weapon_template.outer_block_fatigue_point_multiplier = 2
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.25 },
	change_dodge_speed = { external_optional_multiplier = 1.25 },
}



weapon_template.wwise_dep_right_hand = { "wwise/one_handed_swords" }
weapon_template.wwise_dep_left_hand = { "wwise/pistol" }

weapon_template.tooltip_special_action_description = "special_action_fencing_sword"





return { ["fencing_sword_template_1"] = table.clone(weapon_template) }

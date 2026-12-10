


local push_radius = 2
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
				
				external_multiplier = 0.85,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.31, action="action_one", sub_action = "light_attack_left"},

				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_left"}, 
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.6, action="action_one", sub_action = "heavy_attack_left"},

			},
			aim_assist_ramp_multiplier = 0.1, 
			aim_assist_max_ramp_multiplier = 0.3, 
			aim_assist_ramp_decay_delay = 0.1, 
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
				
				external_multiplier = 0.85,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.31, action="action_one", sub_action = "light_attack_right"},

				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_right"}, 
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.6, action="action_one", sub_action = "heavy_attack_right"},

			},
			aim_assist_ramp_multiplier = 0.1, 
			aim_assist_max_ramp_multiplier = 0.3, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_left = {
			anim_event = "attack_swing_charge_left",
			total_time = math.huge,
			kind = "melee_start",
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.85,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.31, action="action_one", sub_action = "light_attack_last"},

				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_up"}, 
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.6, action="action_one", sub_action = "heavy_attack_up"},

			},
			aim_assist_ramp_multiplier = 0.1, 
			aim_assist_max_ramp_multiplier = 0.3, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		
		heavy_attack_left = {
			anim_event = "attack_swing_heavy_down",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.20,
			anim_time_scale = time_mod * 1.25,
			kind = "sweep",
			range_mod = 1.25,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.15,
				end_time = 0.25,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.35, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.35, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_two_hold", start_time = 0.45, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.45, action="action_wield", sub_action = "default"},

			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.15,
			damage_window_end = 0.30,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_effect = "melee_hit_sword_1h",
			
			

			additional_critical_strike_chance = 0.1,

			use_precision_sweep = true,
			
			damage_profile = "medium_slashing_smiter_1h",
			
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.6, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			baked_sweep = {
				{ 0.11666666666666667, -0.017545700073242188, 0.17164421081542969, 0.40807533264160156, -0.6916663646697998, -0.034451723098754883, 0.014181890524923801, -0.7212556004524231 },
				{ 0.15277777777777779, -0.002574920654296875, 0.38018417358398438, 0.26442718505859375, -0.28034108877182007, -0.026130080223083496, 0.0043853358365595341, -0.95953476428985596 },
				{ 0.18888888888888888, -0.00301361083984375, 0.58838844299316406, -0.082125663757324219, 0.48202386498451233, -0.0018278134521096945, -0.0062116817571222782, -0.87613415718078613 },
				{ 0.22499999999999998, 0.006256103515625, 0.65936470031738281, -0.30801105499267578, 0.74502158164978027, -0.018295258283615112, 0.015277360565960407, -0.6666143536567688 },
				{ 0.26111111111111107, -0.0098114013671875, 0.48329353332519531, -0.55084705352783203, 0.88008719682693481, 0.0039572939276695251, 0.018181852996349335, -0.47444742918014526 },
				{ 0.29722222222222217, -0.00650787353515625, 0.29959678649902344, -0.66066741943359375, 0.93343120813369751, -0.0024768796283751726, -0.012857620604336262, -0.35851746797561646 },
				{ 0.33333333333333331, -0.0091571807861328125, 0.18023300170898438, -0.72019767761230469, 0.95714771747589111, -0.0046357624232769012, -0.035051338374614716, -0.28743383288383484 },
			 },

		},
		
		heavy_attack_right = {
			anim_event = "attack_swing_heavy_down_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.20,
			anim_time_scale = time_mod * 1.25,
			kind = "sweep",
			range_mod = 1.25,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.15,
				end_time = 0.25,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.35, action="action_one", sub_action = "default", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.35, action="action_one", sub_action = "default", release_required = "action_one_hold" },
				{ input="action_two_hold", start_time = 0.45, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.45, action="action_wield", sub_action = "default"},

			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.15,
			damage_window_end = 0.30,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_effect = "melee_hit_sword_1h",
			
			

			additional_critical_strike_chance = 0.1,

			use_precision_sweep = true,
			
			damage_profile = "medium_slashing_smiter_1h",
			
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.6, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			baked_sweep = {
				{ 0.11666666666666667, -0.28662109375, 0.18193244934082031, 0.12035465240478516, -0.72276961803436279, 0.2325831800699234, -0.41030788421630859, -0.50513029098510742 },
				{ 0.15277777777777779, -0.23158073425292969, 0.27795791625976563, 0.16219520568847656, -0.67675220966339111, 0.27557551860809326, -0.31555616855621338, -0.60538333654403687 },
				{ 0.18888888888888888, -0.20079994201660156, 0.34982490539550781, 0.17940616607666016, -0.69717592000961304, 0.22929394245147705, -0.16625148057937622, -0.65858215093612671 },
				{ 0.22499999999999998, -0.099115371704101563, 0.59065818786621094, 0.10559654235839844, -0.28251379728317261, 0.25244772434234619, -0.081940166652202606, -0.92181450128555298 },
				{ 0.26111111111111107, 0.04291534423828125, 0.74410820007324219, -0.23987960815429688, 0.47241884469985962, 0.16327537596225739, 0.051981121301651001, -0.86455744504928589 },
				{ 0.29722222222222217, 0.53885841369628906, 0.38440513610839844, -0.74262523651123047, 0.77523279190063477, 0.24314343929290771, 0.28189262747764587, -0.51032543182373047 },
				{ 0.33333333333333331, 0.86998367309570313, 0.20418167114257813, -0.57867717742919922, 0.61486613750457764, 0.43674552440643311, 0.55018830299377441, -0.35844925045967102 },
			 },

		},
		
		heavy_attack_up = {
			anim_event = "attack_swing_heavy_left_up",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.20,
			anim_time_scale = time_mod * 1.45,
			kind = "sweep",
			range_mod = 1.25,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.35,
				end_time = 0.3,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.5, action="action_one", sub_action = "default_right", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.5, action="action_one", sub_action = "default_right", release_required = "action_one_hold" },
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},

			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.37,
			damage_window_end = 0.48,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_effect = "melee_hit_sword_1h",
			

			additional_critical_strike_chance = 0.1,

			use_precision_sweep = false,

			
			hit_mass_count = NONE,
			

			damage_profile = "medium_slashing_tank_1h_finesse", 
			
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.6, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			baked_sweep = {
				{ 0.33666666666666667, 0.60505104064941406, 0.44842529296875, -0.28126621246337891, 0.16720108687877655, 0.81782472133636475, -0.26434943079948425, 0.48303821682929993 },
				{ 0.36611111111111111, 0.518157958984375, 0.58666610717773438, -0.23417758941650391, 0.070679739117622375, 0.86638462543487549, -0.10860845446586609, 0.48227196931838989 },
				{ 0.39555555555555555, 0.36292839050292969, 0.66138267517089844, -0.17205238342285156, 0.011668930761516094, 0.86751693487167358, 0.14817926287651062, 0.47467997670173645 },
				{ 0.42499999999999999, 0.10574722290039063, 0.70228958129882813, -0.087388992309570313, -0.10528018325567245, 0.76088517904281616, 0.51726508140563965, 0.37736812233924866 },
				{ 0.45444444444444443, -0.073675155639648438, 0.62326431274414063, 0.008697509765625, -0.18427941203117371, 0.63923197984695435, 0.70363909006118774, 0.24963091313838959 },
				{ 0.48388888888888887, -0.27509307861328125, 0.375274658203125, 0.12950801849365234, -0.31124401092529297, 0.41526266932487488, 0.84251308441162109, 0.14441545307636261 },
				{ 0.51333333333333331, -0.32641220092773438, 0.20349311828613281, 0.11846923828125, -0.38541647791862488, 0.24784891307353973, 0.87675315141677856, 0.14604435861110687 },
			 },

		},
		
		light_attack_left = {
			anim_event = "attack_swing_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.35,
			range_mod = 1.2,
			total_time = 1.6,
			kind = "sweep",
			forced_interpolation = 1/2,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.05,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.5, end_time = 1.2, action="action_one", sub_action = "default_right" },
				{ input="action_one_hold", start_time = 0.5, end_time = 1.2, action="action_one", sub_action = "default_right", release_required = "action_one_hold"  },
				{ input="action_one_hold", start_time = 0.55, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},

			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.38,
			damage_window_end = 0.52,
			
			dedicated_target_range = 2.5,
			hit_effect = "melee_hit_sword_1h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "light_slashing_linesman_elf",

			baked_sweep = {
				{ 0.34666666666666668, 0.50588798522949219, 0.44227790832519531, 0.064821243286132813, -0.70661193132400513, -0.2436717301607132, 0.13564927875995636, -0.65032529830932617 },
				{ 0.38111111111111112, 0.42827415466308594, 0.546630859375, 0.063977241516113281, -0.56141197681427002, -0.32174801826477051, 0.14298549294471741, -0.74889922142028809 },
				{ 0.41555555555555557, 0.28738784790039063, 0.66188430786132813, 0.018931388854980469, -0.3220597505569458, -0.38720870018005371, 0.097926169633865356, -0.85834574699401855 },
				{ 0.45000000000000001, -0.0257110595703125, 0.75645065307617188, -0.14697742462158203, 0.20837613940238953, -0.3771020770072937, -0.13209769129753113, -0.89270579814910889 },
				{ 0.48444444444444446, -0.32638168334960938, 0.56093215942382813, -0.30338191986083984, 0.77914583683013916, -0.1579272449016571, -0.35882210731506348, -0.48911908268928528 },
				{ 0.51888888888888896, -0.39288330078125, 0.18406867980957031, -0.5095977783203125, 0.9376533031463623, -0.064665503799915314, -0.33950263261795044, 0.036914963275194168 },
				{ 0.55333333333333334, -0.36404800415039063, 0.02690887451171875, -0.49746417999267578, 0.93064427375793457, -0.04730590432882309, -0.29099929332733154, 0.21675525605678558 },
			 },

		},
		
		light_attack_right = {
			anim_event = "attack_swing_right_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.25,
			range_mod = 1.2,
			total_time = 1.6,
			kind = "sweep",
			forced_interpolation = 1/2,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.05,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.5, end_time = 1.2, action="action_one", sub_action = "default_left" },
				{ input="action_one_hold", start_time = 0.5, end_time = 1.2, action="action_one", sub_action = "default_left", release_required = "action_one_hold"  },
				{ input="action_one", start_time = 0.5, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},

			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.38,
			damage_window_end = 0.52,
			
			dedicated_target_range = 2.5,
			hit_effect = "melee_hit_sword_1h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "light_slashing_linesman_elf",

			baked_sweep = {
				{ 0.34666666666666668, -0.30132293701171875, 0.20656967163085938, 0.063669204711914063, 0.81812077760696411, -0.11393251270055771, 0.35421466827392578, 0.4384402334690094 },
				{ 0.38111111111111112, -0.22779464721679688, 0.38882064819335938, 0.063383102416992188, -0.72816759347915649, 0.24580448865890503, -0.17864701151847839, -0.61435943841934204 },
				{ 0.41555555555555557, -0.098466873168945313, 0.60712242126464844, -0.000926971435546875, -0.35449773073196411, 0.40318277478218079, -0.050632961094379425, -0.84214687347412109 },
				{ 0.45000000000000001, 0.2988433837890625, 0.71535110473632813, -0.26253700256347656, 0.41801649332046509, 0.36193022131919861, 0.29326990246772766, -0.77991127967834473 },
				{ 0.48444444444444446, 0.73233604431152344, 0.43740272521972656, -0.49660301208496094, 0.69286477565765381, 0.27234697341918945, 0.48599839210510254, -0.45778939127922058 },
				{ 0.51888888888888896, 0.85688400268554688, 0.17298698425292969, -0.60815620422363281, 0.62745815515518188, 0.44646391272544861, 0.53177493810653687, -0.35239416360855103 },
				{ 0.55333333333333334, 0.76515769958496094, -0.039117813110351563, -0.65228366851806641, 0.81676101684570313, 0.36168897151947021, 0.41153943538665771, -0.18088075518608093 },
			 },

		},
		
		light_attack_last = {
			anim_event = "attack_swing_stab",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.35,
			total_time = 1.6,
			range_mod = 1.2, 
			kind = "sweep",
			width_mod = 25,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.8,
				end_time = 0.1,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.1,
				
				external_multiplier = 1.35,
				end_time = 0.4,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, end_time = 1.2, action="action_one", sub_action = "default" },
				{ input="action_one_hold", start_time = 0.65, end_time = 1.2, action="action_one", sub_action = "default", release_required = "action_one_hold"  },
				{ input="action_one", start_time = 0.65, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},

			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.27,
			damage_window_end = 0.45,
			
			dedicated_target_range = 2.5,
			hit_effect = "melee_hit_sword_1h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "stab_hit",
			no_damage_impact_sound_event = "stab_hit_armour",
			
			

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "light_slashing_smiter_stab_swords",
			
			aim_assist_ramp_multiplier = 0.6, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			baked_sweep = {
				{ 0.23666666666666669, 0.4553375244140625, -0.36848831176757813, 0.00365447998046875, 0.28627499938011169, 0.64069831371307373, 0.54695481061935425, -0.45650053024291992 },
				{ 0.27777777777777779, 0.156829833984375, 0.51676559448242188, -0.0047407150268554688, 0.31344720721244812, 0.58989953994750977, 0.57995134592056274, -0.4662894606590271 },
				{ 0.31888888888888889, 0.1145172119140625, 0.6026611328125, -0.041363716125488281, 0.30569949746131897, 0.61458808183670044, 0.58143132925033569, -0.43676874041557312 },
				{ 0.35999999999999999, 0.12154579162597656, 0.57944679260253906, -0.042628288269042969, 0.30651271343231201, 0.61773693561553955, 0.5784270167350769, -0.43574455380439758 },
				{ 0.40111111111111108, 0.12046051025390625, 0.58279800415039063, -0.041586875915527344, 0.30819723010063171, 0.61678832769393921, 0.57902473211288452, -0.43510580062866211 },
				{ 0.44222222222222218, 0.11405754089355469, 0.58512496948242188, -0.040700912475585938, 0.30549055337905884, 0.61671680212020874, 0.57914459705352783, -0.43695247173309326 },
				{ 0.48333333333333334, 0.11408233642578125, 0.58448028564453125, -0.046351432800292969, 0.30542939901351929, 0.6160895824432373, 0.58026891946792603, -0.43638810515403748 },
			 },

		},
		
		light_attack_bopp = {
			anim_event = "attack_swing_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.45,
			total_time = 2.1,
			kind = "sweep",
			range_mod = 1.2,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.05,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.55, end_time = 1.2, action="action_one", sub_action = "default_right", release_required = "action_two_hold"  },
				{ input="action_one", start_time = 0.85, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.55, action="action_two", sub_action = "default" },
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},

			},
			damage_window_start = 0.38,
			damage_window_end = 0.5,
			
			dedicated_target_range = 2.5,
			hit_effect = "melee_hit_sword_1h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "light_slashing_linesman_elf",

			baked_sweep = {
				{ 0.34666666666666668, 0.49793624877929688, 0.50052833557128906, 0.018489837646484375, -0.38468441367149353, -0.53214401006698608, 0.3524048924446106, -0.66682195663452148 },
				{ 0.37777777777777777, 0.42641258239746094, 0.55786705017089844, 0.016463279724121094, -0.32481276988983154, -0.56709057092666626, 0.29760158061981201, -0.69594419002532959 },
				{ 0.40888888888888891, 0.28052520751953125, 0.64037895202636719, -0.0013265609741210938, -0.16875989735126495, -0.61701172590255737, 0.15781056880950928, -0.75227153301239014 },
				{ 0.44, 0.038537979125976563, 0.71166610717773438, -0.045476913452148438, 0.14948996901512146, -0.60781353712081909, -0.12879861891269684, -0.7691725492477417 },
				{ 0.47111111111111109, -0.31887435913085938, 0.55744171142578125, -0.16222667694091797, -0.56504714488983154, 0.32530981302261353, 0.57673484086990356, 0.49221166968345642 },
				{ 0.50222222222222224, -0.40589523315429688, 0.41549873352050781, -0.24257755279541016, -0.66303801536560059, 0.15885120630264282, 0.66882032155990601, 0.29635515809059143 },
				{ 0.53333333333333333, -0.43575096130371094, 0.29512977600097656, -0.3425750732421875, -0.61300700902938843, 0.039156798273324966, 0.74460828304290771, 0.26124265789985657 },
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
				{ input="action_two_hold", start_time = 0.3, action="action_two", sub_action = "default", send_buffer = true},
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
weapon_template.display_unit = "units/weapons/weapon_display/display_1h_swords_wood_elf"
weapon_template.wield_anim = "to_1h_sword"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/1h_sword"
weapon_template.buff_type = "MELEE_1H"
weapon_template.weapon_type = "SWORD_1H"
weapon_template.max_fatigue_points = 6
weapon_template.dodge_count = 100
weapon_template.block_angle = 90
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.5
weapon_template.outer_block_fatigue_point_multiplier = 1.5
weapon_template.buffs = {

	change_dodge_distance = { external_optional_multiplier = 1.35 }, 

	change_dodge_speed = { external_optional_multiplier = 1.35 }, 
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
	base_multiplier = 0.025,
	no_aim_input_multiplier = 0,
	max_range = 5,
	effective_max_range = 3,
	
	target_node = "j_neck",
	breed_scalars = {
		skaven_storm_vermin = 0.25,
		skaven_slave = 1,  
		skaven_clan_rat = 1,
	},
}

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	1,
		[DamageTypes.CLEAVE] = 			3,
		[DamageTypes.SPEED] = 			4,
		[DamageTypes.STAGGER] = 		1,
		[DamageTypes.DAMAGE] = 			3,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	5,
		[DamageTypes.CLEAVE] = 			1,
		[DamageTypes.SPEED] = 			3,
		[DamageTypes.STAGGER] = 		4,
		[DamageTypes.DAMAGE] = 			4,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_fast_attacks",
	"weapon_keyword_wide_sweeps",
	"weapon_keyword_versatile",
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







weapon_template.wwise_dep_right_hand = { "wwise/one_handed_swords" }

return { ["we_one_hand_sword_template_1"] = weapon_template }
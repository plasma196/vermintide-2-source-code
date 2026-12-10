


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
			attack_hold_input = "action_one_hold",
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.2,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.35, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.5, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_left"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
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
				
				external_multiplier = 0.2,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.35, action="action_one", sub_action = "light_attack_right"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_right"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.5, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_right"},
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
				
				external_multiplier = 0.2,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.35, action="action_one", sub_action = "light_attack_left_up"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.5, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_left"},
			},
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
			range_mod = 1.30,
			width_mod = 30,
			sweep_z_offset = 0.10,
			weapon_up_offset_mod = 0.25,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.4,
				end_time = 0.2,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, action="action_one", sub_action = "default", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.7, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			critical_strike = {
			},
			
			
			damage_window_start = 0.35,
			damage_window_end = 0.5,
			push_radius = 3.0,
			hit_effect = "melee_hit_hammers_2h",
			first_person_hit_anim = "hit_right_shake",
			hit_stop_anim = "attack_hit",
			
			dedicated_target_range = 3.0,

			additional_critical_strike_chance = 0.0,
			
			use_precision_sweep = false,
			
			hit_mass_count = TANK_HIT_MASS_COUNT,
			slide_armour_hit = true,
			
			damage_profile = "heavy_blunt_tank",
			
			
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			charge_value = "heavy_attack",

			baked_sweep = {
				{ 0.31666666666666665, 0.17092704772949219, 0.48630619049072266, -0.032733678817749023, -0.16140551865100861, 0.79901105165481567, -0.062380660325288773, -0.57588046789169312 },
				{ 0.35277777777777775, 0.25467300415039063, 0.44964075088500977, -0.026308387517929077, -0.029036877676844597, 0.78926670551300049, 0.074811726808547974, -0.60878413915634155 },
				{ 0.3888888888888889, 0.28462982177734375, 0.44634246826171875, -0.043711274862289429, 0.094090014696121216, 0.75940132141113281, 0.18413509428501129, -0.61688816547393799 },
				{ 0.42499999999999999, 0.29872608184814453, 0.46078586578369141, -0.12863659858703613, 0.44291794300079346, 0.50280296802520752, 0.5246778130531311, -0.52509641647338867 },
				{ 0.46111111111111114, 0.33310317993164063, 0.281646728515625, -0.14055129885673523, 0.58327716588973999, 0.30630871653556824, 0.66892755031585693, -0.34423628449440002 },
				{ 0.49722222222222223, 0.27718162536621094, 0.10568857192993164, -0.14002716541290283, 0.61942416429519653, 0.25169652700424194, 0.71126949787139893, -0.21692927181720734 },
				{ 0.53333333333333333, 0.27276325225830078, -0.0037865638732910156, -0.21192046999931335, 0.621498703956604, 0.18558007478713989, 0.75861269235610962, -0.061694536358118057 },
			 }, 			
		},
		
		heavy_attack_left = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			
			kind = "sweep",
			range_mod = 1.30,
			width_mod = 30,
			sweep_z_offset = 0.05,
			weapon_up_offset_mod = 0.25,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.4,
				end_time = 0.2,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.7, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			
			damage_window_start = 0.3,
			damage_window_end = 0.5,
			push_radius = 3.0,
			hit_effect = "melee_hit_hammers_2h",
			first_person_hit_anim = "hit_left_shake",
			hit_stop_anim = "attack_hit",
			
			dedicated_target_range = 3.0,

			additional_critical_strike_chance = 0.0,
			
			use_precision_sweep = false,
			
			hit_mass_count = TANK_HIT_MASS_COUNT,
			slide_armour_hit = true,
			
			damage_profile = "heavy_blunt_tank",
			
			
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			charge_value = "heavy_attack",

			baked_sweep = {
				{ 0.26666666666666666, 0.24632453918457031, 0.50993967056274414, -0.22120010852813721, -0.33803904056549072, -0.65596073865890503, 0.33311039209365845, -0.58692651987075806 },
				{ 0.31111111111111112, 0.14714527130126953, 0.55921602249145508, -0.21291455626487732, -0.18423967063426971, -0.72219371795654297, 0.3148922324180603, -0.58765208721160889 },
				{ 0.35555555555555557, -0.067141532897949219, 0.58095502853393555, -0.12149298191070557, 0.010464775376021862, -0.76821225881576538, -0.0025831200182437897, -0.64010453224182129 },
				{ 0.40000000000000002, -0.15618419647216797, 0.28697013854980469, -0.10684216022491455, 0.37500038743019104, -0.61119860410690308, -0.46415409445762634, -0.51997309923171997 },
				{ 0.44444444444444442, -0.26481151580810547, 0.15573596954345703, -0.13986477255821228, -0.53769379854202271, 0.43052732944488525, 0.59289121627807617, 0.41714712977409363 },
				{ 0.48888888888888893, -0.040043830871582031, 0.17995882034301758, -0.25946220755577087, -0.66273015737533569, 0.067130729556083679, 0.74534696340560913, -0.027205757796764374 },
				{ 0.53333333333333333, -0.10624122619628906, 0.24975347518920898, -0.34973824024200439, -0.62887096405029297, -0.14366351068019867, 0.71404677629470825, -0.27206495404243469 },
			 },			
		},
		
		light_attack_left = {
			uninterruptible = true,
			anim_event = "attack_swing_down_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.0,
			total_time = 2.5,
			kind = "sweep",
			range_mod = 1.3,
			width_mod = 30,
			weapon_up_offset_mod = 0.25,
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
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.5,
				
				external_multiplier = 0.4,
				end_time = 0.8,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.7, end_time = 1.8, action="action_one", sub_action = "default_left" },
				{ input="action_one", start_time = 1.8, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.7, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, end_time = 0.3, action="action_wield", sub_action = "default"},
				{ input="action_wield", start_time = 0.75, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.30,
			damage_window_end = 0.45,
			
			dedicated_target_range = 2.85,
			hit_stop_anim = "attack_hit",
			hit_effect = "melee_hit_hammers_2h",
			
			
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			charge_value = "light_attack",

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			
			damage_profile = "medium_blunt_smiter_2h_hammer",
			
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 

			baked_sweep = {
				{ 0.26666666666666666, 0.20237255096435547, 0.56032180786132813, 0.11222600936889648, -0.68170100450515747, -0.14866156876087189, 0.17322807013988495, -0.69510829448699951 },
				{ 0.30277777777777776, 0.17929172515869141, 0.60631942749023438, 0.052940964698791504, -0.63387370109558105, -0.11731203645467758, 0.15870550274848938, -0.74783331155776978 },
				{ 0.33888888888888891, 0.12103462219238281, 0.71728134155273438, -0.08708500862121582, -0.5115281343460083, -0.094659022986888885, 0.13992239534854889, -0.84249651432037354 },
				{ 0.375, 0.014052391052246094, 0.65793275833129883, -0.354146808385849, -0.15727265179157257, -0.098381847143173218, 0.076806232333183289, -0.97963619232177734 },
				{ 0.41111111111111109, -0.047560691833496094, 0.33458375930786133, -0.41678500175476074, 0.45877411961555481, -0.09547106921672821, -0.05725870281457901, -0.88155150413513184 },
				{ 0.44722222222222224, -0.060316085815429688, 0.23159599304199219, -0.29848837852478027, 0.79065078496932983, -0.088467366993427277, -0.13302935659885406, -0.59105676412582397 },
				{ 0.48333333333333334, -0.15718269348144531, 0.069323539733886719, -0.28277730941772461, 0.9427151083946228, -0.066312834620475769, -0.18321868777275085, -0.27077987790107727 },
			 },			
		},
		
		light_attack_left_up = {
			uninterruptible = true,
			anim_event = "attack_swing_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.0,
			total_time = 2.5,
			kind = "sweep",
			range_mod = 1.35,
			width_mod = 30,
			
			weapon_up_offset_mod = 0.25,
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
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.5,
				
				external_multiplier = 0.4,
				end_time = 0.8,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.75, end_time = 1.8, action="action_one", sub_action = "default" },
				{ input="action_one", start_time = 1.8, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.7, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, end_time = 0.3, action="action_wield", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.30,
			damage_window_end = 0.45,
			
			dedicated_target_range = 2,
			hit_stop_anim = "attack_hit",
			hit_effect = "melee_hit_hammers_2h",
			
			
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			charge_value = "light_attack",
			
			additional_critical_strike_chance = 0.0,

			
			
			damage_profile = "medium_blunt_smiter_2h_hammer_upper",
			
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 

			baked_sweep = {
				{ 0.26666666666666666, 0.33017539978027344, 0.60350990295410156, -0.18671870231628418, -0.41830933094024658, -0.59443366527557373, 0.33829110860824585, -0.59768325090408325 },
				{ 0.30277777777777776, 0.16647148132324219, 0.62214279174804688, -0.18270739912986755, -0.30762407183647156, -0.64596068859100342, 0.23976196348667145, -0.65621370077133179 },
				{ 0.33888888888888891, -0.030353546142578125, 0.56069040298461914, -0.18068838119506836, -0.12818722426891327, -0.68479204177856445, 0.058984912931919098, -0.7149466872215271 },
				{ 0.375, -0.12763690948486328, 0.29992771148681641, -0.16400560736656189, 0.22139094769954681, -0.6377522349357605, -0.34283974766731262, -0.65323746204376221 },
				{ 0.41111111111111109, -0.035676002502441406, 0.13621091842651367, -0.15742349624633789, -0.57676297426223755, 0.30452007055282593, 0.69556689262390137, 0.30132836103439331 },
				{ 0.44722222222222224, -0.067019462585449219, 0.11165809631347656, -0.16259178519248962, -0.60757488012313843, 0.20106782019138336, 0.72810477018356323, 0.24553604423999786 },
				{ 0.48333333333333334, -0.11242198944091797, 0.061723709106445313, -0.17482027411460876, -0.61339062452316284, 0.17440442740917206, 0.72430562973022461, 0.26213815808296204 },
			 },			
		},
		light_attack_push_left_up = {
			uninterruptible = true,
			anim_event = "attack_swing_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.0,
			total_time = 2.5,
			kind = "sweep",
			range_mod = 1.4,
			width_mod = 30,
			sweep_z_offset = 0.20,
			weapon_up_offset_mod = 0.35,
			
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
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
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.5,
				
				external_multiplier = 0.4,
				end_time = 0.8,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.55, end_time = 1.8, action="action_one", sub_action = "default_left" },
				{ input="action_one", start_time = 1.8, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.7, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_wield", start_time = 0.0, end_time = 0.3, action="action_wield", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.33,
			damage_window_end = 0.42,
			
			dedicated_target_range = 2,
			hit_stop_anim = "attack_hit",
			hit_effect = "melee_hit_hammers_2h",
			
			
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			charge_value = "light_attack",

			additional_critical_strike_chance = 0.0,

			
			
			damage_profile = "heavy_blunt_tank_light",
			
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 

			baked_sweep = {
				{ 0.29666666666666669, 0.23394393920898438, 0.68453121185302734, -0.072163939476013184, -0.49214357137680054, -0.37947490811347961, 0.2545698881149292, -0.74093705415725708 },
				{ 0.32277777777777777, 0.11302280426025391, 0.70998525619506836, -0.14994475245475769, -0.38318902254104614, -0.40756496787071228, 0.19736011326313019, -0.8050503134727478 },
				{ 0.34888888888888892, -0.04795074462890625, 0.66155052185058594, -0.27977821230888367, -0.1315607875585556, -0.42016643285751343, 0.094079494476318359, -0.89291709661483765 },
				{ 0.375, -0.12812423706054688, 0.30997753143310547, -0.33122214674949646, 0.41877567768096924, -0.33501839637756348, -0.24916934967041016, -0.80641442537307739 },
				{ 0.40111111111111108, -0.029668807983398438, 0.2074885368347168, -0.2256215512752533, 0.74538040161132813, -0.12656392157077789, -0.50302582979202271, -0.41875383257865906 },
				{ 0.42722222222222217, -0.055401802062988281, 0.20357990264892578, -0.2280864417552948, 0.78551161289215088, -0.069399841129779816, -0.54460388422012329, -0.28559029102325439 },
				{ 0.45333333333333331, -0.10649967193603516, 0.13132476806640625, -0.25223276019096375, 0.78835475444793701, -0.066287308931350708, -0.54497236013412476, -0.27768310904502869 },
			 },			
		},
		light_attack_right = {
			uninterruptible = true,
			anim_event = "attack_swing_down_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.0,
			total_time = 2.5,
			kind = "sweep",
			range_mod = 1.3,
			width_mod = 30,
			weapon_up_offset_mod = 0.25,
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
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.5,
				
				external_multiplier = 0.4,
				end_time = 0.8,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.7, end_time = 1.8, action="action_one", sub_action = "default_right" },
				{ input="action_one", start_time = 1.8, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.7, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, end_time = 0.3, action="action_wield", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.35,
			damage_window_end = 0.53,
			
			dedicated_target_range = 2.85,
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_2h",
			charge_value = "light_attack",

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			
			damage_profile = "medium_blunt_smiter_2h_hammer",
			
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 

			baked_sweep = {
				{ 0.31666666666666665, -0.16833019256591797, 0.42822265625, 0.11111271381378174, -0.64546209573745728, -0.028911644592881203, 0.072563417255878448, -0.75978773832321167 },
				{ 0.35777777777777775, -0.081151008605957031, 0.5282435417175293, 0.042432188987731934, -0.56186997890472412, 0.17692996561527252, -0.037638187408447266, -0.80720585584640503 },
				{ 0.3988888888888889, 0.021941184997558594, 0.5947108268737793, -0.061462879180908203, -0.40812879800796509, 0.31547647714614868, -0.093523234128952026, -0.85156261920928955 },
				{ 0.44, 0.13139438629150391, 0.48545122146606445, -0.28419956564903259, -0.013836435042321682, 0.27946287393569946, 0.050949100404977798, -0.95870393514633179 },
				{ 0.48111111111111116, 0.079174041748046875, 0.099481105804443359, -0.25736904144287109, 0.81410938501358032, 0.099023520946502686, 0.22958073019981384, -0.52413070201873779 },
				{ 0.52222222222222225, 0.15752792358398438, -0.077540874481201172, -0.38698816299438477, 0.90432262420654297, 0.040031787008047104, 0.22043389081954956, -0.36332753300666809 },
				{ 0.56333333333333335, 0.22932910919189453, -0.22971820831298828, -0.51995253562927246, 0.88923287391662598, 0.015479480847716331, 0.17416833341121674, -0.42271822690963745 },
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
				{ input="action_one_hold", start_time = 0.35, end_time = 0.8, action="action_one", sub_action = "light_attack_push_left_up", doubleclick_window = 0.0, hold_required = {"action_two_hold","action_one_hold"} },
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
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			chain_condition_func = function( attacker_unit, input_extension )
				local status_extension = ScriptUnit.extension( attacker_unit, "status_system" )

				return not status_extension:fatigued()
			end,
			
			damage_profile_inner = "medium_push",
			damage_profile_outer = "light_push",
			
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
				
				external_multiplier = 0.6,
				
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
weapon_template.display_unit = "units/weapons/weapon_display/display_2h_hammers"
weapon_template.wield_anim = "to_2h_hammer"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/2h_hammer"
weapon_template.buff_type = "MELEE_2H"
weapon_template.weapon_type = "MACE_2H"
weapon_template.max_fatigue_points = 6
weapon_template.dodge_count = 2
weapon_template.block_angle = 90
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.5
weapon_template.outer_block_fatigue_point_multiplier = 2.0
weapon_template.sound_event_block_within_arc = "weapon_foley_blunt_2h_block_wood"
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.00 },
	change_dodge_speed = { external_optional_multiplier = 1.00 },
}


weapon_template.attack_meta_data = {
	tap_attack = {
		max_range = 2.75,
		arc = 0,
	},
	hold_attack = {
		max_range = 3.00,
		arc = 2,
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
		[DamageTypes.CLEAVE] = 			1,
		[DamageTypes.SPEED] = 			2,
		[DamageTypes.STAGGER] = 		5,
		[DamageTypes.DAMAGE] = 			5,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	3,
		[DamageTypes.CLEAVE] = 			7,
		[DamageTypes.SPEED] = 			1,
		[DamageTypes.STAGGER] = 		6,
		[DamageTypes.DAMAGE] = 			2,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_wide_sweeps",
	"weapon_keyword_crowd_control",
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


weapon_template.wwise_dep_right_hand = { "wwise/two_handed_hammers" }






return { ["two_handed_hammers_template_1"] = table.clone(weapon_template) }
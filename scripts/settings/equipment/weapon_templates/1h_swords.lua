


local push_radius = 2
local time_mod = 0.85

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
				
				external_multiplier = 0.75,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.55, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.85, action="action_one", sub_action = "heavy_attack_left"},
			},
			aim_assist_ramp_multiplier = 0.1, 
			aim_assist_max_ramp_multiplier = 0.3, 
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
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.75,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right"},
				{ input="action_one_release", start_time = 0.55, action="action_one", sub_action = "heavy_attack_right"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.85, action="action_one", sub_action = "heavy_attack_right"},
			},
			aim_assist_ramp_multiplier = 0.1, 
			aim_assist_max_ramp_multiplier = 0.3, 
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
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.75,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.35, action="action_one", sub_action = "light_attack_last"},
				{ input="action_one_release", start_time = 0.65, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.85, action="action_one", sub_action = "heavy_attack_left"},
			},
			aim_assist_ramp_multiplier = 0.1, 
			aim_assist_max_ramp_multiplier = 0.3, 
			aim_assist_ramp_decay_delay = 0.1, 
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
			range_mod = 1.25,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.25,
				end_time = 0.25,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.5, end_time = 1.05, action="action_one", sub_action = "default_right", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.5, end_time = 1.05, action="action_one", sub_action = "default_right", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.05, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},

			},
			chain_condition_func = function( attacker_unit, input_extension )
				input_extension:reset_release_input()
				return true
			end,
			damage_window_start = 0.15,
			damage_window_end = 0.3,
			
			dedicated_target_range = 2,
			hit_effect = "melee_hit_sword_1h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_mass_count = TANK_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "medium_slashing_tank_1h_finesse",

			baked_sweep = {
				{ 0.11666666666666667, 0.36483955383300781, 0.34083938598632813, -0.08428192138671875, -0.29394671320915222, -0.56690317392349243, 0.095434725284576416, -0.76361536979675293 },
				{ 0.15277777777777779, 0.31611919403076172, 0.48991966247558594, -0.11098527908325195, -0.12825623154640198, -0.61236202716827393, -0.023620005697011948, -0.7797468900680542 },
				{ 0.18888888888888888, 0.11617136001586914, 0.7000885009765625, -0.15999460220336914, 0.16052234172821045, -0.62282657623291016, -0.27159512042999268, -0.71593004465103149 },
				{ 0.22499999999999998, -0.15909624099731445, 0.66859626770019531, -0.14235925674438477, -0.5006442666053772, 0.44516289234161377, 0.58836591243743896, 0.45278134942054749 },
				{ 0.26111111111111107, -0.39591836929321289, 0.475067138671875, -0.15259647369384766, -0.63864398002624512, 0.2562183141708374, 0.66260772943496704, 0.29569768905639648 },
				{ 0.29722222222222217, -0.49923419952392578, 0.31254005432128906, -0.20154094696044922, 0.71318143606185913, -0.10256817936897278, -0.67100954055786133, -0.17492347955703735 },
				{ 0.33333333333333331, -0.51538324356079102, 0.18102455139160156, -0.26951122283935547, 0.76172757148742676, 0.039794337004423141, -0.64236170053482056, -0.074559055268764496 },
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
			range_mod = 1.25,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.25,
				end_time = 0.25,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.5, end_time = 1.05, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.5, end_time = 1.05, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.05, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},

			},
			chain_condition_func = function( attacker_unit, input_extension )
				input_extension:reset_release_input()
				return true
			end,
			damage_window_start = 0.15,
			damage_window_end = 0.3,
			
			dedicated_target_range = 2.5,
			hit_effect = "melee_hit_sword_1h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_mass_count = TANK_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "medium_slashing_tank_1h_finesse",

			baked_sweep = {
				{ 0.11666666666666667, -0.29823207855224609, 0.2641448974609375, -0.14463043212890625, -0.28428587317466736, 0.41760286688804626, -0.45669013261795044, -0.73227286338806152 },
				{ 0.15277777777777779, -0.25069189071655273, 0.38628768920898438, -0.14232921600341797, -0.22304001450538635, 0.52175319194793701, -0.3133014440536499, -0.76149129867553711 },
				{ 0.18888888888888888, -0.12119245529174805, 0.59253120422363281, -0.13589620590209961, -0.013206725008785725, 0.66128343343734741, 0.058064345270395279, -0.74776893854141235 },
				{ 0.22499999999999998, 0.14280557632446289, 0.68646430969238281, -0.11867046356201172, 0.33401882648468018, 0.5835537314414978, 0.49374344944953918, -0.55146521329879761 },
				{ 0.26111111111111107, 0.32216978073120117, 0.64309310913085938, -0.13041067123413086, 0.49597242474555969, 0.42955663800239563, 0.62377506494522095, -0.42473185062408447 },
				{ 0.29722222222222217, 0.54568719863891602, 0.50146675109863281, -0.17837095260620117, 0.59984993934631348, 0.29825443029403687, 0.64812564849853516, -0.36215692758560181 },
				{ 0.33333333333333331, 0.70760369300842285, 0.24330902099609375, -0.20309543609619141, 0.64186328649520874, 0.22751002013683319, 0.61955130100250244, -0.39039337635040283 },
			 },
		},
		
		light_attack_left = {
			anim_event = "attack_swing_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.25,
			total_time = 2.1,
			kind = "sweep",
			range_mod = 1.2,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				

				external_multiplier = 0.95, 
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.48, end_time = 1.2, action="action_one", sub_action = "default_right" },
				{ input="action_one", start_time = 0.85, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},

			},
			damage_window_start = 0.38,
			damage_window_end = 0.5,
			
			dedicated_target_range = 2.5,
			hit_effect = "melee_hit_sword_1h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "light_slashing_linesman_finesse",


			baked_sweep = {
				{ 0.34666666666666668, 0.51144170761108398, 0.43450927734375, 0.064851760864257813, -0.71625357866287231, -0.2375052273273468, 0.13601985573768616, -0.64192730188369751 },
				{ 0.37777777777777777, 0.4513096809387207, 0.51941871643066406, 0.065521717071533203, -0.60270595550537109, -0.30355587601661682, 0.1429864913225174, -0.72398495674133301 },
				{ 0.40888888888888891, 0.35825061798095703, 0.61196136474609375, 0.048629283905029297, -0.44276285171508789, -0.3621610701084137, 0.12853772938251495, -0.81011015176773071 },
				{ 0.44, 0.078132152557373047, 0.75006103515625, -0.092747211456298828, 0.034701984375715256, -0.39857611060142517, -0.050287723541259766, -0.91509783267974854 },
				{ 0.47111111111111109, -0.21965742111206055, 0.67933464050292969, -0.24068021774291992, 0.56541192531585693, -0.27219864726066589, -0.28567308187484741, -0.72429835796356201 },
				{ 0.50222222222222224, -0.38144540786743164, 0.41263389587402344, -0.39858818054199219, 0.8824884295463562, -0.1025930643081665, -0.36884301900863647, -0.27320995926856995 },
				{ 0.53333333333333333, -0.37977838516235352, 0.091526031494140625, -0.50764894485473633, 0.93748819828033447, -0.05285981297492981, -0.31170442700386047, 0.14547225832939148 },
			 },

		},
		
		light_attack_right = {
			anim_event = "attack_swing_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.3,
			total_time = 2.1,
			kind = "sweep",
			range_mod = 1.2,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				

				external_multiplier = 0.95, 
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.5, end_time = 1.2, action="action_one", sub_action = "default_left" },
				{ input="action_one", start_time = 0.85, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},

			},
			damage_window_start = 0.38,
			damage_window_end = 0.5,
			
			dedicated_target_range = 2.5,
			hit_effect = "melee_hit_sword_1h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "light_slashing_linesman_finesse",

			baked_sweep = {
				{ 0.34666666666666668, -0.2943267822265625, 0.6125030517578125, -0.09795379638671875, -0.37085556983947754, 0.63180935382843018, -0.13420349359512329, -0.66728740930557251 },
				{ 0.37777777777777777, -0.14261770248413086, 0.68890380859375, -0.10671520233154297, -0.19007164239883423, 0.6863868236541748, 0.011293779127299786, -0.70186775922775269 },
				{ 0.40888888888888891, 0.078723430633544922, 0.69324874877929688, -0.12723970413208008, 0.11975399404764175, 0.66372042894363403, 0.31221416592597961, -0.66907137632369995 },
				{ 0.44, 0.40059852600097656, 0.58835983276367188, -0.13680887222290039, 0.45062544941902161, 0.44216069579124451, 0.6173749566078186, -0.4693388044834137 },
				{ 0.47111111111111109, 0.5653223991394043, 0.450836181640625, -0.14811325073242188, 0.5648464560508728, 0.32316365838050842, 0.69881081581115723, -0.29694655537605286 },
				{ 0.50222222222222224, 0.67206811904907227, 0.30266952514648438, -0.1696014404296875, 0.61301201581954956, 0.29641494154930115, 0.72304868698120117, -0.11642627418041229 },
				{ 0.53333333333333333, 0.73374104499816895, 0.12903976440429688, -0.19726800918579102, 0.64887171983718872, 0.24066811800003052, 0.72174215316772461, -0.011515703052282333 },
			 },

		},
		
		light_attack_last = {
			anim_event = "attack_swing_down",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.15,
			total_time = 2.1,
			kind = "sweep",
			range_mod = 1.2,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				

				external_multiplier = 0.85, 
				end_time = 0.2,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.2,
				
				external_multiplier = 1.7,
				end_time = 0.4,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.4,
				
				external_multiplier = 0.7,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, action="action_one", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.6, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},

			},
			damage_window_start = 0.38,
			damage_window_end = 0.47,
			
			dedicated_target_range = 2.5,
			hit_effect = "melee_hit_sword_1h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			

			damage_profile = "sword_1h_light_smiter_vertical", 
			
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.7, 
			aim_assist_ramp_decay_delay = 0.0, 


			baked_sweep = {
				{ 0.34666666666666668, 0.22458600997924805, 0.19822120666503906, 0.32592344284057617, -0.68576282262802124, -0.087580189108848572, 0.041311111301183701, -0.72135466337203979 },
				{ 0.37277777777777776, 0.20093774795532227, 0.33371734619140625, 0.30137157440185547, -0.58333057165145874, -0.10599827021360397, 0.0061878873966634274, -0.80526489019393921 },
				{ 0.3988888888888889, 0.17713594436645508, 0.42899131774902344, 0.27011346817016602, -0.48434484004974365, -0.10985085368156433, -0.018101675435900688, -0.86776447296142578 },
				{ 0.42499999999999999, 0.12107229232788086, 0.59916305541992188, 0.13934659957885742, -0.18755520880222321, -0.10446847975254059, -0.044071473181247711, -0.97568804025650024 },
				{ 0.45111111111111107, 0.032177448272705078, 0.74471664428710938, -0.1747441291809082, 0.45921188592910767, -0.044300548732280731, -0.033192232251167297, -0.88660037517547607 },
				{ 0.47722222222222221, -0.073963165283203125, 0.63595771789550781, -0.55430459976196289, 0.84966123104095459, -0.010238771326839924, -0.1143631711602211, -0.51467680931091309 },
				{ 0.5033333333333333, -0.092543125152587891, 0.41872978210449219, -0.71313953399658203, 0.96088588237762451, -0.021566079929471016, -0.15341436862945557, -0.22955891489982605 },
			 },

		},
		
		light_attack_bopp = {
			anim_event = "attack_swing_right_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.3,
			total_time = 2.1,
			kind = "sweep",
			range_mod = 1.2,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.1,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {

				{ input="action_one", start_time = 0.5, end_time = 1.2, action="action_one", sub_action = "default_left", release_required = "action_two_hold"  }, 

				{ input="action_two_hold", start_time = 0.45, action="action_two", sub_action = "default"}, 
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
			
			damage_profile = "medium_slashing_linesman_finesse",

			baked_sweep = {
				{ 0.34666666666666668, -0.30330705642700195, 0.20141792297363281, 0.063005924224853516, 0.81807041168212891, -0.11125790327787399, 0.36138352751731873, 0.43334099650382996 },
				{ 0.37777777777777777, -0.25049543380737305, 0.33825302124023438, 0.066704750061035156, -0.76910513639450073, 0.2066810131072998, -0.21304690837860107, -0.5660133957862854 },
				{ 0.40888888888888891, -0.11654996871948242, 0.58758354187011719, 0.010648727416992188, -0.40846070647239685, 0.39346051216125488, -0.067980863153934479, -0.82080888748168945 },
				{ 0.44, 0.11539506912231445, 0.72025489807128906, -0.1493372917175293, 0.10612425953149796, 0.40707278251647949, 0.1518220454454422, -0.89441573619842529 },
				{ 0.47111111111111109, 0.58551740646362305, 0.5693359375, -0.41995143890380859, 0.7064698338508606, 0.2207682728767395, 0.41435337066650391, -0.52959692478179932 },
				{ 0.50222222222222224, 0.84613132476806641, 0.25168609619140625, -0.57491350173950195, 0.6049761176109314, 0.43018674850463867, 0.54115664958953857, -0.39508578181266785 },
				{ 0.53333333333333333, 0.8295891284942627, 0.06433868408203125, -0.63844490051269531, 0.7102510929107666, 0.42535734176635742, 0.48865634202957153, -0.27537176012992859 },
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
			
			chain_condition_func = function( attacker_unit, input_extension )
				local status_extension = ScriptUnit.extension( attacker_unit, "status_system" )

				return not status_extension:fatigued()
			end,
			
			damage_profile_inner = "medium_push",
			damage_profile_outer = "light_push",
			
			fatigue_cost = "action_stun_push",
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
weapon_template.display_unit = "units/weapons/weapon_display/display_1h_swords"
weapon_template.wield_anim = "to_1h_sword"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/1h_sword"
weapon_template.buff_type = "MELEE_1H"
weapon_template.weapon_type = "SWORD_1H"
weapon_template.max_fatigue_points = 8

weapon_template.dodge_count = 6 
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
		arc = 2,
	},
	hold_attack = {
		arc = 2,
	}
}

weapon_template.aim_assist_settings = {
	base_multiplier = 0.025,
	no_aim_input_multiplier = 0,
	max_range = 5,
	effective_max_range = 3,
	
	breed_scalars = {
		skaven_storm_vermin = 0.25,
		skaven_slave = 1,  
		skaven_clan_rat = 1,
	},
}

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	2,
		[DamageTypes.CLEAVE] = 			4,
		[DamageTypes.SPEED] = 			4,
		[DamageTypes.STAGGER] = 		1,
		[DamageTypes.DAMAGE] = 			2,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	2,
		[DamageTypes.CLEAVE] = 			5,
		[DamageTypes.SPEED] = 			2,
		[DamageTypes.STAGGER] = 		2,
		[DamageTypes.DAMAGE] = 			3,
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

return { ["one_handed_swords_template_1"] = weapon_template }
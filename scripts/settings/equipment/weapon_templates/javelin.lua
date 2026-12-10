


local ALERT_SOUND_RANGE_FIRE = 4
local ALERT_SOUND_RANGE_HIT = 2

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
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.3,
				end_time = 0.25,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.25,
				
				external_multiplier = 0.7,
				end_time = 0.5,
				},
			},


			allowed_chain_actions = {
				{ input = "weapon_reload", start_time = 0.35, action = "weapon_reload", sub_action = "default" },
				{ input = "action_wield", start_time = 0.6, action = "action_wield", sub_action = "default" },
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "stab_01"},
				{ input="action_one_release", start_time = 0.35, action="action_one", sub_action = "heavy_stab", force_release_input = "action_one_hold"},
				{ input = "action_two_hold", start_time = 0.6, end_time = math.huge, action = "action_two", sub_action = "default" },

				{ input="action_one_hold", start_time = 0.3, end_time = 1.5, action = nil, sub_action = nil,  blocker = true},
			},

			condition_func = function(unit, input_extension, ammo_extension)
				if ammo_extension and (ammo_extension:total_remaining_ammo() <= 0 or ammo_extension:is_reloading()) then
					return false
				end
				return true
			end,

		},
		default_left = {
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
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.3,
				end_time = 0.25,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.25,
				
				external_multiplier = 0.7,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input = "weapon_reload", start_time = 0.35, action = "weapon_reload", sub_action = "default" },
				{ input = "action_wield", start_time = 0.6, action = "action_wield", sub_action = "default" },
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "stab_02"},
				{ input="action_one_release", start_time = 0.45, action="action_one", sub_action = "heavy_stab", force_release_input = "action_one_hold"},
				{ input = "action_two_hold", start_time = 0.6, end_time = math.huge, action = "action_two", sub_action = "default" },

				{ input="action_one_hold", start_time = 0.3, end_time = 1.5, action = nil, sub_action = nil,  blocker = true},
			},
		},





		default_chain_01 = {
			anim_event = "attack_chain_01",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "melee_start",
			attack_hold_input = "action_one_hold",

			enter_function = function( attacker_unit, input_extension )
				input_extension:reset_release_input()
				input_extension:clear_input_buffer()
				return
			end,

			allowed_chain_actions = {
				{ input = "weapon_reload", start_time = 0.35, action = "weapon_reload", sub_action = "default" },
				{ input = "action_wield", start_time = 0.6, action = "action_wield", sub_action = "default" },
				{ input="action_one_release", start_time = 0.0, end_time = 0.5, action="action_one", sub_action = "chain_stab_01"},
				{ input="action_one_release", start_time = 0.55, action="action_one", sub_action = "heavy_stab", force_release_input = "action_one_hold"},
				{ input = "action_two_hold", start_time = 0.6, end_time = math.huge, action = "action_two", sub_action = "default" },

				
			},
		},
		default_chain_02 = {
			anim_event = "attack_chain_02",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "melee_start",
			attack_hold_input = "action_one_hold",

			enter_function = function( attacker_unit, input_extension )
				input_extension:reset_release_input()
				input_extension:clear_input_buffer()
				return
			end,

			allowed_chain_actions = {
				{ input = "weapon_reload", start_time = 0.35, action = "weapon_reload", sub_action = "default" },
				{ input = "action_wield", start_time = 0.6, action = "action_wield", sub_action = "default" },
				{ input="action_one_release", start_time = 0.0, end_time = 0.5, action="action_one", sub_action = "chain_stab_02"},
				{ input="action_one_release", start_time = 0.55, action="action_one", sub_action = "heavy_stab", force_release_input = "action_one_hold"},
				{ input = "action_two_hold", start_time = 0.6, end_time = math.huge, action = "action_two", sub_action = "default" },

				
			},
		},
		default_chain_03 = {
			anim_event = "attack_chain_03",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "melee_start",
			attack_hold_input = "action_one_hold",

			enter_function = function( attacker_unit, input_extension )
				input_extension:reset_release_input()
				input_extension:clear_input_buffer()
				return
			end,

			allowed_chain_actions = {
				{ input = "weapon_reload", start_time = 0.35, action = "weapon_reload", sub_action = "default" },
				{ input = "action_wield", start_time = 0.6, action = "action_wield", sub_action = "default" },
				{ input="action_one_release", start_time = 0.0, end_time = 0.5, action="action_one", sub_action = "chain_stab_03"},
				{ input="action_one_release", start_time = 0.55, action="action_one", sub_action = "heavy_stab", force_release_input = "action_one_hold"},
				{ input = "action_two_hold", start_time = 0.6, end_time = math.huge, action = "action_two", sub_action = "default" },

				
			},
		},

		stab_01 = {
			uninterruptible = true,
			anim_event = "attack_swing_stab", 
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 0.9,
			kind = "sweep",
			range_mod = 1.35,
			range_mod_add = 0.25,
			width_mod = 20,
			height_mod = 4,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.3,
				end_time = 0.25,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.25,
				
				external_multiplier = 0.7,
				end_time = 0.5,
				},
			},


			enter_function = function(attacker_unit, input_extension)
				input_extension:clear_input_buffer()
				return input_extension:reset_release_input()
			end,

			allowed_chain_actions = {
				{ input = "weapon_reload", start_time = 0.35, action = "weapon_reload", sub_action = "default" },
				{ input = "action_wield", start_time = 0.6, action = "action_wield", sub_action = "default" },
				{ input = "action_one", start_time = 0.55, end_time = math.huge, action = "action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input = "action_two_hold", start_time = 0.3, end_time = 0.5, action = "action_two", sub_action = "charge_from_stab_02" },
			},
			damage_window_start = 0.10,
			damage_window_end = 0.20,
			
			dedicated_target_range = 2.8,
			

			hit_stop_anim = "attack_hit",
			
			hit_shield_stop_anim = "attack_hit_shield",

			
			impact_sound_event = "javelin_stab_hit",
			no_damage_impact_sound_event = "javelin_stab_hit_armour",

			hit_effect = "melee_hit_sword_1h",


			

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,

			damage_profile = "medium_javelin_smiter_stab",
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 


			baked_sweep = {
				{ 0.06666666666666668, 0.33058357238769531, -0.34534549713134766, -0.27189886569976807, 0.54919487237930298, 0.36934208869934082, 0.43725147843360901, -0.60891926288604736 },
				{ 0.094444444444444456, 0.22556400299072266, -0.41044521331787109, -0.15607857704162598, 0.6388583779335022, 0.23746083676815033, 0.23757730424404144, -0.6921195387840271 },
				{ 0.12222222222222223, 0.13665294647216797, 0.45119857788085938, -0.12193381786346436, 0.67574328184127808, -0.048907104879617691, -0.11777921766042709, -0.72602152824401855 },
				{ 0.15000000000000002, 0.12272214889526367, 0.72275638580322266, -0.12071621417999268, 0.6606518030166626, -0.13760422170162201, -0.22386318445205688, -0.70319956541061401 },
				{ 0.17777777777777778, 0.12924051284790039, 0.69596290588378906, -0.12065386772155762, 0.65989643335342407, -0.1300027072429657, -0.21250201761722565, -0.70885741710662842 },
				{ 0.20555555555555557, 0.12964200973510742, 0.69548225402832031, -0.1205899715423584, 0.65975946187973022, -0.13030257821083069, -0.21233934164047241, -0.70897865295410156 },
				{ 0.23333333333333334, 0.12865400314331055, 0.69449901580810547, -0.12080168724060059, 0.65969640016555786, -0.13107988238334656, -0.21160696446895599, -0.70911306142807007 },
			},
		},

		stab_02 = {
			uninterruptible = true,
			anim_event = "attack_swing_stab_02",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 0.9,
			kind = "sweep",
			range_mod = 1.35,
			range_mod_add = 0.25,
			width_mod = 20,
			height_mod = 4,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.3,
				end_time = 0.25,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.25,
				
				external_multiplier = 0.7,
				end_time = 0.5,
				},
			},

			
			enter_function = function(attacker_unit, input_extension)
				input_extension:clear_input_buffer()
				return input_extension:reset_release_input()
			end,


			allowed_chain_actions = {
				{ input = "weapon_reload", start_time = 0.35, action = "weapon_reload", sub_action = "default" },
				{ input = "action_wield", start_time = 0.6, action = "action_wield", sub_action = "default" },
				{ input = "action_one", start_time = 0.55, end_time = math.huge, action = "action_one", sub_action = "chain_stab_01" }, 
				{ input = "action_two_hold", start_time = 0.25, end_time = 0.43, action = "action_two", sub_action = "charge_from_stab_02" },
			},
			damage_window_start = 0.06,
			damage_window_end = 0.16,
			
			dedicated_target_range = 2.8,
			

			hit_stop_anim = "attack_hit",
			
			hit_shield_stop_anim = "attack_hit_shield",

			
			impact_sound_event = "javelin_stab_hit",
			no_damage_impact_sound_event = "javelin_stab_hit_armour",

			hit_effect = "melee_hit_sword_1h",


			

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,

			damage_profile = "medium_javelin_smiter_stab",
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 


			baked_sweep = {
				{ 0.026666666666666665, 0.61936473846435547, -0.31058692932128906, 0.078395843505859375, 0.065313816070556641, 0.67557758092880249, 0.73044890165328979, -0.075983099639415741 },
				{ 0.054444444444444441, 0.50509357452392578, -0.4526824951171875, 0.19336497783660889, -0.10275669395923615, 0.69414502382278442, 0.71214032173156738, 0.021446412429213524 },
				{ 0.082222222222222224, 0.30661106109619141, 0.13411235809326172, 0.13377976417541504, -0.14531788229942322, 0.71015292406082153, 0.68728536367416382, 0.046951130032539368 },
				{ 0.10999999999999999, 0.19968032836914063, 0.69707965850830078, 0.041188716888427734, -0.14442320168018341, 0.70654797554016113, 0.69204485416412354, 0.031714674085378647 },
				{ 0.13777777777777778, 0.2052764892578125, 0.68398666381835938, 0.043387413024902344, -0.13917116820812225, 0.70524883270263672, 0.69441688060760498, 0.032260656356811523 },
				{ 0.16555555555555557, 0.20594882965087891, 0.68325138092041016, 0.042953014373779297, -0.13883416354656219, 0.7057233452796936, 0.69399917125701904, 0.032322842627763748 },
				{ 0.19333333333333333, 0.20554924011230469, 0.68232631683349609, 0.042761683464050293, -0.13845160603523254, 0.70579433441162109, 0.6939883828163147, 0.032642815262079239 },
			},
		},

		heavy_stab = {
			uninterruptible = true,
			anim_event = "attack_swing_stab_charge",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.0,
			kind = "sweep",
			range_mod = 1.35,
			range_mod_add = 0.25,
			width_mod = 20,
			height_mod = 4,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.3,
				end_time = 0.25,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.25,
				
				external_multiplier = 0.7,
				end_time = 0.5,
				},
			},
						
			enter_function = function(attacker_unit, input_extension)
				input_extension:clear_input_buffer()
				return input_extension:reset_release_input()
			end,

			allowed_chain_actions = {
				{ input = "weapon_reload", start_time = 0.5, action = "weapon_reload", sub_action = "default" },
				{ input = "action_wield", start_time = 0.5, action = "action_wield", sub_action = "default" },
				{ input = "action_one_hold", start_time = 0.55, end_time = math.huge, action = "action_one", sub_action = "default"},
				{ input = "action_one_release", start_time = 0.50, end_time = math.huge, action = "action_one", sub_action = "chain_stab_01", release_required = "action_one_hold" },
				{ input = "action_two_hold", start_time = 0.8, end_time = math.huge, action = "action_two", sub_action = "default" },
			},
			damage_window_start = 0.04,
			damage_window_end = 0.16,
			
			dedicated_target_range = 2.8,
			

			hit_stop_anim = "attack_hit",
			
			hit_shield_stop_anim = "attack_hit_shield",

			
			impact_sound_event = "javelin_stab_hit",
			no_damage_impact_sound_event = "javelin_stab_hit_armour",

			hit_effect = "melee_hit_sword_1h",


			

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,

			damage_profile = "heavy_javelin_smiter_stab_bleed",
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 

			baked_sweep = {
				{ 0.006666666666666668, 0.57868385314941406, -0.25781700015068054, -0.15937817096710205, 0.28759092092514038, 0.66233342885971069, 0.60503756999969482, -0.33546316623687744 },
				{ 0.034444444444444444, 0.56072998046875, -0.12266474962234497, -0.16014909744262695, 0.26297774910926819, 0.65988010168075562, 0.62679141759872437, -0.32020854949951172 },
				{ 0.062222222222222227, 0.41266822814941406, 0.23739326000213623, -0.1813739538192749, 0.41559430956840515, 0.52515542507171631, 0.52860128879547119, -0.52160710096359253 },
				{ 0.090000000000000011, 0.22064590454101563, 0.63832575082778931, -0.17161738872528076, 0.56937980651855469, 0.34158340096473694, 0.30481666326522827, -0.68279892206192017 },
				{ 0.11777777777777779, 0.11458206176757813, 0.72237139940261841, -0.16998565196990967, 0.64952296018600464, 0.16707107424736023, 0.11437045782804489, -0.73288923501968384 },
				{ 0.14555555555555555, 0.11237716674804688, 0.72332781553268433, -0.16323304176330566, 0.65671068429946899, 0.11240401864051819, 0.071528106927871704, -0.74228042364120483 },
				{ 0.17333333333333334, 0.11611747741699219, 0.719279944896698, -0.16489315032958984, 0.65485876798629761, 0.12227894365787506, 0.079682514071464539, -0.74152451753616333 },
			},
		},

		chain_stab_01 = {
			uninterruptible = true,
			anim_event = "attack_swing_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 0.40,
			kind = "sweep",
			range_mod = 1.35,
			range_mod_add = 0.25,
			width_mod = 20,
			height_mod = 4,


			enter_function = function(attacker_unit, input_extension)
				input_extension:clear_input_buffer()
				return input_extension:reset_release_input()
			end,

			allowed_chain_actions = {
				{ input = "weapon_reload", start_time = 0.35, action = "weapon_reload", sub_action = "default" },
				{ input = "action_wield", start_time = 0.0, action = "action_wield", sub_action = "default" },
				{ input = "action_one", start_time = 0.05, end_time = 0.35, action = "action_one", sub_action = "chain_stab_02" }, 
				{ input = "action_one", start_time = 0.35, end_time = math.huge, action = "action_one", sub_action = "default", release_required = "action_one_hold" },
			

				
			},
			damage_window_start = 0.05,
			damage_window_end = 0.25,
			
			dedicated_target_range = 2.8,
			

			hit_stop_anim = "attack_hit",
			
			

			
			impact_sound_event = "javelin_stab_hit",
			no_damage_impact_sound_event = "javelin_stab_hit_armour",

			hit_effect = "melee_hit_sword_1h",


			

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,

			damage_profile = "medium_javelin_smiter_stab",
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 

			baked_sweep = {
				{ 0.01666666666666667, 0.26066303253173828, -0.58777475357055664, -0.18113350868225098, 0.61925774812698364, 0.28790351748466492, 0.29888701438903809, -0.66655683517456055 },
				{ 0.061111111111111116, 0.14211559295654297, 0.46609354019165039, -0.14449310302734375, 0.67650669813156128, -0.052401833236217499, -0.11531256884336472, -0.72546243667602539 },
				{ 0.10555555555555557, 0.12738990783691406, 0.68847560882568359, -0.13642275333404541, 0.65478307008743286, -0.12636610865592957, -0.21403422951698303, -0.71377873420715332 },
				{ 0.14999999999999999, 0.12904739379882813, 0.69500017166137695, -0.14073646068572998, 0.65663862228393555, -0.12910772860050201, -0.21317185461521149, -0.71183890104293823 },
				{ 0.19444444444444445, 0.129058837890625, 0.69498300552368164, -0.14072179794311523, 0.6566387414932251, -0.12910747528076172, -0.21317175030708313, -0.71183890104293823 },
				{ 0.2388888888888889, 0.12927722930908203, 0.69477033615112305, -0.14083635807037354, 0.65663748979568481, -0.12900538742542267, -0.21285910904407501, -0.7119520902633667 },
				{ 0.28333333333333333, 0.20427989959716797, 0.61328983306884766, -0.18884289264678955, 0.65103083848953247, -0.051568176597356796, -0.075365662574768066, -0.75353807210922241 },
			},
		},
		chain_stab_02 = {
			uninterruptible = true,
			anim_event = "attack_swing_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 0.6,
			kind = "sweep",
			range_mod = 1.35,
			range_mod_add = 0.25,
			width_mod = 20,
			height_mod = 4,


			enter_function = function(attacker_unit, input_extension)
				input_extension:clear_input_buffer()
				return input_extension:reset_release_input()
			end,

			allowed_chain_actions = {
				{ input = "weapon_reload", start_time = 0.35, action = "weapon_reload", sub_action = "default" },
				{ input = "action_wield", start_time = 0.0, action = "action_wield", sub_action = "default" },
				{ input = "action_one", start_time = 0.35, end_time = 0.75, action = "action_one", sub_action = "chain_stab_03" }, 
				{ input = "action_one", start_time = 0.75, end_time = math.huge, action = "action_one", sub_action = "default", release_required = "action_one_hold" },
				
			},
			damage_window_start = 0.27,
			damage_window_end = 0.37,
			
			dedicated_target_range = 2.8,
			

			hit_stop_anim = "attack_hit",
			
			

			
			impact_sound_event = "javelin_stab_hit",
			no_damage_impact_sound_event = "javelin_stab_hit_armour",

			hit_effect = "melee_hit_sword_1h",


			

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,

			damage_profile = "medium_javelin_smiter_stab",
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 

			baked_sweep = {
				{ 0.23666666666666669, 0.30550670623779297, -0.52357578277587891, -0.17065995931625366, 0.3730241060256958, 0.599800705909729, 0.57400357723236084, -0.41426080465316772 },
				{ 0.26444444444444448, 0.28437232971191406, -0.43704509735107422, -0.16197717189788818, 0.35377410054206848, 0.6041872501373291, 0.58358842134475708, -0.4113711416721344 },
				{ 0.29222222222222222, 0.17377376556396484, 0.37265348434448242, -0.16123700141906738, 0.42254102230072021, 0.51581543684005737, 0.51733136177062988, -0.53643429279327393 },
				{ 0.32000000000000001, 0.14693069458007813, 0.73287343978881836, -0.15569591522216797, 0.45809885859489441, 0.47798630595207214, 0.48082137107849121, -0.5748785138130188 },
				{ 0.3477777777777778, 0.14776229858398438, 0.70132207870483398, -0.15466809272766113, 0.45563685894012451, 0.47996702790260315, 0.48293831944465637, -0.57340836524963379 },
				{ 0.37555555555555553, 0.14780807495117188, 0.70198845863342285, -0.15472245216369629, 0.45565646886825562, 0.47999027371406555, 0.48294001817703247, -0.57337194681167603 },
				{ 0.40333333333333332, 0.14780807495117188, 0.70198869705200195, -0.15472251176834106, 0.45565640926361084, 0.47999021410942078, 0.48294001817703247, -0.57337194681167603 },
			},
		},
		chain_stab_03 = {
			uninterruptible = true,
			anim_event = "attack_swing_up",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 0.85,
			kind = "sweep",
			range_mod = 1.35,
			range_mod_add = 0.25,
			width_mod = 20,
			height_mod = 4,

			enter_function = function(attacker_unit, input_extension)
				input_extension:clear_input_buffer()
				return input_extension:reset_release_input()
			end,

			allowed_chain_actions = {
				{ input = "weapon_reload", start_time = 0.35, action = "weapon_reload", sub_action = "default" },
				{ input = "action_wield", start_time = 0.6, action = "action_wield", sub_action = "default" },
				{ input = "action_one", start_time = 0.75, end_time = math.huge, action = "action_one", sub_action = "default", release_required = "action_one_hold" },
				{ input = "action_two_hold", start_time = 0.6, end_time = math.huge, action = "action_two", sub_action = "default" },
			},
			damage_window_start = 0.24,
			damage_window_end = 0.34,
			
			dedicated_target_range = 2.8,
			

			hit_stop_anim = "attack_hit",
			
			

			
			impact_sound_event = "javelin_stab_hit",
			no_damage_impact_sound_event = "javelin_stab_hit_armour",

			hit_effect = "melee_hit_sword_1h",


			

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,

			damage_profile = "medium_javelin_smiter_stab_bleed",
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 

			baked_sweep = {
				{ 0.20666666666666667, 0.45890140533447266, -0.5438385009765625, 0.092045843601226807, -0.087727278470993042, 0.67528557777404785, 0.73212915658950806, 0.016740312799811363 },
				{ 0.23444444444444446, 0.32787132263183594, 0.053083419799804688, 0.11589056253433228, -0.14075738191604614, 0.71136218309402466, 0.6871524453163147, 0.044416062533855438 },
				{ 0.26222222222222225, 0.20438861846923828, 0.67733192443847656, 0.043960750102996826, -0.14433518052101135, 0.70749294757843018, 0.69105863571166992, 0.032544560730457306 },
				{ 0.29000000000000004, 0.20506858825683594, 0.68394565582275391, 0.043263494968414307, -0.13950499892234802, 0.7054104208946228, 0.69418942928314209, 0.032180421054363251 },
				{ 0.31777777777777777, 0.205291748046875, 0.68327999114990234, 0.043129384517669678, -0.13917775452136993, 0.7055976390838623, 0.69406408071517944, 0.032196875661611557 },
				{ 0.34555555555555556, 0.20538997650146484, 0.68707752227783203, 0.041262805461883545, -0.13910719752311707, 0.70542812347412109, 0.6942516565322876, 0.032170407474040985 },
				{ 0.37333333333333335, 0.20625114440917969, 0.73108673095703125, 0.022400200366973877, -0.14215390384197235, 0.70058149099349976, 0.69833552837371826, 0.036129798740148544 },
			},
		},


		throw_charged = {
			anim_event = "attack_throw",

			anim_event_last_ammo = "attack_throw_last",	 
			anim_event_infinite_ammo = "attack_throw",
			anim_end_event = "attack_finished",
			
			
			

			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,


			hold_input = "action_two_hold",
			minimum_hold_time = 0.40,
			total_time = 0.55,
			fire_time = 0.03,
			kind = "thrown_projectile",
			allowed_chain_actions = {
				{ input = "weapon_reload", start_time = 0.3, action = "weapon_reload", sub_action = "default" },
				{ input = "action_wield", start_time = 0.5,  action = "action_wield", sub_action = "default" },
				{ input = "action_one", start_time = 0.45, action = "action_one", sub_action = "default", release_required = "action_two_hold" },
				{ input = "action_two_hold", start_time = 0.45, end_time = math.huge, action = "action_two", sub_action = "default" },
			},
			enter_function = function(attacker_unit, input_extension)
				input_extension:clear_input_buffer()
				return input_extension:reset_release_input()
			end,

			attack_template = "arrow_sniper_1",
			hit_effect = "throwing_javelin",

			speed = 7000,
			ammo_usage = 1,
			no_out_of_ammo_vo = true,

			projectile_info = Projectiles.javelin,
			impact_data = {
				no_stop_on_friendly_fire = true,
				link = true,
				wall_nail = true,
				depth = 0.7,
				depth_offset = -0.2,
				depth_damage_modifier_min = 1,
				depth_damage_modifier_max = 1.2,
				damage_profile = "thrown_javelin",
				flow_event_on_init = "link_projectile_show",
				flow_event_on_walls = "teleport_out",
			},

			alert_sound_range_fire = ALERT_SOUND_RANGE_FIRE,
			alert_sound_range_hit = ALERT_SOUND_RANGE_HIT,
			charge_value = "zoomed_arrow_hit",
			weapon_action_hand = "right",

			reset_aim_on_attack = true,
			apply_recoil = true,
			recoil_settings = {
				vertical_climb = -2.0,
				horizontal_climb = 0,
				climb_duration = 0.1,
				restore_duration = 0.2,
				climb_function = math.easeInCubic,
				restore_function = math.ease_out_quad,
			},
		},
	},

	action_two = {
		default = {
			anim_event = "throw_charge",  
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			hold_input = "action_two_hold",
			allow_hold_toggle = true,
			minimum_hold_time = 0.2,
			total_time = math.huge,
			kind = "melee_start",
			buff_data =
			{
				{
					buff_name = "planted_charging_decrease_movement",
					start_time = 0.0,
					external_multiplier = 0.25,
				},
			},
			allowed_chain_actions = {
				{ input = "weapon_reload", start_time = 0.3, action = "weapon_reload", sub_action = "default" },
				{ input = "action_wield", start_time = 0.2, end_time = math.huge, action = "action_wield", sub_action = "default" },
				{ input = "action_one", start_time = 0.5, end_time = math.huge, action = "action_one", sub_action = "throw_charged" },
				{ input = "action_one_softbutton_gamepad", softbutton_threshold = 0.5, start_time = 0.4, end_time = math.huge, action = "action_one", sub_action = "throw_charged" },
			},

			weapon_action_hand = "right",

			
			aim_zoom_delay = 0.25,

			default_zoom = "zoom_in_trueflight",
			buffed_zoom_thresholds = { "zoom_in_trueflight", "zoom_in" },

			aim_at_gaze_setting = "tobii_aim_at_gaze_hagbane",
			zoom_condition_function = function(action)
				return true
			end,

			unzoom_condition_function = function( end_reason, data )
				return data == nil or data.new_action ~= "action_one"
			end,

			action_priority = 1,

			condition_func = function(unit, input_extension, ammo_extension)

				if ammo_extension and (ammo_extension:total_remaining_ammo() <= 0 or ammo_extension:is_reloading()) then
					return false
				end
				return true
			end,
			chain_condition_func = function(action_user, input_extension,ammo_extension)
				if ammo_extension and (ammo_extension:total_remaining_ammo() <= 0 or ammo_extension:is_reloading()) then
					return false
				end
				return true
			end,
		},

		charge_from_stab_02 = {
			anim_event = "throw_charge",  
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			hold_input = "action_two_hold",
			allow_hold_toggle = true,
			minimum_hold_time = 0.2,
			total_time = math.huge,
			kind = "melee_start",
			buff_data =
			{
				{
					buff_name = "planted_charging_decrease_movement",
					start_time = 0.0,
					external_multiplier = 0.25,
				},
			},
			allowed_chain_actions = {
				{ input = "weapon_reload", start_time = 0, action = "weapon_reload", sub_action = "default" },
				{ input = "action_wield", start_time = 0.2, end_time = math.huge, action = "action_wield", sub_action = "default" },
				{ input = "action_one", start_time = 0.25, end_time = math.huge, action = "action_one", sub_action = "throw_charged" },
				{ input = "action_one_softbutton_gamepad", softbutton_threshold = 0.75, start_time = 0.65, end_time = math.huge, action = "action_one", sub_action = "throw_charged" },
			},

			weapon_action_hand = "right",

			action_priority = 0,

			condition_func = function(unit, input_extension, ammo_extension)

				if ammo_extension and (ammo_extension:total_remaining_ammo() <= 0 or ammo_extension:is_reloading()) then
					return false
				end

				return true
			end,
			chain_condition_func = function(action_user, input_extension,ammo_extension)
				if ammo_extension and (ammo_extension:total_remaining_ammo() <= 0 or ammo_extension:is_reloading()) then
					return false
				end
				return true
			end,


		},


	},

	weapon_reload = {
		default = {
			anim_event = "reload",
			anim_end_event = "reload_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,

			
			hold_input = "weapon_reload_hold",
			anim_time_scale = 1.0,
			total_time = 1.25, 
			hold_input = "weapon_reload_hold",
			kind = "catch",
			
			buff_data =
			{
				{
					buff_name = "planted_fast_decrease_movement",
					start_time = 0.0,
					external_multiplier = 0.85,
					end_time = math.huge,
				},
			},

			enter_function = function(attacker_unit, input_extension)
				input_extension:reset_release_input()
				input_extension:clear_input_buffer()
				return
			end,

			catch_time = 0.7,  
			should_not_remove = true,
			allowed_chain_actions = {
				{ input = "action_wield", start_time = 0.0, action = "action_wield", sub_action = "default" },
				{ auto_chain = true, start_time = 1.0, action = "weapon_reload", sub_action = "default" },
			},

			uninterruptible = false,

			condition_func = function(unit, input_extension, ammo_extension)
				if ammo_extension and (ammo_extension:total_remaining_ammo() < ammo_extension:max_ammo()) then
					return true
				end
				return false
			end,


			chain_condition_func = function(action_user, input_extension,ammo_extension)
				if ammo_extension and (ammo_extension:total_remaining_ammo() < ammo_extension:max_ammo()) then
					return true
				end

				return false
			end,


		},
	},
	action_inspect = ActionTemplates.action_inspect,
	action_wield = ActionTemplates.wield,
}
weapon_template.ammo_data = {
	reload_time = 0.0,
	ammo_per_reload = 1,
	ammo_per_clip = 1,
	max_ammo = 3,
	has_wield_reload_anim = true,
	play_reload_anim_on_wield_reload = true,
	reload_on_ammo_pickup = true,
	ammo_unit_attachment_node_linking = AttachmentNodeLinking.polearm,
	ammo_hand = "right",
	ammo_type = "throwing_javelin",
	ammo_kind = "thrown_javelin",
	block_ammo_pickup = true,
	should_update_anim_ammo = true,
	unique_ammo_type = true,
}

weapon_template.attack_meta_data = {
	can_charge_shot = true,
	always_charge_before_firing = true,
	minimum_charge_time = 0.55,
	aim_at_node = "j_spine1",
	aim_at_node_charged = "j_spine1",
	charged_attack_action_name = "throw_charged",
	charge_when_obstructed = false,
	max_range = 30,
	ignore_enemies_for_obstruction = false,
	ignore_enemies_for_obstruction_charged = true,
	effective_against = bit.bor(BreedCategory.Berserker, BreedCategory.Special),
	effective_against_charged = bit.bor(BreedCategory.Berserker, BreedCategory.Special, BreedCategory.Armored),
}

local action = weapon_template.actions.action_one.throw_charged
weapon_template.default_loaded_projectile_settings = {
	speed = action.speed,
	gravity = ProjectileGravitySettings[ action.projectile_info.gravity_settings ],
	drop_multiplier = 3/100,
}


weapon_template.default_spread_template = "throwing_axe"
weapon_template.right_hand_unit = "units/weapons/player/wpn_we_javelin_01/wpn_we_javelin_01"
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.polearm

weapon_template.left_hand_unit = "units/weapons/player/wpn_we_javelin_01/wpn_we_javelin_01"
weapon_template.left_hand_attachment_node_linking = AttachmentNodeLinking.javelin

weapon_template.start_hidden_left_3p = true
weapon_template.display_unit = "units/weapons/weapon_display/display_2h_spears_wood_elf"
weapon_template.crosshair_style = "projectile"
weapon_template.no_ammo_reload_event = "to_ammo"
weapon_template.reload_event = "to_ammo"
weapon_template.buff_type = "RANGED"
weapon_template.wield_anim = "to_javelin"
weapon_template.wield_anim_no_ammo = "to_javelin_noammo"
weapon_template.wield_anim_no_ammo_on_husk = true
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/ranged/javelin"
weapon_template.weapon_type = "POLEARM"
weapon_template.default_projectile_action = weapon_template.actions.action_one.default
weapon_template.dodge_count = 6
weapon_template.destroy_indexed_projectiles = true
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.2 },
	change_dodge_speed = { external_optional_multiplier = 1.2 },
}


weapon_template.wwise_dep_ammo = { "wwise/javelin" }

weapon_template.wwise_dep_right_hand = { "wwise/javelin" }
weapon_template.wwise_dep_left_hand = { "wwise/javelin" }

weapon_template.aim_assist_settings = {
	base_multiplier = 0.0,
	no_aim_input_multiplier = 0.0,
	max_range = 50,
	effective_max_range = 30,
	always_auto_aim = true,
	target_node = "j_neck",
	breed_scalars = {
		skaven_storm_vermin = 1.0,
		skaven_slave = 1,
		skaven_clan_rat = 1,
	},
}

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	2,
		[DamageTypes.CLEAVE] = 			1,
		[DamageTypes.SPEED] = 			4,
		[DamageTypes.STAGGER] = 		1,
		[DamageTypes.DAMAGE] = 			4,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	6,
		[DamageTypes.CLEAVE] = 			6,
		[DamageTypes.SPEED] = 			2,
		[DamageTypes.STAGGER] = 		6,
		[DamageTypes.DAMAGE] = 			7,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_armour_piercing",
	"weapon_keyword_sniper",
	"weapon_keyword_versatile",
}

weapon_template.tooltip_compare = {
	light = {
		action_name = "action_one",
		sub_action_name = "default",
	},
	heavy = {
		action_name = "action_one",
		sub_action_name = "throw_charged",
	},
}

weapon_template.tooltip_detail = {
	light = {
		action_name = "action_one",
		sub_action_name = "default",
	},
	heavy = {
		custom_chain = true,
		{ action_name = "action_one", sub_action_name = "throw_charged", chain_start_time = 0.65 },
		{ action_name = "action_one", sub_action_name = "throw_special_charged", chain_start_time = 0.8 },
	},
}


local weapon_template_vs = table.clone(weapon_template)
weapon_template_vs.actions.action_one.throw_charged.impact_data.damage_profile = "thrown_javelin_vs"
weapon_template_vs.ammo_data.max_ammo = 3




return {
	["javelin_template"] = table.clone(weapon_template),
	["javelin_template_vs"] = table.clone(weapon_template_vs),
}

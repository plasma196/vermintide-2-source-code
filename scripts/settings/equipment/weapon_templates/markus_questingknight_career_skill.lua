




local wield_with_cancel = table.clone(ActionTemplates.wield)
local wield_default = wield_with_cancel.default
local anims = type(wield_default.pre_action_anim_event) == "table" and table.clone(wield_default.pre_action_anim_event) or {wield_default.pre_action_anim_event}
table.insert(anims, 1, "questing_knight_ability_cancel_01")
table.insert(anims, 2, "ability_finished")
wield_default.pre_action_anim_event = anims

local weapon_template = {}
weapon_template.actions = {
	action_career_hold = {
		default = {
			kind = "action_selector",
			conditional_actions = {
				{
					sub_action = "default_2",
					condition = function(talent_extension, buff_extension)
						return talent_extension and talent_extension:has_talent("markus_questing_knight_ability_tank_attack") 
					end
				},
				{
					sub_action = "default_3",
					condition = function(talent_extension, buff_extension)
						return talent_extension and talent_extension:has_talent("markus_questing_knight_ability_double_activation") 
					end
				},
			},
			default_action = { sub_action = "default_1" },
		},
		default_1 = {
			uninterruptible = true,
			anim_event = "questing_knight_ability_base_charge",
			anim_end_event = "ability_finished", 
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			
			total_time = math.huge,
			kind = "career_dummy",
			
			allowed_chain_actions = {
				{ input = "action_two", start_time = 0, action = "action_two", sub_action = "default" },
				{ input = "weapon_reload", start_time = 0, action = "action_two", sub_action = "default" },
				{ input = "action_career_release", start_time = 0.35, action = "action_career_release", sub_action = "default_smiter" },
				{ input = "action_career_not_hold", start_time = 0.35, action = "action_career_release", sub_action = "default_smiter" },
				{ input = "action_wield", start_time = 0.0, action = "action_wield", sub_action = "default"},
				
			},
			
		},
		default_2 = {
			uninterruptible = true,
			anim_event = "questing_knight_ability_tank_charge",
			anim_end_event = "ability_finished", 
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			
			total_time = math.huge,
			kind = "career_dummy",
			
			allowed_chain_actions = {
				{ input = "action_two", start_time = 0, action = "action_two", sub_action = "default" },
				{ input = "weapon_reload", start_time = 0, action = "action_two", sub_action = "default" },
				{ input = "action_career_release", start_time = 0.5, action = "action_career_release", sub_action = "default_tank" },
				{ input = "action_career_not_hold", start_time = 0.5, action = "action_career_release", sub_action = "default_tank" },
				{ input = "action_wield", start_time = 0.0, action = "action_wield", sub_action = "default"},
				
			},
			
		},
		default_3 = {
			uninterruptible = true,
			anim_event = "questing_knight_ability_double_activation_charge",
			anim_end_event = "ability_finished", 
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			
			total_time = math.huge,
			kind = "career_dummy",
			
			allowed_chain_actions = {
				{ input = "action_two", start_time = 0, action = "action_two", sub_action = "default" },
				{ input = "weapon_reload", start_time = 0, action = "action_two", sub_action = "default" },
				{ input = "action_career_release", start_time = 0.35, action = "action_career_release", sub_action = "smiter_combo_1" },
				{ input = "action_career_not_hold", start_time = 0.35, action = "action_career_release", sub_action = "smiter_combo_1" },
				{ input = "action_wield", start_time = 0.0, action = "action_wield", sub_action = "default"},
				
			},
			
		},
	},
	action_career_release = {
		default_smiter = {
			uninterruptible = true,
			anim_event = "questing_knight_ability_base_attack",
			anim_end_event = "ability_finished", 
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			
			vfx_settings = {
				forward = 2,
				up = 0,
			},

			anim_time_scale = 1.0,
			total_time = 1,
			kind = "career_es_four",
			range_mod = 1.4,
			sweep_z_offset = 0.1,
			buff_data = {
				{
					buff_name = "planted_fast_decrease_movement",
					start_time = 0.0,
					
					external_multiplier = 1.2,
					end_time = 0.2,
				},
				{
					buff_name = "planted_fast_decrease_movement",
					start_time = 0.15,
					
					external_multiplier = 2.0,
					end_time = 0.45,
				},
				{
					buff_name = "planted_fast_decrease_movement",
					start_time = 0.45,
					
					external_multiplier = 0.5,
					end_time = 0.65,
				},
			},
			allowed_chain_actions = { 
				
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.14,
			damage_window_end = 0.23,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_effect = "melee_hit_sword_2h",

			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			on_hit_hud_sound_event = "Play_career_bretonnian_knight_ability_swing_hit",

			additional_critical_strike_chance = 1.0,

			use_precision_sweep = true,
			ignore_armour_hit = true,
			
			damage_profile = "questing_knight_career_sword",


			baked_sweep = {
				{ 0.10666666666666669, 0.002361297607421875, 0.22572040557861328, 0.40848064422607422, -0.57473915815353394, -0.023643089458346367, -0.080583661794662476, -0.81401610374450684 },
				{ 0.1327777777777778, 0.0078783035278320313, 0.41441869735717773, 0.2456207275390625, -0.16510161757469177, -0.04283272847533226, -0.11879976838827133, -0.97815823554992676 },
				{ 0.15888888888888891, 0.003173828125, 0.56047153472900391, -0.015332221984863281, 0.37317579984664917, -0.071570880711078644, -0.1256544440984726, -0.91642153263092041 },
				{ 0.18500000000000003, 0.0094318389892578125, 0.62470912933349609, -0.13641452789306641, 0.59031713008880615, -0.098651878535747528, -0.10181120038032532, -0.7946244478225708 },
				{ 0.21111111111111114, 0.0097103118896484375, 0.65234947204589844, -0.34968185424804688, 0.76317727565765381, -0.11792917549610138, -0.087535642087459564, -0.62927788496017456 },
				{ 0.23722222222222225, -0.011475563049316406, 0.50438499450683594, -0.50666213035583496, 0.84348124265670776, -0.080460399389266968, -0.041202288120985031, -0.52949786186218262 },
				{ 0.26333333333333336, -0.015522956848144531, 0.3561549186706543, -0.59992873668670654, 0.90934187173843384, -0.064751937985420227, -0.067673154175281525, -0.40537005662918091 },
			 },
		},
		smiter_combo_1 = {
			uninterruptible = true,
			anim_event = "questing_knight_ability_double_activation_attack_01",
			anim_end_event = "ability_finished", 
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,

			vfx_settings = {
				forward = 2,
				up = 0,
			},
			
			anim_time_scale = 1.0,
			total_time = 1,
			kind = "career_es_four",
			range_mod = 1.4,
			sweep_z_offset = 0.1,
			buff_data = {
				{
					buff_name = "planted_fast_decrease_movement",
					start_time = 0.0,
					
					external_multiplier = 1.2,
					end_time = 0.2,
				},
				{
					buff_name = "planted_fast_decrease_movement",
					start_time = 0.15,
					
					external_multiplier = 2.0,
					end_time = 0.45,
				},
				{
					buff_name = "planted_fast_decrease_movement",
					start_time = 0.45,
					
					external_multiplier = 0.5,
					end_time = 0.65,
				},
			},
			allowed_chain_actions = {
				{ input = "action_two", start_time = 0, action = "action_two", sub_action = "default" },
				{ input = "weapon_reload", start_time = 0, action = "action_two", sub_action = "default" },
				{ input = "action_career_release", start_time = 0.75, action = "action_career_release", sub_action = "smiter_combo_2" },
				{ input = "action_career_not_hold", start_time = 0.75, action = "action_career_release", sub_action = "smiter_combo_2" },
				{ input = "action_wield", start_time = 0.0, action = "action_wield", sub_action = "default"},
				{ auto_chain = true, start_time = 0.75, action = "action_career_release", sub_action = "smiter_combo_2" },
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.14,
			damage_window_end = 0.23,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_effect = "melee_hit_sword_2h",

			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			on_hit_hud_sound_event = "Play_career_bretonnian_knight_ability_swing_hit",

			additional_critical_strike_chance = 1.0,

			combo_no_wield = true,

			use_precision_sweep = true,
			ignore_armour_hit = true,
			
			damage_profile = "questing_knight_career_sword",


			baked_sweep = {
				{ 0.10666666666666669, 0.0023030340671539307, 0.22616386413574219, 0.40826356410980225, -0.57403868436813354, -0.023674916476011276, -0.080752536654472351, -0.81449258327484131 },
				{ 0.1327777777777778, 0.0079421550035476685, 0.40673828125, 0.25593364238739014, -0.18747785687446594, -0.042342972010374069, -0.11753670126199722, -0.97429168224334717 },
				{ 0.15888888888888891, 0.0037534534931182861, 0.55755901336669922, -0.0083951354026794434, 0.35946992039680481, -0.070506826043128967, -0.12619024515151978, -0.92189276218414307 },
				{ 0.18500000000000003, 0.0088192224502563477, 0.62221717834472656, -0.13181054592132568, 0.583687424659729, -0.097117587924003601, -0.10225801169872284, -0.79963767528533936 },
				{ 0.21111111111111114, 0.0099682658910751343, 0.65513515472412109, -0.3370627760887146, 0.75667279958724976, -0.11719291657209396, -0.090687774121761322, -0.6367793083190918 },
				{ 0.23722222222222225, -0.011361420154571533, 0.50584030151367188, -0.50589638948440552, 0.84283709526062012, -0.080656282603740692, -0.040838576853275299, -0.53052091598510742 },
				{ 0.26333333333333336, -0.015730142593383789, 0.36190319061279297, -0.59596490859985352, 0.90733575820922852, -0.064796119928359985, -0.067265801131725311, -0.4099007248878479 },
			 },
		},
		smiter_combo_2 = {
			uninterruptible = true,
			anim_event = "questing_knight_ability_double_activation_attack_02",
			anim_end_event = "ability_finished", 
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			
			vfx_settings = {
				forward = 1.5,
				up = 1.2,
				pitch = -math.pi / 2,
			},

			anim_time_scale = 1.0,
			total_time = 0.9,
			kind = "career_es_four",
			range_mod = 1.8,
			sweep_z_offset = 0.1,
			buff_data = {
				{
					buff_name = "planted_fast_decrease_movement",
					start_time = 0.0,
					
					external_multiplier = 1.2,
					end_time = 0.2,
				},
				{
					buff_name = "planted_fast_decrease_movement",
					start_time = 0.15,
					
					external_multiplier = 2.0,
					end_time = 0.45,
				},
				{
					buff_name = "planted_fast_decrease_movement",
					start_time = 0.45,
					
					external_multiplier = 0.5,
					end_time = 0.65,
				},
			},
			allowed_chain_actions = {
				{ auto_chain = true, start_time = 1.0, action = "action_two", sub_action = "default" },
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.15,
			damage_window_end = 0.27,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_effect = "melee_hit_sword_2h",

			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			on_hit_hud_sound_event = "Play_career_bretonnian_knight_ability_swing_hit",

			additional_critical_strike_chance = 1.0,

			use_precision_sweep = true,
			ignore_armour_hit = true,
			
			damage_profile = "questing_knight_career_sword_stab",

			baked_sweep = {
				{ 0.11666666666666667, 0.29925441741943359, -0.85490870475769043, -0.20883572101593018, -0.44318017363548279, 0.54683047533035278, 0.54845529794692993, 0.45140266418457031 },
				{ 0.14777777777777779, 0.306884765625, -0.80232882499694824, -0.20673584938049316, -0.43645581603050232, 0.55053561925888062, 0.5580134391784668, 0.44163075089454651 },
				{ 0.1788888888888889, 0.34606170654296875, -0.40873041749000549, -0.19377124309539795, -0.38240605592727661, 0.56051945686340332, 0.64151841402053833, 0.35782346129417419 },
				{ 0.21000000000000002, 0.16968250274658203, 0.23989242315292358, -0.15265035629272461, -0.50968003273010254, 0.47653967142105103, 0.57967841625213623, 0.42084330320358276 },
				{ 0.24111111111111111, 0.20040607452392578, 0.44659894704818726, -0.15443837642669678, 0.52428853511810303, -0.38436377048492432, -0.56826591491699219, -0.5044405460357666 },
				{ 0.27222222222222225, 0.19831275939941406, 0.44607335329055786, -0.15331578254699707, 0.52193558216094971, -0.38639694452285767, -0.57033038139343262, -0.50299537181854248 },
				{ 0.30333333333333334, 0.19844245910644531, 0.44396835565567017, -0.15425515174865723, 0.52104020118713379, -0.38722929358482361, -0.56798982620239258, -0.50592333078384399 },
			},
		},
		default_tank = {
			uninterruptible = true,
			anim_event = "questing_knight_ability_tank_attack",
			anim_end_event = "ability_finished", 
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,

			vfx_settings = {
				forward = 0.5,
				up = 0,
			},

			anim_time_scale = 1.0,
			total_time = 1,
			kind = "career_es_four",
			range_mod = 2,5,
			sweep_z_offset = 0.1,
			buff_data = {
				{
					buff_name = "planted_fast_decrease_movement",
					start_time = 0.0,
					
					external_multiplier = 1.2,
					end_time = 0.2,
				},
				{
					buff_name = "planted_fast_decrease_movement",
					start_time = 0.15,
					
					external_multiplier = 2.0,
					end_time = 0.45,
				},
				{
					buff_name = "planted_fast_decrease_movement",
					start_time = 0.45,
					
					external_multiplier = 0.5,
					end_time = 0.65,
				},
			},
			allowed_chain_actions = { 
				
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.15,
			damage_window_end = 0.25,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_effect = "melee_hit_sword_2h",

			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			on_hit_hud_sound_event = "Play_career_bretonnian_knight_ability_swing_hit",

			additional_critical_strike_chance = 1.0,

			
			ignore_armour_hit = true,
			
			damage_profile = "questing_knight_career_sword_tank",
			unlimited_cleave = true,
			hit_mass_count = TANK_HIT_MASS_COUNT,
			slide_armour_hit = true,


			baked_sweep = {
				{ 0.11666666666666667, 0.2617945671081543, 0.5216827392578125, -0.090177863836288452, -0.17894728481769562, -0.68049079179763794, 0.046879861503839493, -0.70902222394943237 },
				{ 0.14444444444444443, 0.051395893096923828, 0.62825965881347656, -0.09429594874382019, 0.098769724369049072, -0.68208730220794678, -0.18397849798202515, -0.70082336664199829 },
				{ 0.17222222222222222, -0.1717226505279541, 0.57542324066162109, -0.094184726476669312, 0.36322551965713501, -0.56120139360427856, -0.47796645760536194, -0.56979691982269287 },
				{ 0.20000000000000001, -0.36987018585205078, 0.44047832489013672, -0.13238474726676941, -0.47897839546203613, 0.44030305743217468, 0.57773399353027344, 0.49288555979728699 },
				{ 0.22777777777777777, -0.48098146915435791, 0.26758098602294922, -0.16518387198448181, -0.61490660905838013, 0.21872760355472565, 0.68415433168411255, 0.32554724812507629 },
				{ 0.25555555555555554, -0.5182117223739624, 0.17220592498779297, -0.21592029929161072, -0.6955864429473877, -0.0021528340876102448, 0.70901387929916382, 0.11599224805831909 },
				{ 0.28333333333333333, -0.47775650024414063, 0.10524272918701172, -0.25289508700370789, 0.72367775440216064, 0.082799561321735382, -0.68360108137130737, -0.046089943498373032 },
			},
		},
	},
	action_two = {
		default = {
			anim_event = "questing_knight_ability_cancel_01",
			anim_end_event = "ability_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			total_time = 0.47,
			kind = "career_dummy",
			allowed_chain_actions = { },
			is_ability_cancel = true,
			
		},
	},
    action_inspect = ActionTemplates.action_inspect,
    action_wield = wield_with_cancel,
}

weapon_template.attack_meta_data = {
	
	
	
	
	
	
	base_action_name = "action_career_release",
	charged_attack_action_name = "default",
	charge_when_obstructed = true,
	ignore_enemies_for_obstruction = true,
	ignore_enemies_for_obstruction_charged = true,
	ignore_allies_for_obstruction = true,
	ignore_allies_for_obstruction_charged = true,
	tap_attack = {
		arc = 2,
	},
	hold_attack = {
		arc = 0,
	}
}
weapon_template.right_hand_unit = "units/weapons/player/wpn_greatsword/wpn_greatsword"
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.two_handed_melee_weapon
weapon_template.display_unit = "units/weapons/weapon_display/display_2h_swords_executioner"
weapon_template.wield_anim = "to_bastard_sword"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/career/skill_questingknight"
weapon_template.load_state_machine = false


weapon_template.buff_type = "MELEE_2H"
weapon_template.weapon_type = "SWORD_2H"
weapon_template.dodge_count = 2
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.0 },
	change_dodge_speed = { external_optional_multiplier = 1.0 },
}

weapon_template.particle_fx = {
	wield = {
		{
			effect = "fx/grail_knight_smoke_body",
			link_target = "owner_3p",
			link_node = "j_hips",
			orphaned_policy = "stop",
			destroy_policy = "stop_spawning",
			first_person = false,
			third_person = true,
		},
		{
			effect = "fx/grail_knight_ability_light",
			link_target = "owner_3p",
			link_node = "j_hips",
			orphaned_policy = "stop",
			destroy_policy = "destroy",
			first_person = false,
			third_person = true,
		},
		{
			effect = "fx/knight_sword_trail_sparks",
			link_target = "right_weapon",
			orphaned_policy = "destroy",
			destroy_policy = "stop_spawning",
			first_person = false,
			third_person = true,
		},
		{
			effect = "fx/knight_sword_trail_sparks_1p",
			link_target = "right_weapon",
			orphaned_policy = "destroy",
			destroy_policy = "stop_spawning",
			first_person = true,
			third_person = false,
		},
		{
			effect = "fx/knight_sword_trail",
			link_target = "right_weapon",
			orphaned_policy = "destroy",
			destroy_policy = "stop_spawning",
			first_person = false,
			third_person = true,
		},
	},
	career_action = {
		{
			effect = "fx/knight_sword_trail_1p",
			link_target = "right_weapon",
			orphaned_policy = "destroy",
			destroy_policy = "stop_spawning",
			first_person = true,
			third_person = false,
		},
	},
}
weapon_template.particle_fx_lookup = table.mirror_array_inplace(table.keys(weapon_template.particle_fx))

weapon_template.aim_assist_settings = {
	base_multiplier = 0.025,
	no_aim_input_multiplier = 0,
	max_range = 5,
	effective_max_range = 3,
	vertical_only = true,
	breed_scalars = {
		skaven_storm_vermin = 0.25,
		skaven_slave = 1,
		skaven_clan_rat = 1,
	},
}


weapon_template.wwise_dep_left_hand = { "wwise/two_handed_swords" }


local career_skill_vs = table.clone(weapon_template)
career_skill_vs.actions.action_career_release.default_smiter.damage_profile = "questing_knight_career_sword_vs"
career_skill_vs.actions.action_career_release.smiter_combo_1.damage_profile = "questing_knight_career_sword_vs"
career_skill_vs.actions.action_career_release.smiter_combo_2.damage_profile = "questing_knight_career_sword_stab_vs"
career_skill_vs.actions.action_career_release.default_tank.damage_profile = "questing_knight_career_sword_tank_vs"

return {
	["markus_questingknight_career_skill_weapon"] = table.clone(weapon_template),
	["markus_questingknight_career_skill_weapon_vs"] = table.clone(career_skill_vs)
}
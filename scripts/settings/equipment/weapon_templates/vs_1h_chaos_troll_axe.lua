





local action_one = "dark_pact_action_one"
local action_one_release = "dark_pact_action_one_release"
local action_one_hold = "dark_pact_action_one_hold"








local time_mod = 0.9
local extra_range_add = 1.1















local weapon_template = {}

local planted_decrease_movement_settings = {
    charge = {
        
        { buff_name = "planted_charging_decrease_movement", start_time = 0.0, external_multiplier = 0.2, },
    },
    light_attack_1 = {
        
        { buff_name = "planted_decrease_movement", start_time = 0.0, external_multiplier = 1.4, end_time = 0.35, },
        { buff_name = "planted_fast_decrease_movement", start_time = 0.35, external_multiplier = 0.6, end_time = 0.7, },
        { buff_name = "planted_fast_decrease_movement", start_time = 0.7, external_multiplier = 1.0, end_time = 1.0, },
        { buff_name = "planted_return_to_normal_walk_movement", start_time = 1.0, },
    },
    light_attack_2 = {
        
        { buff_name = "planted_decrease_movement", start_time = 0.0, external_multiplier = 1.4, end_time = 0.35, },
        { buff_name = "planted_fast_decrease_movement", start_time = 0.35, external_multiplier = 0.6, end_time = 0.7, },
        { buff_name = "planted_fast_decrease_movement", start_time = 0.7, external_multiplier = 1.0, end_time = 1.0, },
        { buff_name = "planted_return_to_normal_walk_movement", start_time = 1.0, },
    },
    heavy_attack = {
        
        { buff_name = "planted_fast_decrease_movement", start_time = 0.0, external_multiplier = 0.6, end_time = 0.1, },
        { buff_name = "planted_decrease_movement", start_time = 0.1, external_multiplier = 1.2, end_time = 0.7, },
        { buff_name = "planted_decrease_movement", start_time = 0.7, external_multiplier = 0.1, end_time = 1.0, },
        { buff_name = "planted_return_to_normal_walk_movement", start_time = 1.1, },

        
        { buff_name = "set_rotation_limit", start_time = 0.0, external_value = 0.1, end_time = 0.7, },
        { buff_name = "planted_decrease_rotation_speed", start_time = 0.0, external_multiplier = 0.5, end_time = 0.1, },
        { buff_name = "planted_decrease_rotation_speed", start_time = 0.1, external_multiplier = 0.5, end_time = 0.7, },
        { buff_name = "planted_decrease_rotation_speed", start_time = 0.7, external_multiplier = 0.75, end_time = 1.0, },
    },
}
local knockback_tables = {
    frenzy = {
        catapult = false, 
        catapult_players = false, 
        player_catapult_speed = 12,
        player_catapult_speed_z = 6,
        player_catapult_speed_blocked = 12, 
        player_catapult_speed_blocked_z = 6,
        player_knockback_speed = 10,
        player_knockback_speed_blocked = 12, 
    },
    scrambler = {
        catapult = true, 
        catapult_players = true, 
        player_catapult_speed = 12,
        player_catapult_speed_z = 6,
        player_catapult_speed_blocked = 12, 
        player_catapult_speed_blocked_z = 6,
        player_knockback_speed = 10,
        player_knockback_speed_blocked = 12, 
    },
}

weapon_template.actions = {
	[action_one] = {
        default = {
            uninterruptible = true,
            anim_event = "attack_cleave_charge",
            anim_end_event = "attack_finished",
            anim_end_event_condition_func = function(unit, end_reason)
                return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
            end,
            condition_func = function( action_user, input_extension, ammo_extension, current_action_extension )
                local ghost_mode_extenstion = ScriptUnit.has_extension(action_user, "ghost_mode_system")
                local is_in_ghost_mode = ghost_mode_extenstion:is_in_ghost_mode()
				return not is_in_ghost_mode
			end,
            total_time = math.huge,
            width_mod = 15,
            kind = "melee_start",
            attack_hold_input = action_one_hold,
			disallow_ghost_mode = true,

            buff_data = planted_decrease_movement_settings.charge,

            allowed_chain_actions = {
                
                { input=action_one_release, start_time = 0.0, end_time = 0.4, action=action_one, sub_action = "attack_sweep_1"},
                
				{ input=action_one_release, start_time = 1.2, action=action_one, sub_action = "attack_cleave"},
                { input=action_one_hold, start_time = 0.6, end_time = 1.5, action = nil, sub_action = nil, blocker = true},
                { auto_chain = true, start_time = 1.0, action=action_one, sub_action = "attack_cleave" },
                { input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
            },

            
            dedicated_target_range = 2,
            first_person_hit_anim = "shake_hit",
            
            hit_effect = "vs_chaos_troll_axe_light",
            
            
            weapon_action_hand = "left",
            impact_sound_event = "axe_boss_1h_hit",
            no_damage_impact_sound_event = "blunt_hit_armour",

            additional_critical_strike_chance = 0.1,
            
            use_precision_sweep = false,
        },
        default_2 = {
            uninterruptible = true,
            anim_event = "attack_cleave_charge",
            anim_end_event = "attack_finished",
            anim_end_event_condition_func = function(unit, end_reason)
                return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
            end,
            total_time = math.huge,
            
            width_mod = 15,
            kind = "melee_start",
            attack_hold_input = action_one_hold,
			disallow_ghost_mode = true,

            buff_data = planted_decrease_movement_settings.charge,

            allowed_chain_actions = {
                
                { input=action_one_release, start_time = 0.0, end_time = 0.4, action=action_one, sub_action = "attack_shove"},
                
				{ input=action_one_release, start_time = 1.2, action=action_one, sub_action = "attack_cleave"},
                { input=action_one_hold, start_time = 0.6, end_time = 1.5, action = nil, sub_action = nil, blocker = true},
                { auto_chain = true, start_time = 1.0, action=action_one, sub_action = "attack_cleave" },
                { input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
            },

            
            dedicated_target_range = 2,
            first_person_hit_anim = "shake_hit",
            
            hit_effect = "vs_chaos_troll_axe_light",
            
            
            weapon_action_hand = "left",
            impact_sound_event = "axe_1h_hit",
            no_damage_impact_sound_event = "blunt_hit_armour",

            additional_critical_strike_chance = 0.1,
            
            use_precision_sweep = false,
        },
        attack_sweep_1 = { 
            uninterruptible = true,
            anim_event = "attack_sweep",
            anim_end_event = "attack_finished",
            anim_end_event_condition_func = function(unit, end_reason)
                return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
            end,
            kind = "sweep",
            total_time = 2.0,
            range_mod = 1.65,
            width_mod = 15,
            push_radius = 2,
			push_angle = 100,
			outer_push_angle = 180,
            knockback_data = knockback_tables.frenzy,
			disallow_ghost_mode = true,

            buff_data = planted_decrease_movement_settings.light_attack_1,

            allowed_chain_actions = {
                
                { input=action_one, start_time = 1.0, end_time = 1.4, action=action_one, sub_action = "default_2" },
                { input=action_one, start_time = 1.4, action=action_one, sub_action = "default" },
            },
            damage_window_start = 0.7,
            damage_window_end = 1.0,

            additional_critical_strike_chance = 0.1,
            
            use_precision_sweep = false,
            damage_profile = "bile_troll_sweep",

            charge_value = "action_push",
            

            baked_sweep = {
                { 0.66666666666666663, -1.8822613954544067, 0.796661376953125, 0.089400291442871094, -0.30667805671691895, 0.57001036405563354, -0.14274714887142181, -0.74877232313156128 },
                { 0.72777777777777775, -1.5762981176376343, 1.541478157043457, -0.177154541015625, -0.12248215079307556, 0.60562592744827271, -0.092375651001930237, -0.78082150220870972 },
                { 0.78888888888888886, -0.63036453723907471, 2.1546974182128906, -0.50113296508789063, 0.18684490025043488, 0.53463190793991089, 0.181984543800354, -0.80382794141769409 },
                { 0.85000000000000009, 0.89459598064422607, 1.3095283508300781, -0.99616765975952148, 0.71464425325393677, 0.037033159285783768, 0.64314740896224976, -0.27253168821334839 },
                { 0.9111111111111112, 1.0260478258132935, 0.86502170562744141, -0.984100341796875, 0.65116786956787109, -0.20236849784851074, 0.72251617908477783, 0.11400776356458664 },
                { 0.97222222222222232, 0.95139610767364502, 0.85752487182617188, -1.0453472137451172, 0.62745779752731323, -0.28308898210525513, 0.70482343435287476, 0.1714099645614624 },
                { 1.0333333333333334, 0.80006849765777588, 0.87162017822265625, -1.1535282135009766, 0.62230223417282104, -0.37465962767601013, 0.66373801231384277, 0.17838723957538605 },
            },
            
            
            dedicated_target_range = 2,
            first_person_hit_anim = "shake_hit",
            
            hit_effect = "vs_chaos_troll_axe_light",
            
            
            weapon_action_hand = "left",
            impact_sound_event = "axe_boss_1h_hit",
            no_damage_impact_sound_event = "blunt_hit_armour",
        },
        attack_shove = { 
            uninterruptible = true,
            anim_event = "attack_shove",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			kind = "sweep",
            total_time = 2.4,
            
            push_radius = 2,
            push_angle = 100,
            outer_push_angle = 180,
            range_mod = 1.65,
            width_mod = 15,
			weapon_action_hand = "right",
            knockback_data = knockback_tables.frenzy,
			disallow_ghost_mode = true,

            buff_data = planted_decrease_movement_settings.light_attack_2,

			allowed_chain_actions = {
                
                { input=action_one_hold, start_time = 1.5, action=action_one, sub_action = "default" },
            },
            damage_window_start = 0.8,
            damage_window_end = 1.0,
            damage_profile = "bile_troll_shove",


            baked_sweep = {
                { 0.76666666666666672, 1.6097170114517212, 1.0190935134887695, 0.0203857421875, 0.57306748628616333, -0.49698379635810852, 0.63311827182769775, 0.15414947271347046 },
                { 0.81111111111111112, 0.79247987270355225, 1.718663215637207, -0.20057487487792969, 0.63987445831298828, -0.28940087556838989, 0.70368611812591553, 0.10785940289497375 },
                { 0.85555555555555562, -0.4243704080581665, 1.5426273345947266, -0.52113103866577148, 0.69885998964309692, 0.20150567591190338, 0.66369783878326416, -0.17462940514087677 },
                { 0.90000000000000013, -0.73248064517974854, 0.70730209350585938, -0.86429691314697266, 0.48985028266906738, 0.54126459360122681, 0.43248635530471802, -0.52918326854705811 },
                { 0.94444444444444453, -0.70714461803436279, 0.25938606262207031, -1.0028276443481445, 0.29752016067504883, 0.55856555700302124, 0.26563671231269836, -0.72727119922637939 },
                { 0.98888888888888893, -0.62946975231170654, 0.26620578765869141, -1.0348305702209473, 0.20485430955886841, 0.56864333152770996, 0.23652423918247223, -0.76074683666229248 },
                { 1.0333333333333334, -0.49745380878448486, 0.25841045379638672, -1.06121826171875, 0.15217585861682892, 0.56901562213897705, 0.26088941097259521, -0.76485323905944824 },
            },
            
            
            dedicated_target_range = 2,
            first_person_hit_anim = "shake_hit",
            
            hit_effect = "vs_chaos_troll_axe_light",
            
            
            impact_sound_event = "axe_boss_1h_hit",
            no_damage_impact_sound_event = "blunt_hit_armour",

            

            use_precision_sweep = false,
            damage_profile_inner = "medium_push",
			damage_profile_outer = "light_push",
			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0, 
		},
        attack_cleave = {
            uninterruptible = true,
            anim_event = "attack_cleave",
            anim_end_event = "attack_finished",
            anim_end_event_condition_func = function(unit, end_reason)
                return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
            end,
            total_time = 2.57,
            range_mod = extra_range_add * 1.65,
            width_mod = 80,
            kind = "sweep",
            weapon_action_hand = "left",
            knockback_data = knockback_tables.scrambler,
			disallow_ghost_mode = true,

            buff_data = planted_decrease_movement_settings.heavy_attack,

            allowed_chain_actions = {
                
                { input=action_one, start_time = 1.1, end_time = 1.6, action=action_one, sub_action = "default_2", release_required = action_one_hold },
                
                { input=action_one_hold, start_time = 1.6, action = action_one, sub_action = "default", release_required = action_one_hold },
            },
            
            enter_function = function( attacker_unit, input_extension )
                return input_extension:reset_release_input()
            end,
            damage_window_start = 0.55,
            damage_window_end = 0.7,
            
            dedicated_target_range = 2,
            first_person_hit_anim = "shake_hit",
            hit_effect = "vs_chaos_troll_axe_heavy",
            hit_stop_anim = "attack_hit",



            baked_sweep = {
                { 0.51666666666666672, -0.15640020370483398, 1.6442947387695313, 0.75056153535842896, -0.23560209572315216, -0.045070741325616837, 0.14998164772987366, -0.95914852619171143 },
                { 0.55277777777777781, -0.1056976318359375, 1.9147758483886719, 0.2601352334022522, -0.060761716216802597, 0.0019730490166693926, 0.16734115779399872, -0.98402291536331177 },
                { 0.58888888888888891, -0.060954093933105469, 2.0885553359985352, -0.43685537576675415, 0.35764282941818237, 0.046921469271183014, 0.16050530970096588, -0.91876441240310669 },
                { 0.625, -0.074651718139648438, 1.9756250381469727, -1.1949501037597656, 0.74139928817749023, 0.048103440552949905, 0.11233433336019516, -0.6598440408706665 },
                { 0.66111111111111109, -0.11463689804077148, 1.4918384552001953, -1.8755917549133301, 0.87205129861831665, -0.00081769900862127542, 0.039608251303434372, -0.48780843615531921 },
                { 0.69722222222222219, -0.11756229400634766, 1.4331035614013672, -1.9364807605743408, 0.87922936677932739, -0.0062726503238081932, 0.03244076669216156, -0.47525149583816528 },
                { 0.73333333333333328, -0.11729145050048828, 1.4334354400634766, -1.9373290538787842, 0.87996041774749756, -0.0052665802650153637, 0.032662246376276016, -0.47389358282089233 },
            },

            
            impact_sound_event = "axe_boss_1h_hit",
            no_damage_impact_sound_event = "blunt_hit_armour",
            charge_value = "heavy_attack",

            additional_critical_strike_chance = 0.1,
            
            use_precision_sweep = false,
            
            damage_profile = "bile_troll_smiter",
        },
	},
   

    action_inspect = ActionTemplates.action_inspect,
    action_wield = ActionTemplates.wield,
}

weapon_template.weapon_sway_settings = {
	camera_look_sensitivity = 1,
	look_sensitivity = 0.5,
	sway_range = 1.0,
	lerp_speed = math.huge,
	
	recenter_acc = 5,
	recetner_dampening = 1,
	recenter_max_vel = 5,
}
weapon_template.left_hand_unit = "units/weapons/player/dark_pact/wpn_chaos_troll/wpn_chaos_troll_01"
weapon_template.left_hand_attachment_node_linking = AttachmentNodeLinking.vs_chaos_troll_axe.left
weapon_template.right_hand_unit = "units/weapons/player/wpn_invisible_weapon"
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.vs_chaos_troll_axe.right
weapon_template.display_unit = "units/weapons/weapon_display/display_1h_axes"
weapon_template.wield_anim = "to_1h_axe"
weapon_template.buff_type = "MELEE_1H"
weapon_template.weapon_type = "AXE_1H"
weapon_template.max_fatigue_points = 6






weapon_template.buffs = {
	
	
}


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
	vertical_only = true,
	breed_scalars = {
		skaven_storm_vermin = 1,
		skaven_slave = 0.5,  
		skaven_clan_rat = 0.5,
	},
}

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	4,
		[DamageTypes.CLEAVE] = 			1,
		[DamageTypes.SPEED] = 			3,
		[DamageTypes.STAGGER] = 		2,
		[DamageTypes.DAMAGE] = 			5,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	5,
		[DamageTypes.CLEAVE] = 			0,
		[DamageTypes.SPEED] = 			3,
		[DamageTypes.STAGGER] = 		2,
		[DamageTypes.DAMAGE] = 			4,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_high_damage",
	"weapon_keyword_armour_piercing",
	"weapon_keyword_shield_breaking",
}

weapon_template.tooltip_compare = {
	light = {
		action_name = action_one,
		sub_action_name = "light_attack_left",
	},
	heavy = {
		action_name = action_one,
		sub_action_name = "heavy_attack_left",
	},
}

weapon_template.tooltip_detail = {
	light = {
		action_name = action_one,
		sub_action_name = "default",
	},
	heavy = {
		action_name = action_one,
		sub_action_name = "default",
	},
	
	
	
	
}



weapon_template.wwise_dep_right_hand = { "wwise/one_handed_axes" }





return {
	["vs_chaos_troll_axe"] = weapon_template,
	
}
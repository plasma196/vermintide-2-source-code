



local weapon_template = {}
weapon_template.actions = {
	action_one = {
		
		default = {
			anim_event = "attack_shoot",
			
			total_time = 0.5,
			anim_event_secondary = "reload",
			total_time_secondary = 2,
			kind = "handgun",
			fire_at_gaze_setting = "tobii_fire_at_gaze_repeating_pistol",
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.2, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.1, action="action_one", sub_action = "default", release_required = "action_one_hold"},
				{ input="action_one_hold", start_time = 0.3, action="action_one", sub_action = "default"},
				{ input="action_two", start_time = 0.3, action="action_two", sub_action = "default"},
				{ input="weapon_reload", start_time = 0.1, action="weapon_reload", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
			
				input_extension:clear_input_buffer()
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.1,
			damage_window_end = 0,
			ammo_usage = 1,
			reload_time = 1.25,
			fire_time = 0.0,
				
			damage_profile = "shot_machinegun",
			
			hit_effect = "bullet_impact",
			charge_value = "bullet_hit",
			alert_sound_range_fire = 10,
			alert_sound_range_hit = 1.5,
			reload_when_out_of_ammo = true,
			apply_recoil = true,
			recoil_settings = {
				vertical_climb = 0.75,
				horizontal_climb = 0,
				climb_duration = 0.1,
				restore_duration = 0.15,
				climb_function = math.easeInCubic,
				restore_function = math.ease_out_quad,
			},

			headshot_multiplier = 2,
			
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.6, 
			aim_assist_auto_hit_chance = 0.5,
			aim_assist_ramp_decay_delay = 0.1, 
		},
		
		bullet_spray = {
			anim_event = "attack_shoot",
			total_time = 1.0,
			kind = "shotgun",
			fire_at_gaze_setting = "tobii_fire_at_gaze_repeating_pistol",
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
				{ input="weapon_reload", start_time = 0, action="weapon_reload", sub_action = "default"},
				{ auto_chain = true, start_time = 1.0, action="weapon_reload", sub_action = "default"},
			},
			damage_window_start = 0,
			damage_window_end = 0,
			ammo_usage = 1,
			ammo_requirement = 1,
			special_ammo_thing = true,
			use_ammo_at_time = 0.3,
			reload_time = 2.5,
			fire_time = 0,
			
			num_layers_spread = 1,
			bullseye = false,
			spread_pitch = 0.5,
				
			damage_profile = "shot_machinegun_shotgun",
			
			headshot_multiplier = 2,
			
			hit_effect = "bullet_impact",
			charge_value = "light_attack",
			alert_sound_range_fire = 12,
			alert_sound_range_hit = 2,
			reload_when_out_of_ammo = true,
			play_reload_animation = true,
			spread_template_override = "repeating_handgun_special",
			shot_count = 8,
			range = 50,
			apply_recoil = true,
			recoil_settings = {
				vertical_climb = 2,
				horizontal_climb = -4,
				climb_duration = 0.2,
				restore_duration = 0.5,
				climb_function = math.easeInCubic,
				restore_function = math.ease_out_quad,
			},
			hit_mass_count = LINESMAN_HIT_MASS_COUNT
		},
	},
	action_two = {
		default = {
			anim_event = "lock_target",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			hold_input = "action_two_hold",
			allow_hold_toggle = true,
			minimum_hold_time = 0.5,
			ammo_requirement = 1,
			can_abort_reload = true,
			total_time = math.huge,
			kind = "aim",
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.4,
				
				},
			},
			fire_at_gaze_setting = "tobii_fire_at_gaze_repeating_pistol",
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.6, action="action_one", sub_action = "bullet_spray"},
				{ input="weapon_reload", start_time = 0.6, action="weapon_reload", sub_action = "default"},
			},
			spread_template_override = "repeating_handgun_special",
			aim_sound_event = "weapon_repeater_special_cylinder",
			unaim_sound_event = "stop_weapon_repeater_special_cylinder",
			aim_sound_delay = 0.6,

			crosshair_style = "shotgun",
			
			zoom_condition_function = function()
				return false
			end,

			condition_func = function(unit, input_extension, ammo_extension)

				if ammo_extension and (ammo_extension:total_remaining_ammo() <= 0 or ammo_extension:is_reloading()) then
					return false
				end

				return true
			end,
		},
	},
	weapon_reload = ActionTemplates.reload,
    action_inspect = ActionTemplates.action_inspect,
    action_wield = ActionTemplates.wield,
}
weapon_template.ammo_data = {
	reload_time = 1.5,
	ammo_per_reload = 8,
	ammo_per_clip = 8,
	max_ammo = 40,
	reload_on_ammo_pickup = true,
	play_reload_anim_on_wield_reload = true,
	should_update_anim_ammo = true,
	ammo_hand = "right",
}
weapon_template.default_spread_template = "repeating_pistol"
weapon_template.spread_lerp_speed = 5.0 
weapon_template.right_hand_unit = "units/weapons/player/wpn_emp_pistol_01_t1/wpn_emp_pistol_01_t1"
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.repeater_pistol
weapon_template.display_unit = "units/weapons/weapon_display/display_repeating_pistols"
weapon_template.wield_anim = "to_repeater_pistol"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/ranged/repeater_pistol"
weapon_template.crosshair_style = "default"
weapon_template.fire_at_gaze_setting = "tobii_fire_at_gaze_repeating_pistol"
weapon_template.reload_event = "reload"
weapon_template.buff_type = "RANGED"
weapon_template.weapon_type = "REPEATING_PISTOL"
weapon_template.dodge_count = 3

weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.0 },
	change_dodge_speed = { external_optional_multiplier = 1.0 },
}
weapon_template.attack_meta_data = {
	can_charge_shot = false,
	aim_at_node = "j_neck",
	effective_against = bit.bor(BreedCategory.Berserker, BreedCategory.Special, BreedCategory.Armored),
}

weapon_template.aim_assist_settings = {
	base_multiplier = 0.15,
	no_aim_input_multiplier = 0,
	max_range = 22,
	effective_max_range = 10,
	can_charge_shot = true,
	aim_at_node = "j_neck",
	aim_at_node_charged = "j_spine",
	breed_scalars = {
		skaven_storm_vermin = 1.0,
		skaven_slave = 1,  
		skaven_clan_rat = 1,
	},
}


weapon_template.wwise_dep_right_hand = { "wwise/repeating_handgun_pistol" }

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	3,
		[DamageTypes.CLEAVE] = 			2,
		[DamageTypes.SPEED] = 			7,
		[DamageTypes.STAGGER] = 		1,
		[DamageTypes.DAMAGE] = 			3,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	5,
		[DamageTypes.CLEAVE] = 			7,
		[DamageTypes.SPEED] = 			1,
		[DamageTypes.STAGGER] = 		0,
		[DamageTypes.DAMAGE] = 			7,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_rapid_fire",
	"weapon_keyword_close_range",
	"weapon_keyword_high_damage",
}

weapon_template.tooltip_compare = {
	light = {
		action_name = "action_one",
		sub_action_name = "default",
	},
	heavy = {
		action_name = "action_one",
		sub_action_name = "bullet_spray",
	},
}

weapon_template.tooltip_detail = {
	light = {
		action_name = "action_one",
		sub_action_name = "default",
	},
	heavy = {
		action_name = "action_two",
		sub_action_name = "default",
	},
}



local repeating_pistol_template_1_vs = table.clone(weapon_template)
repeating_pistol_template_1_vs.actions.action_one.default.damage_profile = "shot_machinegun_vs"
repeating_pistol_template_1_vs.actions.action_one.bullet_spray.damage_profile = "shot_machinegun_shotgun_vs"






return {
	["repeating_pistol_template_1"] = table.clone(weapon_template),
	["repeating_pistol_template_1_vs"] = table.clone(repeating_pistol_template_1_vs) 
}

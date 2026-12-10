


local NUM_PROJECTILES = 1

local weapon_template = {}
weapon_template.actions = {
	action_career_hold = {
		default = {
			uninterruptible = true,
			anim_event = "scholar_burning_head_ability_charge",
			anim_end_event = "ability_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			
			aim_time = 0.0,
			total_time = math.huge,
			kind = "career_true_flight_aim",
			aim_obstructed_by_walls = true,			

			num_projectiles = NUM_PROJECTILES,
			
			init_flow_event = "burning_head_init",
			
			default_zoom = "zoom_in_trueflight",
			zoom_thresholds = { "zoom_in_trueflight", "zoom_in" },
			zoom_condition_function = function()
				return true
			end,
			
			allowed_chain_actions = {
				{ input = "action_two", start_time = 0, action = "action_two", sub_action = "default" },
				{ input = "weapon_reload", start_time = 0, action = "action_two", sub_action = "default" },
				{ input = "action_career_release", start_time = 0.1, action = "action_career_release", sub_action = "default" },
				{ input = "action_career_not_hold", start_time = 0.1, action = "action_career_release", sub_action = "default" },
				
			},
			
			charge_sound_name = "Play_weapon_ability_pyromancer_skull_spawn",
			charge_sound_stop_event = "Stop_weapon_ability_pyromancer_skull_spawn",
			charge_sound_husk_name = "Play_weapon_ability_pyromancer_skull_spawn_husk",
			charge_sound_husk_stop_event = "Stop_weapon_ability_pyromancer_skull_spawn_husk",
			weapon_action_hand = "left",
		},
	},
	action_career_release = {
		default = {
			uninterruptible = true,
			anim_end_event = "ability_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			anim_event = "scholar_burning_head_ability_shoot",
			total_time = 1,
			kind = "career_bw_one",
			allowed_chain_actions = { },
			damage_window_start = 0.1,
			damage_window_end = 0,
			ammo_usage = 0,
			reload_time = 2.5,
			fire_time = 0.2,
			hit_effect = "sienna_scholar_career_ability",
			charge_value = "light_attack",
			alert_sound_range_fire = 12,
			alert_sound_range_hit = 20,
			
			speed = 3500,
			
			num_projectiles = NUM_PROJECTILES,
			
			no_headshot_sound = true,
			
			default_zoom = "zoom_in_trueflight",
			zoom_thresholds = { "zoom_in_trueflight", "zoom_in" },
			zoom_condition_function = function()
				return true
			end,
			
			fire_sound_event = "Play_weapon_ability_pyromancer_skull_shoot",
			fire_sound_on_husk = true,
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,
			
			ignore_shield_hit = true,
			

			projectile_info = Projectiles.burning_head,
			impact_data = {
				bounce_on_level_units = true,
				max_bounces = 8,
				
				damage_profile = "fire_spear_trueflight",
			},
			
			spread_template_override = "spear",
			
			true_flight_template = "active_ability_sienna_scholar",
			
			sphere_sweep_radius = 2,
			sphere_sweep_length = 50,
			sphere_sweep_max_nr_of_results = 100,
			sphere_sweep_dot_threshold = 0.5,
			
			reset_aim_on_attack = true,
			apply_recoil = true,
			recoil_settings = {
				vertical_climb = -1,
				horizontal_climb = 0,
				climb_duration = 0.1,
				restore_duration = 0.2,
				climb_function = math.easeInCubic,
				restore_function = math.ease_out_quad,
			},
			weapon_action_hand = "left",
		},
	},
	action_two = {
		default = {
			anim_event = "scholar_burning_head_ability_cancel",
			anim_end_event = "ability_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			total_time = 0.65,
			kind = "career_dummy",
			allowed_chain_actions = { },
			weapon_action_hand = "left",
		},
	},
    action_inspect = ActionTemplates.action_inspect,
    action_wield = ActionTemplates.wield,
}
weapon_template.ammo_data = {
	reload_time = 0.0,
	ammo_immediately_available = true,
	ammo_per_reload = 1,
	ammo_per_clip = 1,
	max_ammo = math.huge,
	ammo_unit_attachment_node_linking = AttachmentNodeLinking.burning_head,
	ammo_hand = "left",
}

weapon_template.attack_meta_data = {
	minimum_charge_time = 0.55,
	always_charge_before_firing = true,
	charge_shot_delay = 0.1,
	can_charge_shot = true,
	aim_at_node = "j_spine1",
	aim_at_node_charged = "j_head",
	base_action_name = "action_career_release",
	charged_attack_action_name = "default",
	charge_when_obstructed = true,
	ignore_enemies_for_obstruction = false,
	ignore_enemies_for_obstruction_charged = false,
	ignore_allies_for_obstruction = true,
	ignore_allies_for_obstruction_charged = true,
}

weapon_template.default_spread_template = "sparks"
weapon_template.left_hand_unit = "units/weapons/player/wpn_invisible_weapon"
weapon_template.left_hand_attachment_node_linking = AttachmentNodeLinking.one_handed_melee_weapon.left
weapon_template.display_unit = "units/weapons/weapon_display/display_staff"
weapon_template.wield_anim = "to_staff"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/career/skill_scholar"
weapon_template.load_state_machine = false
weapon_template.crosshair_style = "default"
weapon_template.buff_type = "RANGED_ABILITY"
weapon_template.weapon_type = "FIRE_STAFF"
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.0 },
	change_dodge_speed = { external_optional_multiplier = 1.0 },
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




return { ["sienna_scholar_career_skill_weapon"] = table.clone(weapon_template) }
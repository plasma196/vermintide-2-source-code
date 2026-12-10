


local weapon_template = {}


weapon_template.actions = {
	action_one = {
		
		default = {
			uninterruptible = true,
			anim_event = "attack_shoot_rapid_right",
			total_time = 1,
			kind = "charged_projectile",
			fire_at_gaze_setting = "tobii_fire_at_gaze_spark_spear",
			anim_time_scale = 1.5,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.5,
				end_time = 0.2,
				},
			},
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.2, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.2, action="action_one", sub_action = "rapid_left", hold_allowed=true},
				{ input="action_two_hold", start_time = 0.2, end_time = math.huge, action="action_two", sub_action = "default"},
				{ input="weapon_reload", start_time = 0.2, action="weapon_reload", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				input_extension:reset_release_input()
				input_extension:clear_input_buffer()
				return
			end,
			
			
			hit_effect = "staff_spark",
			fire_time = 0.1,
			overcharge_type = "spark",
			is_spell = true,
			hold_input = "action_one_hold", 
			minimum_hold_time = 2.0,
			
			speed = 9000,

			fire_sound_event = "weapon_staff_spark_spear",
			fire_sound_event_parameter = "drakegun_charge_fire",
			fire_sound_on_husk = true,

			cleave_distribution = {
				attack = 0.15,
				impact = 0.15,
			},

			
			projectile_info = Projectiles.spark,
			impact_data = {
				targets = 1,
				wall_nail = true,
				depth = 0.075,
				depth_offset = -0.6,
				
				damage_profile = "fire_spark",
			},
			timed_data = {
				life_time = 1.5,
				sound_event_name = "magic_hit",
			},
			
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.6, 
			aim_assist_ramp_decay_delay = 0.1, 
			
			apply_recoil = true,
			recoil_settings = {
				vertical_climb = 0,
				horizontal_climb = 1,
				climb_duration = 0.05,
				restore_duration = 0.1,
				climb_function = math.easeInCubic,
				restore_function = math.ease_out_quad,
			},
		},
		
		rapid_left = {
			uninterruptible = true,
			anim_event = "attack_shoot_rapid_left",
			total_time = 1,
			kind = "charged_projectile",
			fire_at_gaze_setting = "tobii_fire_at_gaze_spark_spear",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.5,
				end_time = 0.2,
				},
			},
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.2, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.2, action="action_one", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.20, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.4, end_time = math.huge, action="action_two", sub_action = "default"},
				{ input="weapon_reload", start_time = 0.2, action="weapon_reload", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				input_extension:clear_input_buffer()
				return
			end,
			attack_template = "wizard_staff_spark",
			
			
			hit_effect = "staff_spark",
			fire_time = 0.1,
			overcharge_type = "spark",
			is_spell = true,
			
			speed = 9000,

			fire_sound_event = "weapon_staff_spark_spear",
			fire_sound_event_parameter = "drakegun_charge_fire",
			fire_sound_on_husk = true,

			cleave_distribution = {
				attack = 0.15,
				impact = 0.15,
			},

			
			projectile_info = Projectiles.spark,
			impact_data = {
				targets = 1,
				wall_nail = true,
				depth = 0.075,
				depth_offset = -0.6,
				
				damage_profile = "fire_spark",
			},
			timed_data = {
				life_time = 1.5,
				sound_event_name = "magic_hit",
			},
			
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.6, 
			aim_assist_ramp_decay_delay = 0.1, 
			apply_recoil = true,
			recoil_settings = {
				vertical_climb = 0,
				horizontal_climb = -1,
				climb_duration = 0.05,
				restore_duration = 0.1,
				climb_function = math.easeInCubic,
				restore_function = math.ease_out_quad,
			},
		},
		
		shoot_charged = {
			anim_event = "attack_shoot_spear_charged",
			total_time = 1,
			anim_time_scale = 1.5,
			kind = "charged_projectile",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.5,
				end_time = 0.3,
				},
			},
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.3, action="action_one", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_one_hold", start_time = 0.3, action="action_one", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_two_hold", start_time = 0.3, end_time = math.huge, action="action_two", sub_action = "default"},
				{ input="weapon_reload_hold", start_time = 0.3, action="weapon_reload", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				input_extension:reset_release_input()
				input_extension:clear_input_buffer()
				return
			end,
			damage_window_start = 0.1,
			damage_window_end = 0,
			ammo_usage = 1,
			reload_time = 2.5,
			fire_time = 0.05,
			hit_effect = "staff_spear",
			charge_value = "light_attack",
			alert_sound_range_fire = 12,
			alert_sound_range_hit = 20,
			reload_when_out_of_ammo = true,
			overcharge_type = "spear",
			is_spell = true,
			
			speed = 5000,

			fire_sound_event = "weapon_staff_spark_spear_charged",
			fire_sound_event_parameter = "drakegun_charge_fire",
			fire_sound_on_husk = true,

			projectile_info = Projectiles.spear,
			impact_data = {
				
				damage_profile = "fire_spear",
			},
			timed_data = {
				life_time = 1.5,
				sound_event_name = "magic_hit",
			},
			spread_template_override = "spear",
			
			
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
		},
		
		shoot_charged_2 = {
			anim_event = "attack_shoot_spear_charged",
			total_time = 1,
			anim_time_scale = 1.5,
			kind = "charged_projectile",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.5,
				end_time = 0.3,
				},
			},
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.4, action="action_one", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_two_hold", start_time = 0.4, end_time = math.huge, action="action_two", sub_action = "default"},
				{ input="weapon_reload_hold", start_time = 0.4, action="weapon_reload", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				input_extension:reset_release_input()
				input_extension:clear_input_buffer()
			end,
			damage_window_start = 0.1,
			damage_window_end = 0,
			ammo_usage = 1,
			reload_time = 2.5,
			fire_time = 0.01,
			hit_effect = "staff_spear",
			charge_value = "light_attack",
			alert_sound_range_fire = 12,
			alert_sound_range_hit = 20,
			reload_when_out_of_ammo = true,
			overcharge_type = "spear_2",
			is_spell = true,
			
			speed = 5000,

			fire_sound_event = "weapon_staff_spark_spear_charged",
			fire_sound_event_parameter = "drakegun_charge_fire",
			fire_sound_on_husk = true,

			projectile_info = Projectiles.spear,
			impact_data = {
				
				damage_profile = "fire_spear_2",
			},
			timed_data = {
				life_time = 1.5,
				sound_event_name = "magic_hit",
			},
			spread_template_override = "spear",
			
			true_flight_template = "sniper",
			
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
		},
		
		shoot_charged_3 = {
			anim_event = "attack_shoot_spear_charged",
			total_time = 1,
			anim_time_scale = 1.5,
			kind = "charged_projectile",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.5,
				end_time = 0.3,
				},
			},
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.5, action="action_one", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_two_hold", start_time = 0.5, end_time = math.huge, action="action_two", sub_action = "default"},
				{ input="weapon_reload_hold", start_time = 0.5, action="weapon_reload", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				input_extension:reset_release_input()
				input_extension:clear_input_buffer()
			end,
			damage_window_start = 0.1,
			damage_window_end = 0,
			ammo_usage = 1,
			reload_time = 2.5,
			fire_time = 0.01,
			hit_effect = "staff_spear",
			charge_value = "light_attack",
			alert_sound_range_fire = 12,
			alert_sound_range_hit = 20,
			reload_when_out_of_ammo = true,
			overcharge_type = "spear_3",
			is_spell = true,
			forced_charge_level = 1,
			
			speed = 5000,

			fire_sound_event = "weapon_staff_spark_spear_charged",
			fire_sound_event_parameter = "drakegun_charge_fire",
			fire_sound_on_husk = true,

			projectile_info = Projectiles.spear,
			
			ignore_shield_hit = true,
			impact_data = {
				
				damage_profile = "fire_spear_3",
			},
			timed_data = {
				life_time = 1.5,
				sound_event_name = "magic_hit",
			},
			spread_template_override = "spear",
			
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
		},
	},
	action_two = {
		default = {
			anim_event = "attack_charge_spear",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			hold_input = "action_two_hold",
			minimum_hold_time = 0.2,
			total_time = math.huge,
			kind = "aim",
			anim_time_scale = 1.0,
			scale_anim_by_charge_time_buff = true,
			scale_chain_window_by_charge_time_buff = true,
			
			zoom_condition_function = function()
				return false
			end,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.25,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "shoot_charged_3"},
				{ input="action_one", start_time = 0.6, action="action_one", sub_action = "shoot_charged_2"},
				{ input="action_one", start_time = 0.4, action="action_one", sub_action = "shoot_charged"},
				{ input="weapon_reload", start_time = 0.0, action="weapon_reload", sub_action = "default"},
			},
			max_targets = 1,
			
			overcharge_interval = 0.3,
			overcharge_type = "drakegun_charging",
			
			sphere_sweep_radius = 1.5,
			sphere_sweep_length = 100,
			sphere_sweep_max_nr_of_results = 100,
			sphere_sweep_dot_threshold = 0.7,
			
			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.3, 
			
			
			spread_template_override = "spear",
			charge_sound_name = "player_combat_weapon_staff_charge",
			charge_sound_stop_event = "player_combat_weapon_staff_charge_down",
			charge_sound_switch = "projectile_charge_sound",
			charge_time = 1.25,
			charge_sound_husk_name = "player_combat_weapon_staff_charge_husk",
			charge_sound_husk_stop_event = "stop_player_combat_weapon_staff_charge_husk",
			
			charge_ready_sound_event = "hud_gameplay_stance_deactivate",
			
			aim_sound_delay = 0.5,
			aim_sound_event = "Play_weapon_staff_spear_charge_1",
			heavy_aim_flow_delay = 1.25,
			aim_zoom_delay = 1.25,
			heavy_aim_sound_event = "Play_weapon_staff_spear_charge_2",
		},
	},
	weapon_reload = {
		default = {
			anim_event = "cooldown_start",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			hold_input = "weapon_reload_hold",
			do_not_validate_with_hold = true,
			minimum_hold_time = 0.5,
			total_time = math.huge,
			kind = "charge",
			enter_function = function( attacker_unit, input_extension )
				input_extension:reset_release_input()
				input_extension:clear_input_buffer()
				return
			end,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.2,
				end_time = math.huge,
				},
			},
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.2, action="action_wield", sub_action = "default"},
			},
			vent_overcharge = true,
			uninterruptible = true,
			charge_time = 3,
			charge_anim_variable = nil,
			charge_effect_material_name = "Fire",
			charge_effect_material_variable_name = "intensity",
			
			charge_sound_name = "player_combat_weapon_staff_cooldown",
			charge_sound_stop_event = "stop_player_combat_weapon_staff_cooldown",
			charge_sound_switch = "projectile_charge_sound",
			charge_sound_parameter_name = "drakegun_charge_fire",
			condition_func = function( action_user, input_extension )
				local overcharge_extension = ScriptUnit.extension( action_user, "overcharge_system" )

				return overcharge_extension:get_overcharge_value() ~= 0
			end,

			chain_condition_func = function( action_user, input_extension )
				local overcharge_extension = ScriptUnit.extension( action_user, "overcharge_system" )

				return overcharge_extension:get_overcharge_value() ~= 0
			end
		},
	},
    action_inspect = ActionTemplates.action_inspect,
    action_wield = ActionTemplates.wield,
}
weapon_template.overcharge_data = {
	explosion_template = "overcharge_explosion_brw",
	overcharge_threshold = 10,
	overcharge_value_decrease_rate = 1.0,
	time_until_overcharge_decreases = 0.5,
	hit_overcharge_threshold_sound = "ui_special_attack_ready",
	max_value = 40,
}
weapon_template.attack_meta_data = {
	minimum_charge_time = 0.6,
	can_charge_shot = true,
	aim_data = {min_radius = math.pi/72, min_radius_pseudo_random_c = 0.30210, max_radius = math.pi/16, max_radius_pseudo_random_c = 0.05570},
	aim_data_charged = {min_radius = math.pi/72, min_radius_pseudo_random_c = 0.05570, max_radius = math.pi/16, max_radius_pseudo_random_c = 0.01475},
	aim_at_node = "j_spine1",
	aim_at_node_charged = "j_head",
	charged_attack_action_name = "shoot_charged",
	charge_when_obstructed = true,
	ignore_enemies_for_obstruction = true,
	ignore_enemies_for_obstruction_charged = true,
	effective_against = bit.bor(BreedCategory.Infantry, BreedCategory.Berserker),
	effective_against_charged = bit.bor(BreedCategory.Berserker, BreedCategory.Special, BreedCategory.Armored),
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
weapon_template.default_spread_template = "sparks"


weapon_template.right_hand_unit = "units/weapons/player/wpn_brw_skullstaff/wpn_brw_skullstaff"
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.spear_staff
weapon_template.left_hand_unit = "units/weapons/player/wpn_fireball/wpn_fireball"
weapon_template.left_hand_attachment_node_linking = AttachmentNodeLinking.fireball
weapon_template.display_unit = "units/weapons/weapon_display/display_staff"
weapon_template.wield_anim = "to_staff"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/ranged/staff"
weapon_template.crosshair_style = "arrows"
weapon_template.buff_type = "RANGED"
weapon_template.weapon_type = "FIRE_STAFF"
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.0 },
	change_dodge_speed = { external_optional_multiplier = 1.0 },
}


weapon_template.wwise_dep_right_hand = { "wwise/staff" }

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	2,
		[DamageTypes.CLEAVE] = 			0,
		[DamageTypes.SPEED] = 			7,
		[DamageTypes.STAGGER] = 		0,
		[DamageTypes.DAMAGE] = 			3,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	7,
		[DamageTypes.CLEAVE] = 			3,
		[DamageTypes.SPEED] = 			2,
		[DamageTypes.STAGGER] = 		4,
		[DamageTypes.DAMAGE] = 			6,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_rapid_fire",
	"weapon_keyword_headshotting",
	"weapon_keyword_sniper",
}

weapon_template.tooltip_compare = {
	light = {
		action_name = "action_one",
		sub_action_name = "rapid_left",
	},
	heavy = {
		action_name = "action_one",
		sub_action_name = "shoot_charged",
	},
}

weapon_template.tooltip_detail = {
	light = {
		action_name = "action_one",
		sub_action_name = "default",
	},
	heavy = {
		custom_chain = true,
		{ action_name = "action_one", sub_action_name = "shoot_charged", chain_start_time = 0.4 },
		{ action_name = "action_one", sub_action_name = "shoot_charged_2", chain_start_time = 0.6 },
		{ action_name = "action_one", sub_action_name = "shoot_charged_3", chain_start_time = 1.25 },
	},
}


local weapon_template_vs = table.clone(weapon_template)
weapon_template_vs.actions.action_one.default.impact_data.damage_profile = "fire_spark_vs"
weapon_template_vs.actions.action_one.rapid_left.impact_data.damage_profile = "fire_spark_vs"





return {
	["staff_spark_spear_template_1"] = table.clone(weapon_template),
	["staff_spark_spear_template_1_vs"] = table.clone(weapon_template) }
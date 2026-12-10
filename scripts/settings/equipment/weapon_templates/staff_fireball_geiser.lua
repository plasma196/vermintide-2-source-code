


local weapon_template = {}


weapon_template.actions = {
	action_one = {
		
		default = {
			anim_event = "attack_shoot_fireball",
			total_time = 0.6,
			kind = "charged_projectile",
			fire_at_gaze_setting = "tobii_fire_at_gaze_fireball",
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.75, action="action_one", sub_action = "default",release_required = "action_one_hold"},
				{ input="action_two", start_time = 0.6, action="action_two", sub_action = "default"},
				{ input="weapon_reload", start_time = 0.4, action="weapon_reload", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				input_extension:clear_input_buffer()
				return input_extension:reset_release_input()
			end,
			fire_time = 0.27,
			charge_value = "light_attack",
			alert_sound_range_fire = 12,
			alert_sound_range_hit = 2,
			overcharge_type = "fireball_basic",
			hit_effect = "fireball_impact",
			is_spell = true,
			
			speed = 7000,

			fire_sound_event = "player_combat_weapon_staff_fireball_fire",
			fire_sound_event_parameter = "drakegun_charge_fire",
			fire_sound_on_husk = true,

			projectile_info = Projectiles.fireball,
			impact_data = {
				damage_profile = "staff_fireball",
			},
			timed_data = {
				life_time = 1.5,
				aoe = ExplosionTemplates.fireball,
			},
			
			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.3, 
			apply_recoil = true,
			recoil_settings = {
				vertical_climb = -1,
				horizontal_climb = 0,
				climb_duration = 0.2,
				restore_duration = 0.2,
				climb_function = math.easeInCubic,
				restore_function = math.ease_out_quad,
			},
		},
		
		geiser_launch = {
			anim_event = "attack_geiser_placed",
			anim_end_event = "attack_finished",
			total_time = 1,
			kind = "geiser",
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.75,
				
				},
			},
			fire_at_gaze_setting = "tobii_fire_at_gaze_geiser",

			speed = 1600, 
			projectile_info = Projectiles.default, 
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.6, action="action_one", sub_action = "default",release_required = "action_two_hold"},
				{ input="action_two", start_time = 0.4, action="action_two", sub_action = "default"},
				{ input="weapon_reload", start_time = 0.2, action="weapon_reload", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				input_extension:reset_release_input()
				input_extension:clear_input_buffer()
				return
			end,
			
			damage_window_start = 0.1,
			damage_window_end = 0,
			fire_time = 0,
			
			damage_profile = "geiser",
			aoe_name = "conflag",
			
			particle_effect = "fx/wpnfx_staff_geiser_fire", 
			particle_radius_variable = "spawn_cylinder",
			overcharge_type = "geiser_charged",
			overcharge_type_heavy = "geiser_charged_2",
			fire_sound_event = "player_combat_weapon_staff_geiser_fire",
			fire_sound_event_parameter = "drakegun_charge_fire",
			fire_sound_on_husk = true,
			alert_enemies = true,
			alert_sound_range_fire = 12,
			is_spell = true,
			
			apply_recoil = true,
			recoil_settings = {
				vertical_climb = 5,
				horizontal_climb = -1,
				climb_duration = 0.4,
				restore_duration = 0.3,
				climb_function = math.easeInCubic,
				restore_function = math.ease_out_quad,
			},
		},
	},
	action_two = {
		default = {
			anim_event = "attack_geiser_start",
			anim_end_event = "attack_geiser_end",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			fire_time = 0.1,
			hold_input = "action_two_hold",
			minimum_hold_time = 0.2,
			total_time = math.huge,
			kind = "geiser_targeting",
			scale_anim_by_charge_time_buff = false,
			scale_chain_window_by_charge_time_buff = true,
			buff_data =
			{
				{
				buff_name = "planted_casting_long_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.1,
				
				},
			},
			fire_at_gaze_setting = "tobii_fire_at_gaze_geiser",
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.2, action="action_one", sub_action = "geiser_launch"},
				{ input="weapon_reload", start_time = 0.3, action="weapon_reload", sub_action = "default"},
				
			},
			enter_function = function( attacker_unit, input_extension )
				input_extension:reset_release_input()
				input_extension:clear_input_buffer()
				return
			end,
			attack_template = "wizard_staff",

			crosshair_style = "dot",
			
			overcharge_interval = 0.3, 
			overcharge_type = "charging",
			
			speed = 15, 
			angle = 0, 
			height = 6, 
			gravity = -9.82, 
			min_radius = 0.75, 
			max_radius = 3.5, 
			charge_time = 1.8, 
			debug_draw = false,
			charge_sound_name = "player_combat_weapon_staff_charge",
			charge_sound_stop_event = "player_combat_weapon_staff_charge_down",
			charge_sound_switch = "projectile_charge_sound",
			charge_ready_sound_event = "hud_gameplay_stance_deactivate",
			particle_effect = "fx/wpnfx_staff_geiser_charge_remap",
			charge_sound_husk_name = "player_combat_weapon_staff_charge_husk",
			charge_sound_husk_stop_event = "stop_player_combat_weapon_staff_charge_husk",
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
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.2,
				end_time = math.huge,
				},
			},
			enter_function = function( attacker_unit, input_extension )
				input_extension:reset_release_input()
				input_extension:clear_input_buffer()
				return
			end,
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
}
weapon_template.attack_meta_data = {
	minimum_charge_time = 1,
	can_charge_shot = true,
	aim_at_node = "j_head",
	aim_at_node_charged = "j_spine1",
	charged_attack_action_name = "geiser_launch",
	charge_when_obstructed = true,
	ignore_enemies_for_obstruction = false,
	ignore_enemies_for_obstruction_charged = true,
	charge_when_outside_max_range_charged = true,
	obstruction_fuzzyness_range_charged = 3.5,
	max_range = 50,
	max_range_charged = 18,
	effective_against = bit.bor(BreedCategory.Berserker, BreedCategory.Special),
	effective_against_charged = bit.bor(BreedCategory.Infantry, BreedCategory.Berserker, BreedCategory.Armored, BreedCategory.Shielded),
}

local action = weapon_template.actions.action_one.default
weapon_template.default_loaded_projectile_settings = {
	speed = action.speed,
	gravity = ProjectileGravitySettings[ action.projectile_info.gravity_settings ],
	drop_multiplier = 3/100,
}

weapon_template.default_spread_template = "fireball"
weapon_template.right_hand_unit = "units/weapons/player/wpn_brw_skullstaff/wpn_brw_skullstaff"
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.staff
weapon_template.left_hand_unit = "units/weapons/player/wpn_fireball/wpn_fireball"
weapon_template.left_hand_attachment_node_linking = AttachmentNodeLinking.fireball
weapon_template.display_unit = "units/weapons/weapon_display/display_staff"
weapon_template.wield_anim = "to_staff"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/ranged/staff"
weapon_template.crosshair_style = "arrows"
weapon_template.buff_type = "RANGED"
weapon_template.weapon_type = "FIRE_STAFF"
weapon_template.fire_at_gaze_setting = "tobii_fire_at_gaze_geiser"
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.0 },
	change_dodge_speed = { external_optional_multiplier = 1.0 },
}


weapon_template.wwise_dep_right_hand = { "wwise/staff" }

weapon_template.dodge_distance = 1
weapon_template.dodge_speed = 1

weapon_template.aim_assist_settings = {
	base_multiplier = 0.0,
	no_aim_input_multiplier = 0.0,
	max_range = 50,
	effective_max_range = 30,
	always_auto_aim = true,
	target_node = "j_spine1",
	breed_scalars = {
		skaven_storm_vermin = 1.0,
		skaven_slave = 1,  
		skaven_clan_rat = 1,
	},
}

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	3,
		[DamageTypes.CLEAVE] = 			1,
		[DamageTypes.SPEED] = 			3,
		[DamageTypes.STAGGER] = 		2,
		[DamageTypes.DAMAGE] = 			4,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	2,
		[DamageTypes.CLEAVE] = 			7,
		[DamageTypes.SPEED] = 			3,
		[DamageTypes.STAGGER] = 		6,
		[DamageTypes.DAMAGE] = 			1,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_damage_over_time",
	"weapon_keyword_crowd_control",
	"weapon_keyword_charged_attack",
}

weapon_template.tooltip_compare = {
	light = {
		action_name = "action_one",
		sub_action_name = "default",
	},
	heavy = {
		action_name = "action_one",
		sub_action_name = "geiser_launch",
	},
}

weapon_template.tooltip_detail = {
	light = {
		action_name = "action_one",
		sub_action_name = "default",
	},
	heavy = {
		action_name = "action_one",
		sub_action_name = "geiser_launch",
	},
}


local weapon_template_vs = table.clone(weapon_template)
weapon_template_vs.actions.action_one.default.allowed_chain_actions = {
	{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
	{ input="action_one", start_time = 0.5, action="action_one", sub_action = "default",release_required = "action_one_hold"},
	{ input="action_two", start_time = 0.6, action="action_two", sub_action = "default"},
	{ input="weapon_reload", start_time = 0.4, action="weapon_reload", sub_action = "default"},
}
weapon_template_vs.actions.action_one.default.impact_data.damage_profile = "staff_fireball_vs"
weapon_template_vs.actions.action_one.geiser_launch.damage_profile = "geiser_vs"
weapon_template_vs.actions.action_one.geiser_launch.aoe_name = "conflag_vs"




return {
	["staff_fireball_geiser_template_1"] = table.clone(weapon_template),
	["staff_fireball_geiser_template_1_vs"] = table.clone(weapon_template_vs) 
}
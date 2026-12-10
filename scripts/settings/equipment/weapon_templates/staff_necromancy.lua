


local weapon_template = {}
local MAX_ACTIVE_PROJECTILES = 5


weapon_template.actions = {
	action_one = {
		
		default = {
			anim_event = "attack_charge",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			hold_input = "action_one_hold",
			total_time = math.huge,
			kind = "charge",
			anim_time_scale = 1.0,
			scale_anim_by_charge_time_buff = true,
			scale_chain_window_by_charge_time_buff = true,
			fire_at_gaze_setting = "tobii_fire_at_gaze_fireball",
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_release", start_time = 0.0, end_time = 1.4, action="action_one", sub_action = "shoot_fast"},
				{ input="action_one_release", start_time = 1.4, action="action_one", sub_action = "shoot_charged"},
				{ input="weapon_reload", start_time = 0.2, action="weapon_reload", sub_action = "default"},
			},

			charge_time = 2.0,
			charge_sound_name = "player_combat_weapon_staff_charge_fireball",
			charge_sound_stop_event = "player_combat_weapon_staff_charge_down",
			charge_sound_switch = "projectile_charge_sound",
			charge_sound_parameter_name = "drakegun_charge_fire",
			charge_ready_sound_event = "hud_gameplay_stance_deactivate",
			overcharge_interval = 0.3,
			overcharge_type = "drakegun_charging",
			charge_sound_husk_name = "player_combat_weapon_staff_charge_husk",
			charge_sound_husk_stop_event = "stop_player_combat_weapon_staff_charge_husk",
			charge_flow_event_left_weapon = "charged",
		},
		default_counterclockwise = {
			anim_event = "attack_charge",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			hold_input = "action_one_hold",
			total_time = math.huge,
			kind = "charge",
			anim_time_scale = 1.0,
			scale_anim_by_charge_time_buff = true,
			scale_chain_window_by_charge_time_buff = true,
			fire_at_gaze_setting = "tobii_fire_at_gaze_fireball",
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_release", start_time = 0.0, end_time = 1.4, action="action_one", sub_action = "shoot_fast_counterclockwise"},
				{ input="action_one_release", start_time = 1.4, action="action_one", sub_action = "shoot_charged_counterclockwise"},
				{ input="weapon_reload", start_time = 0.2, action="weapon_reload", sub_action = "default"},
			},

			charge_time = 2.0,
			charge_sound_name = "player_combat_weapon_staff_charge_fireball",
			charge_sound_stop_event = "player_combat_weapon_staff_charge_down",
			charge_sound_switch = "projectile_charge_sound",
			charge_sound_parameter_name = "drakegun_charge_fire",
			charge_ready_sound_event = "hud_gameplay_stance_deactivate",
			overcharge_interval = 0.3,
			overcharge_type = "drakegun_charging",
			charge_sound_husk_name = "player_combat_weapon_staff_charge_husk",
			charge_sound_husk_stop_event = "stop_player_combat_weapon_staff_charge_husk",
		},	

		shoot_fast = {
			anim_event = "attack_shoot_rapid_left",
			total_time = 1,
			kind = "charged_projectile",
			fire_at_gaze_setting = "tobii_fire_at_gaze_fireball",
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},				
				{ input="action_one", start_time = 0.6, action="action_one", sub_action = "default_counterclockwise"},
				{ input="action_two", start_time = 0.4, end_time = math.huge, action="action_two", sub_action = "default"},
				{ input="action_three", start_time = 0.4, end_time = math.huge, action="action_three", sub_action = "default"},
				{ input="weapon_reload", start_time = 0.2, action="weapon_reload", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				
				local projectile_system = Managers.state.entity:system("projectile_system")
				local active_skull_count = projectile_system:get_indexed_projectile_count(attacker_unit)
				if active_skull_count >= MAX_ACTIVE_PROJECTILES then
					local projectile = projectile_system:get_and_delete_indexed_projectile(attacker_unit, 1, true)

					local projectile_extension = ScriptUnit.has_extension(projectile, "projectile_system")
					if projectile_extension then
						projectile_extension:trigger_external_event("detonate", true)
					end
				end

				input_extension:clear_input_buffer()
				return input_extension:reset_release_input()
			end,
			fire_time = 0.0,
			charge_value = "light_attack",
			alert_sound_range_fire = 12,
			alert_sound_range_hit = 2,
			overcharge_type = "fireball_charged",
			hit_effect = "fireball_impact",
			scale_overcharge = true,
			scale_projectile = false,
			is_spell = true,

			speed = 8,
			charged_speed = 16,
			flatten_target_vector = false,
			generate_seed = function() return math.random(0,127) end, 
			

			fire_sound_event = "weapon_sienna_necro_staff_cast_projectile",
			
			fire_sound_on_husk = true,
			

			projectile_info = Projectiles.skull,
			impact_data = {
				targets = 50,
				damage_profile = "skull_impact",
			},
			timed_data = {
				life_time = math.huge,
				activate_life_time_on_impact = true,
				charge_time = 2,
				charged_flow_event = "charged",
			},
			charge_data = {
				aoe = ExplosionTemplates.skull_detonation,
				charged_aoe = ExplosionTemplates.skull_detonation_charged,
			},
			apply_recoil = true,
			recoil_settings = {
				vertical_climb = 0.2,
				horizontal_climb = 0.0,
				climb_duration = 0.1,
				restore_duration = 0.6,
				climb_function = math.easeInCubic,
				restore_function = math.ease_out_quad,
			},
		},
		shoot_charged = {
			anim_event = "attack_shoot_charged",
			total_time = 1,
			kind = "charged_projectile",
			fire_at_gaze_setting = "tobii_fire_at_gaze_fireball",
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},				
				{ input="action_one", start_time = 0.6, action="action_one", sub_action = "default"},
				{ input="action_two", start_time = 0.4, end_time = math.huge, action="action_two", sub_action = "default"},
				{ input="action_three", start_time = 0.3, end_time = math.huge, action="action_three", sub_action = "default"},
				{ input="weapon_reload", start_time = 0.2, action="weapon_reload", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				
				local projectile_system = Managers.state.entity:system("projectile_system")
				local active_skull_count = projectile_system:get_indexed_projectile_count(attacker_unit)
				if active_skull_count >= MAX_ACTIVE_PROJECTILES then
					local projectile = projectile_system:get_and_delete_indexed_projectile(attacker_unit, 1, true)

					local projectile_extension = ScriptUnit.has_extension(projectile, "projectile_system")
					if projectile_extension then
						projectile_extension:trigger_external_event("detonate", true)
					end
				end

				input_extension:clear_input_buffer()
				return input_extension:reset_release_input()
			end,
			fire_time = 0.0,
			charge_value = "light_attack",
			alert_sound_range_fire = 12,
			alert_sound_range_hit = 2,
			overcharge_type = "fireball_charged",
			hit_effect = "fireball_impact",
			scale_overcharge = true,
			scale_projectile = false,
			is_spell = true,

			speed = 8, 
			charged_speed = 16, 
			flatten_target_vector = false,
			
			generate_seed = function() return math.random(128,255) end, 

			fire_sound_event = "weapon_sienna_necro_staff_cast_projectile",
			
			fire_sound_on_husk = true,
			

			projectile_info = Projectiles.skull,
			impact_data = {
				targets = 50,
				damage_profile = "skull_impact",
			},
			timed_data = {
				life_time = math.huge,
				activate_life_time_on_impact = true,
				charge_time = 2,
				charged_flow_event = "charged",
			},
			charge_data = {
				aoe = ExplosionTemplates.skull_detonation,
				charged_aoe = ExplosionTemplates.skull_detonation_charged,
			},
			apply_recoil = true,
			recoil_settings = {
				vertical_climb = 0,
				horizontal_climb = 0,
				climb_duration = 0.1,
				restore_duration = 0.1,
				climb_function = math.easeInCubic,
				restore_function = math.ease_out_quad,
			},		
		},
		shoot_fast_counterclockwise = {
			anim_event = "attack_shoot_rapid_right",
			total_time = 1,
			kind = "charged_projectile",
			fire_at_gaze_setting = "tobii_fire_at_gaze_fireball",
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.6, action="action_one", sub_action = "default"},
				{ input="action_two", start_time = 0.4, end_time = math.huge, action="action_two", sub_action = "default"},
				{ input="action_three", start_time = 0.4, end_time = math.huge, action="action_three", sub_action = "default"},
				{ input="weapon_reload", start_time = 0.2, action="weapon_reload", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				
				local projectile_system = Managers.state.entity:system("projectile_system")
				local active_skull_count = projectile_system:get_indexed_projectile_count(attacker_unit)
				if active_skull_count >= MAX_ACTIVE_PROJECTILES then
					local projectile = projectile_system:get_and_delete_indexed_projectile(attacker_unit, 1, true)

					local projectile_extension = ScriptUnit.has_extension(projectile, "projectile_system")
					if projectile_extension then
						projectile_extension:trigger_external_event("detonate", true)
					end
				end

				input_extension:clear_input_buffer()
				return input_extension:reset_release_input()
			end,
			fire_time = 0.0,
			charge_value = "light_attack",
			alert_sound_range_fire = 12,
			alert_sound_range_hit = 2,
			overcharge_type = "fireball_charged",
			hit_effect = "fireball_impact",
			scale_overcharge = true,
			scale_projectile = false,
			is_spell = true,

			speed = 8,
			charged_speed = 16,
			flatten_target_vector = false,
			
			generate_seed = function() return math.random(128,255) end, 

			fire_sound_event = "weapon_sienna_necro_staff_cast_projectile",
			
			fire_sound_on_husk = true,
			

			projectile_info = Projectiles.skull,
			impact_data = {
				targets = 50,
				damage_profile = "skull_impact",
			},
			timed_data = {
				life_time = math.huge,
				activate_life_time_on_impact = true,
				charge_time = 2,
				charged_flow_event = "charged",
			},
			charge_data = {
				aoe = ExplosionTemplates.skull_detonation,
				charged_aoe = ExplosionTemplates.skull_detonation_charged,
			},
			apply_recoil = true,
			recoil_settings = {
				vertical_climb = 0.2,
				horizontal_climb = 0,
				climb_duration = 0.1,
				restore_duration = 0.5,
				climb_function = math.easeInCubic,
				restore_function = math.ease_out_quad,
			},
		},
		shoot_charged_counterclockwise = {
			anim_event = "attack_shoot_charged",
			total_time = 1,
			kind = "charged_projectile",
			fire_at_gaze_setting = "tobii_fire_at_gaze_fireball",
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.6, action="action_one", sub_action = "default"},
				{ input="action_two", start_time = 0.4, end_time = math.huge, action="action_two", sub_action = "default"},
				{ input="action_three", start_time = 0.3, end_time = math.huge, action="action_three", sub_action = "default"},
				{ input="weapon_reload", start_time = 0.2, action="weapon_reload", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				
				local projectile_system = Managers.state.entity:system("projectile_system")
				local active_skull_count = projectile_system:get_indexed_projectile_count(attacker_unit)
				if active_skull_count >= MAX_ACTIVE_PROJECTILES then
					local projectile = projectile_system:get_and_delete_indexed_projectile(attacker_unit, 1, true)

					local projectile_extension = ScriptUnit.has_extension(projectile, "projectile_system")
					if projectile_extension then
						projectile_extension:trigger_external_event("detonate", true)
					end
				end

				input_extension:clear_input_buffer()
				return input_extension:reset_release_input()
			end,
			fire_time = 0.0,
			charge_value = "light_attack",
			alert_sound_range_fire = 12,
			alert_sound_range_hit = 2,
			overcharge_type = "fireball_charged",
			hit_effect = "fireball_impact",
			scale_overcharge = true,
			scale_projectile = false,
			is_spell = true,

			speed = 8,
			charged_speed = 16,
			flatten_target_vector = false,
			
			generate_seed = function() return math.random(128,255) end, 

			fire_sound_event = "weapon_sienna_necro_staff_cast_projectile",
			
			fire_sound_on_husk = true,
			

			projectile_info = Projectiles.skull,
			impact_data = {
				targets = 50,
				damage_profile = "skull_impact",
			},
			timed_data = {
				life_time = math.huge,
				activate_life_time_on_impact = true,
				charge_time = 2,
				charged_flow_event = "charged",
			},
			charge_data = {
				aoe = ExplosionTemplates.skull_detonation,
				charged_aoe = ExplosionTemplates.skull_detonation_charged,
			},
			apply_recoil = true,
			recoil_settings = {
				vertical_climb = 0,
				horizontal_climb = 0,
				climb_duration = 0.1,
				restore_duration = 0.1,
				climb_function = math.easeInCubic,
				restore_function = math.ease_out_quad,
			},
		},
	},
	action_two = {
		
		default = {
			kind = "action_selector",
			conditional_actions = {
				{
					sub_action = "dummy",
					condition = function(talent_extension, buff_extension, weapon_extension)
						if weapon_extension then
							local projectile_system = Managers.state.entity:system("projectile_system")
	                        local active_skull_count = projectile_system:get_indexed_projectile_count(weapon_extension.owner_unit)
                            return active_skull_count <= 0
						end
						return true
					end
				},
				{
					sub_action = "detonate_one",
					condition = function(talent_extension, buff_extension, weapon_extension)
						if weapon_extension then
							local projectile_system = Managers.state.entity:system("projectile_system")
							local active_skull_count = projectile_system:get_indexed_projectile_count(weapon_extension.owner_unit)
							return active_skull_count == 1
						end
						return false
					end
				},
			},
			default_action = { sub_action = "detonate_all" },
		},
		detonate_all = {
			anim_event = "attack_detonate_all",
			total_time = 0.2,
			kind = "detonate",
			num_to_detonate = math.huge,
			detonate_delay_start = 0,
			detonate_delay_increment = 0.075,
			fire_at_gaze_setting = "tobii_fire_at_gaze_fireball",
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.6, action="action_one", sub_action = "default",release_required = "action_two_hold"},
				{ input="action_two_hold", start_time = 0.5, end_time = math.huge, action="action_two", sub_action = "default"},
				{ input="weapon_reload", start_time = 0.2, action="weapon_reload", sub_action = "default"},
			},
			detonation_order = "front_first", 
			enter_function = function( attacker_unit, input_extension )
				input_extension:clear_input_buffer()
				return input_extension:reset_release_input()
			end,
		},
		detonate_one = {
			anim_event = "attack_detonate_one_02",
			total_time = 1,
			kind = "detonate",
			fire_at_gaze_setting = "tobii_fire_at_gaze_fireball",
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.3, action="action_one", sub_action = "default",release_required = "action_two_hold"},
				{ input="action_two_hold", start_time = 0.5, end_time = math.huge, action="action_two", sub_action = "default"},
				{ input="weapon_reload", start_time = 0.2, action="weapon_reload", sub_action = "default"},
				{ input="action_three", start_time = 0.4, end_time = math.huge, action="action_three", sub_action = "default"},
			},
			num_to_detonate = 1,
			detonate_delay_start = 0,
			detonate_delay_increment = 0.15,
			detonation_order = "back_first", 
			enter_function = function( attacker_unit, input_extension )
				input_extension:clear_input_buffer()
				return input_extension:reset_release_input()
			end,
		},

		dummy = {
			anim_event = nil,
			total_time = 0.0,
			kind = "dummy",
			fire_at_gaze_setting = "tobii_fire_at_gaze_fireball",
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.0, action="action_one", sub_action = "default",release_required = "action_two_hold"},
				{ input="action_two_hold", start_time = 0.0, end_time = math.huge, action="action_two", sub_action = "default"},
				{ input="weapon_reload", start_time = 0.0, action="weapon_reload", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				input_extension:clear_input_buffer()
				return input_extension:reset_release_input()
			end,
		},

	},
	weapon_reload = {
		default = {
			anim_event = "cooldown_start",
			anim_end_event = "cooldown_end",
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
	
	action_three = {
		
		default = {
			kind = "action_selector",
			conditional_actions = {
				{
					sub_action = "dummy",
					condition = function(talent_extension, buff_extension, weapon_extension)
						if weapon_extension then
							local projectile_system = Managers.state.entity:system("projectile_system")
	                        local active_skull_count = projectile_system:get_indexed_projectile_count(weapon_extension.owner_unit)
                            return active_skull_count <= 0
						end
						return true
					end
				},
			},
			default_action = { sub_action = "default_base" },
		},

		default_base = {
			anim_event = "attack_detonate_one",
			total_time = 1,
			kind = "detonate",
			fire_at_gaze_setting = "tobii_fire_at_gaze_fireball",
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.2, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.3, action="action_one", sub_action = "default",release_required = "action_two_hold"},
				{ input="action_two_hold", start_time = 0.5, end_time = math.huge, action="action_two", sub_action = "default"},
				{ input="weapon_reload", start_time = 0.2, action="weapon_reload", sub_action = "default"},
				{ input="action_three", start_time = 0.4, end_time = math.huge, action="action_three", sub_action = "default"},
			},
			num_to_detonate = 1,
			detonate_delay_start = 0,
			detonate_delay_increment = 0.15,
			detonation_order = "back_first", 
			enter_function = function( attacker_unit, input_extension )
				input_extension:clear_input_buffer()
				return input_extension:reset_release_input()
			end,
		},

		dummy = {
			anim_event = nil,
			total_time = 0.0,
			kind = "dummy",
			fire_at_gaze_setting = "tobii_fire_at_gaze_fireball",
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.0, action="action_one", sub_action = "default",release_required = "action_two_hold"},
				{ input="action_two_hold", start_time = 0.0, end_time = math.huge, action="action_two", sub_action = "default"},
				{ input="weapon_reload", start_time = 0.0, action="weapon_reload", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				input_extension:clear_input_buffer()
				return input_extension:reset_release_input()
			end,
		},
	},
    action_inspect = ActionTemplates.action_inspect,
    action_wield = ActionTemplates.wield,
}

weapon_template.default_spread_template = "spear"

weapon_template.overcharge_data = {
	explosion_template = "overcharge_explosion_brw",
	overcharge_threshold = 10,
	overcharge_value_decrease_rate = 1.0,
	time_until_overcharge_decreases = 0.5,
	hit_overcharge_threshold_sound = "ui_special_attack_ready",
}

weapon_template.attack_meta_data = {
	minimum_charge_time = 0.21,
	can_charge_shot = true,
	aim_data = {min_radius = math.pi/72, min_radius_pseudo_random_c = 0.94737, max_radius = math.pi/16, max_radius_pseudo_random_c = 0.05570},
	aim_data_charged = {min_radius = math.pi/72, min_radius_pseudo_random_c = 0.05570, max_radius = math.pi/16, max_radius_pseudo_random_c = 0.01475},
	aim_at_node = "j_head",
	aim_at_node_charged = "j_spine1",
	fire_input = "fire_hold",
	charged_attack_action_name = "shoot_charged",
	charge_when_obstructed = true,
	charge_when_outside_max_range_charged = false, 
	ignore_enemies_for_obstruction = false,
	ignore_enemies_for_obstruction_charged = false,
	max_range = 50,
	max_range_charged = 6,
	obstruction_fuzzyness_range = 1, 
	obstruction_fuzzyness_range_charged = 6, 
	effective_against = bit.bor(BreedCategory.Infantry, BreedCategory.Berserker, BreedCategory.Special, BreedCategory.Armored),
}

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



weapon_template.right_hand_unit = "units/weapons/player/wpn_brw_skullstaff/wpn_brw_skullstaff"
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.spear_staff
weapon_template.left_hand_unit = "units/weapons/player/wpn_necromancy_skull/wpn_necromancy_skull"
weapon_template.left_hand_attachment_node_linking = AttachmentNodeLinking.necro_skull
weapon_template.display_unit = "units/weapons/weapon_display/display_staff"
weapon_template.wield_anim = "to_necro_staff"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/ranged/necro_staff"
weapon_template.crosshair_style = "arrows"
weapon_template.buff_type = "RANGED"
weapon_template.weapon_type = "FIRE_STAFF"
weapon_template.destroy_indexed_projectiles = true
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.0 },
	change_dodge_speed = { external_optional_multiplier = 1.0 },
}

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	2,
		[DamageTypes.CLEAVE] = 			1,
		[DamageTypes.SPEED] = 			7,
		[DamageTypes.STAGGER] = 		0,
		[DamageTypes.DAMAGE] = 			3,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	0,
		[DamageTypes.CLEAVE] = 			5,
		[DamageTypes.SPEED] = 			5,
		[DamageTypes.STAGGER] = 		1,
		[DamageTypes.DAMAGE] = 			2,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_high_damage",
	"weapon_keyword_charged_attack",
	"weapon_keyword_damage_over_time",
}

weapon_template.tooltip_compare = {
	light = {
		action_name = "action_one",
		sub_action_name = "default",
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
		action_name = "action_one",
		sub_action_name = "shoot_charged",
	},
}


weapon_template.wwise_dep_right_hand = { "wwise/staff" }





return { ["staff_necromancy"] = weapon_template }
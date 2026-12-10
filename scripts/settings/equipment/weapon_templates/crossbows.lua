



local weapon_template = {}

weapon_template.actions = {
	action_one = {
		
		default = {
			anim_event_infinite_ammo_1p = "attack_shoot_no_reload",
			unhide_ammo_on_infinite_ammo = true,
			anim_event = "attack_shoot",
			anim_event_no_ammo_left = "attack_shoot_last",
			anim_event_last_ammo = "attack_shoot_last",
			total_time = 0.42,
			kind = "crossbow",
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
				{ input="weapon_reload", start_time = 0, action="weapon_reload", sub_action = "default"},
			},
			attack_template = "bolt_sniper",
			hit_effect = "arrow_impact",

			
			speed = 12000,
			ammo_usage = 1,
			
			projectile_info = Projectiles.crossbow_bolt,
			impact_data = {
				targets = 3,
				link = true,
				wall_nail = true,
				depth = 0.025,
				depth_offset = -0.2,
				
				damage_profile = "crossbow_bolt",
			},
			
			weapon_action_hand = "left",
			alert_sound_range_fire = 4,
			alert_sound_range_hit = 2,
			charge_value = "arrow_hit",
			ranged_attack = true,
			reload_when_out_of_ammo = true,
			active_reload_time = 0.25,
			
			aim_assist_ramp_multiplier = 0.3, 
			aim_assist_max_ramp_multiplier = 1.0, 
			aim_assist_ramp_decay_delay = 0.1, 
			
			apply_recoil = true,
			recoil_settings = {
				vertical_climb = 2,
				horizontal_climb = 0,
				climb_duration = 0.1,
				restore_duration = 0.1,
				climb_function = math.easeInCubic,
				restore_function = math.ease_out_quad,
			},
		},
		
		zoomed_shot = {
			anim_event_infinite_ammo_1p = "attack_shoot_no_reload",
			unhide_ammo_on_infinite_ammo = true,
			anim_event = "attack_shoot",
			anim_event_no_ammo_left = "attack_shoot_last",
			anim_event_last_ammo = "attack_shoot_last",
			anim_end_event = "to_unzoom",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			total_time = 0.8,
			kind = "crossbow",
			ranged_attack = true,
			hold_input = "action_two_hold",
			minimum_hold_time = 0.5,
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.55, action="action_one", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_two_hold", start_time = 0.75, end_time = math.huge, action="action_two", sub_action = "default"},
				{ input="weapon_reload", start_time = 0.55, action="weapon_reload", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				input_extension:clear_input_buffer()
				return input_extension:reset_release_input()
			end,
			attack_template = "bolt_sniper",
			hit_effect = "arrow_impact",
			
			
			speed = 12000,
			ammo_usage = 1,
			
			projectile_info = Projectiles.crossbow_bolt,
			impact_data = {
				targets = 3,
				link = true,
				wall_nail = true,
				depth = 0.025,
				depth_offset = -0.2,
				
				damage_profile = "crossbow_bolt",
			},
			
			additional_critical_strike_chance = 0.1,
			weapon_action_hand = "left",
			alert_sound_range_fire = 4,
			alert_sound_range_hit = 2,
			reload_when_out_of_ammo = true,
			active_reload_time = 0.25,
			charge_value = "zoomed_arrow_hit",
			
			
			
			
			reset_aim_on_attack = true,
			
			apply_recoil = true,
			recoil_settings = {
				vertical_climb = 1,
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
			anim_event = "to_zoom",
			anim_end_event = "to_unzoom",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			ammo_requirement = 1,
			can_abort_reload = false,
			total_time = math.huge,
			hold_input = "action_two_hold",
			allow_hold_toggle = true,
			minimum_hold_time = 0.15,
			cooldown = 0.3,
			kind = "aim",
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
				{ input="action_one", start_time = 0.15, action="action_one", sub_action = "zoomed_shot"},
				{ input="weapon_reload", start_time = 0.0, action="weapon_reload", sub_action = "default"},
			},
			weapon_action_hand = "left",
			aim_sound_delay = 0.2,
			
			
			aim_at_gaze_setting = "tobii_aim_at_gaze_crossbow",
			zoom_condition_function = function()
				return true
			end,
			
			unzoom_condition_function = function( end_reason )
				return end_reason ~= "new_interupting_action"
			end,
			
			reset_aim_assist_on_exit = true,
			aim_assist_ramp_multiplier = 0.6, 
			aim_assist_max_ramp_multiplier = 1.0, 
			aim_assist_ramp_decay_delay = 0.3, 

			condition_func = function(unit, input_extension, ammo_extension)

				if ammo_extension and (ammo_extension:total_remaining_ammo() <= 0 or ammo_extension:is_reloading()) then
					return false
				end

				return true
			end,
		},
	},
	weapon_reload = ActionTemplates.reload,
	action_inspect = ActionTemplates.action_inspect_left,
	action_wield = ActionTemplates.wield_left,
}
weapon_template.ammo_data = {
	reload_time = 1,
	ammo_per_clip = 1,
	ammo_per_reload = 1,
	max_ammo = 40/2,
	destroy_when_out_of_ammo = false,
	reload_on_ammo_pickup = true,
	ammo_unit_attachment_node_linking = AttachmentNodeLinking.bolt,
	ammo_hand = "left",
	play_reload_anim_on_wield_reload = true,
	has_wield_reload_anim = true,
}

weapon_template.attack_meta_data = {
	minimum_charge_time = 0.45,
	can_charge_shot = true,
	aim_at_node = "j_spine1",
	aim_at_node_charged = "j_neck",
	charged_attack_action_name = "zoomed_shot",
	charge_when_obstructed = false,
	charge_above_range = 20,
	ignore_enemies_for_obstruction = false,
	ignore_enemies_for_obstruction_charged = true,
	effective_against = bit.bor(BreedCategory.Berserker, BreedCategory.Special, BreedCategory.Armored),
}

weapon_template.aim_assist_settings = {
	base_multiplier = 0.1,
	no_aim_input_multiplier = 0.3,
	max_range = 50,
	effective_max_range = 40,
	always_auto_aim = true,
	target_node = "j_neck",
	breed_scalars = {
		skaven_storm_vermin = 1.2,
		skaven_slave = 1,  
		skaven_clan_rat = 1,
	},
}

local action = weapon_template.actions.action_one.default
weapon_template.default_loaded_projectile_settings = {
	speed = action.speed,
	gravity = ProjectileGravitySettings[ action.projectile_info.gravity_settings ],
	drop_multiplier = 2/100,
}

weapon_template.default_spread_template = "crossbow"
weapon_template.spread_lerp_speed = 6
weapon_template.spread_lerp_speed_zoom = 3.5
weapon_template.left_hand_unit = ""
weapon_template.left_hand_attachment_node_linking = AttachmentNodeLinking.crossbow
weapon_template.display_unit = "units/weapons/weapon_display/display_1h_crossbow"
weapon_template.wield_anim = "to_crossbow_loaded"
weapon_template.wield_anim_no_ammo = "to_crossbow_noammo"
weapon_template.wield_anim_not_loaded = "to_crossbow"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/ranged/crossbow"
weapon_template.crosshair_style = "projectile"
weapon_template.reload_event = "reload"
weapon_template.buff_type = "RANGED"
weapon_template.weapon_type = "CROSSBOW"
weapon_template.default_projectile_action = weapon_template.actions.action_one.default
weapon_template.dodge_count = 1
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.0 },
	change_dodge_speed = { external_optional_multiplier = 1.0 },
}


weapon_template.wwise_dep_left_hand = { "wwise/crossbow" }

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	4,
		[DamageTypes.CLEAVE] = 			2,
		[DamageTypes.SPEED] = 			3,
		[DamageTypes.STAGGER] = 		5,
		[DamageTypes.DAMAGE] = 			5,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	4,
		[DamageTypes.CLEAVE] = 			1,
		[DamageTypes.SPEED] = 			2,
		[DamageTypes.STAGGER] = 		4,
		[DamageTypes.DAMAGE] = 			4,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_high_damage",
	"weapon_keyword_sniper",
	"weapon_keyword_piercing_bolts",
}

weapon_template.tooltip_compare = {
	light = {
		action_name = "action_one",
		sub_action_name = "default",
	},
	heavy = {
		action_name = "action_one",
		sub_action_name = "zoomed_shot",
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


local crossbow_bolt_vs = table.clone(weapon_template)
crossbow_bolt_vs.actions.action_one.default.impact_data.damage_profile = "crossbow_bolt_vs"
crossbow_bolt_vs.actions.action_one.zoomed_shot.impact_data.damage_profile = "crossbow_bolt_vs"





return {
	["crossbow_template_1"] = table.clone(weapon_template),
	["crossbow_template_1_vs"] = table.clone(crossbow_bolt_vs)
}
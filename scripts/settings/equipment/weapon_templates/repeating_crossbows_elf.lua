



local weapon_template = {}

weapon_template.actions = {
	action_wield = ActionTemplates.wield_left,
	action_one = {
		
		default = {
			anim_event = "attack_shoot",
			anim_event_no_ammo_left = "attack_shoot_last",
			anim_event_last_ammo = "attack_shoot_last",
			total_time = 0.75,
			cooldown = 0.5,
			cooldown_from_start = true,
			kind = "crossbow",
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.2, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="weapon_reload", start_time = 0.5, action="weapon_reload", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				input_extension:clear_input_buffer()
				return input_extension:reset_release_input()
			end,
			hit_effect = "arrow_impact",

			
			speed = 8000,
			ammo_usage = 1,

			cleave_distribution = {
				attack = 0.20,
				impact = 0.20,
			},


			projectile_info = Projectiles.repeating_crossbow_bolt,
			impact_data = {
				targets = 2,
				link = true,
				wall_nail = true,
				depth = 0.025,
				depth_offset = -0.2,
				

				damage_profile = "crossbow_bolt_repeating_elf", 
			},
			weapon_action_hand = "left",
			alert_sound_range_fire = 4,
			alert_sound_range_hit = 2,
			charge_value = "arrow_hit",
			reload_when_out_of_ammo = true,
			apply_recoil = true,
			recoil_settings = {
				vertical_climb = 1,
				horizontal_climb = 0,
				climb_duration = 0.15,
				restore_duration = 0.2,
				climb_function = math.easeInCubic,
				restore_function = math.ease_out_quad,
			},
		},
		
		zoomed_shot = {
			anim_event = "attack_shoot",
			anim_event_no_ammo_left = "attack_shoot",
			anim_event_last_ammo = "attack_shoot",
			anim_end_event = "to_unzoom",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			total_time = math.huge,
			cooldown = 0.45,
			cooldown_from_start = true,
			hold_input = "action_two_hold",
			minimum_hold_time = 0.3,
			kind = "crossbow",
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.2, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.45, action="action_one", sub_action = "zoomed_shot", hold_required = {"action_two_hold"}},
				{ input="action_one", start_time = 0.45, action="action_one", sub_action = "default"},
				
				
			},
			enter_function = function( attacker_unit, input_extension )
				input_extension:clear_input_buffer()
				return input_extension:reset_release_input()
			end,
			hit_effect = "arrow_impact",
			
			
			speed = 8000,
			ammo_usage = 1,
			num_projectiles = 3,
			burst = true,
			unit_fire_sound_event = "player_combat_weapon_repeating_crossbow_elf_fire",
			unit_fire_sound_source_node = "j_crossbow_top",
			multi_projectile_spread = 0.045,

			cleave_distribution = {
				attack = 0.20,
				impact = 0.20,
			},

			projectile_info = Projectiles.repeating_crossbow_bolt,
			impact_data = {
				targets = 2,
				link = true,
				wall_nail = true,
				depth = 0.025,
				depth_offset = -0.2,
				

				damage_profile = "crossbow_bolt_repeating_elf", 
			},
			weapon_action_hand = "left",
			alert_sound_range_fire = 4,
			alert_sound_range_hit = 2,
			reload_when_out_of_ammo = true,
			charge_value = "zoomed_arrow_hit",
			
			no_burst_spread = true,
			
			apply_burst_recoil = true,
			apply_recoil = true,
			recoil_settings = {

				vertical_climb = 0.3, 
				horizontal_climb = 0,
				climb_duration = 0.075,
				restore_duration = 0.3,
				climb_function = math.ease_out_quad,
				restore_function = math.ease_out_quad,
			},
			first_recoil_settings = {

				vertical_climb = 0.3, 
				horizontal_climb = 0,
				climb_duration = 0.075,
				restore_duration = 0.3,
				climb_function = math.ease_out_quad,
				restore_function = math.ease_out_quad,
			}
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
			minimum_hold_time = 0.15,
			cooldown = 0.3,
			kind = "aim",
			default_zoom = "first_person_node",
			buff_data =
			{
				{
					buff_name = "planted_charging_decrease_movement",
					start_time = 0.0,
					
					external_multiplier = 0.9,
					
				},
			},
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.3, action="action_one", sub_action = "zoomed_shot"},
				
			},
			enter_function = function( attacker_unit, input_extension )
				input_extension:clear_input_buffer()
				return input_extension:reset_release_input()
			end,
			weapon_action_hand = "left",
			aim_sound_delay = 0.2,
			
			
			
			aim_at_gaze_setting = "tobii_aim_at_gaze_repeating_crossbow_elf",
			zoom_condition_function = function()
				return true
			end,
			
			unzoom_condition_function = function( end_reason )
				return end_reason ~= "new_interupting_action"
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
	action_inspect = ActionTemplates.action_inspect_left,
}
weapon_template.ammo_data = {
	reload_time = 2.5,
	ammo_per_clip = 15,
	ammo_per_reload = 15,
	max_ammo = 45,
	destroy_when_out_of_ammo = false,
	reload_on_ammo_pickup = false,
	ammo_unit_attachment_node_linking = AttachmentNodeLinking.repeating_bolt,
	ammo_hand = "left",
	play_reload_anim_on_wield_reload = true,
}

weapon_template.attack_meta_data = {
	minimum_charge_time = 0.45,
	can_charge_shot = true,
	aim_at_node = "j_spine1",
	aim_at_node_charged = "j_head",
	charged_attack_action_name = "zoomed_shot",
	charge_when_obstructed = false,
	charge_above_range = 10,
	ignore_enemies_for_obstruction = false,
	ignore_enemies_for_obstruction_charged = true,
	effective_against = bit.bor(BreedCategory.Berserker, BreedCategory.Special, BreedCategory.Armored),
}


weapon_template.default_spread_template = "brace_of_pistols" 
weapon_template.spread_lerp_speed = 2
weapon_template.left_hand_unit = ""
weapon_template.left_hand_attachment_node_linking = AttachmentNodeLinking.wood_elf_repeating_crossbow
weapon_template.display_unit = "units/weapons/weapon_display/display_1h_crossbow"
weapon_template.wield_anim = "to_repeating_crossbow_elf"
weapon_template.wield_anim_no_ammo = "to_repeating_crossbow_elf_noammo"
weapon_template.wield_anim_not_loaded = "to_repeating_crossbow_elf"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/ranged/repeating_crossbow_elf"
weapon_template.crosshair_style = "projectile"
weapon_template.reload_event = "reload"
weapon_template.buff_type = "RANGED"
weapon_template.weapon_type = "REPEATING_CROSSBOW"

weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.0 },
	change_dodge_speed = { external_optional_multiplier = 1.0 },
}


weapon_template.wwise_dep_left_hand = { "wwise/repeating_crossbow" }

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	4,
		[DamageTypes.CLEAVE] = 			2,
		[DamageTypes.SPEED] = 			5,
		[DamageTypes.STAGGER] = 		1,
		[DamageTypes.DAMAGE] = 			5,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	6,
		[DamageTypes.CLEAVE] = 			4,
		[DamageTypes.SPEED] = 			7,
		[DamageTypes.STAGGER] = 		0,
		[DamageTypes.DAMAGE] = 			5,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_high_damage",
	"weapon_keyword_rapid_fire",
	"weapon_keyword_versatile",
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


local repeating_crossbow_elf_template_vs = table.clone(weapon_template)
repeating_crossbow_elf_template_vs.actions.action_one.default.impact_data.damage_profile = "crossbow_bolt_repeating_vs"
repeating_crossbow_elf_template_vs.actions.action_one.zoomed_shot.impact_data.damage_profile = "crossbow_bolt_repeating_vs"





return {
	["repeating_crossbow_elf_template"] = weapon_template,
	["repeating_crossbow_elf_template_vs"] = table.clone(repeating_crossbow_elf_template_vs)
}
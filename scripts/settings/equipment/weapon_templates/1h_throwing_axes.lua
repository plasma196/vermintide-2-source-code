


local AXE_HIT_EFFECT = "throwing_axe"
local ALERT_SOUND_RANGE_FIRE = 4
local ALERT_SOUND_RANGE_HIT = 2

local weapon_template = {}

weapon_template.actions = {

	action_one = {
		default = {
			anim_event = "attack_throw",

			anim_event_no_ammo_left = "to_noammo",
			anim_event_last_ammo = "to_noammo",

			anim_end_event = "attack_finished",
			
			
			
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			
			total_time = 0.85,
			fire_time = 0.4,
			kind = "thrown_projectile",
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
				{ input = "weapon_reload", start_time = 0.35, action = "weapon_reload", sub_action = "default" },
				{ input = "action_wield", start_time = 0.6, action = "action_wield", sub_action = "default" },
				{ input = "action_one", start_time = 0.65, end_time = math.huge, action = "action_one", sub_action = "default", release_required = "action_one_hold" },
				{ input = "action_two_hold", start_time = 0.6, end_time = math.huge, action = "action_two", sub_action = "default" },

			},
			enter_function = function(attacker_unit, input_extension)
				input_extension:clear_input_buffer()
				return input_extension:reset_release_input()
			end,
			hit_effect = AXE_HIT_EFFECT,
			
			speed = 3500,
			ammo_usage = 1,
			no_out_of_ammo_vo = true,
			
			projectile_info = Projectiles.throwing_axe,
			impact_data = {
				no_stop_on_friendly_fire = true,
				link_pickup = true,
				pickup_settings = {
					use_weapon_skin = true,
					link_hit_zones = {
						"head",
						"neck",
						"torso"
					}
				},
				depth = 0.2,
				depth_offset = -0.2,
				depth_damage_modifier_min = 1,
				depth_damage_modifier_max = 1.2,
				damage_profile = "throwing_axe",
			},
			
			alert_sound_range_fire = ALERT_SOUND_RANGE_FIRE,
			alert_sound_range_hit = ALERT_SOUND_RANGE_HIT,
			charge_value = "arrow_hit",
			weapon_action_hand = "right",
			
			apply_recoil = true,
			recoil_settings = {
				vertical_climb = -1.5,
				horizontal_climb = -0.5,
				climb_duration = 0.1,
				restore_duration = 0.2,
				climb_function = math.easeInCubic,
				restore_function = math.ease_out_quad,
			},
			
			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.3, 
		},
		throw_charged = {
			anim_event = "attack_throw",

			anim_event_last_ammo = "to_noammo",	
			anim_end_event = "attack_finished",
			
			
			

			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,

			
			hold_input = "action_two_hold",
			minimum_hold_time = 0.40,
			total_time = 0.9,
			fire_time = 0.2,
			kind = "thrown_projectile",
			allowed_chain_actions = {
				{ input = "weapon_reload", start_time = 0, action = "weapon_reload", sub_action = "default" },
				{ input = "action_wield", start_time = 0.5,  action = "action_wield", sub_action = "default" },
				{ input = "action_one", start_time = 0.55, action = "action_one", sub_action = "default", release_required = "action_two_hold" },
				{ input = "action_two_hold", start_time = 0.55, end_time = math.huge, action = "action_two", sub_action = "default" },

			},
			enter_function = function(attacker_unit, input_extension)
				input_extension:clear_input_buffer()
				return input_extension:reset_release_input()
			end,
			attack_template = "arrow_sniper_1",
			hit_effect = AXE_HIT_EFFECT,
			
			speed = 5000,
			ammo_usage = 1,
			no_out_of_ammo_vo = true,
			
			projectile_info = Projectiles.throwing_axe,
			impact_data = {
				no_stop_on_friendly_fire = true,
				link_pickup = true,
				pickup_settings = {
					use_weapon_skin = true,
					link_hit_zones = {
						"head",
						"neck",
						"torso"
					}
				},
				depth = 0.2,
				depth_offset = -0.2,
				depth_damage_modifier_min = 1,
				depth_damage_modifier_max = 1.2,
				damage_profile = "throwing_axe_charged",
			},
			
			alert_sound_range_fire = ALERT_SOUND_RANGE_FIRE,
			alert_sound_range_hit = ALERT_SOUND_RANGE_HIT,
			charge_value = "zoomed_arrow_hit",
			weapon_action_hand = "right",
			
			reset_aim_on_attack = true,
			apply_recoil = true,
			recoil_settings = {
				vertical_climb = -1.5,
				horizontal_climb = -0.5,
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
			anim_end_event = "throw_charge_cancel",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			hold_input = "action_two_hold",
			allow_hold_toggle = true,
			minimum_hold_time = 0.2,
			total_time = math.huge,
			kind = "dummy",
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
				{ input = "action_one", start_time = 0.65, end_time = math.huge, action = "action_one", sub_action = "throw_charged" },
				{ input = "action_one_softbutton_gamepad", softbutton_threshold = 0.75, start_time = 0.65, end_time = math.huge, action = "action_one", sub_action = "throw_charged" },

			},
			
			weapon_action_hand = "right",
			
			condition_func = function(unit, input_extension, ammo_extension)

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
			anim_end_event = "interrupt",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			
			do_not_validate_with_hold = true,
			minimum_hold_time = 0.5,
			anim_time_scale = 1.25,
			total_time = 2.5,
			one_ammo_catch_time = 1.1, 
			hold_input = "weapon_reload_hold",
			kind = "dummy",
			buff_data =
			{
				{
					buff_name = "planted_fast_decrease_movement",
					start_time = 0.0,

					external_multiplier = 0.95, 
					end_time = math.huge,
				},
			},
			
			enter_function = function(attacker_unit, input_extension)
				input_extension:reset_release_input()
				input_extension:clear_input_buffer()
				return
			end,
			
			allowed_chain_actions = {
				{ input = "action_wield", start_time = 0.2, action = "action_wield", sub_action = "default" },

				{ auto_chain = true, start_time = 1.2, action = "weapon_reload", sub_action = "catch" }, 
			},
			
			uninterruptible = false,
			
			condition_func = function(action_user, input_extension, ammo_extension)
				if ammo_extension and (ammo_extension:total_remaining_ammo() < ammo_extension:max_ammo()) then
					return true
				end
				
				return false
			end,
		},
		catch = {
			anim_event = "reload_last",
			
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			
			hold_input = "weapon_reload_hold",
			do_not_validate_with_hold = true,
			minimum_hold_time = 0.2,
			total_time = 0.7,
			kind = "catch",
			buff_data =
			{
				{
					buff_name = "planted_fast_decrease_movement",
					start_time = 0.0,
					external_multiplier = 1.1,
					end_time = math.huge,
				},
			},
			
			enter_function = function(attacker_unit, input_extension)
				input_extension:reset_release_input()
				input_extension:clear_input_buffer()
				return
			end,
			
			allowed_chain_actions = {
				{ input = "action_wield", start_time = 0.2, action = "action_wield", sub_action = "default" },
				{ input = "weapon_reload_hold", start_time = 0.55, action = "weapon_reload", sub_action = "catch" },
			},
			
			uninterruptible = false,
			catch_time = 0.10,
			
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

	max_ammo = 4, 
	has_wield_reload_anim = true,
	play_reload_anim_on_wield_reload = true,
	reload_on_ammo_pickup = true,
	ammo_unit_attachment_node_linking = AttachmentNodeLinking.one_handed_melee_weapon.right,
	ammo_hand = "right",
	ammo_type = "throwing_axe",
	ammo_kind = "thrown",
	unique_ammo_type = true,
}

weapon_template.attack_meta_data = {
	can_charge_shot = true,
	minimum_charge_time = 0.55,
	aim_at_node = "j_spine1",
	aim_at_node_charged = "j_head",
	charged_attack_action_name = "throw_charged",
	charge_when_obstructed = false,
	charge_above_range = 15,
	max_range = 30,
	ignore_enemies_for_obstruction = false,
	ignore_enemies_for_obstruction_charged = true,
	effective_against = bit.bor(BreedCategory.Berserker, BreedCategory.Special),
	effective_against_charged = bit.bor(BreedCategory.Berserker, BreedCategory.Special, BreedCategory.Armored),
}



local action = weapon_template.actions.action_one.default
weapon_template.default_loaded_projectile_settings = {
	speed = action.speed,
	gravity = ProjectileGravitySettings[ action.projectile_info.gravity_settings ],
	drop_multiplier = 3/100,
}












weapon_template.default_spread_template = "throwing_axe"
weapon_template.right_hand_unit = "units/weapons/player/wpn_dw_thrown_axe_01_t1/wpn_dw_thrown_axe_01_t1"
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.one_handed_melee_weapon.right
weapon_template.display_unit = "units/weapons/weapon_display/display_1h_throwing_axes"
weapon_template.wield_anim_not_loaded = "to_throwing_axe"
weapon_template.wield_anim = "to_throwing_axe"
weapon_template.wield_anim_no_ammo = "to_throwing_axe_noammo"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/ranged/throwing_axes"
weapon_template.crosshair_style = "projectile"
weapon_template.no_ammo_reload_event = "to_ammo"
weapon_template.reload_event = "to_ammo"
weapon_template.buff_type = "RANGED"
weapon_template.weapon_type = "THROWING_AXE"
weapon_template.default_projectile_action = weapon_template.actions.action_one.default
weapon_template.dodge_count = 6
weapon_template.destroy_indexed_projectiles = true
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.2 },
	change_dodge_speed = { external_optional_multiplier = 1.2 },
}







weapon_template.wwise_dep_ammo = { "wwise/throwing_axe" }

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








		
		[DamageTypes.ARMOR_PIERCING] = 	6,
		[DamageTypes.CLEAVE] = 			0,
		[DamageTypes.SPEED] = 			4,
		[DamageTypes.STAGGER] = 		6,
		[DamageTypes.DAMAGE] = 			6,
		
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	6,
		[DamageTypes.CLEAVE] = 			3,
		[DamageTypes.SPEED] = 			1,
		[DamageTypes.STAGGER] = 		6,
		[DamageTypes.DAMAGE] = 			6,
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
weapon_template_vs.actions.weapon_reload.default.allowed_chain_actions = {
	{ input = "action_wield", start_time = 0.2, action = "action_wield", sub_action = "default" },
	{ auto_chain = true, start_time = 0.8, action = "weapon_reload", sub_action = "catch" },
}




return {
	["one_handed_throwing_axes_template"] = weapon_template,
	["one_handed_throwing_axes_template_vs"] = weapon_template_vs}



local push_radius = 2
local time_mod = 0.6

local weapon_template = {}
weapon_template.actions = {
	action_one = {
		default = {
			anim_event = "attack_swing_charge_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "melee_start",
			attack_hold_input = "action_one_hold",
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.25,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.7, end_time = 1.2, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.8, action="action_one", sub_action = "heavy_attack_left"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_right = {
			anim_event = "attack_swing_charge_right_pose",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "melee_start",
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.25,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_right"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.7, end_time = 1.2, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.8, action="action_one", sub_action = "heavy_attack_right"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_left = {
			anim_event = "attack_swing_charge_left_diagonal_pose",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "melee_start",
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.25,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.7, end_time = 1.2, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.8, action="action_one", sub_action = "heavy_attack_left"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		
		heavy_attack_left = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.20,
			anim_time_scale = time_mod *1.3,
			width_mod = 25,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.0,
				end_time = 0.2,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.5, action="action_one", sub_action = "default_right", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.5, action="action_one", sub_action = "default_right", release_required = "action_one_hold" },
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			additional_critical_strike_chance = 0.0,
			critical_strike = {
			},
			damage_window_start = 0.12,
			damage_window_end = 0.3,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			
			hit_armor_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit",
			
			action_aborted_flow_event = "vfx_torch_swing_stop",
			
			
			impact_sound_event = "Play_weapon_fire_torch_flesh_hit",
			no_damage_impact_sound_event = "Play_weapon_fire_torch_armour_hit",
			
			hit_effect = "melee_hit_torches_1h",
			charge_value = "heavy_attack",
			
			damage_profile = "torch_heavy",
			
			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.9, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,
		},
		
		heavy_attack_right = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.20,
			anim_time_scale = time_mod *1.3,
			width_mod = 25,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.0,
				end_time = 0.2,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.5, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.5, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			additional_critical_strike_chance = 0.0,
			critical_strike = {
			},
			damage_window_start = 0.18,
			damage_window_end = 0.3,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			
			hit_armor_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit",
			
			action_aborted_flow_event = "vfx_torch_swing_stop",
			
			
			impact_sound_event = "Play_weapon_fire_torch_flesh_hit",
			no_damage_impact_sound_event = "Play_weapon_fire_torch_armour_hit",
			
			hit_effect = "melee_hit_torches_1h",
			charge_value = "heavy_attack",

			use_precision_sweep = true,
			
			damage_profile = "torch_heavy",
			
			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.9, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,
		},
		
		light_attack_left = {
			anim_event = "attack_swing_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 0.85,
			anim_time_scale = time_mod *1.0,
			range_mod = 1.2,
			width_mod = 25,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.9,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, action="action_one", sub_action = "default"},
				{ input="action_one", start_time = 0.4, end_time = 0.65, action="action_one", sub_action = "default_right" },
				{ input="action_one_hold", start_time = 0.45, end_time = 0.65, action="action_one", sub_action = "default_right" },
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.12,
			damage_window_end = 0.25,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			action_aborted_flow_event = "vfx_torch_swing_stop",
			
			
			impact_sound_event = "Play_weapon_fire_torch_flesh_hit",
			no_damage_impact_sound_event = "Play_weapon_fire_torch_armour_hit",
			
			hit_effect = "melee_hit_torches_1h",

			use_precision_sweep = false,
			
			damage_profile = "torch",
			hit_mass_count = ENDLESS_HIT_MASS_COUNT,
		},
		
		light_attack_right = {
			anim_event = "attack_swing_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod *1.0,
			range_mod = 1.2,
			width_mod = 25,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.9,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.45, end_time = 0.65, action="action_one", sub_action = "default_left" },
				{ input="action_one_hold", start_time = 0.50, end_time = 0.65, action="action_one", sub_action = "default_left" },
				{ input="action_one", start_time = 0.65, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.17,
			damage_window_end = 0.28,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			action_aborted_flow_event = "vfx_torch_swing_stop",
			
			
			impact_sound_event = "Play_weapon_fire_torch_flesh_hit",
			no_damage_impact_sound_event = "Play_weapon_fire_torch_armour_hit",
			
			hit_effect = "melee_hit_torches_1h",
			
			use_precision_sweep = false,
			
			damage_profile = "torch",
			hit_mass_count = ENDLESS_HIT_MASS_COUNT,
		},
		
		light_attack_bopp = {
			anim_event = "attack_swing_stab_02",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod *1.0,
			range_mod = 1.2,
			width_mod = 25,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.9,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.50, end_time = 1.25, action="action_one", sub_action = "default" },
				{ input="action_one_hold", start_time = 0.50, end_time = 1.25, action="action_one", sub_action = "default" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			damage_window_start = 0.15,
			damage_window_end = 0.28,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			action_aborted_flow_event = "vfx_torch_swing_stop",
			
			
			impact_sound_event = "Play_weapon_fire_torch_flesh_hit",
			no_damage_impact_sound_event = "Play_weapon_fire_torch_armour_hit",
			
			hit_effect = "melee_hit_torches_1h",
			
			use_precision_sweep = false,
			
			damage_profile = "torch_stab",
		},
		push = {
			anim_event = "attack_push",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 0.8,
			kind = "push_stagger",
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.25,
				end_time = 0.2,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.3, action="action_one", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_one_hold", start_time = 0.3, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window= 0.0},
				{ input="action_one_hold", start_time = 0.3, end_time = 0.8, action = "action_one", sub_action = "light_attack_bopp", doubleclick_window= 0.0, hold_required = {"action_two_hold","action_one_hold"} },
				{ input="action_two_hold", start_time = 0.3, action="action_two", sub_action = "default", send_buffer = true},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
			},
			push_radius = push_radius,
			push_angle = 100,
			outer_push_angle = 180,
			dedicated_target_range = 2,
			damage_window_start = 0.05,
			damage_window_end = 0.2,
			hit_effect = "melee_hit_torches_1h",
			attack_template = "basic_sweep_push",
			
			
			impact_sound_event = "Play_weapon_fire_torch_flesh_hit",
			no_damage_impact_sound_event = "Play_weapon_fire_torch_armour_hit",
			
			chain_condition_func = function( attacker_unit, input_extension )
				local status_extension = ScriptUnit.extension( attacker_unit, "status_system" )

				return not status_extension:fatigued()
			end,
			
			damage_profile_inner = "medium_push",
			damage_profile_outer = "light_push",
			
			charge_value = "action_push",
			weapon_action_hand = "right",
		},
	},
	action_two = {
		default = {
			anim_event = "parry_pose",
			anim_end_event = "parry_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			total_time = math.huge,
			hold_input = "action_two_hold",
			minimum_hold_time = 0.3,
			cooldown = 0.15,
			kind = "block",
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.85,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.2, action="action_one", sub_action = "push", hold_required = {"action_two_hold"}, doubleclick_window = 0.0},
				{ input="action_one", start_time = 0.3, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window = 0.0},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
			},
		},
	},
	action_three = {
		default = {
			anim_event = "attack_throw",
			total_time = 1.08,
			throw_time = 0.36,
			kind = "throw",
			allowed_chain_actions = {
			},
			
			speed = 4,
			
			
			angular_velocity = {0, 11, 0},
			throw_offset = {0.2, 0, 0},
			ammo_usage = 1,
			projectile_info = {
				projectile_unit_name = "units/weapons/player/pup_torch/pup_torch",
				projectile_unit_template_name = "pickup_torch_unit",
				pickup_name = "torch",
				use_dynamic_collision = false,
				collision_filter = "n/a",
				drop_on_player_destroyed = true,
			},
			uninterruptible = true,
			block_pickup = true,
		},
	},
	action_wield = {
		default = {
			anim_event = "attack_throw",
			total_time = 1.08,
			throw_time = 0.36,
			kind = "throw",
			allowed_chain_actions = {
			},
			
			speed = 4,
			
			
			angular_velocity = {0, 11, 0},
			throw_offset = {0.2, 0, 0},
			ammo_usage = 1,
			projectile_info = {
				projectile_unit_name = "units/weapons/player/pup_torch/pup_torch",
				projectile_unit_template_name = "pickup_torch_unit",
				pickup_name = "torch",
				use_dynamic_collision = false,
				collision_filter = "n/a",
				drop_on_player_destroyed = true,
			},
			uninterruptible = true,
			block_pickup = true,
		},
	},
	
	action_dropped = {
		default = {
			anim_event = "attack_throw",
			total_time = 1.08,
			throw_time = 0.36,
			kind = "throw",
			allowed_chain_actions = {
			},
			
			speed = 4,
			
			
			angular_velocity = {0, 11, 0},
			throw_offset = {0.2, 0, 0},
			ammo_usage = 1,
			projectile_info = {
				projectile_unit_name = "units/weapons/player/pup_torch/pup_torch",
				projectile_unit_template_name = "pickup_torch_unit",
				pickup_name = "torch",
				use_dynamic_collision = false,
				collision_filter = "n/a",
				drop_on_player_destroyed = true,
			},
			uninterruptible = true,
			block_pickup = true,
		},
	},

	action_inspect = ActionTemplates.action_inspect, 
}
weapon_template.ammo_data = {
	reload_time = 0,
	ammo_per_clip = 1,
	max_ammo = 1,
	destroy_when_out_of_ammo = true,
	ammo_hand = "right",
}
weapon_template.pickup_data = {
	pickup_name = "torch",
}
weapon_template.attack_meta_data = {
	tap_attack = {
		arc = 1,
	},
	hold_attack = {
		arc = 1,
	}
}

weapon_template.right_hand_unit = "units/weapons/player/wpn_torch/wpn_torch"
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.one_handed_melee_weapon.right
weapon_template.display_unit = "units/weapons/weapon_display/display_1h_weapon"
weapon_template.wield_anim = "to_torch"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/common"
weapon_template.load_state_machine = false
weapon_template.buff_type = "MELEE_1H"
weapon_template.block_wielding = false
weapon_template.max_fatigue_points = 6
weapon_template.block_angle = 90
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.5
weapon_template.outer_block_fatigue_point_multiplier = 2
weapon_template.third_person_extension_template = "torch_unit_3p"
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.0 },
	change_dodge_speed = { external_optional_multiplier = 1.0 },
}

local shadow_torch = table.clone(weapon_template)

shadow_torch.actions.action_three.default.projectile_info.projectile_unit_name = "units/weapons/player/pup_shadow_torch/pup_shadow_torch"
shadow_torch.actions.action_three.default.projectile_info.pickup_name = "shadow_torch"
shadow_torch.actions.action_wield.default.projectile_info.projectile_unit_name = "units/weapons/player/pup_shadow_torch/pup_shadow_torch"
shadow_torch.actions.action_wield.default.projectile_info.pickup_name = "shadow_torch"
shadow_torch.actions.action_dropped.default.projectile_info.projectile_unit_name = "units/weapons/player/pup_shadow_torch/pup_shadow_torch"
shadow_torch.actions.action_dropped.default.projectile_info.pickup_name = "shadow_torch"

shadow_torch.right_hand_unit = "units/weapons/player/wpn_shadow_torch/wpn_shadow_torch"

shadow_torch.pickup_data.pickup_name = "shadow_torch"

local mutator_torch = table.clone(weapon_template)

mutator_torch.actions.action_three.default.projectile_info.pickup_name = "mutator_torch"
mutator_torch.actions.action_wield.default.projectile_info.pickup_name = "mutator_torch"
mutator_torch.actions.action_dropped.default.projectile_info.pickup_name = "mutator_torch"

mutator_torch.pickup_data.pickup_name = "mutator_torch"




return { ["torch"] = table.clone(weapon_template), ["shadow_torch"] = table.clone(shadow_torch), ["mutator_torch"] = table.clone(mutator_torch) }
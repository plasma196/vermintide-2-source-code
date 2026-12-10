


local weapon_template_frag = weapon_template_frag or {}
weapon_template_frag.actions = {
	action_one = {
		default = {
			anim_event = "grenade_charge",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "charge",
			uninterruptible = true,
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 1, action="action_one", sub_action = "throw"},
				{ input="action_two", start_time = 0.55, action="action_one", sub_action = "cancel"},
				{ input="action_one_hold", start_time = 0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 1.1, action="action_one", sub_action = "throw"},
			},
			explode_time=3.5,
			minimum_hold_time = 1.1,
			ammo_usage=1,
			charge_time = 1,
			charge_sound_name = "player_combat_weapon_grenade_ignite_loop",
			charge_sound_stop_event = "stop_player_combat_weapon_grenade_ignite_loop",
			block_pickup = true,
		},
		cancel = {
			anim_event = "grenade_charge_cancel",
			total_time = 1.25,
			kind = "dummy",
			allowed_chain_actions = {
			},
			block_pickup = true,
		},
		throw = {
			anim_event = "attack_throw",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			forced_charge_level = 1,
			total_time = 0.5,
			throw_time = 0.13,
			throw_offset_length_in_target_direction = 0.1,
			throw_offset = Vector3Box( 0 , 0 , 0.9 ),
			kind = "charged_projectile",
			uninterruptible = true,
			allowed_chain_actions = {
			},
			projectile_info = Projectiles.grenade,
			impact_data = {
				targets = 1,
				grenade = true,
				aoe = ExplosionTemplates.grenade,
			},
			timed_data = {
				life_time = 3.0,
				aoe = ExplosionTemplates.grenade,
			},
			throw_up_this_much_in_target_direction = 0.15,
			speed = 1750,
			angular_velocity = {10, 0, 0},
			ammo_usage = 1,
			is_impact_type = true,
			block_pickup = true,
			
			alert_sound_range_hit = 10,
			fire_time = 0.30,
			hide_weapon_after_fire = true,
		},
	},
	action_two = {
		default = {
			kind = "dummy",
			total_time = 0,
			weapon_action_hand = "left",
			allowed_chain_actions = {
			},
		},
		give_item = ActionTemplates.give_item_on_defend,
	},
    action_inspect = ActionTemplates.action_inspect,
	action_wield = ActionTemplates.wield,
	action_instant_give_item = ActionTemplates.instant_give_item,
}
weapon_template_frag.ammo_data = {
	reload_time = 0,
	ammo_per_clip = 1,
	max_ammo = 1,
	ammo_hand = "right",
	destroy_when_out_of_ammo = true,
	ignore_ammo_pickup = true,
}
weapon_template_frag.pickup_data = {
	pickup_name = "impact_grenade",
}
weapon_template_frag.right_hand_unit = "units/weapons/player/wpn_emp_grenade_01_t1/wpn_emp_grenade_01_t1"
weapon_template_frag.right_hand_attachment_node_linking = AttachmentNodeLinking.one_handed_melee_weapon.right
weapon_template_frag.left_hand_unit = "units/weapons/player/wpn_emp_grenade_01_t1/wpn_emp_grenade_lighter_01_t1"
weapon_template_frag.left_hand_attachment_node_linking = AttachmentNodeLinking.one_handed_melee_weapon.left
weapon_template_frag.wield_anim = "to_grenade"
weapon_template_frag.state_machine = "units/beings/player/first_person_base/state_machines/common"
weapon_template_frag.load_state_machine = false
weapon_template_frag.gui_texture = "hud_consumable_icon_grenade"
weapon_template_frag.crosshair_style = "default"
weapon_template_frag.max_fatigue_points = 4
weapon_template_frag.dodge_distance = 1
weapon_template_frag.dodge_speed = 1
weapon_template_frag.dodge_count = 3
weapon_template_frag.can_give_other = true
weapon_template_frag.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.0 },
	change_dodge_speed = { external_optional_multiplier = 1.0 },
}




local weapon_template_fire_dot = weapon_template_fire_dot or {}
weapon_template_fire_dot.actions = {
	action_one = {
		default = {
			anim_event = "grenade_charge",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "charge",
			uninterruptible = true,
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 1, action="action_one", sub_action = "throw"},
				{ input="action_two", start_time = 0.55, action="action_one", sub_action = "cancel"},
				{ input="action_one_hold", start_time = 0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 1.1, action="action_one", sub_action = "throw"},
			},
			explode_time=3.5,
			minimum_hold_time = 1.1,
			ammo_usage=1,
			charge_time = 1,
			charge_sound_name = "player_combat_weapon_grenade_ignite_loop",
			charge_sound_stop_event = "stop_player_combat_weapon_grenade_ignite_loop",
			block_pickup = true,
		},
		cancel = {
			anim_event = "grenade_charge_cancel",
			total_time = 1.25,
			kind = "dummy",
			allowed_chain_actions = {
			},
			block_pickup = true,
		},
		throw = {
			anim_event = "attack_throw",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			forced_charge_level = 1,
			total_time = 0.5,
			throw_time = 0.13,
			throw_offset_length_in_target_direction = 0.1,
			throw_offset = Vector3Box( 0 , 0 , 0.1 ),
			kind = "charged_projectile",
			uninterruptible = true,
			allowed_chain_actions = {
			},
			
			projectile_info = Projectiles.grenade_fire,
			impact_data = {
				targets = 1,
				grenade = true,
			
				aoe = ExplosionTemplates.fire_grenade,
			},
			
			timed_data = {
				life_time = 15.0,
				aoe = ExplosionTemplates.fire_grenade,
			},
			speed = 2000,
			angular_velocity = {0, 0, 0},
			ammo_usage = 1,
			is_impact_type = false,
			
			alert_sound_range_hit = 10,
			fire_time = 0.30,
			hide_weapon_after_fire = true,
			block_pickup = true,
		},
	},
	action_two = {
		default = {
			kind = "dummy",
			total_time = 0,
			weapon_action_hand = "left",
			allowed_chain_actions = {
			},
		},
		give_item = ActionTemplates.give_item_on_defend,
	},
    action_inspect = ActionTemplates.action_inspect,
	action_wield = ActionTemplates.wield,
	action_instant_give_item = ActionTemplates.instant_give_item,
}
weapon_template_fire_dot.ammo_data = {
	reload_time = 0,
	ammo_per_clip = 1,
	max_ammo = 1,
	destroy_when_out_of_ammo = true,
	ammo_hand = "right",
}
weapon_template_fire_dot.pickup_data = {
	pickup_name = "dot_grenade",
}
weapon_template_fire_dot.right_hand_unit = "units/weapons/player/wpn_emp_grenade_01_t1/wpn_emp_grenade_01_t1"
weapon_template_fire_dot.right_hand_attachment_node_linking = AttachmentNodeLinking.one_handed_melee_weapon.right
weapon_template_fire_dot.left_hand_unit = "units/weapons/player/wpn_emp_grenade_01_t1/wpn_emp_grenade_lighter_01_t1"
weapon_template_fire_dot.left_hand_attachment_node_linking = AttachmentNodeLinking.one_handed_melee_weapon.left
weapon_template_fire_dot.wield_anim = "to_fire_dot_grenade"
weapon_template_fire_dot.state_machine = "units/beings/player/first_person_base/state_machines/common"
weapon_template_fire_dot.load_state_machine = false
weapon_template_fire_dot.gui_texture = "hud_consumable_icon_grenade"
weapon_template_fire_dot.crosshair_style = "default"
weapon_template_fire_dot.max_fatigue_points = 4
weapon_template_fire_dot.can_give_other = true
weapon_template_fire_dot.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.0 },
	change_dodge_speed = { external_optional_multiplier = 1.0 },
}






local frag_grenade_t1 = table.clone(weapon_template_frag)
frag_grenade_t1.left_hand_unit = weapon_template_frag.left_hand_unit
frag_grenade_t1.wield_anim = weapon_template_frag.wield_anim
frag_grenade_t1.right_hand_unit = "units/weapons/player/wpn_emp_grenade_01_t1/wpn_emp_grenade_01_t1"
frag_grenade_t1.left_hand_unit = "units/weapons/player/wpn_emp_grenade_01_t1/wpn_emp_grenade_lighter_01_t1"
frag_grenade_t1.pickup_data.pickup_name = "frag_grenade_t1"


local frag_grenade_t2 = table.clone(weapon_template_frag)
frag_grenade_t2.left_hand_unit = weapon_template_frag.left_hand_unit
frag_grenade_t2.wield_anim = weapon_template_frag.wield_anim
frag_grenade_t2.right_hand_unit = "units/weapons/player/wpn_emp_grenade_01_t2/wpn_emp_grenade_01_t2"
frag_grenade_t2.left_hand_unit = "units/weapons/player/wpn_emp_grenade_01_t2/wpn_emp_grenade_lighter_01_t2"
frag_grenade_t2.pickup_data.pickup_name = "frag_grenade_t2"


local shadow_flare = table.clone(weapon_template_frag)
shadow_flare.right_hand_unit = "units/weapons/player/wpn_shadow_flare/wpn_shadow_flare"
shadow_flare.left_hand_unit = "units/weapons/player/wpn_emp_grenade_01_t2/wpn_emp_grenade_lighter_01_t2"
shadow_flare.actions.action_one.throw.impact_data.aoe = ExplosionTemplates.shadow_flare
shadow_flare.actions.action_one.throw.timed_data.aoe = ExplosionTemplates.shadow_flare
shadow_flare.pickup_data = nil


local fire_grenade_t1 = table.clone(weapon_template_fire_dot)
fire_grenade_t1.left_hand_unit = weapon_template_fire_dot.left_hand_unit
fire_grenade_t1.wield_anim = weapon_template_fire_dot.wield_anim
fire_grenade_t1.right_hand_unit = "units/weapons/player/wpn_emp_grenade_03_t1/wpn_emp_grenade_03_t1"
fire_grenade_t1.left_hand_unit = "units/weapons/player/wpn_emp_grenade_01_t1/wpn_emp_grenade_lighter_01_t1"
fire_grenade_t1.pickup_data.pickup_name = "fire_grenade_t1"
fire_grenade_t1.actions.action_one.throw.projectile_info = Projectiles.grenade_fire


local fire_grenade_t2 = table.clone(weapon_template_fire_dot)
fire_grenade_t2.left_hand_unit = weapon_template_fire_dot.left_hand_unit
fire_grenade_t2.wield_anim = weapon_template_fire_dot.wield_anim
fire_grenade_t2.right_hand_unit = "units/weapons/player/wpn_emp_grenade_03_t2/wpn_emp_grenade_03_t2"
fire_grenade_t2.left_hand_unit = "units/weapons/player/wpn_emp_grenade_01_t2/wpn_emp_grenade_lighter_01_t2"
fire_grenade_t2.pickup_data.pickup_name = "fire_grenade_t2"
fire_grenade_t2.actions.action_one.throw.projectile_info = Projectiles.grenade_fire


local engineer_grenade_t1 = table.clone(weapon_template_frag)
engineer_grenade_t1.actions.action_one.throw.impact_data.aoe = ExplosionTemplates.engineer_grenade
engineer_grenade_t1.actions.action_one.throw.timed_data.aoe = ExplosionTemplates.engineer_grenade
engineer_grenade_t1.left_hand_unit = weapon_template_frag.left_hand_unit
engineer_grenade_t1.wield_anim = weapon_template_frag.wield_anim
engineer_grenade_t1.right_hand_unit = "units/weapons/player/wpn_emp_grenade_01_t1/wpn_emp_grenade_01_t1"
engineer_grenade_t1.left_hand_unit = "units/weapons/player/wpn_emp_grenade_01_t1/wpn_emp_grenade_lighter_01_t1"
engineer_grenade_t1.pickup_data.pickup_name = "engineer_grenade_t1"

return {
	["grenade"] = table.clone(weapon_template_frag),
	["frag_grenade_t1"] = frag_grenade_t1,
	["frag_grenade_t2"] = frag_grenade_t2,
	["fire_grenade_t1"] = fire_grenade_t1,
	["fire_grenade_t2"] = fire_grenade_t2,
	["shadow_flare"] = shadow_flare,
	["engineer_grenade_t1"] = engineer_grenade_t1,
}
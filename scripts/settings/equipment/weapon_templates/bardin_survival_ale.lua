



local weapon_template = {}

weapon_template.actions = {
	action_one = {
		default = {
			uninterruptible = true,
			anim_event = "drink",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.9,
			kind = "one_time_consumable",
			allowed_chain_actions = { },
			buff_template = "bardin_survival_ale_buff",
			ammo_usage = 1,
			weapon_action_hand = "right",
			block_pickup = true,
		},
	},
	
	action_dropped = {
		default = {
			anim_event = "attack_throw",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 0.7,
			throw_time = 0.35,
			kind = "throw",

			allowed_chain_actions = {
			},
			
			speed = 5,
			velocity_multiplier = 1,
			angular_velocity = {0, -5, 0},
			throw_offset = {0.25, 1.2, 0},
			ammo_usage = 1,
			projectile_info = {
				projectile_unit_name = "units/weapons/player/pup_ale/pup_ale",
				projectile_unit_template_name = "pickup_unit",
				pickup_name = "bardin_survival_ale",
				drop_on_player_destroyed = true,
			},
			weapon_action_hand = "left",

			alert_sound_range_hit = 10,
			block_pickup = true,
			uninterruptible = true,
		},
	},
	action_wield = ActionTemplates.wield_and_use,
}
weapon_template.ammo_data = {
	reload_time = 0,
	ammo_per_clip = 1,
	max_ammo = 1,
	ammo_hand = "right",
	destroy_when_out_of_ammo = true,
	ignore_ammo_pickup = true,
}
weapon_template.right_hand_unit = "units/weapons/player/wpn_ale/wpn_ale"
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.potion_right
weapon_template.wield_anim = "to_potion"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/common"
weapon_template.load_state_machine = false
weapon_template.gui_texture = "hud_consumable_icon_potion"
weapon_template.gui_texture = "hud_consumable_icon_potion"
weapon_template.pickup_data = {
	pickup_name = "bardin_survival_ale",
}
weapon_template.max_fatigue_points = 4
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.0 },
	change_dodge_speed = { external_optional_multiplier = 1.0 },
}

return { ["bardin_survival_ale"] = table.clone(weapon_template) }
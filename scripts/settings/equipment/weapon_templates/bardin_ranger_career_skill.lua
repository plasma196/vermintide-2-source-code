



local weapon_template = {}
weapon_template.actions = {
	action_career_hold = {
		default = {
			uninterruptible = true,
			block_pickup = true,
			anim_event = "veteran_ranger_ability_grenade",
			anim_end_event = "ability_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			
			total_time = math.huge,
			kind = "career_dummy",
			
			allowed_chain_actions = {
				{ input = "action_two", start_time = 0, action = "action_two", sub_action = "default" },
				{ input = "weapon_reload", start_time = 0, action = "action_two", sub_action = "default" },
				{ input = "action_career_release", start_time = 0.3, action = "action_career_release", sub_action = "default" },
				{ input = "action_career_not_hold", start_time = 0.3, action = "action_career_release", sub_action = "default" },
				{ auto_chain = true, start_time = 0.72, action = "action_career_hold", sub_action = "hold" },
			},
		},
		hold = {
			uninterruptible = true,
			block_pickup = true,
			anim_event = "veteran_ranger_ability_grenade_hold",
			anim_end_event = "ability_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			
			total_time = math.huge,
			kind = "career_dummy",
			
			allowed_chain_actions = {
				{ input = "action_two", start_time = 0, action = "action_two", sub_action = "default" },
				{ input = "weapon_reload", start_time = 0, action = "action_two", sub_action = "default" },
				{ input = "action_career_release", start_time = 0.0, action = "action_career_release", sub_action = "default" },
				{ input = "action_career_not_hold", start_time = 0.0, action = "action_career_release", sub_action = "default" },
			},
		},
	},
	action_career_release = {
		default = {
			uninterruptible = true,
			block_pickup = true,
			anim_event = "veteran_ranger_ability_grenade_throw",
			anim_end_event = "ability_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			
			total_time = 0.25,
			throw_time = 0.16,
			kind = "career_dr_three",
			
			allowed_chain_actions = { },
		},
	},
	action_two = {
		default = {
			anim_event = "veteran_ranger_ability_grenade_cancel",
			anim_end_event = "ability_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			total_time = 0.67,
			kind = "career_dummy",
			allowed_chain_actions = { },
		},
	},
	action_inspect = ActionTemplates.action_inspect_right,
	action_wield = ActionTemplates.wield_right,
}

weapon_template.right_hand_unit = "units/weapons/player/wpn_emp_grenade_02_t2/wpn_emp_grenade_02_t2"
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.one_handed_melee_weapon.right
weapon_template.left_hand_unit = "units/weapons/player/wpn_emp_grenade_01_t1/wpn_emp_grenade_lighter_01_t1"
weapon_template.left_hand_attachment_node_linking = AttachmentNodeLinking.one_handed_melee_weapon.left
weapon_template.wield_anim = "to_grenade"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/career/skill_ranger"
weapon_template.load_state_machine = false
weapon_template.gui_texture = "hud_consumable_icon_grenade"
weapon_template.crosshair_style = "default"
weapon_template.max_fatigue_points = 4
weapon_template.dodge_count = 3
weapon_template.can_give_other = true
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.0 },
	change_dodge_speed = { external_optional_multiplier = 1.0 },
}

return { ["bardin_ranger_career_skill_weapon"] = table.clone(weapon_template) }
local deus_rally_flag_template = {
	actions = {
		action_one = {
			default = {
				total_time = InteractionDefinitions.deus_setup_rally_flag.config.duration,
				kind = "self_interaction",
				allowed_chain_actions = {
				},
				damage_window_start = 0.1,
				damage_window_end = 0.35,
				interaction_type = "deus_setup_rally_flag",
				interaction_priority = 4,
				hold_input = "action_one_hold",
				ammo_usage = 1,
				weapon_action_hand = "left",
				condition_func = function( attacker_unit )
					local interactor_extension = ScriptUnit.extension(attacker_unit, "interactor_system")
					local can_interact = interactor_extension:can_interact(attacker_unit, "deus_setup_rally_flag")
					return can_interact
				end,
				finish_function = function(owner_unit, reason)
					if reason == "action_complete" then
						local dialogue_input = ScriptUnit.extension_input(owner_unit, "dialogue_system" )
						local event_data = FrameTable.alloc_table()
						dialogue_input:trigger_networked_dialogue_event("blessing_rally_flag_placed", event_data)
					end
				end,
				uninterruptible = true, 
			},
		},
		action_two = {
			default = ActionTemplates.give_item_on_defend,
		},
		action_instant_give_item =  ActionTemplates.instant_give_item,
		action_inspect = ActionTemplates.action_inspect_left,
		action_career_skill = ActionTemplates.career_skill_dummy,
		action_wield = ActionTemplates.wield_left,
	},
	ammo_data = {
		reload_time = 0,
		ammo_per_clip = 1,
		max_ammo = 1,
		ammo_hand = "left",
		destroy_when_out_of_ammo = true,
		ignore_ammo_pickup = true,
	},
	left_hand_unit = "units/weapons/player/wpn_deus_folded_rally_flag_01/wpn_deus_folded_rally_flag_01",
	left_hand_attachment_node_linking = AttachmentNodeLinking.one_handed_melee_weapon.left,
	wield_anim = "to_first_aid",
	state_machine = "units/beings/player/first_person_base/state_machines/common",
	load_state_machine = false,
	gui_texture = "hud_consumable_icon_potion",
	max_fatigue_points = 4,
	can_give_other = true,
	buffs = {
		change_dodge_distance = { external_optional_multiplier = 1.0 },
		change_dodge_speed = { external_optional_multiplier = 1.0 },
	},
	
	pickup_data = {
		pickup_name = "deus_rally_flag",
	},
}

return {
	deus_rally_flag = deus_rally_flag_template,
}
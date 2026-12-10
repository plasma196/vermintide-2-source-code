local function _can_command(action_user)
	local commander_extension = ScriptUnit.extension(action_user, "ai_commander_system")
	return commander_extension:get_controlled_units_count() > 0
end

local function _can_command_stand(action_user)
	return _can_command(action_user)
end

local function _can_attack(action_user)
	if not _can_command(action_user) then
		return false
	end
	
	local has_calculated_target = ActionCareerBWNecromancerCommandAttack.pre_calculate_target(action_user)
	if not has_calculated_target then
		return false
	end

	return true
end


local function _can_sacrifice(action_user, input_extension)
	if not _can_command(action_user) then
		return false
	end

	local commander_extension = ScriptUnit.extension(action_user, "ai_commander_system")
	local any_alive = false
	for pet_unit in pairs(commander_extension:get_controlled_units()) do
		if HEALTH_ALIVE[pet_unit] then
			any_alive = true
			break
		end
	end

	if not any_alive then
		return false
	end

	
	local talent_extension = ScriptUnit.has_extension(action_user, "talent_system")
	if talent_extension and talent_extension:has_talent("sienna_necromancer_4_1") then
		return true
	end
	
	return true
end

local weapon_template = {}
weapon_template.actions = {
	action_one = {
		default = {
			total_time = 0.2,
			kind = "career_bw_necromancer_command_attack",
			anim_event = "pet_control_target_command",

			chain_condition_func = _can_attack,
			
			condition_func = _can_attack,
			
			weapon_action_hand = "left",
			allowed_chain_actions = {
				{ input = "action_wield", start_time = 0.2, action = "action_wield", sub_action = "default" },
				{ input = "action_two_hold", start_time = 0.2, action = "action_two", sub_action = "default"},
				{ input = "weapon_reload", start_time = 0.2, action = "weapon_reload", sub_action = "default" },
			},
		},
		cast_stand = {
			anim_event = "pet_control_target_command",
			total_time = 1,
			
			kind = "career_bw_necromancer_command_stand",
			weapon_action_hand = "left",
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.2, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.3, action="action_one", sub_action = "default"},
				{ input="action_three", start_time = 0.3, action="action_three", sub_action = "default"},
				{ input="action_two", start_time = 0.5, action="action_two", sub_action = "default", release_required = "action_two_hold"},
				{ input="weapon_reload", start_time = 0.2, action="weapon_reload", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				input_extension:clear_input_buffer()
				return input_extension:reset_release_input()
			end,
		},
	},
	action_two = {
		default = {
			kind = "action_selector",
			conditional_actions = {
				
				
				
				
				
				
				{
					sub_action = "command_stand",
					condition = function(talent_extension, buff_extension, weapon_extension, owner_unit)
						return _can_command_stand(owner_unit)
					end,
					release_required = "action_two_hold",
				},
			},
			default_action = { action = "action_two", sub_action = "dummy" },
			weapon_action_hand = "left",
		},
		command_stand = {
			anim_event = "pet_control_target",
			anim_end_event = "pet_control_cancel",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			hold_input = "action_two_hold",
			weapon_action_hand = "left",
			minimum_hold_time = 0.3,
			total_time = math.huge,
			kind = "career_bw_necromancer_command_stand_targeting",

			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.2, action="action_one", sub_action = "cast_stand"},
				{ input="action_three", start_time = 0.2, action="action_three", sub_action = "default"},
				{ input="weapon_reload", start_time = 0.2, action="weapon_reload", sub_action = "default"},
			},

			enter_function = function( attacker_unit, input_extension )
				local commander_extension = ScriptUnit.extension(attacker_unit, "ai_commander_system")
				local controlled_units = commander_extension:get_controlled_units()
				for pet_unit in pairs( controlled_units ) do
					if HEALTH_ALIVE[pet_unit] then
						commander_extension:cancel_current_command(pet_unit, true)
					end
				end
			end,
		},
		dummy = {
			kind = "dummy",
			total_time = 0,
			weapon_action_hand = "left",
			allowed_chain_actions = {
			},
		},
	},
	action_three = {
		default = {
			anim_event = "pet_control_target_command_return",
			anim_event_3p = "pet_control_target_command",
			total_time = 0.7,
			kind = "dummy",
			weapon_action_hand = "left",
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.2, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.2, action="action_one", sub_action = "default"},
				{ input="action_two", start_time = 0.2, action="action_two", sub_action = "default", release_required = "action_two_hold"},
				{ input="weapon_reload", start_time = 0.2, action="weapon_reload", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				local commander_extension = ScriptUnit.extension(attacker_unit, "ai_commander_system")
				local controlled_units = commander_extension:get_controlled_units()
				for pet_unit in pairs( controlled_units ) do
					if HEALTH_ALIVE[pet_unit] then
						commander_extension:cancel_current_command(pet_unit)
					end
				end
				
				input_extension:clear_input_buffer()
				return input_extension:reset_release_input()
			end,
		},
	},
	weapon_reload = {
		default = {
			total_time = 1.0,
			kind = "career_bw_necromancer_command_vent",

			condition_func = _can_sacrifice,
			chain_condition_func = _can_sacrifice,

			anim_event = "pet_control_sacrifice",
			
			
			weapon_action_hand = "left",
			allowed_chain_actions = {
				{ input = "action_wield", start_time = 0.9, action = "action_wield", sub_action = "default" }, 
				{ input = "action_two_hold", start_time = 0.9, action = "action_two", sub_action = "default"}, 
				{ input = "action_one", start_time = 0.9, action = "action_one", sub_action = "default"},
				{ input = "action_three", start_time = 0.9, action = "action_three", sub_action = "default"},
			},
		},
	},

	action_inspect = ActionTemplates.action_inspect_left,
	action_wield = ActionTemplates.wield_left,
}



weapon_template.left_hand_unit = "units/weapons/player/wpn_bw_necromancer_ability/wpn_bw_necromancer_ability"
weapon_template.left_hand_attachment_node_linking = AttachmentNodeLinking.one_handed_melee_weapon.left
weapon_template.wield_anim = "to_necro_command_item"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/career/skill_necromancer"
weapon_template.load_state_machine = false
weapon_template.display_unit = "units/weapons/weapon_display/display_staff"
weapon_template.crosshair_style = "default"
weapon_template.buff_type = "RANGED_ABILITY"
weapon_template.weapon_type = "RANGED_ABILITY"
weapon_template.dodge_count = 2
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.0 },
	change_dodge_speed = { external_optional_multiplier = 1.0 },
}
weapon_template.is_command_utility_weapon = true




return { ["bw_necromancer_career_utility_weapon"] = table.clone(weapon_template) }
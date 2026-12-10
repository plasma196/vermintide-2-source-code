


local wall_sim_gravity = -9.82
local wall_sim_speed = 15
local wall_width = 4
local wall_thickness = 1

local weapon_template = {}
weapon_template.actions = {
	action_career_hold = {
		default = {
			uninterruptible = true,
			anim_event = "thorn_ability_start",
			anim_end_event = "thorn_ability_cancel",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			
			total_time = math.huge,
			kind = "career_we_thornsister_target_wall",

			target_sim_gravity = wall_sim_gravity,
			target_sim_speed = wall_sim_speed,
			target_width = wall_width,
			target_thickness = wall_thickness,
			
			allowed_chain_actions = {
				{ input = "action_two", start_time = 0, action = "action_two", sub_action = "default", force_release_input = "action_two_hold" },
				{ input = "action_career_not_hold", start_time = 0, action = "action_career_release", sub_action = "default" },
				{ input = "action_career_release", start_time = 0, action = "action_career_release", sub_action = "default" },
				{ input = "action_one", start_time = 0.1, action = "action_career_hold", sub_action = "thorn_wall_target_flip" },
			},
			enter_function = function(attacker_unit, input_extension, _, weapon_extension)
				input_extension:clear_input_buffer()
				input_extension:reset_release_input()

				weapon_extension:change_synced_state("targeting", true)
			end,
			weapon_action_hand = "left",
		},
		thorn_wall_target_flip = {
			uninterruptible = true,
			anim_event = "thorn_ability_flip",
			anim_end_event = "ability_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			
			total_time = math.huge,
			kind = "career_we_thornsister_target_wall",

			target_sim_gravity = wall_sim_gravity,
			target_sim_speed = wall_sim_speed,
			target_width = wall_width,
			target_thickness = wall_thickness,
			target_bend_angle = wall_bend_angle,
			vertical_rotation = true,
			
			allowed_chain_actions = {
				{ input = "action_two", start_time = 0, action = "action_two", sub_action = "default", force_release_input = "action_two_hold" },
				{ input = "action_career_not_hold", start_time = 0, action = "action_career_release", sub_action = "default" },
				{ input = "action_career_release", start_time = 0, action = "action_career_release", sub_action = "default" },
				{ input = "action_one", start_time = 0.1, action = "action_career_hold", sub_action = "thorn_wall_target_flip_back" },
			},
			enter_function = function(attacker_unit, input_extension)
				input_extension:clear_input_buffer()
				return input_extension:reset_release_input()
			end,
			weapon_action_hand = "left",
		},
		thorn_wall_target_flip_back = {  
			uninterruptible = true,
			anim_event = "thorn_ability_flip_back",
			anim_end_event = "thorn_ability_cancel",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			
			total_time = math.huge,
			kind = "career_we_thornsister_target_wall",

			target_sim_gravity = wall_sim_gravity,
			target_sim_speed = wall_sim_speed,
			target_width = wall_width,
			target_thickness = wall_thickness,
			target_bend_angle = wall_bend_angle,
			
			allowed_chain_actions = {
				{ input = "action_two", start_time = 0, action = "action_two", sub_action = "default", force_release_input = "action_two_hold" },
				{ input = "action_career_not_hold", start_time = 0, action = "action_career_release", sub_action = "default" },
				{ input = "action_career_release", start_time = 0, action = "action_career_release", sub_action = "default" },
				{ input = "action_one", start_time = 0.1, action = "action_career_hold", sub_action = "thorn_wall_target_flip" },
			},
			enter_function = function(attacker_unit, input_extension)
				input_extension:clear_input_buffer()
				return input_extension:reset_release_input()
			end,
			weapon_action_hand = "left",
		},
	},

	action_two = {
		default = {
			anim_event = "thorn_ability_cancel",
			anim_end_event = "ability_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			total_time = 0.21,
			kind = "career_dummy",
			allowed_chain_actions = { },
		
			enter_function = function(attacker_unit, input_extension, _, weapon_extension)
				input_extension:clear_input_buffer()
				input_extension:reset_release_input()

				weapon_extension:change_synced_state(nil, true)
			end,
			
			weapon_action_hand = "left",
		},
	},

	action_career_release = {
		default = {
			kind = "action_selector",
			conditional_actions = {
				{
					action = "spells",
					sub_action = "thorn_wall",
					condition = function(talent_extension, buff_extension, weapon_extension)
						return weapon_extension and weapon_extension:get_mode()
					end
				},
			},
			default_action = { action = "action_two", sub_action = "default" }, 
			weapon_action_hand = "left",
		},
	},

	spells = {
		thorn_wall = {
			uninterruptible = true,
			anim_event = "thorn_ability_cast",
			anim_end_event = "ability_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			
			total_time = 0.75,
			kind = "career_we_thornsister_wall",

			
			
			
			allowed_chain_actions = {
			},
			weapon_action_hand = "left",
			enter_function = function(attacker_unit, input_extension, _, weapon_extension)
				input_extension:clear_input_buffer()
				input_extension:reset_release_input()

				weapon_extension:change_synced_state(nil, true)
			end,
		},
	},

    action_inspect = ActionTemplates.action_inspect,
   
}



weapon_template.left_hand_unit = ""
weapon_template.left_hand_attachment_node_linking = AttachmentNodeLinking.one_handed_melee_weapon.left
weapon_template.wield_anim = "thorn_ability_start"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/career/skill_thornsister"
weapon_template.load_state_machine = false
weapon_template.display_unit = "units/weapons/weapon_display/display_2h_swords_executioner"
weapon_template.crosshair_style = "default"
weapon_template.buff_type = "RANGED_ABILITY"
weapon_template.weapon_type = "RANGED_ABILITY"
weapon_template.dodge_count = 2
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.0 },
	change_dodge_speed = { external_optional_multiplier = 1.0 },
}

local fingers_r_1p = {
	"ep_r_index",
	"ep_r_middle",
	"ep_r_ring",
	"ep_r_pinky",
	"ep_r_thumb",
}

local fingers_l_1p = {
	"ep_l_index",
	"ep_l_middle",
	"ep_l_ring",
	"ep_l_pinky",
	"ep_l_thumb",
}

local function init_state_data(state_data, tp_unit)
	if state_data.particle_ids then
		table.clear(state_data.particle_ids)
	else
		state_data.particle_ids = {}
	end

	if not state_data.nodes then
		state_data.nodes = {}

		local fp_extension = ScriptUnit.has_extension(tp_unit, "first_person_system")
		local mesh_unit = fp_extension:get_first_person_mesh_unit()

		for i=1, #fingers_l_1p do
			local finger = fingers_l_1p[i]
			state_data.nodes[finger] = Unit.node(mesh_unit, finger)
		end
		for i=1, #fingers_r_1p do
			local finger = fingers_r_1p[i]
			state_data.nodes[finger] = Unit.node(mesh_unit, finger)
		end
	end
end

weapon_template.synced_states = {
	targeting = {
		enter = function(self, owner_unit, weapon_unit, state_data, is_local_player, world)
			if not is_local_player then
				return
			end

			init_state_data(state_data, owner_unit)
			
			state_data.delay = 0.1
			state_data.spawned = false
		end,

		update = function(self, owner_unit, weapon_unit, state_data, is_local_player, world, dt)
			if not is_local_player then
				return
			end

			if state_data.spawned then
				return
			end

			state_data.delay = state_data.delay - dt
			if state_data.delay > 0 then
				return
			end

			state_data.spawned = true

			local mesh_unit = ScriptUnit.extension(owner_unit, "first_person_system"):get_first_person_mesh_unit()
			for i=1, #fingers_r_1p do
				local node = state_data.nodes[fingers_r_1p[i]]
				state_data.particle_ids[node] = ScriptWorld.create_particles_linked(world, "fx/magic_thorn_sister_finger_trail", mesh_unit, node, "destroy")
			end
			for i=1, #fingers_l_1p do
				local node = state_data.nodes[fingers_l_1p[i]]
				state_data.particle_ids[node] = ScriptWorld.create_particles_linked(world, "fx/magic_thorn_sister_finger_trail", mesh_unit, node, "destroy")
			end
		end,

		leave = function(self, owner_unit, weapon_unit, state_data, is_local_player, world, next_state, is_destroy)
			if not is_local_player then
				return
			end

			for node in pairs(state_data.particle_ids) do
				local particle_id = state_data.particle_ids[node]
				World.stop_spawning_particles(world, particle_id)
			end
		end,
	},
}




return { ["we_thornsister_career_skill_weapon"] = table.clone(weapon_template) }
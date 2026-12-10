


local push_radius = 2

local weapon_template = {}

weapon_template.actions = {
	action_one = {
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
				projectile_unit_name = "units/weapons/player/pup_explosive_barrel/pup_explosive_barrel_01",
				projectile_unit_template_name = "explosive_pickup_projectile_unit",
				pickup_name = "explosive_barrel",
				drop_on_player_destroyed = true,
			},
			weapon_action_hand = "left",

			alert_sound_range_hit = 10,
			block_pickup = true,
			uninterruptible = true,
		},
	},
	action_two = {
		default = {
			anim_event = "attack_push",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 0.8,
			kind = "push_stagger",
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.4, end_time = 0.7, action="action_one", sub_action = "default"},
			},
			push_radius = push_radius,
			push_angle = 100,
			outer_push_angle = 180,
			damage_window_start = 0.05,
			damage_window_end = 0.2,
			hit_effect = "melee_hit_slashing",
			attack_template = "basic_sweep_push",
			charge_value = "action_push",
			weapon_action_hand = "left",
			
			condition_func = function( attacker_unit, input_extension )
				local status_extension = ScriptUnit.extension( attacker_unit, "status_system" )

				return not status_extension:fatigued()
			end,
			
			damage_profile_inner = "medium_push",
			damage_profile_outer = "light_push",
		}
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
				projectile_unit_name = "units/weapons/player/pup_explosive_barrel/pup_explosive_barrel_01",
				projectile_unit_template_name = "explosive_pickup_projectile_unit",
				pickup_name = "explosive_barrel",
				drop_on_player_destroyed = true,
			},
			weapon_action_hand = "left",

			alert_sound_range_hit = 10,
			block_pickup = true,
			uninterruptible = true,
		},
	},
	action_wield = ActionTemplates.wield_left,
}
weapon_template.ammo_data = {
	reload_time = 0,
	ammo_per_clip = 1,
	max_ammo = 1,
	destroy_when_out_of_ammo = true,
	ammo_hand = "left",
}
weapon_template.left_hand_unit = "units/weapons/player/wpn_explosive_barrel/wpn_explosive_barrel_01"
weapon_template.left_hand_attachment_node_linking = AttachmentNodeLinking.barrel
weapon_template.wield_anim = "to_barrel"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/common"
weapon_template.load_state_machine = false
weapon_template.block_wielding = true
weapon_template.max_fatigue_points = 3
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.0 },
	change_dodge_speed = { external_optional_multiplier = 1.0 },
}





local explosive_barrel = table.clone(weapon_template)
explosive_barrel.left_hand_unit = "units/weapons/player/wpn_explosive_barrel/wpn_explosive_barrel_01"

local explosive_barrel_objective = table.clone(explosive_barrel)
explosive_barrel_objective.left_hand_unit = "units/weapons/player/wpn_explosive_barrel/wpn_gun_powder_barrel_01"
explosive_barrel_objective.actions.action_one.default.projectile_info = {
	projectile_unit_name = "units/weapons/player/pup_explosive_barrel/pup_gun_powder_barrel_01",
	projectile_unit_template_name = "pickup_projectile_unit",
	pickup_name = "explosive_barrel_objective",
	drop_on_player_destroyed = true,
}

local magic_barrel = table.clone(explosive_barrel_objective)
magic_barrel.left_hand_unit = "units/weapons/player/pup_magic_barrel/wpn_magic_barrel_01"
magic_barrel.actions.action_one.default.projectile_info = {
	projectile_unit_name = "units/weapons/player/pup_magic_barrel/pup_magic_barrel_01",
	projectile_unit_template_name = "pickup_projectile_unit",
	pickup_name = "magic_barrel",
	drop_on_player_destroyed = true,
}
magic_barrel.actions.action_dropped.default.projectile_info = {
	projectile_unit_name = "units/weapons/player/pup_magic_barrel/pup_magic_barrel_01",
	projectile_unit_template_name = "pickup_projectile_unit",
	pickup_name = "magic_barrel",
	drop_on_player_destroyed = true,
}

local wizards_barrel = table.clone(explosive_barrel_objective)
wizards_barrel.left_hand_unit = "units/weapons/player/pup_wizards_barrel_01/wpn_wizards_barrel_01"
wizards_barrel.actions.action_one.default.projectile_info = {
	projectile_unit_name = "units/weapons/player/pup_wizards_barrel_01/pup_wizards_barrel_01",
	projectile_unit_template_name = "explosive_pickup_projectile_unit_limited",
	pickup_name = "wizards_barrel",
	drop_on_player_destroyed = true,
}
wizards_barrel.actions.action_dropped.default.projectile_info = {
	projectile_unit_name = "units/weapons/player/pup_wizards_barrel_01/pup_wizards_barrel_01",
	projectile_unit_template_name = "explosive_pickup_projectile_unit_limited",
	pickup_name = "wizards_barrel",
	drop_on_player_destroyed = true,
}

local lamp_oil = table.clone(weapon_template)
lamp_oil.left_hand_unit = "units/weapons/player/wpn_oil_jug_01/wpn_oil_jug_01"
lamp_oil.actions.action_one.default.projectile_info = {
	projectile_unit_name = "units/weapons/player/pup_oil_jug_01/pup_oil_jug_01",
	projectile_unit_template_name = "explosive_pickup_projectile_unit",
	pickup_name = "lamp_oil",
	drop_on_player_destroyed = true,
}
lamp_oil.actions.action_dropped.default.projectile_info = {
	projectile_unit_name = "units/weapons/player/pup_oil_jug_01/pup_oil_jug_01",
	projectile_unit_template_name = "explosive_pickup_projectile_unit",
	pickup_name = "lamp_oil",
	drop_on_player_destroyed = true,
}

local beer_barrel = table.clone(weapon_template)
beer_barrel.left_hand_unit = "units/weapons/player/wpn_explosive_barrel/wpn_explosive_barrel_01" 
beer_barrel.actions.action_one.default.speed = 8
beer_barrel.actions.action_one.default.projectile_info = {
	projectile_unit_name = "units/weapons/player/pup_explosive_barrel/pup_explosive_barrel_01",
	projectile_unit_template_name = "pickup_projectile_unit",
	pickup_name = "beer_barrel",
	drop_on_player_destroyed = true,
}
beer_barrel.actions.action_dropped.default.projectile_info = {
	projectile_unit_name = "units/weapons/player/pup_explosive_barrel/pup_explosive_barrel_01",
	projectile_unit_template_name = "pickup_projectile_unit",
	pickup_name = "beer_barrel",
	drop_on_player_destroyed = true,
}

local whale_oil_barrel = table.clone(weapon_template)
whale_oil_barrel.left_hand_unit = "units/weapons/player/pup_whale_oil_barrel/wpn_whale_oil_barrel_01"
whale_oil_barrel.actions.action_one.default.projectile_info = {
	projectile_unit_name = "units/weapons/player/pup_whale_oil_barrel/pup_whale_oil_barrel_01",
	projectile_unit_template_name = "explosive_pickup_projectile_unit",
	pickup_name = "whale_oil_barrel",
	drop_on_player_destroyed = true,
}
whale_oil_barrel.actions.action_dropped.default.projectile_info = {
	projectile_unit_name = "units/weapons/player/pup_whale_oil_barrel/pup_whale_oil_barrel_01",
	projectile_unit_template_name = "explosive_pickup_projectile_unit",
	pickup_name = "whale_oil_barrel",
	drop_on_player_destroyed = true,
}

local dwarf_explosive_barrel = table.clone(weapon_template)
dwarf_explosive_barrel.left_hand_unit = "units/weapons/player/wpn_dwarf_barrel_01/wpn_dwarf_barrel_01"
dwarf_explosive_barrel.actions.action_one.default.projectile_info = {
	projectile_unit_name = "units/weapons/player/pup_dwarf_barrel_01/pup_dwarf_barrel_01",
	projectile_unit_template_name = "explosive_pickup_projectile_unit",
	pickup_name = "dwarf_explosive_barrel",
	drop_on_player_destroyed = true,
}
dwarf_explosive_barrel.actions.action_dropped.default.projectile_info = {
	projectile_unit_name = "units/weapons/player/pup_dwarf_barrel_01/pup_dwarf_barrel_01",
	projectile_unit_template_name = "explosive_pickup_projectile_unit",
	pickup_name = "dwarf_explosive_barrel",
	drop_on_player_destroyed = true,
}

local dwarf_beer_barrel = table.clone(weapon_template)
dwarf_beer_barrel.left_hand_unit = "units/weapons/player/wpn_dwarf_barrel_02/wpn_dwarf_barrel_02"
dwarf_beer_barrel.actions.action_one.default.projectile_info = {
	projectile_unit_name = "units/weapons/player/pup_dwarf_barrel_02/pup_dwarf_barrel_02",
	projectile_unit_template_name = "pickup_projectile_unit",
	pickup_name = "dwarf_beer_barrel",
	drop_on_player_destroyed = true,
}
dwarf_beer_barrel.actions.action_dropped.default.projectile_info = {
	projectile_unit_name = "units/weapons/player/pup_dwarf_barrel_02/pup_dwarf_barrel_02",
	projectile_unit_template_name = "pickup_projectile_unit",
	pickup_name = "dwarf_beer_barrel",
	drop_on_player_destroyed = true,
}


return {
	["explosive_barrel"] = explosive_barrel,
	["explosive_barrel_objective"] = explosive_barrel_objective,
	["lamp_oil"] = lamp_oil,
	["beer_barrel"] = beer_barrel,
	["magic_barrel"] = magic_barrel,
	["wizards_barrel"] = wizards_barrel,
	["whale_oil_barrel"] = whale_oil_barrel,
	["dwarf_explosive_barrel"] = dwarf_explosive_barrel,
	["dwarf_beer_barrel"] = dwarf_beer_barrel,
}
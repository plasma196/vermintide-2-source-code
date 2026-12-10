
OutlineSettings = OutlineSettings or {}

OutlineSettings.colors = {
	ally = {
		color = { 255, 118, 186, 0 },
		pulsate = false,
		pulse_multiplier = 50,
	},
	knocked_down = {
		color = { 255, 227, 4, 4 },
		pulsate = false,
		pulse_multiplier = 50,
	},
	interactable = {
		color = { 255, 255, 255, 255 },
		pulsate = false,
		pulse_multiplier = 50,
	},
	player_attention = {
		color = { 255, 30, 150, 255 },
		pulsate = false,
		pulse_multiplier = 15,
	},
	necromancer_command = {
		color = {255,89,218,158},
		pulsate = false,
		pulse_multiplier = 0,
	},
}

OutlineSettings.ranges = {
	player_husk = 40,
	pickup = 10,
	small_pickup = 2,
	doors = 12.5,
	small_doors = 4,
	objective = 35,
	elevators = 10,
	interactable = 15,
	revive = 50,
	objective_light = 20,
	objective_large = 100,
}


OutlineSettings.flags = {
	non_wall_occluded = "outline_unit", 
	wall_occluded = "outline_unit_z", 
}







 
OutlineSettings.templates = {
	ready_for_assisted_respawn_husk = { 
		priority = 1,
		method = "within_distance",
		outline_color = OutlineSettings.colors.ally,
		distance = OutlineSettings.ranges.revive,
		flag = OutlineSettings.flags.non_wall_occluded,
	},
	ready_for_assisted_respawn = { 
		priority = 1,
		method = "never",
	},
	dead = {
		priority = 100,
		method = "never",
	},
	incapacitated = {
		priority = 1,
		method = "within_distance",
		outline_color = OutlineSettings.colors.knocked_down,
		distance = OutlineSettings.ranges.revive,
		flag = OutlineSettings.flags.non_wall_occluded,
	},
	invisible = {
		priority = 10,
		method = "never",
	},
	target_enemy = {
		priority = 9,
		method = "ai_alive",
		outline_color = OutlineSettings.colors.knocked_down,
		flag = OutlineSettings.flags.non_wall_occluded,
	},
	target_ally = {
		priority = 15,
		method = "ai_alive",
		outline_color = OutlineSettings.colors.player_attention,
		flag = OutlineSettings.flags.non_wall_occluded,
	},
	ping_unit = {
		priority = 8,
		method = "ai_alive",
		outline_color = OutlineSettings.colors.player_attention,
		flag = OutlineSettings.flags.non_wall_occluded,
	},
	tutorial_highlight = {
		priority = 99,
		method = "always",
		outline_color = OutlineSettings.colors.interactable,
		flag = OutlineSettings.flags.non_wall_occluded,
	},
	necromancer_command = {
		priority = 20,
		method = "always",
		outline_color = OutlineSettings.colors.necromancer_command,
		flag = OutlineSettings.flags.non_wall_occluded,
	},
	horde_ability = {
		priority = 20,
		method = "always",
		outline_color = OutlineSettings.colors.local_player_team_lighter,
		flag = OutlineSettings.flags.non_wall_occluded,
	},
}

DLCUtils.require_list("outline_settings")

for name, settings in pairs(OutlineSettings.colors) do
	settings.name = name
end
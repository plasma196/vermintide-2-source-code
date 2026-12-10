UtilityConsiderations = UtilityConsiderations or {}

UtilityConsiderations.chaos_exalted_sorcerer_drachenfels_tp_trickle = {
	time_since_last = {
		blackboard_input = "time_since_last",
		min_value = 10,
		max_value = 14,
		spline = {
			[1] = 0,
			[2] = 0,
			[3] = 0.5,
			[4] = 0,
			[5] = 1,
			[6] = 1,
		},
	},
}

UtilityConsiderations.chaos_exalted_sorcerer_drachenfels_floating_trickle = {
	time_since_last = {
		blackboard_input = "time_since_last",
		min_value = 8,
		max_value = 8,
		spline = {
			[1] = 0,
			[2] = 0,
			[3] = 0.5,
			[4] = 0.25,
			[5] = 1,
			[6] = 1,
		},
	},
}

UtilityConsiderations.chaos_exalted_sorcerer_drachenfels_defensive_aoe = {
	time_since_last = {
		blackboard_input = "time_since_last",
		min_value = 7,
		max_value = 12,
		spline = {
			[1] = 0,
			[2] = 0,
			[3] = 0.5,
			[4] = 0.25,
			[5] = 1,
			[6] = 1,
		},
	},
	surrounding_players = {
		blackboard_input = "surrounding_players",
		max_value = 4,
		spline = {
			[1] = 0,
			[2] = 0,
			[3] = 0.5,
			[4] = 0.5,
			[5] = 1,
			[6] = 1,
		},
	},
	recent_melee_attacker = {
		blackboard_input = "recent_melee_attacker_unit",
		is_condition = true,
		invert = false,
	},
}

UtilityConsiderations.drachenfels_swing_floating_attack = {
	distance_to_target = {
		blackboard_input = "target_dist",
		max_value = 4,
		spline = {
			[1] = 0,
			[2] = 1.0,
			[3] = 0.2,
			[4] = 1.0,
			[5] = 0.4,
			[6] = 1.0,
			[7] = 0.4,
			[8] = 0.5,
			[9] = 1,
			[10] = 0,
		},
	},
	has_line_of_sight = {
		blackboard_input = "has_line_of_sight",
		is_condition = true,
	},
}

UtilityConsiderations.drachenfels_overhead_floating_attack = {
	distance_to_target = {
		blackboard_input = "target_dist",
		max_value = 3.5,
		spline = {
			[1] = 0,
			[2] = 1.0,
			[3] = 0.2,
			[4] = 1.0,
			[5] = 0.4,
			[6] = 1.0,
			[7] = 0.4,
			[8] = 0.5,
			[9] = 1,
			[10] = 0,
		},
	},
	has_line_of_sight = {
		blackboard_input = "has_line_of_sight",
		is_condition = true,
	},
}

UtilityConsiderations.drachenfels_floating_combo = {
	distance_to_target = {
		blackboard_input = "target_dist",
		max_value = 8,
		min_value = 3,
		spline = {
			[1] = 0,
			[2] = 0,
			[3] = 0.50000000000000001,
			[4] = 0.1,
			[5] = 0.75000000000000001,
			[6] = 0.4,
			[7] = 0.95000000000000001,
			[8] = 0.85,
			[9] = 1,
			[10] = 0,
		},
	},
	time_since_last = {
		blackboard_input = "time_since_last",
		min_value = 4,
		max_value = 8,
		spline = {
			[1] = 0,
			[2] = 0,
			[3] = 0.5,
			[4] = 0.25,
			[5] = 1,
			[6] = 1,
		},
	},
}

UtilityConsiderations.drachenfels_overhead_downed_attack = {
	distance_to_target = {
		blackboard_input = "target_dist",
		max_value = 3.5,
		spline = {
			[1] = 0,
			[2] = 1.0,
			[3] = 0.2,
			[4] = 1.0,
			[5] = 0.4,
			[6] = 1.0,
			[7] = 0.4,
			[8] = 0.5,
			[9] = 0.9,
			[10] = 1,
			[11] = 1,
			[12] = 0,
		},
	},
	has_line_of_sight = {
		blackboard_input = "has_line_of_sight",
		is_condition = true,
	},
}

UtilityConsiderations.drachenfels_punch_downed_attack = {
	distance_to_target = {
		blackboard_input = "target_dist",
		max_value = 2.5,
		spline = {
			[1] = 0,
			[2] = 1.0,
			[3] = 0.2,
			[4] = 1.0,
			[5] = 0.4,
			[6] = 1.0,
			[7] = 0.4,
			[8] = 0.5,
			[9] = 0.9,
			[10] = 1,
			[11] = 1,
			[12] = 0,
		},
	},
	has_line_of_sight = {
		blackboard_input = "has_line_of_sight",
		is_condition = true,
	},
}

UtilityConsiderations.drachenfels_cleave_downed_attack = {
	distance_to_target = {
		blackboard_input = "target_dist",
		max_value = 3.5,
		spline = {
			[1] = 0,
			[2] = 1.0,
			[3] = 0.2,
			[4] = 1.0,
			[5] = 0.4,
			[6] = 1.0,
			[7] = 0.4,
			[8] = 0.5,
			[9] = 0.9,
			[10] = 1,
			[11] = 1,
			[12] = 0,
		},
	},
	has_line_of_sight = {
		blackboard_input = "has_line_of_sight",
		is_condition = true,
	},
}

UtilityConsiderations.defensive_magic_missile_drachenfels = {
	distance_to_target = {
		blackboard_input = "target_dist",
		max_value = 20,
		spline = {
			[1] = 0,
			[2] = 0.1,
			[3] = 0.6,
			[4] = 1,
			[5] = 1,
			[6] = 1,
		},
	},
	recent_melee_attacker = {
		blackboard_input = "recent_melee_attacker_unit",
		is_condition = true,
		invert = true,
	},
	target_unit = {
		blackboard_input = "target_unit",
		is_condition = true,
		invert = false,
	},
}
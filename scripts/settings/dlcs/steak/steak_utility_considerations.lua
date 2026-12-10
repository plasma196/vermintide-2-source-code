UtilityConsiderations = UtilityConsiderations or {}

UtilityConsiderations.minotaur_melee_shove = {
	distance_to_target = {
		blackboard_input = "target_dist",
		max_value = 5,
		spline = {
			[1] = 0,
			[2] = 0,
			[3] = 0.15,
			[4] = 0,
			[5] = 0.16,
			[6] = 1,
			[7] = 0.52333333333333332,
			[8] = 1,
			[9] = 0.59999999999999998,
			[10] = 0,
			[11] = 1,
			[12] = 0,
		},
	},
	time_since_last = {
		blackboard_input = "time_since_last",
		max_value = 2,
		spline = {
			[1] = 0,
			[2] = 0,
			[3] = 0.95,
			[4] = 0,
			[5] = 1,
			[6] = 1,
		},
	},
}

UtilityConsiderations.minotaur_charge = {
	distance_to_target = {
		blackboard_input = "target_dist",
		max_value = 30,
		spline = {
			[1] = 0,
			[2] = 0,
			[3] = 0.1,
			[4] = 0,
			[5] = 0.32,
			[6] = 0,
			[7] = 0.4,
			[8] = 1,
			[9] = 0.8,
			[10] = 1,
			[11] = 0.85,
			[12] = 0.6,
			[13] = 1,
			[14] = 0,
		},
	},
	has_valid_astar_path = {
		blackboard_input = "has_valid_astar_path",
		is_condition = true,
	},
	is_navbot_following_path = {
		blackboard_input = "is_navbot_following_path",
		is_condition = true,
	},
	time_since_last_done = {
		blackboard_input = "time_since_last_done",
		max_value = 5,
		spline = {
			[1] = 0,
			[2] = 0,
			[3] = 0.7,
			[4] = 0,
			[5] = 0.9,
			[6] = 1,
			[7] = 1,
			[8] = 1,
		},
	},
	target_is_not_charged = {
		blackboard_input = "target_is_charged",
		is_condition = true,
		invert = true,
	},
}
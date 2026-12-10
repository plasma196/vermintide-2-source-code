UtilityConsiderations = UtilityConsiderations or {}

UtilityConsiderations.beastmen_ungor_archer_find_ranged_position = {
	does_not_have_line_of_sight = {
		is_condition = true,
		blackboard_input = "has_line_of_sight",
		invert = true,
	},
	distance_to_target = {
		blackboard_input = "target_dist",
		max_value = 10,
		spline = {
			[1] = 0,
			[2] = 0,
			[3] = 0.25,
			[4] = 0,
			[5] = 1,
			[6] = 1,
		},
	},
	does_not_have_ranged_position = {
		is_condition = true,
		blackboard_input = "ranged_position",
		invert = true,
	},
}

UtilityConsiderations.beastmen_ungor_archer_move_to_ranged_position = {
	distance_to_target = {
		blackboard_input = "target_dist",
		max_value = 10,
		spline = {
			[1] = 0,
			[2] = 0,
			[3] = 0.20000000000000001,
			[4] = 0,
			[5] = 0.20999999999999999,
			[6] = 1,
			[7] = 1,
			[8] = 1,
		},
	},
	has_ranged_position = {
		is_condition = true,
		blackboard_input = "ranged_position",
	},
	is_navbot_following_path = {
		blackboard_input = "is_navbot_following_path",
		is_condition = true,
	},
}

UtilityConsiderations.beastmen_ungor_attack = {
	has_line_of_sight = {
		is_condition = true,
		blackboard_input = "has_line_of_sight",
	},
	distance_to_target_flat_sq = {
		blackboard_input = "target_dist_xy_sq",
		max_value = 15,
		spline = {
			[1] = 0,
			[2] = 0,
			[3] = 0.18,
			[4] = 1,
			[5] = 0.7392308,
			[6] = 1,
			[7] = 0.80,
			[8] = 0,
			[9] = 1,
			[10] = 0,
		},
	},
	not_in_attack_cooldown = {
		is_condition = true,
		blackboard_input = "is_in_attack_cooldown",
		invert = true,
	},
	
	
	
	
	
	
	
	
	
	
	
	
	distance_to_target_height = {
		min_value = -2.8999999999999999,
		max_value = 3.75,
		blackboard_input = "target_dist_z_abs",
		spline = {
			[1] = 0,
			[2] = 0,
			[3] = 0.01,
			[4] = 1,
			[5] = 0.90,
			[6] = 1,
			[7] = 0.92,
			[8] = 0,
		},
	},
	target_move_speed = {
		blackboard_input = "target_speed_away",
		max_value = 10,
		spline = {
			[1] = 0,
			[2] = 1,
			[3] = 0.2000000000000001,
			[4] = 1,
			[5] = 0.3999999999999999,
			[6] = 0,
			[7] = 1,
			[8] = 0,
		},
	},
}

UtilityConsiderations.beastmen_ungor_running_attack = {
	distance_to_target = {
		blackboard_input = "target_dist",
		max_value = 4,
		spline = {
			[1] = 0,
			[2] = 0,
			[3] = 0.44999999999999999,
			[4] = 0,
			[5] = 0.60,
			[6] = 1,
			[7] = 0.85,
			[8] = 1,
			[9] = 1,
			[10] = 0,
		},
	},
	have_slot = {
		blackboard_input = "have_slot",
		max_value = 1,
		spline = {
			[1] = 0,
			[2] = 0,
			[3] = 0.5033333333333333,
			[4] = 0,
			[5] = 1,
			[6] = 1,
		},
	},
	max_occupied_slots = {
		blackboard_input = "target_num_occupied_slots",
		max_value = 3,
		spline = {
			[1] = 0,
			[2] = 1,
			[3] = 0.5033333333333333,
			[4] = 1,
			[5] = 1,
			[6] = 0,
		},
	},
	target_move_speed = {
		blackboard_input = "target_speed_away",
		max_value = 10,
		spline = {
			[1] = 0,
			[2] = 0,
			[3] = 0.35,
			[4] = 0.25,
			[5] = 0.40000000000000002,
			[6] = 0.5,
			[7] = 1,
			[8] = 0.9966666666666667,
		},
	},
	not_in_attack_cooldown = {
		is_condition = true,
		blackboard_input = "is_in_attack_cooldown",
		invert = true,
	},
	distance_to_destination = {
		blackboard_input = "destination_dist",
		max_value = 12,
		spline = {
			[1] = 0,
			[2] = 0,
			[3] = 0.20000000000000001,
			[4] = 0,
			[5] = 0.20999999999999999,
			[6] = 1,
			[7] = 1,
			[8] = 1,
		},
	},
	has_line_of_sight = {
		is_condition = true,
		blackboard_input = "has_line_of_sight",
	},
	is_following_target = {
		blackboard_input = "is_following_target",
		is_condition = true,
	},
}

UtilityConsiderations.beastmen_ungor_archer_fire_projectile = {
	has_line_of_sight = {
		is_condition = true,
		blackboard_input = "has_line_of_sight",
	},
	distance_to_target = {
		blackboard_input = "target_dist",
		max_value = 40,
		spline = {
			[1] = 0,
			[2] = 0,
			[3] = 0.2,
			[4] = 1,
			[5] = 0.8,
			[6] = 1,
			[7] = 0.9,
			[8] = 0,
		},
	},
}

UtilityConsiderations.beastmen_gor_attack = {
	has_line_of_sight = {
		is_condition = true,
		blackboard_input = "has_line_of_sight",
	},
	distance_to_target_flat_sq = {
		blackboard_input = "target_dist_xy_sq",
		max_value = 20,
		spline = {
			[1] = 0,
			[2] = 0,
			[3] = 0.2018769,
			[4] = 1,
			[5] = 0.4392308,
			[6] = 1,
			[7] = 0.65652799999999996,
			[8] = 0,
			[9] = 0.84379570000000004,
			[10] = 0,
			[11] = 1,
			[12] = 0,
		},
	},
	not_in_attack_cooldown = {
		is_condition = true,
		blackboard_input = "is_in_attack_cooldown",
		invert = true,
	},
	distance_to_target_height = {
		min_value = -2.8999999999999999,
		max_value = 3.75,
		blackboard_input = "target_dist_z_abs",
		spline = {
			[1] = 0,
			[2] = 0,
			[3] = 0.01,
			[4] = 1,
			[5] = 0.90,
			[6] = 1,
			[7] = 0.92,
			[8] = 0,
		},
	},
	
	
	
	
	
	
	
	
	
	
	
	
	target_move_speed = {
		blackboard_input = "target_speed_away",
		max_value = 10,
		spline = {
			[1] = 0,
			[2] = 1,
			[3] = 0.2000000000000001,
			[4] = 1,
			[5] = 0.3999999999999999,
			[6] = 0,
			[7] = 1,
			[8] = 0,
		},
	},
}

UtilityConsiderations.beastmen_gor_headbutt_attack = {
	has_line_of_sight = {
		is_condition = true,
		blackboard_input = "has_line_of_sight",
	},
	distance_to_target_flat_sq = {
		blackboard_input = "target_dist_xy_sq",
		max_value = 20,
		spline = {
			[1] = 0,
			[2] = 0,
			[3] = 0.2018769,
			[4] = 1,
			[5] = 0.33,
			[6] = 1,
			[7] = 0.35,
			[8] = 0,
			[9] = 0.84379570000000004,
			[10] = 0,
			[11] = 1,
			[12] = 0,
		},
	},
	time_since_last = {
		blackboard_input = "time_since_last",
		max_value = 4,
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
	have_slot = {
		blackboard_input = "have_slot",
		max_value = 1,
		spline = {
			[1] = 0,
			[2] = 0,
			[3] = 0.5033333333333333,
			[4] = 0,
			[5] = 1,
			[6] = 1,
		},
	},
	max_occupied_slots = {
		blackboard_input = "target_num_occupied_slots",
		max_value = 4,
		spline = {
			[1] = 0,
			[2] = 1,
			[3] = 0.5033333333333333,
			[4] = 1,
			[5] = 1,
			[6] = 0,
		},
	},
	not_in_attack_cooldown = {
		is_condition = true,
		blackboard_input = "is_in_attack_cooldown",
		invert = true,
	},
	target_move_speed = {
		blackboard_input = "target_speed_away",
		max_value = 10,
		spline = {
			[1] = 0,
			[2] = 1,
			[3] = 0.2000000000000001,
			[4] = 1,
			[5] = 0.3999999999999999,
			[6] = 0,
			[7] = 1,
			[8] = 0,
		},
	},
}

UtilityConsiderations.beastmen_place_standard = {
	has_line_of_sight = {
		is_condition = true,
		blackboard_input = "has_line_of_sight",
	},
	distance_to_target = {
		blackboard_input = "target_dist",
		max_value = 20,
		spline = {
			[1] = 0,
			[2] = 0,
			[3] = 0.2,
			[4] = 1,
			[5] = 0.5,
			[6] = 1,
			[7] = 0.7,
			[8] = 0,
		},
	},
	has_not_placed_standard = {
		blackboard_input = "has_placed_standard",
		is_condition = true,
		invert = true,
	},
	has_valid_astar_path = {
		blackboard_input = "has_valid_astar_path",
		is_condition = true,
	},
}

UtilityConsiderations.beastmen_charge = {
	distance_to_target = {
		blackboard_input = "target_dist",
		max_value = 30,
		spline = {
			[1] = 0,
			[2] = 0,
			[3] = 0.1,
			[4] = 0,
			[5] = 0.2,
			[6] = 0,
			[7] = 0.29,
			[8] = 0,
			[9] = 0.3,
			[10] = 1,
			[11] = 0.6,
			[12] = 1,
			[13] = 0.8,
			[14] = 1,
			[15] = 0.85,
			[16] = 0.6,
			[17] = 1,
			[18] = 0,
		},
	},
	has_line_of_sight = {
		is_condition = true,
		blackboard_input = "has_line_of_sight",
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
	have_slot = {
		blackboard_input = "have_slot",
		max_value = 1,
		spline = {
			[1] = 0,
			[2] = 0,
			[3] = 0.5033333333333333,
			[4] = 0,
			[5] = 1,
			[6] = 1,
		},
	},
	max_occupied_slots = {
		blackboard_input = "target_num_occupied_slots",
		max_value = 3,
		spline = {
			[1] = 0,
			[2] = 1,
			[3] = 0.5033333333333333,
			[4] = 1,
			[5] = 1,
			[6] = 0,
		},
	},
	num_charges_targeting_target = {
		blackboard_input = "num_charges_targeting_target",
		max_value = 2,
		spline = {
			[1] = 0,
			[2] = 1,
			[3] = 0.25,
			[4] = 1,
			[5] = 0.45,
			[6] = 0,
			[7] = 1,
			[8] = 0,
		},
	},
	target_is_not_charged = {
		blackboard_input = "target_is_charged",
		is_condition = true,
		invert = true,
	},
}

UtilityConsiderations.beastmen_gor_running_attack = {
	distance_to_target = {
		blackboard_input = "target_dist",
		max_value = 8,
		spline = {
			[1] = 0,
			[2] = 0,
			[3] = 0.44999999999999999,
			[4] = 0,
			[5] = 0.60,
			[6] = 0,
			[7] = 0.85,
			[8] = 1,
			[9] = 1,
			[10] = 0,
		},
	},
	have_slot = {
		blackboard_input = "have_slot",
		max_value = 1,
		spline = {
			[1] = 0,
			[2] = 0,
			[3] = 0.5033333333333333,
			[4] = 0,
			[5] = 1,
			[6] = 1,
		},
	},
	max_occupied_slots = {
		blackboard_input = "target_num_occupied_slots",
		max_value = 3,
		spline = {
			[1] = 0,
			[2] = 1,
			[3] = 0.5033333333333333,
			[4] = 1,
			[5] = 1,
			[6] = 0,
		},
	},
	target_move_speed = {
		blackboard_input = "target_speed_away",
		max_value = 10,
		spline = {
			[1] = 0,
			[2] = 0,
			[3] = 0.35,
			[4] = 0.25,
			[5] = 0.40000000000000002,
			[6] = 0.5,
			[7] = 1,
			[8] = 0.9966666666666667,
		},
	},
	not_in_attack_cooldown = {
		is_condition = true,
		blackboard_input = "is_in_attack_cooldown",
		invert = true,
	},
	distance_to_destination = {
		blackboard_input = "destination_dist",
		max_value = 12,
		spline = {
			[1] = 0,
			[2] = 0,
			[3] = 0.20000000000000001,
			[4] = 0,
			[5] = 0.20999999999999999,
			[6] = 1,
			[7] = 1,
			[8] = 1,
		},
	},
	has_line_of_sight = {
		is_condition = true,
		blackboard_input = "has_line_of_sight",
	},
	is_following_target = {
		blackboard_input = "is_following_target",
		is_condition = true,
	},
}

UtilityConsiderations.place_standard_follow = {
	distance_to_target = {
		blackboard_input = "target_dist",
		max_value = 25,
		spline = {
			[1] = 0,
			[2] = 0,
			[3] = 0.25000000000000001,
			[4] = 0,
			[5] = 0.25999999999999999,
			[6] = 1,
			[7] = 1,
			[8] = 1,
		},
	},
	distance_to_destination = {
		blackboard_input = "destination_dist",
		max_value = 5,
		spline = {
			[1] = 0,
			[2] = 0,
			[3] = 0.11333333333333333,
			[4] = 0,
			[5] = 0.14999999999999999,
			[6] = 1,
			[7] = 1,
			[8] = 1,
		},
	},
}

UtilityConsiderations.bestigor_sweep_attack = {
	distance_to_target = {
		blackboard_input = "target_dist",
		max_value = 4.5,
		spline = {
			[1] = 0,
			[2] = 0,
			[3] = 0.21666666666666667,
			[4] = 0,
			[5] = 0.47333333333333333,
			[6] = 1,
			[7] = 0.6333333333333333,
			[8] = 1,
			[9] = 0.78666666666666663,
			[10] = 0,
			[11] = 1,
			[12] = 0,
		},
	},
	target_move_speed = {
		blackboard_input = "target_speed_away",
		max_value = 10,
		spline = {
			[1] = 0,
			[2] = 1,
			[3] = 0.14000000000000001,
			[4] = 1,
			[5] = 0.14999999999999999,
			[6] = 0,
			[7] = 1,
			[8] = 0,
		},
	},
	time_since_last = {
		blackboard_input = "time_since_last",
		max_value = 7,
		spline = {
			[1] = 0,
			[2] = 0,
			[3] = 0.35666666666666667,
			[4] = 0,
			[5] = 0.67333333333333332,
			[6] = 1,
			[7] = 1,
			[8] = 1,
		},
	},
	has_line_of_sight = {
		is_condition = true,
		blackboard_input = "has_line_of_sight",
	},
	distance_to_target_height = {
		min_value = 0,
		max_value = 1.75,
		blackboard_input = "target_dist_z_abs",
		spline = {
			[1] = 0,
			[2] = 1,
			[3] = 0.90,
			[4] = 1,
			[5] = 0.92,
			[6] = 0,
		},
	},
}

UtilityConsiderations.bestigor_cleave_attack = {
	distance_to_target = {
		blackboard_input = "target_dist",
		max_value = 4.5,
		spline = {
			[1] = 0,
			[2] = 0,
			[3] = 0.21666666666666667,
			[4] = 0,
			[5] = 0.47333333333333333,
			[6] = 1,
			[7] = 0.6333333333333333,
			[8] = 1,
			[9] = 0.78666666666666663,
			[10] = 0,
			[11] = 1,
			[12] = 0,
		},
	},
	target_move_speed = {
		blackboard_input = "target_speed_away",
		max_value = 10,
		spline = {
			[1] = 0,
			[2] = 1,
			[3] = 0.14000000000000001,
			[4] = 1,
			[5] = 0.14999999999999999,
			[6] = 0,
			[7] = 1,
			[8] = 0,
		},
	},
	time_since_last = {
		blackboard_input = "time_since_last",
		max_value = 7,
		spline = {
			[1] = 0,
			[2] = 0,
			[3] = 0.35666666666666667,
			[4] = 0,
			[5] = 0.67333333333333332,
			[6] = 1,
			[7] = 1,
			[8] = 1,
		},
	},
	has_line_of_sight = {
		is_condition = true,
		blackboard_input = "has_line_of_sight",
	},
}




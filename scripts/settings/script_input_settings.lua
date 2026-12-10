ScriptInputSettings = {
	melee = {
		
		{ start = math.random( 1, 16 ), duration = math.random( 1, 2 ), name = "move_forward" },
		{ start = math.random( 1, 16 ), duration = math.random( 1, 2 ), name = "move_forward" },
		
		{ start = math.random( 1, 16 ), duration = math.random( 1, 2 ), name = "move_back" },
		{ start = math.random( 1, 16 ), duration = math.random( 1, 2 ), name = "move_back" },
		
		{ start = math.random( 1, 16 ), duration = math.random( 1, 2 ), name = "move_left" },
		{ start = math.random( 1, 16 ), duration = math.random( 1, 2 ), name = "move_left" },
		
		{ start = math.random( 1, 16 ), duration = math.random( 1, 2 ), name = "move_right" },
		{ start = math.random( 1, 16 ), duration = math.random( 1, 2 ), name = "move_right" },
		
		{ start = math.random( 1, 16 ), name = "jump" },
		{ start = math.random( 1, 16 ), name = "jump" },
		{ start = math.random( 1, 16 ), name = "jump" },
		{ start = math.random( 1, 16 ), name = "jump" },
		
		{ start = math.random( 1, 16 ), name = "crouch" },
		{ start = math.random( 1, 16 ), name = "crouch" },
		{ start = math.random( 1, 16 ), name = "crouch" },
		{ start = math.random( 1, 16 ), name = "crouch" },
		
		{ start = math.random( 1, 16 ), name = "wield_shield" },
		{ start = math.random( 1, 16 ), name = "wield_shield" },
		{ start = math.random( 1, 16 ), name = "wield_dagger" },
		{ start = math.random( 1, 16 ), name = "wield_dagger" },
		{ start = math.random( 1, 16 ), name = "wield_one_handed_weapon" },
		{ start = math.random( 1, 16 ), name = "wield_one_handed_weapon" },
		{ start = math.random( 1, 16 ), name = "wield_two_handed_weapon" },
		{ start = math.random( 1, 16 ), name = "wield_two_handed_weapon" },
		
		
		{ start = 1, duration = 1, name = "melee_pose" },
		{ start = 1, duration = 1, name = "look_raw", value = { -1, 0, 0 } },
		{ start = 2, name = "melee_swing" },
		
		
		{ start = 3, duration = 1, name = "melee_pose" },
		{ start = 3, duration = 1, name = "look_raw", value = { 1, 0, 0 } },
		{ start = 4, name = "melee_swing" },
		
		
		{ start = 5, duration = 1, name = "melee_pose" },
		{ start = 5, duration = 1, name = "look_raw", value = { 0, -1, 0 } },
		{ start = 6, name = "melee_swing" },
		
		
		{ start = 7, duration = 1, name = "melee_pose" },
		{ start = 7, duration = 1, name = "look_raw", value = { 0, 1, 0 } },
		{ start = 8, name = "melee_swing" },
		
		
		{ start = 9, duration = 1, name = "block" },
		{ start = 9, duration = 1, name = "look_raw", value = { -1, 0, 0 } },
		{ start = 10, name = "lower_block" },
		
		
		{ start = 11, duration = 1, name = "block" },
		{ start = 11, duration = 1, name = "look_raw", value = { 1, 0, 0 } },
		{ start = 12, name = "lower_block" },
		
		
		{ start = 13, duration = 1, name = "block" },
		{ start = 13, duration = 1, name = "look_raw", value = { 0, -1, 0 } },
		{ start = 14, name = "lower_block" },
		
		
		{ start = 15, duration = 1, name = "block" },
		{ start = 15, duration = 1, name = "look_raw", value = { 0, 1, 0 } },
		{ start = 16, name = "lower_block" },
	},
	archer = {
		
		{ start = math.random( 1, 16 ), duration = math.random( 1, 2 ), name = "move_forward" },
		{ start = math.random( 1, 16 ), duration = math.random( 1, 2 ), name = "move_forward" },
		
		{ start = math.random( 1, 16 ), duration = math.random( 1, 2 ), name = "move_back" },
		{ start = math.random( 1, 16 ), duration = math.random( 1, 2 ), name = "move_back" },
		
		{ start = math.random( 1, 16 ), duration = math.random( 1, 2 ), name = "move_left" },
		{ start = math.random( 1, 16 ), duration = math.random( 1, 2 ), name = "move_left" },
		
		{ start = math.random( 1, 16 ), duration = math.random( 1, 2 ), name = "move_right" },
		{ start = math.random( 1, 16 ), duration = math.random( 1, 2 ), name = "move_right" },
		
		
		{ start = 1, duration = 5, name = "ranged_weapon_aim" },
		{ start = 4.5, name = "ranged_weapon_fire" },
		
		{ start = 10, duration = 5, name = "ranged_weapon_aim" },
		{ start = 14.5, name = "ranged_weapon_fire" },
	},
	mounted_melee = {
		
		{ start = math.random( 1, 16 ), duration = math.random( 1, 2 ), name = "mount_cruise_control_gear_up" },
		{ start = math.random( 1, 16 ), duration = math.random( 1, 2 ), name = "mount_cruise_control_gear_up" },
		{ start = math.random( 1, 16 ), duration = math.random( 1, 2 ), name = "mount_cruise_control_gear_up" },
		
		{ start = math.random( 1, 16 ), duration = math.random( 1, 2 ), name = "mount_cruise_control_gear_down" },
		{ start = math.random( 1, 16 ), duration = math.random( 1, 2 ), name = "mount_cruise_control_gear_down" },
		{ start = math.random( 1, 16 ), duration = math.random( 1, 2 ), name = "mount_cruise_control_gear_down" },
		
		{ start = math.random( 1, 16 ), duration = math.random( 1, 2 ), name = "mount_move_forward" },
		{ start = math.random( 1, 16 ), duration = math.random( 1, 2 ), name = "mount_move_forward" },
		
		{ start = math.random( 1, 16 ), duration = math.random( 1, 2 ), name = "mount_move_back" },
		{ start = math.random( 1, 16 ), duration = math.random( 1, 2 ), name = "mount_move_back" },
		
		{ start = math.random( 1, 16 ), duration = math.random( 1, 2 ), name = "mount_move_left" },
		{ start = math.random( 1, 16 ), duration = math.random( 1, 2 ), name = "mount_move_left" },
		
		{ start = math.random( 1, 16 ), duration = math.random( 1, 2 ), name = "mount_move_right" },
		{ start = math.random( 1, 16 ), duration = math.random( 1, 2 ), name = "mount_move_right" },
		
		{ start = math.random( 1, 16 ), name = "wield_shield" },
		{ start = math.random( 1, 16 ), name = "wield_shield" },
		{ start = math.random( 1, 16 ), name = "wield_dagger" },
		{ start = math.random( 1, 16 ), name = "wield_dagger" },
		{ start = math.random( 1, 16 ), name = "wield_one_handed_weapon" },
		{ start = math.random( 1, 16 ), name = "wield_one_handed_weapon" },
		{ start = math.random( 1, 16 ), name = "wield_two_handed_weapon" },
		{ start = math.random( 1, 16 ), name = "wield_two_handed_weapon" },
		
		
		{ start = 1, duration = 1, name = "melee_pose" },
		{ start = 1, duration = 1, name = "look_raw", value = { -1, 0, 0 } },
		{ start = 2, name = "melee_swing" },
		
		
		{ start = 3, duration = 1, name = "melee_pose" },
		{ start = 3, duration = 1, name = "look_raw", value = { 1, 0, 0 } },
		{ start = 4, name = "melee_swing" },
		
		
		{ start = 5, duration = 1, name = "melee_pose" },
		{ start = 5, duration = 1, name = "look_raw", value = { 0, -1, 0 } },
		{ start = 6, name = "melee_swing" },
		
		
		{ start = 7, duration = 1, name = "melee_pose" },
		{ start = 7, duration = 1, name = "look_raw", value = { 0, 1, 0 } },
		{ start = 8, name = "melee_swing" },
		
		
		{ start = 9, duration = 1, name = "block" },
		{ start = 9, duration = 1, name = "look_raw", value = { -1, 0, 0 } },
		{ start = 10, name = "lower_block" },
		
		
		{ start = 11, duration = 1, name = "block" },
		{ start = 11, duration = 1, name = "look_raw", value = { 1, 0, 0 } },
		{ start = 12, name = "lower_block" },
		
		
		{ start = 13, duration = 1, name = "block" },
		{ start = 13, duration = 1, name = "look_raw", value = { 0, -1, 0 } },
		{ start = 14, name = "lower_block" },
		
		
		{ start = 15, duration = 1, name = "block" },
		{ start = 15, duration = 1, name = "look_raw", value = { 0, 1, 0 } },
		{ start = 16, name = "lower_block" },
	},
}

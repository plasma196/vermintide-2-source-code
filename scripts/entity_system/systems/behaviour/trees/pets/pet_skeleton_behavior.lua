local ACTIONS_DEFAULT = BreedActions.pet_skeleton
local ACTIONS_ARMORED = BreedActions.pet_skeleton_armored
local ACTIONS_DUAL_WIELD = BreedActions.pet_skeleton_dual_wield
local ACTIONS_SHIELD = BreedActions.pet_skeleton_with_shield






local COMMAND_COMBAT =
{
	
	"BTSelector", name = "command_combat", condition = "has_command_attack",
	{ "BTUtilityNode", name = "armored_command_combat", condition = "pet_skeleton_is_armored",
		{ "BTMeleeOverlapAttackAction", name = "running_command_attack", condition = "ask_target_before_attacking", action_data = ACTIONS_ARMORED.running_command_attack, enter_hook = "start_command_attack", leave_hook = "command_attack_done" },
		{ "BTMeleeOverlapAttackAction", name = "command_attack", condition = "ask_target_before_attacking", action_data = ACTIONS_ARMORED.command_attack, enter_hook = "start_command_attack", leave_hook = "command_attack_done" },
		{ "BTClanRatFollowAction", name = "command_follow", condition = "has_target", action_data = ACTIONS_DEFAULT.command_follow },
	},
	{ "BTUtilityNode", name = "dual_wield_command_combat", condition = "pet_skeleton_is_dual_wield",
		{ "BTMeleeOverlapAttackAction", name = "running_command_attack", condition = "ask_target_before_attacking", action_data = ACTIONS_DEFAULT.running_command_attack, enter_hook = "start_command_attack", leave_hook = "command_attack_done" },
		{ "BTMeleeOverlapAttackAction", name = "command_attack", condition = "ask_target_before_attacking", action_data = ACTIONS_DUAL_WIELD.command_attack, enter_hook = "start_command_attack", leave_hook = "command_attack_done" },
		{ "BTClanRatFollowAction", name = "command_follow", condition = "has_target", action_data = ACTIONS_DEFAULT.command_follow },
	},
	{ "BTUtilityNode", name = "shield_command_combat", condition = "pet_skeleton_has_shield",
		{ "BTMeleeOverlapAttackAction", name = "running_command_attack", condition = "ask_target_before_attacking", action_data = ACTIONS_DEFAULT.running_command_attack, enter_hook = "start_command_attack", leave_hook = "command_attack_done" },
		{ "BTMeleeOverlapAttackAction", name = "command_attack", condition = "ask_target_before_attacking", action_data = ACTIONS_DEFAULT.command_attack, enter_hook = "start_command_attack", leave_hook = "command_attack_done" },
		{ "BTClanRatFollowAction", name = "command_follow", condition = "has_target", action_data = ACTIONS_DEFAULT.command_follow },
	},
	{ "BTUtilityNode", name = "default_command_combat", condition = "pet_skeleton_default",
		{ "BTMeleeOverlapAttackAction", name = "running_command_attack", condition = "ask_target_before_attacking", action_data = ACTIONS_DEFAULT.running_command_attack, leave_hook = "command_attack_done" },
		{ "BTMeleeOverlapAttackAction", name = "command_attack", condition = "ask_target_before_attacking", action_data = ACTIONS_DEFAULT.command_attack, enter_hook = "start_command_attack", leave_hook = "command_attack_done" },
		{ "BTClanRatFollowAction", name = "command_follow", condition = "has_target", action_data = ACTIONS_DEFAULT.command_follow },
	},
}

local ARMORED_COMBAT =
{
	"BTUtilityNode", name = "armored_combat", condition = "pet_skeleton_is_armored", action_data = ACTIONS_DEFAULT.utility_action,
	{ "BTMeleeOverlapAttackAction", name = "running_sweep_attack", condition = "ask_target_before_attacking", action_data = ACTIONS_ARMORED.running_sweep_attack },
	{ "BTRandom", name = "moving_attack", action_data = ACTIONS_ARMORED.moving_attack,
		{ "BTMeleeOverlapAttackAction", name = "running_special_attack_sweep", condition = "ask_target_before_attacking", weight=1, action_data = ACTIONS_ARMORED.moving_special_attack_sweep },
		{ "BTMeleeOverlapAttackAction", name = "running_special_attack_cleave", condition = "ask_target_before_attacking", weight=1, action_data = ACTIONS_ARMORED.moving_special_attack_cleave },
	},
	{ "BTRandom", name = "special_attack", action_data = ACTIONS_ARMORED.special_attack,
		{ "BTMeleeOverlapAttackAction", name = "special_attack_sweep", condition = "ask_target_before_attacking", weight=1, action_data = ACTIONS_ARMORED.special_attack_sweep },
		{ "BTMeleeOverlapAttackAction", name = "special_attack_cleave", condition = "ask_target_before_attacking", weight=1, action_data = ACTIONS_ARMORED.special_attack_cleave },
	},
	{ "BTStormVerminPushAction", name = "push_attack", condition = "has_target", action_data = ACTIONS_ARMORED.push_attack },
	{ "BTMoveToGoalAction", name = "hold_position", condition = "wants_stand_ground", action_data = ACTIONS_DEFAULT.follow, enter_hook = "start_stand_ground" },
	{ "BTClanRatFollowAction", name = "follow", condition = "has_target", action_data = ACTIONS_DEFAULT.follow },
}

local DUAL_WIELD_COMBAT =
{
	"BTUtilityNode", name = "dual_wield_combat", condition = "pet_skeleton_is_dual_wield", action_data = ACTIONS_DEFAULT.utility_action,
	{ "BTMeleeOverlapAttackAction", name = "running_sweep_attack", condition = "ask_target_before_attacking", action_data = ACTIONS_DEFAULT.running_sweep_attack },
	{ "BTMeleeOverlapAttackAction", name = "sweep_attack", condition = "ask_target_before_attacking", action_data = ACTIONS_DUAL_WIELD.sweep_attack },
	{ "BTMoveToGoalAction", name = "hold_position", condition = "wants_stand_ground", action_data = ACTIONS_DEFAULT.follow, enter_hook = "start_stand_ground" },
	{ "BTClanRatFollowAction", name = "follow", condition = "has_target", action_data = ACTIONS_DEFAULT.follow },
}

local SHIELD_COMBAT =
{
	"BTUtilityNode", name = "shield_combat", condition = "pet_skeleton_has_shield", action_data = ACTIONS_DEFAULT.utility_action,
	{ "BTMeleeOverlapAttackAction", name = "running_sweep_attack", condition = "ask_target_before_attacking", action_data = ACTIONS_DEFAULT.running_sweep_attack },
	{ "BTRandom", name = "special_attack", action_data = ACTIONS_SHIELD.special_attack,
		{ "BTMeleeOverlapAttackAction", name = "sweep_attack", condition = "ask_target_before_attacking", weight=10, action_data = ACTIONS_DEFAULT.sweep_attack },
		{ "BTMeleeOverlapAttackAction", name = "shield_bash", condition = "ask_target_before_attacking", weight=1, action_data = ACTIONS_SHIELD.shield_bash },
	},
	{ "BTCombatShoutAction", name = "combat_shout", action_data = ACTIONS_SHIELD.combat_shout },
	{ "BTMoveToGoalAction", name = "hold_position", condition = "wants_stand_ground", action_data = ACTIONS_DEFAULT.follow, enter_hook = "start_stand_ground" },
	{ "BTClanRatFollowAction", name = "follow", condition = "has_target", action_data = ACTIONS_DEFAULT.follow },
}

local DEFAULT_COMBAT =
{
	"BTUtilityNode", name = "default_combat", condition = "pet_skeleton_default", action_data = ACTIONS_DEFAULT.utility_action,
	{ "BTMeleeOverlapAttackAction", name = "running_sweep_attack", condition = "ask_target_before_attacking", action_data = ACTIONS_DEFAULT.running_sweep_attack },
	{ "BTMeleeOverlapAttackAction", name = "sweep_attack", condition = "ask_target_before_attacking", action_data = ACTIONS_DEFAULT.sweep_attack },
	{ "BTMoveToGoalAction", name = "hold_position", condition = "wants_stand_ground", action_data = ACTIONS_DEFAULT.follow, enter_hook = "start_stand_ground" },
	{ "BTClanRatFollowAction", name = "follow", condition = "has_target", action_data = ACTIONS_DEFAULT.follow },
}

BreedBehaviors.pet_skeleton =
{
	"BTSelector", name = "pet_skeleton",
		{ "BTSpawningAction", name = "spawn", condition = "spawn", action_data = ACTIONS_DEFAULT.spawn, enter_hook = "to_combat"},
		{ "BTTransportedAction", name = "transported_idle", condition = "is_transported" },
		{ "BTInVortexAction", name = "in_vortex", condition = "in_vortex" },
		{ "BTFallAction", name = "falling", condition = "is_falling", },
		{ "BTStaggerAction", name = "stagger", condition = "stagger", action_data = ACTIONS_DEFAULT.stagger },
		{ "BTBlockedAction", name = "blocked", condition = "blocked", action_data = ACTIONS_DEFAULT.blocked },
			
		{ "BTSelector", name = "smartobject", condition = "at_smartobject",
			{ "BTTeleportAction", name = "teleport", condition = "at_teleport_smartobject" },
			{ "BTClimbAction", name = "climb", condition = "at_climb_smartobject" },
			{ "BTJumpAcrossAction", name = "jump_across", condition = "at_jump_smartobject" },
			{ "BTSmashDoorAction", name = "smash_door", condition = "at_door_smartobject", action_data = ACTIONS_DEFAULT.smash_door },
		},
		
		{ "BTTeleportToCommanderAction", name = "teleport_out_of_range", condition = "should_teleport_to_commander" },
		{ "BTSelector", name = "commander_disabled", condition = "commander_disabled_or_resuming", action_data = ACTIONS_DEFAULT.utility_action,
			{ "BTIdleAction", name = "commander_disabled_idle", condition = "commander_disabled", action_data = ACTIONS_DEFAULT.commander_disabled, enter_hook = "disable_perception", leave_hook = "start_disabled_resume_timer" },
			{ "BTFallbackIdleAction", name = "commander_disabled_idle_resume", action_data = ACTIONS_DEFAULT.commander_disabled_resume, leave_hook = "enable_perception" },
		},

		
		{ "BTChargeAttackAction", name = "ability_charge_attack", condition = "has_charge_target", action_data = ACTIONS_ARMORED.ability_charge, leave_hook = "remove_charge_target" },
		
		COMMAND_COMBAT,
		
		{ "BTSelector", name = "in_combat", condition = "confirmed_enemy_sighting_within_commander_sticky",
			ARMORED_COMBAT,
			DUAL_WIELD_COMBAT,
			SHIELD_COMBAT,
			DEFAULT_COMBAT,
			{ "BTCombatIdleAction", name = "idle", action_data = ACTIONS_DEFAULT.idle },
		},

		{ "BTSelector", name = "stand_ground", condition = "wants_stand_ground", enter_hook = "start_stand_ground",
			{ "BTMoveToGoalAction", name = "hold_position", condition = "has_goal_destination", action_data = ACTIONS_DEFAULT.follow },
			{ "BTFallbackIdleAction", name = "fallback_idle", action_data = ACTIONS_DEFAULT.fallback_idle },
		},

		{ "BTSelector", name = "follow", enter_hook = "start_follow_commander", leave_hook = "stop_follow_commander",
			
			
			{ "BTMoveToGoalAction", name = "hold_position", condition = "has_goal_destination", action_data = ACTIONS_DEFAULT.follow },
			{ "BTFallbackIdleAction", name = "fallback_idle", action_data = ACTIONS_DEFAULT.fallback_idle },
		},
}
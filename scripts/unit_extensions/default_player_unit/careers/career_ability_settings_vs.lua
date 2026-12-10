require "scripts/unit_extensions/default_player_unit/careers/career_ability_dark_pact_base"
require "scripts/unit_extensions/default_player_unit/careers/career_ability_dark_pact_horde"
require "scripts/unit_extensions/default_player_unit/careers/career_ability_chaos_troll_vomit"

require "scripts/unit_extensions/default_player_unit/careers/career_ability_rat_ogre_vs"
require "scripts/unit_extensions/default_player_unit/careers/passive_ability_rat_ogre"
require "scripts/unit_extensions/default_player_unit/careers/career_ability_corruptor_grab"
require "scripts/unit_extensions/default_player_unit/careers/career_ability_corruptor_teleport"
require "scripts/unit_extensions/default_player_unit/careers/career_ability_gutter_runner_foff"
require "scripts/unit_extensions/default_player_unit/careers/career_ability_gutter_runner_pounce"
require "scripts/unit_extensions/default_player_unit/careers/career_ability_packmaster_equip"
require "scripts/unit_extensions/default_player_unit/careers/career_ability_packmaster_grab"
require "scripts/unit_extensions/default_player_unit/careers/career_ability_packmaster_hoist"
require "scripts/unit_extensions/default_player_unit/careers/career_ability_poison_wind_globadier_throw"

require "scripts/unit_extensions/default_player_unit/careers/career_ability_ratling_gunner_fire"
require "scripts/unit_extensions/default_player_unit/careers/career_ability_sorcerer_teleport"
require "scripts/unit_extensions/default_player_unit/careers/career_ability_vortex_sorcerer"
require "scripts/unit_extensions/default_player_unit/careers/career_ability_warpfire_thrower"


local buff_perks = require("scripts/unit_extensions/default_player_unit/buffs/settings/buff_perk_names")

ActivatedAbilitySettings.vs_gutter_runner = {
	[1] = {
		name = "pounce",
		icon = "dark_pact_ability_pounce",
		hud_icon = "dark_pact_ability_pounce",
		display_name = "career_active_name_dr_2",
		description = "career_active_desc_dr_2_2",
		ability_class = CareerAbilityGutterRunnerPounce,
		cooldown = 0,

		spawn_cooldown_percent = 0,
		input_action = "dark_pact_action_one",
		draw_ui_in_ghost_mode = true,
	},
	[2] = {
		name = "foff",
		icon = "dark_pact_ability_invisible",
		hud_icon = "dark_pact_ability_invisible",
		display_name = "career_active_name_dr_2",
		description = "career_active_desc_dr_2_2",
		ability_class = CareerAbilityGutterRunnerFoff,
		cooldown = 15,
		spawn_cooldown_percent = 0,
		input_action = "dark_pact_reload",
		show_in_hud = true,
	},
	[3] = {
		name = "horde_ability",
		icon = "bardin_slayer_activated_ability",
		display_name = "career_active_name_dr_2",
		description = "career_active_desc_dr_2_2",
		ability_class = CareerAbilityDarkPactHorde,
		cooldown = 0,
		spawn_cooldown_percent = 0,
		input_action = "versus_horde_ability",
		draw_ui_in_ghost_mode = true,
		

	},

}
ActivatedAbilitySettings.vs_poison_wind_globadier = {
	[1] = {
		name = "gas",
		icon = "dark_pact_ability_throw_gas",
		hud_icon = "dark_pact_ability_throw_gas",
		display_name = "career_active_name_dr_2",
		description = "career_active_desc_dr_2_2",
		ability_class = CareerAbilityPoisonWindGlobadierThrow,
		cooldown = 12,
		spawn_cooldown_percent = 0,
		input_action = "dark_pact_action_one",
		cooldown_anim_time = 1.25,
		starting_stack_count = 0,
		max_stacks = 0,
	},
	[2] = {
		name = "horde_ability",
		icon = "bardin_slayer_activated_ability",
		display_name = "career_active_name_dr_2",
		description = "career_active_desc_dr_2_2",
		ability_class = CareerAbilityDarkPactHorde,
		cooldown = 0,
		spawn_cooldown_percent = 0,
		input_action = "versus_horde_ability",
		draw_ui_in_ghost_mode = true,
		
	},
















}

ActivatedAbilitySettings.vs_packmaster = {
	[1] = {
		name = "grab",
		icon = "dark_pact_ability_hook",
		hud_icon = "dark_pact_ability_hook",
		display_name = "career_active_name_dr_2",
		description = "career_active_desc_dr_2_2",
		ability_class = CareerAbilityPackmasterGrab,
		cooldown = 5,
		spawn_cooldown_percent = 0,
		input_action = "dark_pact_action_one", 

	},
	[2] = {
		name = "hoist",
		icon = "dark_pact_ability_hoist",
		hud_icon = "dark_pact_ability_hoist",
		display_name = "career_active_name_dr_2",
		description = "career_active_desc_dr_2_2",
		ability_class = CareerAbilityPackmasterHoist,
		cooldown = 0,
		spawn_cooldown_percent = 0,
		input_action = "dark_pact_action_one", 

	},
	[3] = {
		name = "equip",
		icon = "dark_pact_ability_hook_return",
		hud_icon = "dark_pact_ability_hook_return",
		display_name = "career_active_name_dr_2",
		description = "career_active_desc_dr_2_2",
		ability_class = CareerAbilityPackmasterEquip,
		cooldown = 0,
		startup_delay_time = 4.0,
		spawn_cooldown_percent = 0,
		input_action = "action_career",
	},
	[4] = {
		name = "horde_ability",
		icon = "bardin_slayer_activated_ability",
		display_name = "career_active_name_dr_2",
		description = "career_active_desc_dr_2_2",
		ability_class = CareerAbilityDarkPactHorde,
		cooldown = 0,
		spawn_cooldown_percent = 0,
		input_action = "versus_horde_ability",
		draw_ui_in_ghost_mode = true,
		
	},
}



















































































ActivatedAbilitySettings.vs_ratling_gunner = {
	[1] = {
		name = "fire",
		icon = "bardin_slayer_activated_ability",
		hud_icon = "dark_pact_ability_teleport",
		display_name = "career_active_name_dr_2",
		description = "career_active_desc_dr_2_2",
		ability_class = CareerAbilityRatlingGunnerFire,
		cooldown = 5,
		spawn_cooldown_percent = 0,
	},
	[2] = {
		name = "horde_ability",
		icon = "bardin_slayer_activated_ability",
		display_name = "career_active_name_dr_2",
		description = "career_active_desc_dr_2_2",
		ability_class = CareerAbilityDarkPactHorde,
		cooldown = 0,
		spawn_cooldown_percent = 0,
		input_action = "versus_horde_ability",
		draw_ui_in_ghost_mode = true,
		
	},

}
ActivatedAbilitySettings.vs_warpfire_thrower = {
	[1] = {
		name = "fire",
		icon = "bardin_slayer_activated_ability",
		display_name = "career_active_name_dr_2",
		description = "career_active_desc_dr_2_2",
		ability_class = CareerAbilityWarpfireThrower,
		cooldown = 2,
		spawn_cooldown_percent = 0,
	},
	[2] = {
		name = "horde_ability",
		icon = "bardin_slayer_activated_ability",
		display_name = "career_active_name_dr_2",
		description = "career_active_desc_dr_2_2",
		ability_class = CareerAbilityDarkPactHorde,
		cooldown = 0,
		spawn_cooldown_percent = 0,
		input_action = "versus_horde_ability",
		draw_ui_in_ghost_mode = true,
		
	},
}
ActivatedAbilitySettings.vs_chaos_troll = {
	[1] = {
		name = "vomit",
		icon = "bardin_slayer_activated_ability",
		display_name = "career_active_name_dr_2",
		description = "career_active_desc_dr_2_2",
		ability_class = CareerAbilityChaosTrollVomit,
		cooldown = 24,
		spawn_cooldown_percent = 0.1,
		input_action = "dark_pact_action_two", 

		start_paused = true,
		unpause_on_leave_ghost_mode = true,
	},
	[2] = {
		name = "horde_ability",
		icon = "bardin_slayer_activated_ability",
		display_name = "career_active_name_dr_2",
		description = "career_active_desc_dr_2_2",
		ability_class = CareerAbilityDarkPactHorde,
		cooldown = 0,
		spawn_cooldown_percent = 0,
		input_action = "versus_horde_ability",
		draw_ui_in_ghost_mode = true,
		
	},













}
local rat_ogre_jump_data = {
	lerp_data = {
		zero_distance = 0,
		start_accel_distance = 0.05,
		end_accel_distance = 0.5,
		glide_distance = 0.7,
		slow_distance = 0.8,
		full_distance = 1,
	},
	min_pitch = 60,
	max_pitch = -2,
	min_jump_dist = 5,
	movement_settings = {
		player_speed_scale = 1,
		jump_speed = 24,		
		move_speed = 36,		
		max_move_speed = 100,	
		slam_speed = 48,		
		max_slam_speed = 100,
		vertical_height = 2,	
	},
	priming_buffs = {
		{buff_template = "rat_ogre_planted_decrease_movement", external_optional_multiplier = 0.001}, 
	},
	hit_indicator_raidus = 3,
}

ActivatedAbilitySettings.vs_rat_ogre = {
	[1] = {
		name = "ogre_jump",
		icon = "bardin_slayer_activated_ability",
		display_name = "career_active_name_dr_2",
		description = "career_active_desc_dr_2_2",
		ability_class = CareerAbilityRatOgreJump,
		cooldown = 24,
		cost = 1,
		spawn_cooldown_percent = 0.1,
		input_action = "dark_pact_action_two", 

		jump_ability_data = rat_ogre_jump_data,
		prime_time = 2,
		start_paused = true,
		unpause_on_leave_ghost_mode = true,
	},
	[2] = {
		name = "horde_ability",
		icon = "bardin_slayer_activated_ability",
		display_name = "career_active_name_dr_2",
		description = "career_active_desc_dr_2_2",
		ability_class = CareerAbilityDarkPactHorde,
		cooldown = 0,
		spawn_cooldown_percent = 0,
		input_action = "versus_horde_ability",
		draw_ui_in_ghost_mode = true,
		
	},
}



























PassiveAbilitySettings.vs_gutter_runner = {
	icon = "bardin_slayer_passive",
	display_name = "career_passive_name_dr_2",
	description = "career_passive_desc_dr_2a_2",
	buffs = {
		
		"vs_pactsworn_melee_damage_taken",
	},
	perks = {
	}
}
PassiveAbilitySettings.vs_poison_wind_globadier = {
	icon = "bardin_slayer_passive",
	display_name = "career_passive_name_dr_2",
	description = "career_passive_desc_dr_2a_2",
	buffs = {
		"vs_pactsworn_melee_damage_taken",
	},
	perks = {
	}
}
PassiveAbilitySettings.vs_packmaster = {
	icon = "bardin_slayer_passive",
	display_name = "career_passive_name_dr_2",
	description = "career_passive_desc_dr_2a_2",
	buffs = {
		"vs_pactsworn_melee_damage_taken",
	},
	perks = {
	}
}






































PassiveAbilitySettings.vs_ratling_gunner = {
	icon = "bardin_slayer_passive",
	display_name = "career_passive_name_dr_2",
	description = "career_passive_desc_dr_2a_2",
	buffs = {
		"vs_pactsworn_melee_damage_taken",
	},
	perks = {
	}
}
PassiveAbilitySettings.vs_warpfire_thrower = {
	icon = "bardin_slayer_passive",
	display_name = "career_passive_name_dr_2",
	description = "career_passive_desc_dr_2a_2",
	buffs = {
		"vs_pactsworn_melee_damage_taken",
		"vs_warpfire_thrower_no_charge_explotion",
	},
	perks = {
	},
}
PassiveAbilitySettings.vs_chaos_troll = {
	icon = "bardin_slayer_passive",
	display_name = "career_passive_name_dr_2",
	description = "career_passive_desc_dr_2a_2",
	buffs = {
		
		
		
	},
	perks = {
	}
}






















PassiveAbilitySettings.vs_rat_ogre = {
	icon = "bardin_slayer_passive",
	display_name = "career_passive_name_dr_2",
	description = "career_passive_desc_dr_2a_2",
	buffs = {
		
		
		
	},
	perks = {
	},
	passive_ability_classes = {
		{
			name = "vs_rat_ogre",
			ability_class = PassiveAbilityRatOgre,
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
		},
	},
}

for ability_id, ability_list in pairs(ActivatedAbilitySettings) do
	for i=1,#ability_list do
		local data = ability_list[i]
		data.ability_id = i		
	end
end

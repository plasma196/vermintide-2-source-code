require "scripts/entity_system/systems/buff/buff_sync_type"
require("scripts/settings/dlcs/morris/deus_cost_settings")
require("scripts/settings/dlcs/morris/tweak_data/buff_tweak_data")
local buff_perks = require("scripts/unit_extensions/default_player_unit/buffs/settings/buff_perk_names")

DeusPowerUpSettings = DeusPowerUpSettings or {
	cursed_chest_choice_amount = 3, 
	cursed_chest_max_picks = 1, 
	weapon_chest_choice_amount = 1, 
	num_set_boons_weight_multiplier = 1.75, 
	weight_by_rarity = {
		event = 6,
		rare = 6,
		exotic = 3,
		unique = 1,
	}
}

local skulls_buffs_to_refresh = {
	"boon_skulls_01_stack",
	"boon_skulls_01_surge",
	"boon_skulls_02_stack",
	"boon_skulls_02_surge",
	"boon_skulls_04_regen",
	"boon_skulls_05_stack",
	"boon_skulls_05_surge",
}

local next_support_bomb_rotation = 0
local function get_bomb_zone_rotation()
	local rot_delta = 0.2
	local rot = next_support_bomb_rotation
	assert(rot < math.tau, "Bomb zone fx may overlap. Lower rot_delta")
	next_support_bomb_rotation = next_support_bomb_rotation + (math.tau * rot_delta)
	return Quaternion.axis_angle(Vector3.up(), rot)
end

local next_cursed_zone_rotation = 0
local function get_cursed_zone_rotation()
	local rot_delta = 0.5
	local rot = next_cursed_zone_rotation
	assert(rot < math.tau, "Cursed zone fx may overlap. Lower rot_delta")
	next_support_bomb_rotation = next_support_bomb_rotation + (math.tau * rot_delta)
	return Quaternion.axis_angle(Vector3.up(), rot)
end












































DeusPowerUpBuffTemplates = { 					
	deus_coin_pickup_regen_buff = {
		buffs = {
			{
				name = "deus_coin_pickup_regen_buff",
				apply_buff_func = "health_regen_start",
				update_func = "health_regen_update",
				time_between_heal = 1,
				heal = MorrisBuffTweakData.deus_coin_pickup_regen_buff.heal,
				duration = MorrisBuffTweakData.deus_coin_pickup_regen_buff.duration,
				heal_type = "health_regen",

				icon = "deus_healing",
				
			}
		}
	},
	deus_large_ammo_pickup_infinite_ammo_buff = {
		buffs = {
			{
				name = "deus_large_ammo_pickup_infinite_ammo_buff",
				perks = { buff_perks.infinite_ammo },
				duration = MorrisBuffTweakData.deus_large_ammo_pickup_infinite_ammo_buff.duration,

				icon = "icons_placeholder",
				
			}
		}
	},
	deus_revive_regen_buff = {
		buffs = {
			{
				name = "deus_revive_regen_buff",
				apply_buff_func = "health_regen_start",
				update_func = "health_regen_update",
				time_between_heal = 1,
				heal = MorrisBuffTweakData.deus_revive_regen_buff.heal,
				duration = MorrisBuffTweakData.deus_revive_regen_buff.duration,
				refresh_durations = true,
				heal_type = "health_regen",
				max_stacks = 1,
				icon = "deus_revive_regen",
				
			}
		}
	},
	active_ability_movement_speed = {
		buffs = {
			{
				name = "movement",
				icon = "movement_speed_on_active_ability_use",
				apply_buff_func = "apply_active_ability_movement_buff",
				remove_buff_func = "remove_active_ability_movement_buff",
				multiplier = MorrisBuffTweakData.active_ability_movement_speed.multiplier,
				duration = MorrisBuffTweakData.active_ability_movement_speed.duration,
				path_to_movement_setting_to_modify = { "move_speed" },
				max_stacks = 1,
				refresh_durations = true,
			},
		},
	},
	explosive_pushes = {
		buffs = {
			{
				name = "explosive_pushes",
				event = "on_push",
				buff_func = "on_push_explosion",
				explosion_template = "buff_explosion",
				icon = "potion_buff_02",
				duration = MorrisBuffTweakData.explosive_pushes.duration,
				authority = "server",
				power_scale = 1.5,
			},
		}
	},
	deus_crit_on_damage_taken_buff = {
		buffs = {
			{
				icon = "deus_icon_crit_on_damage_taken",
				name = "deus_crit_on_damage_taken_buff",
				duration = MorrisBuffTweakData.deus_crit_on_damage_taken_buff.duration,
				perks = { buff_perks.guaranteed_crit },
				refresh_durations = true,
				max_stacks = 1,
			},
		}
	},
	deus_damage_reduction_on_incapacitated_buff = {
		buffs = {
			{
				name = "deus_damage_reduction_on_incapacitated_buff",
				stat_buff = "damage_taken",
				multiplier = MorrisBuffTweakData.deus_damage_reduction_on_incapacitated_buff.multiplier,
				apply_buff_func = "apply_damage_reduction_on_incapacitated",
				remove_buff_func = "remove_damage_reduction_on_incapacitated",
				icon = "deus_icon_damage_reduction_on_incapacitated",
				duration = MorrisBuffTweakData.deus_damage_reduction_on_incapacitated_buff.duration,
				max_stacks = 1,
			},
		}
	},
	elites_on_kill_explosion_buff = {
		buffs = {
			{
				name = "elites_on_kill_explosion_buff",
				event = "on_kill",
				buff_func = "elites_on_kill_explosion",
				explosion_template = "buff_explosion",
				icon = "explosive_kills_on_elite_kills",
				authority = "server",
				sound_event = "morris_power_ups_exploding_enemy",
				power_scale = 2,
				amount_of_explosions = MorrisBuffTweakData.explosive_kills_on_elite_kills.amount_of_explosions,
				max_stacks = 1,
			},
		}
	},
	deus_knockdown_damage_immunity_buff = {
		buffs = {
			{
				name = "deus_knockdown_damage_immunity_buff",
				perks = { buff_perks.invulnerable },
				icon = "deus_knockdown_damage_immunity_aura",
				event = "on_damage_taken",
				buff_func = "play_particle_effect",
				particle_fx = "fx/cw_allies_shield",
				max_stacks = 1,
				proc_weight = 15,
			}
		}
	},
	drop_item_on_ability_use_cooldown = {
		buffs = {
			{
				name = "drop_item_on_ability_use_cooldown",
				icon = "drop_item_on_ability_use",
				is_cooldown = true,
				duration = 5,
				max_stacks = 1,
				refresh_durations = true,
			}
		}
	},
	deus_timed_block_free_shot_buff = {
		buffs = {
			{
				name = "deus_timed_block_free_shot_buff",
				event = "on_ammo_used",
				buff_func = "dummy_function",
				remove_on_proc = true,
				priority_buff = true,
				perks = { buff_perks.infinite_ammo },
				icon = "deus_utils",
				max_stacks = 1,
			},
		}
	},
	deus_special_farm_max_health = {
		buffs = {
			{
				name = "deus_special_farm_max_health",
				buff_func = "deus_special_farm_max_health_on_special",
				event = "on_special_killed",
				specials_per_pop = 5,
				buff_to_add = "deus_special_farm_max_health_buff",
				authority = "server",
			},
		}
	},
	deus_special_farm_max_health_buff = {
		buffs = {
			{
				name = "deus_special_farm_max_health_buff",
				stat_buff = "max_health",
				multiplier = 0.1,
				icon = "markus_huntsman_damage_reduction_on_monster_kill",
				max_stacks = 10,
				priority_buff = true,
				is_persistent = true,
			},
		}
	},
	deus_reckless_swings_buff = {
		buffs = {
			{
				name = "deus_reckless_swings_buff",
				icon = "deus_reckless_swings",
				stat_buff = "power_level_melee",
				multiplier = MorrisBuffTweakData.deus_reckless_swings_buff.multiplier,
				event = "on_hit",
				buff_func = "deus_reckless_swings_buff_on_hit",
				max_stacks = 1,
				damage_to_deal = MorrisBuffTweakData.deus_reckless_swings_buff.damage_to_deal
			},
		}
	},
	deus_second_wind_attack_speed = {
		buffs = {
			{
				name = "deus_second_wind_attack_speed",
				max_stacks = 1,
				stat_buff = "attack_speed",
				icon = "deus_second_wind",
				apply_buff_func = "apply_second_wind",
				remove_buff_func = "remove_second_wind",
				perks = { buff_perks.invulnerable },
				duration = MorrisBuffTweakData.deus_second_wind_attack_speed.duration,
				multiplier = MorrisBuffTweakData.deus_second_wind_attack_speed.multiplier,
				duration_end_func = "add_buff_local",
				buff_to_add = "deus_second_wind_cooldown",
			},
		}
	},
	deus_second_wind_movement_speed = {
		buffs = {
			{
				name = "deus_second_wind_movement_speed",
				apply_buff_func = "apply_movement_buff",
				remove_buff_func = "remove_movement_buff",
				duration = MorrisBuffTweakData.deus_second_wind_movement_speed.duration,
				multiplier = MorrisBuffTweakData.deus_second_wind_movement_speed.multiplier,
				path_to_movement_setting_to_modify = { "move_speed" },
				max_stacks = 1,
			},
		}
	},
	deus_second_wind_cooldown = {
		buffs = {
			{
				name = "deus_second_wind_cooldown",
				icon = "deus_second_wind",
				duration = MorrisBuffTweakData.deus_second_wind_cooldown.duration,
				is_cooldown = true,
				max_stacks = 1,
			},
		}
	},
	deus_guard_aura = {
		buffs = {
			{
				name = "deus_guard_aura",
				buff_to_add = "deus_guard_buff",
				update_func = "activate_buff_on_distance",
				disregard_self = true,
				update_frequency = 0.5,
				remove_buff_func = "remove_aura_buff",
				range = 10,
				authority = "server",
			}
		}
	},
	deus_guard_buff = {
		buffs = {
			{
				name = "deus_guard_buff",
				icon = "deus_icon_guard_aura_check",
				max_stacks = 1,
				stat_buff = "damage_taken",
				multiplier = MorrisBuffTweakData.deus_guard_buff.multiplier,
				event = "on_damage_taken",
				buff_func = "deus_guard_buff_on_damage",
			}
		}
	},
	deus_push_increased_cleave_buff = {
		buffs = {
			{
				name = "deus_push_increased_cleave_buff",
				icon = "deus_push_increased_cleave",
				stat_buff = "power_level_melee_cleave",
				duration = MorrisBuffTweakData.deus_push_increased_cleave_buff.duration,
				multiplier = MorrisBuffTweakData.deus_push_increased_cleave_buff.multiplier,
				max_stacks = 1,
			},
		}
	},
	deus_parry_damage_immune_buff = {
		buffs = {
			{
				name = "deus_parry_damage_immune_buff",
				perks = { buff_perks.invulnerable },
				duration = MorrisBuffTweakData.deus_parry_damage_immune_buff.duration,
				apply_buff_func = "apply_parry_damage_immune",
				icon = "deus_parry_damage_immune",
				max_stacks = 1,
			},
		}
	},
	deus_standing_still_damage_reduction_buff = {
		buffs = {
			{
				name = "deus_standing_still_damage_reduction_buff",
				stat_buff = "damage_taken",
				multiplier = MorrisBuffTweakData.deus_standing_still_damage_reduction_buff.multiplier,
				icon = "deus_standing_still_damage_reduction",
			},
		}
	},
	triple_melee_headshot_power_boost = {
		buffs = {
			{
				name = "triple_melee_headshot_power_boost",
				stat_buff = "power_level_melee",
				icon = "triple_melee_headshot_power",
				multiplier = MorrisBuffTweakData.triple_melee_headshot_power_boost.multiplier,
				duration = MorrisBuffTweakData.triple_melee_headshot_power_boost.duration,
				max_stacks = 1,
				refresh_durations = true,
			},
		}
	},
	melee_killing_spree_speed_boost = {
		buffs = {
			{
				name = "melee_killing_spree_speed_boost",
				stat_buff = "attack_speed",
				icon = "melee_killing_spree_speed",
				max_stacks = 1,
				screenspace_fx = "fx/cw_speed_screenspace",
				apply_buff_func = "apply_screenspace_fx",
				remove_buff_func = "remove_screenspace_fx",
				refresh_durations = true,
				multiplier = MorrisBuffTweakData.melee_killing_spree_speed_boost.multiplier,
				duration = MorrisBuffTweakData.melee_killing_spree_speed_boost.duration,
			},
			{
				name = "melee_killing_spree_speed_boost",
				apply_buff_func = "apply_movement_buff",
				remove_buff_func = "remove_movement_buff",
				multiplier = MorrisBuffTweakData.melee_killing_spree_speed_boost.baked_multiplier,
				duration = MorrisBuffTweakData.melee_killing_spree_speed_boost.duration,
				path_to_movement_setting_to_modify = { "move_speed" },
				refresh_durations = true,
				max_stacks = 1,
			},
		}
	},
	last_player_standing_power_reg_boost = {
		buffs = {
			{
				name = "last_player_standing_power_boost",
				stat_buff = "power_level",
				icon = "last_player_standing_power_reg",
				multiplier = MorrisBuffTweakData.last_player_standing_power_reg_boost.multiplier,
				duration = MorrisBuffTweakData.last_player_standing_power_reg_boost.duration,
			},
			{
				name = "last_player_standing_reg_boost",
				apply_buff_func = "health_regen_start",
				update_func = "health_regen_update",
				time_between_heal = 0.5,
				heal = MorrisBuffTweakData.last_player_standing_power_reg_boost.heal,
				duration = MorrisBuffTweakData.last_player_standing_power_reg_boost.duration,
				heal_type = "health_regen",
			},
		}
	},
	cooldown_reg_not_hit_buff = {
		buffs = {
			{
				name = "cooldown_reg_not_hit_buff",
				stat_buff = "cooldown_regen",
				icon = "deus_icon_cooldown_reg_not_hit",
				multiplier = MorrisBuffTweakData.cooldown_reg_not_hit_buff.multiplier,
				max_stacks = MorrisBuffTweakData.cooldown_reg_not_hit_buff.max_stacks,
			},
		}
	},
	skulls_boon_buffs_tracker = {
		buffs = {
			{
				name = "skulls_boon_buffs_tracker"
			}
		}
	},
	boon_skulls_01_stack = {
		buffs = {
			{
				name = "boon_skulls_01_stack",
				stat_buff = "attack_speed",
				icon = "boon_skulls_01",
				is_cooldown = true,
				refresh_durations = true,
				duration = MorrisBuffTweakData.boon_skulls_01_data.duration,

				
				duration_modifier_func = MorrisBuffTweakData.boon_skulls_set_01_data.duration_modifier_func,
				multiplier = function(unit, buff_extension)
					local multiplier = MorrisBuffTweakData.boon_skulls_01_data.attack_speed_per_stack
					local has_full_set = buff_extension:num_buff_stacks("power_up_boon_skulls_set_bonus_01_event") > 0
					if has_full_set then
						multiplier = multiplier * (1+MorrisBuffTweakData.boon_skulls_set_bonus_01.effect_amplify_amount)
					end
					return multiplier
				end,
				
				max_stacks = MorrisBuffTweakData.boon_skulls_01_data.max_stacks,

				synced_buff_to_add = "boon_skulls_01_surge",
				sync_type = "LocalAndServer",
                on_max_stacks_func = "add_buff_synced",
				ignore_if_not_local = true,
				reset_on_max_stacks = true,
			}
		}
	},
	boon_skulls_01_surge = {
		buffs = {
			{
				name = "boon_skulls_01_surge",
				stat_buff = "attack_speed",
				icon = "boon_skulls_01",
				duration = MorrisBuffTweakData.boon_skulls_01_data.duration,

				
				duration_modifier_func = MorrisBuffTweakData.boon_skulls_set_01_data.duration_modifier_func,
				multiplier = function(unit, buff_extension)
					local multiplier = MorrisBuffTweakData.boon_skulls_01_data.attack_speed_on_proc
					local has_full_set = buff_extension:num_buff_stacks("power_up_boon_skulls_set_bonus_01_event") > 0
					if has_full_set then
						multiplier = multiplier * (1+MorrisBuffTweakData.boon_skulls_set_bonus_01.effect_amplify_amount)
					end
					return multiplier
				end,
				
				max_stacks = 1,

				refresh_duration_of_buffs_on_apply = skulls_buffs_to_refresh,

				apply_buff_func = "skulls_event_boon_surge_applied",
				remove_buff_func = "skulls_event_boon_surge_removed",
			}
		}
	},
	boon_skulls_02_stack = {
		buffs = {
			{
				name = "boon_skulls_02_stack",
				stat_buff = "power_level",
				icon = "boon_skulls_02",
				is_cooldown = true,
				refresh_durations = true,
				duration = MorrisBuffTweakData.boon_skulls_02_data.duration,

				
				duration_modifier_func = MorrisBuffTweakData.boon_skulls_set_01_data.duration_modifier_func,
				multiplier = function(unit, buff_extension)
					local multiplier = MorrisBuffTweakData.boon_skulls_02_data.power_per_stack
					local has_full_set = buff_extension:num_buff_stacks("power_up_boon_skulls_set_bonus_01_event") > 0
					if has_full_set then
						multiplier = multiplier * (1+MorrisBuffTweakData.boon_skulls_set_bonus_01.effect_amplify_amount)
					end
					return multiplier
				end,
				

				max_stacks = MorrisBuffTweakData.boon_skulls_02_data.max_stacks,
                
				synced_buff_to_add = "boon_skulls_02_surge",
				sync_type = "LocalAndServer",
                on_max_stacks_func = "add_buff_synced",
				ignore_if_not_local = true,
				reset_on_max_stacks = true,
			}
		}
	},
	boon_skulls_02_surge = {
		buffs = {
			{
				name = "boon_skulls_02_surge",
				stat_buff = "power_level",
				icon = "boon_skulls_02",
				duration = MorrisBuffTweakData.boon_skulls_02_data.duration,
				duration_modifier_func = MorrisBuffTweakData.boon_skulls_set_01_data.duration_modifier_func, 
				multiplier = MorrisBuffTweakData.boon_skulls_02_data.power_on_proc,
				max_stacks = 1,

				refresh_duration_of_buffs_on_apply = skulls_buffs_to_refresh,

				apply_buff_func = "skulls_event_boon_surge_applied",
				remove_buff_func = "skulls_event_boon_surge_removed",
			}
		}
	},
	boon_skulls_04_regen = {
		buffs = {
			{
				name = "boon_skulls_04_regen",
				stat_buff = "cooldown_regen",
				icon = "boon_skulls_04",

				duration = MorrisBuffTweakData.boon_skulls_04_data.proc_duration,
				
				duration_modifier_func = MorrisBuffTweakData.boon_skulls_set_01_data.duration_modifier_func,
				multiplier = function(unit, buff_extension)
					local multiplier = MorrisBuffTweakData.boon_skulls_04_data.proc_cooldown_regen
					local has_full_set = buff_extension:num_buff_stacks("power_up_boon_skulls_set_bonus_01_event") > 0
					if has_full_set then
						multiplier = multiplier * (1+MorrisBuffTweakData.boon_skulls_set_bonus_01.effect_amplify_amount)
					end
					return multiplier
				end,
				

				update_func = "boon_skulls_04_regen_update",
				update_frequency = 1,
				
				refresh_duration_of_buffs_on_apply = skulls_buffs_to_refresh,

				apply_buff_func = "skulls_event_boon_surge_applied",
				remove_buff_func = "boon_skulls_04_regen_remove", 
			}
		}
	},
	boon_skulls_04_stack = {
		buffs = {
			{
				name = "boon_skulls_04_stack",
				icon = "boon_skulls_04",
				is_cooldown = true,
				max_stacks = MorrisBuffTweakData.boon_skulls_04_data.total_thp_to_consume,
			}
		}
	},
	boon_skulls_05_stack = {
		buffs = {
			{
				name = "boon_skulls_05_stack",
				icon = "boon_skulls_05",
				stat_buff = "power_level",

				duration = MorrisBuffTweakData.boon_skulls_05_data.duration,
				
				duration_modifier_func = MorrisBuffTweakData.boon_skulls_set_01_data.duration_modifier_func,
				multiplier = function(unit, buff_extension)
					local multiplier = MorrisBuffTweakData.boon_skulls_05_data.power_per_stack
					local has_full_set = buff_extension:num_buff_stacks("power_up_boon_skulls_set_bonus_01_event") > 0
					if has_full_set then
						multiplier = multiplier * (1+MorrisBuffTweakData.boon_skulls_set_bonus_01.effect_amplify_amount)
					end
					return multiplier
				end,
				
				max_stacks = MorrisBuffTweakData.boon_skulls_05_data.max_stacks,
				refresh_durations = true,
				is_cooldown = true,
                
				synced_buff_to_add = "boon_skulls_05_surge",
				sync_type = "LocalAndServer",
                on_max_stacks_func = "add_buff_synced",
				ignore_if_not_local = true,
				reset_on_max_stacks = true,
			}
		}
	},
	boon_skulls_05_surge = {
		buffs = {
			{
				name = "boon_skulls_05_surge",
				icon = "boon_skulls_05",
				stat_buff = "power_level",

				duration = MorrisBuffTweakData.boon_skulls_05_data.duration,
				
				duration_modifier_func = MorrisBuffTweakData.boon_skulls_set_01_data.duration_modifier_func,
				multiplier = function(unit, buff_extension)
					local multiplier = MorrisBuffTweakData.boon_skulls_05_data.power_on_proc
					local has_full_set = buff_extension:num_buff_stacks("power_up_boon_skulls_set_bonus_01_event") > 0
					if has_full_set then
						multiplier = multiplier * (1+MorrisBuffTweakData.boon_skulls_set_bonus_01.effect_amplify_amount)
					end
					return multiplier
				end,
				
				max_stacks = 1,
				refresh_durations = true,
				
				refresh_duration_of_buffs_on_apply = skulls_buffs_to_refresh,

				apply_buff_func = "skulls_event_boon_surge_applied",
				remove_buff_func = "skulls_event_boon_surge_removed",
			}
		}
	},
	boon_skulls_03_cooldown = {
		buffs = {
			{
				name = "boon_skulls_03_cooldown",
				duration = MorrisBuffTweakData.boon_skulls_03_data.cooldown,
				
				duration_modifier_func = function(unit, sub_buff_template, duration, buff_extension, params)
					local has_full_set = buff_extension:num_buff_stacks("power_up_boon_skulls_set_bonus_01_event") > 0
					if has_full_set then
						duration = duration / (1+MorrisBuffTweakData.boon_skulls_set_bonus_01.duration_amplify_amount)
					end

					return duration
				end,
				
				icon = "boon_skulls_03",
				is_cooldown = true,
				max_stacks = 1,
				
				refresh_duration_of_buffs_on_apply = skulls_buffs_to_refresh,
			}
		}
	},

	boon_supportbomb_healing_01_zone = {
		buffs = {
			{
				name = "boon_supportbomb_healing_01_zone",
				buff_area = true,
				buff_self = true,
				buff_allies = true,
				area_unit_name = "units/hub_elements/empty",
				area_radius = MorrisBuffTweakData.boon_supportbomb_shared_data.radius,
				buff_sync_type = BuffSyncType.Server,
				buff_area_buff = "boon_supportbomb_healing_01_buff",
				duration = MorrisBuffTweakData.boon_supportbomb_shared_data.duration,
				
				area_start_sfx = "Play_boon_aoe_zone_explode_healing",
				area_end_sfx = "Play_boon_aoe_zone_stop",
				enter_area_sfx = "Play_boon_aoe_zone_enter",
				leave_area_sfx = "Play_boon_aoe_zone_exit",

				buff_area_particles = {
                    {
                        effect = "fx/skulls_2024/boons_zone_base_fx",
                        link_node = nil,
                        orphaned_policy = "destroy",
                        destroy_policy = "destroy",
                        first_person = false,
                        third_person = true,
                        continuous = true,









                        custom_variables = {
							{
								name = "radius_min_max",
								value = {MorrisBuffTweakData.boon_supportbomb_shared_data.radius, MorrisBuffTweakData.boon_supportbomb_shared_data.radius, 1}
							},
                            {
                                name = "decal_size",
								value = {MorrisBuffTweakData.boon_supportbomb_shared_data.radius*(9/4),MorrisBuffTweakData.boon_supportbomb_shared_data.radius*(9/4), 1}
                            },
                            {
                                name = "sphere_size",
                                value = {MorrisBuffTweakData.boon_supportbomb_shared_data.radius, MorrisBuffTweakData.boon_supportbomb_shared_data.radius, 1 },
                            },
                        },

						material_variables = {






















						},


                    },
                },
            }
		}
	},
	boon_supportbomb_healing_01_buff = {
		buffs = {
			{
				name = "boon_supportbomb_healing_01_buff",
				update_func = "heal_owner",
				update_frequency = 1,
				heal_amount = MorrisBuffTweakData.boon_supportbomb_healing_01_data.heal_amount,
				heal_type = "heal_from_proc",
			}
		}
	},
	boon_supportbomb_concentration_01_zone = {
		buffs = {
			{
				name = "boon_supportbomb_concentration_01_zone",
				buff_area = true,
				buff_self = true,
				buff_allies = true,
				area_unit_name = "units/hub_elements/empty",
				area_radius = MorrisBuffTweakData.boon_supportbomb_shared_data.radius,
				buff_sync_type = BuffSyncType.Client,
				buff_area_buff = "boon_supportbomb_concentration_01_buff",
				duration = MorrisBuffTweakData.boon_supportbomb_shared_data.duration,
				
				area_start_sfx = "Play_boon_aoe_zone_explode_cooldown",
				area_end_sfx = "Play_boon_aoe_zone_stop",
				enter_area_sfx = "Play_boon_aoe_zone_enter",
				leave_area_sfx = "Play_boon_aoe_zone_exit",

				buff_area_particles = {
                    {
                        effect = "fx/skulls_2024/boons_zone_concentration_fx", 

                        link_node = nil,
                        orphaned_policy = "destroy",
                        destroy_policy = "destroy",
                        first_person = false,
                        third_person = true,
                        continuous = true,









                        custom_variables = {
							{
								name = "radius_min_max",
								value = {MorrisBuffTweakData.boon_supportbomb_shared_data.radius, MorrisBuffTweakData.boon_supportbomb_shared_data.radius, 1}
							},
                            {
                                name = "decal_size",
								value = {MorrisBuffTweakData.boon_supportbomb_shared_data.radius*(9/4),MorrisBuffTweakData.boon_supportbomb_shared_data.radius*(9/4), 1}
                            },
                            {
                                name = "sphere_size",
                                value = {MorrisBuffTweakData.boon_supportbomb_shared_data.radius, MorrisBuffTweakData.boon_supportbomb_shared_data.radius, 1 },
                            },
                        },

						material_variables = {






















						},


                    },
                },
			}
		}
	},
	boon_supportbomb_concentration_01_buff = {
		buffs = {
			{
				name = "boon_supportbomb_concentration_01_buff",
				stat_buff = "cooldown_regen",
				multiplier = MorrisBuffTweakData.boon_supportbomb_concentration_01_data.multiplier,
			}
		}
	},
	boon_supportbomb_crit_01_zone = {
		buffs = {
			{
				name = "boon_supportbomb_crit_01_zone",
				buff_area = true,
				buff_self = true,
				buff_allies = true,
				area_unit_name = "units/hub_elements/empty",
				area_radius = MorrisBuffTweakData.boon_supportbomb_shared_data.radius,
				buff_sync_type = BuffSyncType.Client,
				buff_area_buff = "boon_supportbomb_crit_01_buff",
				duration = MorrisBuffTweakData.boon_supportbomb_shared_data.duration,

				area_start_sfx = "Play_boon_aoe_zone_explode_crit",
				area_end_sfx = "Play_boon_aoe_zone_stop",
				enter_area_sfx = "Play_boon_aoe_zone_enter",
				leave_area_sfx = "Play_boon_aoe_zone_exit",

				buff_area_particles = {
                    {
                        effect = "fx/skulls_2024/boons_zone_crit_fx", 

                        link_node = nil,
                        orphaned_policy = "destroy",
                        destroy_policy = "destroy",
                        first_person = false,
                        third_person = true,
                        continuous = true,









                        custom_variables = {
							{
								name = "radius_min_max",
								value = {MorrisBuffTweakData.boon_supportbomb_shared_data.radius, MorrisBuffTweakData.boon_supportbomb_shared_data.radius, 1}
							},
                            {
                                name = "decal_size",
								value = {MorrisBuffTweakData.boon_supportbomb_shared_data.radius*(9/4),MorrisBuffTweakData.boon_supportbomb_shared_data.radius*(9/4), 1}
                            },
                            {
                                name = "sphere_size",
                                value = {MorrisBuffTweakData.boon_supportbomb_shared_data.radius, MorrisBuffTweakData.boon_supportbomb_shared_data.radius, 1 },
                            },
                        },

						material_variables = {






















						},


                    },
                },
			}
		}
	},
	boon_supportbomb_crit_01_buff = {
		buffs = {
			{
				name = "boon_supportbomb_crit_01_buff",
				stat_buff = "critical_strike_chance",
				bonus = MorrisBuffTweakData.boon_supportbomb_crit_01_data.bonus,
			}
		}
	},
	boon_supportbomb_speed_01_zone = {
		buffs = {
			{
				name = "boon_supportbomb_speed_01_zone",
				buff_area = true,
				buff_self = true,
				buff_allies = true,
				area_unit_name = "units/hub_elements/empty",
				area_radius = MorrisBuffTweakData.boon_supportbomb_shared_data.radius,
				buff_sync_type = BuffSyncType.Client,
				buff_area_buff = "boon_supportbomb_speed_01_buff",
				duration = MorrisBuffTweakData.boon_supportbomb_shared_data.duration,
				
				area_start_sfx = "Play_boon_aoe_zone_explode_attackspeed",
				area_end_sfx = "Play_boon_aoe_zone_stop",
				enter_area_sfx = "Play_boon_aoe_zone_enter",
				leave_area_sfx = "Play_boon_aoe_zone_exit",

				buff_area_particles = {
                    {
                        effect = "fx/skulls_2024/boons_zone_speed_fx", 

                        link_node = nil,
                        orphaned_policy = "destroy",
                        destroy_policy = "destroy",
                        first_person = false,
                        third_person = true,
                        continuous = true,









                        custom_variables = {
							{
								name = "radius_min_max",
								value = {MorrisBuffTweakData.boon_supportbomb_shared_data.radius, MorrisBuffTweakData.boon_supportbomb_shared_data.radius, 1}
							},
                            {
                                name = "decal_size",
								value = {MorrisBuffTweakData.boon_supportbomb_shared_data.radius*(9/4),MorrisBuffTweakData.boon_supportbomb_shared_data.radius*(9/4), 1}
                            },
                            {
                                name = "sphere_size",
                                value = {MorrisBuffTweakData.boon_supportbomb_shared_data.radius, MorrisBuffTweakData.boon_supportbomb_shared_data.radius, 1 },
                            },
                        },

						material_variables = {






















						},


                    },
                },
			}
		}
	},
	boon_supportbomb_speed_01_buff = {
		buffs = {
			{
				name = "boon_supportbomb_speed_01_buff",
				stat_buff = "attack_speed",
				multiplier = MorrisBuffTweakData.boon_supportbomb_speed_01_data.multiplier,
			}
		}
	},
	boon_supportbomb_strenght_01_zone = {
		buffs = {
			{
				name = "boon_supportbomb_strenght_01_zone",
				buff_area = true,
				buff_self = true,
				buff_allies = true,
				area_unit_name = "units/hub_elements/empty",
				area_radius = MorrisBuffTweakData.boon_supportbomb_shared_data.radius,
				buff_sync_type = BuffSyncType.ClientAndServer,
				buff_area_buff = "boon_supportbomb_strenght_01_buff",
				duration = MorrisBuffTweakData.boon_supportbomb_shared_data.duration,

				area_start_sfx = "Play_boon_aoe_zone_explode_power",
				area_end_sfx = "Play_boon_aoe_zone_stop",
				enter_area_sfx = "Play_boon_aoe_zone_enter",
				leave_area_sfx = "Play_boon_aoe_zone_exit",

				buff_area_particles = {
                    {
                        effect = "fx/skulls_2024/boons_zone_strenght_fx", 

                        link_node = nil,
                        orphaned_policy = "destroy",
                        destroy_policy = "destroy",
                        first_person = false,
                        third_person = true,
                        continuous = true,









                        custom_variables = {
							{
								name = "radius_min_max",
								value = {MorrisBuffTweakData.boon_supportbomb_shared_data.radius, MorrisBuffTweakData.boon_supportbomb_shared_data.radius, 1}
							},
                            {
                                name = "decal_size",
								value = {MorrisBuffTweakData.boon_supportbomb_shared_data.radius*(9/4),MorrisBuffTweakData.boon_supportbomb_shared_data.radius*(9/4), 1}
                            },
                            {
                                name = "sphere_size",
                                value = {MorrisBuffTweakData.boon_supportbomb_shared_data.radius, MorrisBuffTweakData.boon_supportbomb_shared_data.radius, 1 },
                            },
                        },

						material_variables = {






















						},


                    },
                },
			}
		}
	},
	boon_supportbomb_strenght_01_buff = {
		buffs = {
			{
				name = "boon_supportbomb_strenght_01_buff",
				stat_buff = "power_level",
				multiplier = MorrisBuffTweakData.boon_supportbomb_strenght_01_data.multiplier,
			}
		}
	},
	boon_career_ability_burning_aoe = {
		buffs = {
			{
				name = "boon_career_ability_burning_aoe",
				apply_buff_func = "start_dot_damage",
				update_func = "apply_dot_damage",
				reapply_buff_func = "reapply_dot_damage",
				damage_profile = "burning_dot",
				damage_type = "burninating",
				buff_sync_type = BuffSyncType.ClientAndServer,
				perks = { buff_perks.burning },
				refresh_durations = true,

				max_stacks = MorrisBuffTweakData.boon_career_ability_burning_aoe_data.max_stacks,
				time_between_dot_damages = MorrisBuffTweakData.boon_career_ability_burning_aoe_data.time_between_dot_damages,
                update_start_delay = MorrisBuffTweakData.boon_career_ability_burning_aoe_data.update_start_delay,
				duration = MorrisBuffTweakData.boon_career_ability_burning_aoe_data.duration,
			},
		}
	},
	boon_career_ability_poison_aoe = {
		buffs = {
			{
				name = "boon_career_ability_poison_aoe",
				apply_buff_func = "start_dot_damage",
				update_func = "apply_dot_damage",
				reapply_buff_func = "reapply_dot_damage",
                damage_profile = "poison",
				
				buff_sync_type = BuffSyncType.ClientAndServer,
                perks = { buff_perks.poisoned },
				refresh_durations = true,

				max_stacks = MorrisBuffTweakData.boon_career_ability_bleed_aoe_data.max_stacks,
				time_between_dot_damages = MorrisBuffTweakData.boon_career_ability_bleed_aoe_data.time_between_dot_damages,
                update_start_delay = MorrisBuffTweakData.boon_career_ability_bleed_aoe_data.update_start_delay,
				duration = MorrisBuffTweakData.boon_career_ability_bleed_aoe_data.duration,
			},
		}
	},
	boon_career_ability_bleed_aoe = {
		buffs = {
			{
				name = "boon_career_ability_burning_aoe",
				apply_buff_func = "start_dot_damage",
				update_func = "apply_dot_damage",
				reapply_buff_func = "reapply_dot_damage",
                damage_profile = "bleed",
				
				buff_sync_type = BuffSyncType.ClientAndServer,
                perks = { buff_perks.bleeding },
				refresh_durations = true,

				max_stacks = MorrisBuffTweakData.boon_career_ability_bleed_aoe_data.max_stacks,
				time_between_dot_damages = MorrisBuffTweakData.boon_career_ability_bleed_aoe_data.time_between_dot_damages,
                update_start_delay = MorrisBuffTweakData.boon_career_ability_bleed_aoe_data.update_start_delay,
				duration = MorrisBuffTweakData.boon_career_ability_bleed_aoe_data.duration,
			},
		}
	},
	boon_cursed_chest_damage_area_buff = {
		buffs = {
			{
				name = "boon_cursed_chest_damage_area_buff",
				exit_area_func = "exit_buff_area",
				enter_area_func = "enter_buff_area",
				buff_area = true,
				buff_self = true,
				buff_allies = true,
				area_unit_name = "units/hub_elements/empty",
				area_radius = MorrisBuffTweakData.boon_cursed_chest_damage_area_buff_data.radius,
				buff_sync_type = BuffSyncType.ClientAndServer,
				buff_area_buff = "boon_cursed_chest_damage_buff",
				duration = MorrisBuffTweakData.boon_cursed_chest_damage_area_buff_data.duration,
				enter_area_sfx = "Play_boon_aoe_zone_enter",
				leave_area_sfx = "Play_boon_aoe_zone_exit",
				
				buff_area_particles = {
                    {
                        effect = "fx/skulls_2024/boons_zone_strenght_fx", 

                        link_node = nil,
                        orphaned_policy = "destroy",
                        destroy_policy = "destroy",
                        first_person = false,
                        third_person = true,
                        continuous = true,
						








						custom_variables = {
							{
								name = "radius_min_max",
								value = {MorrisBuffTweakData.boon_cursed_chest_damage_area_buff_data.radius, MorrisBuffTweakData.boon_cursed_chest_damage_area_buff_data.radius, 1}
							},
							{
								name = "decal_size",
								value = {MorrisBuffTweakData.boon_cursed_chest_damage_area_buff_data.radius*(9/4),MorrisBuffTweakData.boon_cursed_chest_damage_area_buff_data.radius*(9/4), 1}
							},
							{
								name = "sphere_size",
								value = {MorrisBuffTweakData.boon_cursed_chest_damage_area_buff_data.radius, MorrisBuffTweakData.boon_cursed_chest_damage_area_buff_data.radius, 1 },
							},
						},

						material_variables = {






















						},


                    },
                },
            }
		}
	},
	boon_cursed_chest_damage_buff = {
		buffs = {
			{
				name = "boon_cursed_chest_damage_buff",
				stat_buff = "damage_dealt",
				multiplier = MorrisBuffTweakData.boon_cursed_chest_damage_area_buff_data.damage_multiplier,
				duration = MorrisBuffTweakData.boon_cursed_chest_damage_area_buff_data.duration,
				max_stacks = MorrisBuffTweakData.boon_cursed_chest_damage_area_buff_data.max_stacks
			}
		}
	},
	boon_cursed_chest_cooldown_area_buff = {
		buffs = {
			{
				name = "boon_cursed_chest_cooldown_area_buff",
				exit_area_func = "exit_buff_area",
				enter_area_func = "enter_buff_area",
				buff_area = true,
				buff_self = true,
				buff_allies = true,
				area_unit_name = "units/hub_elements/empty",
				area_radius = MorrisBuffTweakData.boon_cursed_chest_cooldown_area_buff_data.radius,
				buff_sync_type = BuffSyncType.ClientAndServer,
				buff_area_buff = "boon_cursed_chest_cooldown_buff",
				duration = MorrisBuffTweakData.boon_cursed_chest_cooldown_area_buff_data.duration,
				enter_area_sfx = "Play_boon_aoe_zone_enter",
				leave_area_sfx = "Play_boon_aoe_zone_exit",

				buff_area_particles = {
                    {
                        effect = "fx/skulls_2024/boons_zone_concentration_fx", 

                        link_node = nil,
                        orphaned_policy = "destroy",
                        destroy_policy = "destroy",
                        first_person = false,
                        third_person = true,
                        continuous = true,
						








						custom_variables = {
							{
								name = "radius_min_max",
								value = {MorrisBuffTweakData.boon_cursed_chest_damage_area_buff_data.radius, MorrisBuffTweakData.boon_cursed_chest_damage_area_buff_data.radius, 1}
							},
							{
								name = "decal_size",
								value = {MorrisBuffTweakData.boon_cursed_chest_damage_area_buff_data.radius*(9/4),MorrisBuffTweakData.boon_cursed_chest_damage_area_buff_data.radius*(9/4), 1}
							},
							{
								name = "sphere_size",
								value = {MorrisBuffTweakData.boon_cursed_chest_damage_area_buff_data.radius, MorrisBuffTweakData.boon_cursed_chest_damage_area_buff_data.radius, 1 },
							},
						},

						material_variables = {






















						},


                    },
                },
            }
		}
	},
	boon_cursed_chest_cooldown_buff = {
		buffs = {
			{
				name = "boon_cursed_chest_cooldown_buff",
				stat_buff = "cooldown_regen",
				duration = MorrisBuffTweakData.boon_cursed_chest_cooldown_area_buff_data.duration,
				multiplier = MorrisBuffTweakData.boon_cursed_chest_cooldown_area_buff_data.cooldown_multiplier,
				max_stacks = MorrisBuffTweakData.boon_cursed_chest_cooldown_area_buff_data.max_stacks,
			},
		},
	},
}

DLCUtils.merge("deus_power_up_buff_templates", DeusPowerUpBuffTemplates)

DeusPowerUpTemplates = DeusPowerUpTemplates or {
	
	attack_speed = {
		display_name = "properties_attack_speed",
		plain_display_name = "properties_attack_speed_plain",
		buff_template = {
			buffs = {
				{
					stat_buff = "attack_speed"
				},
			},
		},
		advanced_description = "description_properties_attack_speed",
		description_values = {
			{value = MorrisBuffTweakData.attack_speed.multiplier, value_type = "percent"},
		},
		max_amount = 1,
		icon = "icon_property_attack_speed",
	},
	stamina = {
		display_name = "properties_stamina",
		plain_display_name = "properties_stamina_plain",
		advanced_description = "description_properties_stamina",
		buff_template = {
			buffs = {
				{
					stat_buff = "max_fatigue",
				}
			},
		},
		description_values = {
			{value = MorrisBuffTweakData.stamina.bonus, value_type = "bonus"},
		},
		max_amount = 1,
		icon = "icon_property_stamina",
	},
	push_block_arc = {
		display_name = "properties_push_block_arc",
		plain_display_name = "properties_push_block_arc_plain",
		advanced_description = "description_properties_push_block_arc",
		buff_template = {
			buffs = {
				{
					stat_buff = "block_angle",
				},
			},
		},
		description_values = {
			{value = MorrisBuffTweakData.push_block_arc.multiplier, value_type = "percent"},
		},
		max_amount = 1,
		icon = "icon_property_block_arc",
	},
	crit_chance = {
		display_name = "properties_crit_chance",
		plain_display_name = "properties_crit_chance_plain",
		advanced_description = "description_properties_crit_chance",
		buff_template = {
			buffs = {
				{
					stat_buff = "critical_strike_chance",
				},
			},
		},
		description_values = {
			{value = MorrisBuffTweakData.crit_chance.bonus, value_type = "percent"},
		},
		max_amount = 1,
		icon = "icon_property_crit_chance",
	},
	ability_cooldown_reduction = {
		display_name = "properties_ability_cooldown_reduction",
		plain_display_name = "properties_ability_cooldown_reduction_plain",
		advanced_description = "description_properties_ability_cooldown_reduction",
		buff_template = {
			buffs = {
				{
					stat_buff = "activated_cooldown",
				}
			},
		},
		description_values = {
			{value = MorrisBuffTweakData.ability_cooldown_reduction.multiplier, value_type = "percent"},
		},
		max_amount = 1,
		icon = "icon_property_activated_cdr",
	},
	crit_boost = {
		display_name = "properties_crit_boost",
		plain_display_name = "properties_crit_boost_plain",
		advanced_description = "description_properties_crit_boost",
		buff_template = {
			buffs = {
				{
					stat_buff = "critical_strike_effectiveness",
				},
			},
		},
		description_values = {
			{value = MorrisBuffTweakData.crit_boost.multiplier, value_type = "percent"},
		},
		max_amount = 1,
		icon = "icon_property_crit_boost",
	},
	power_vs_skaven = {
		display_name = "properties_power_vs_skaven",
		plain_display_name = "properties_power_vs_skaven_plain",
		advanced_description = "description_properties_power_vs_skaven",
		buff_template = {
			buffs = {
				{
					stat_buff = "power_level_skaven",
				},
			},
		},
		description_values = {
			{value = MorrisBuffTweakData.power_vs_skaven.multiplier, value_type = "percent"},
		},
		max_amount = 1,
		icon = "icon_property_power_skaven",
	},
	power_vs_chaos = {
		display_name = "properties_power_vs_chaos",
		plain_display_name = "properties_power_vs_chaos_plain",
		advanced_description = "description_properties_power_vs_chaos",
		buff_template = {
			buffs = {
				{
					stat_buff = "power_level_chaos",
				},
			},
		},
		description_values = {
			{value = MorrisBuffTweakData.power_vs_chaos.multiplier, value_type = "percent"},
		},
		max_amount = 1,
		icon = "icon_property_power_chaos",
	},
	power_vs_unarmoured = {
		display_name = "properties_power_vs_unarmoured",
		plain_display_name = "properties_power_vs_unarmoured_plain",
		advanced_description = "description_properties_power_vs_unarmoured",
		buff_template = {
			buffs = {
				{
					stat_buff = "power_level_unarmoured",
				},
			},
		},
		description_values = {
			{value = MorrisBuffTweakData.power_vs_unarmoured.multiplier, value_type = "percent"},
		},
		max_amount = 1,
		icon = "icon_property_power_unarmoured",
	},
	power_vs_armoured = {
		display_name = "properties_power_vs_armoured",
		plain_display_name = "properties_power_vs_armoured_plain",
		advanced_description = "description_properties_power_vs_armoured",
		buff_template = {
			buffs = {
				{
					stat_buff = "power_level_armoured",
				},
			},
		},
		description_values = {
			{value = MorrisBuffTweakData.power_vs_armoured.multiplier, value_type = "percent"},
		},
		max_amount = 1,
		icon = "icon_property_power_armoured",
	},
	power_vs_large = {
		display_name = "properties_power_vs_large",
		plain_display_name = "properties_power_vs_large_plain",
		advanced_description = "description_properties_power_vs_large",
		buff_template = {
			buffs = {
				{
					stat_buff = "power_level_large",
				},
			},
		},
		description_values = {
			{value = MorrisBuffTweakData.power_vs_large.multiplier, value_type = "percent"},
		},
		max_amount = 1,
		icon = "icon_property_power_large",
	},
	power_vs_frenzy = {
		display_name = "properties_power_vs_frenzy",
		plain_display_name = "properties_power_vs_frenzy_plain",
		advanced_description = "description_properties_power_vs_frenzy",
		buff_template = {
			buffs = {
				{
					stat_buff = "power_level_frenzy",
				},
			},
		},
		description_values = {
			{value = MorrisBuffTweakData.power_vs_frenzy.multiplier, value_type = "percent"},
		},
		max_amount = 1,
		icon = "icon_property_power_frenzy",
	},
	health = {
		display_name = "properties_health",
		plain_display_name = "properties_health_plain",
		advanced_description = "description_properties_health",
		buff_template = {
			buffs = {
				{
					stat_buff = "max_health",
				},
			},
		},
		description_values = {
			{value = MorrisBuffTweakData.health.multiplier, value_type = "percent"},
		},
		max_amount = 1,
		icon = "icon_property_health_increase",
	},
	block_cost = {
		display_name = "properties_block_cost",
		plain_display_name = "properties_block_cost_plain",
		advanced_description = "description_properties_block_cost",
		buff_template = {
			buffs = {
				{
					stat_buff = "block_cost",
				},
			},
		},
		description_values = {
			{value = MorrisBuffTweakData.block_cost.multiplier, value_type = "percent"},
		},
		max_amount = 2,
		icon = "icon_property_block_cost_reduction",
	},
	protection_skaven = {
		display_name = "properties_protection_skaven",
		plain_display_name = "properties_protection_skaven_plain",
		advanced_description = "description_properties_protection_skaven",
		buff_template = {
			buffs = {
				{
					stat_buff = "protection_skaven",
				},
			},
		},
		description_values = {
			{value = MorrisBuffTweakData.protection_skaven.multiplier, value_type = "percent"},
		},
		max_amount = 1,
		icon = "icon_property_dmg_reduction_skaven",
	},
	protection_chaos = {
		display_name = "properties_protection_chaos",
		plain_display_name = "properties_protection_chaos_plain",
		advanced_description = "description_properties_protection_chaos",
		buff_template = {
			buffs = {
				{
					stat_buff = "protection_chaos",
				},
			},
		},
		description_values = {
			{value = MorrisBuffTweakData.protection_chaos.multiplier, value_type = "percent"},
		},
		max_amount = 1,
		icon = "icon_property_dmg_reduction_chaos",
	},
	protection_aoe = {
		display_name = "properties_protection_aoe",
		plain_display_name = "properties_protection_aoe_plain",
		advanced_description = "description_properties_protection_aoe",
		buff_template = {
			buffs = {
				{
					stat_buff = "protection_aoe",
				},
			},
		},
		description_values = {
			{value = MorrisBuffTweakData.protection_aoe.multiplier, value_type = "percent"},
		},
		max_amount = 1,
		icon = "icon_property_dmg_reduction_aoe",
	},
	respawn_speed = {
		display_name = "properties_respawn_speed",
		plain_display_name = "properties_respawn_speed_plain",
		advanced_description = "description_properties_respawn_speed",
		buff_template = {
			buffs = {
				{
					stat_buff = "faster_respawn",
				},
			},
		},
		description_values = {
			{value = MorrisBuffTweakData.respawn_speed.multiplier, value_type = "percent"},
		},
		max_amount = 1,
		icon = "icon_property_speed_respawn",
	},
	revive_speed = {
		display_name = "properties_revive_speed",
		plain_display_name = "properties_revive_speed_plain",
		advanced_description = "description_properties_revive_speed",
		buff_template = {
			buffs = {
				{
					stat_buff = "faster_revive",
				},
			},
		},
		description_values = {
			{value = MorrisBuffTweakData.revive_speed.multiplier, value_type = "percent"},
		},
		max_amount = 1,
		icon = "icon_property_speed_revive",
	},
	fatigue_regen = {
		display_name = "properties_fatigue_regen",
		plain_display_name = "properties_fatigue_regen_plain",
		advanced_description = "description_properties_fatigue_regen",
		buff_template = {
			buffs = {
				{
					stat_buff = "fatigue_regen",
				},
			},
		},
		description_values = {
			{value = MorrisBuffTweakData.fatigue_regen.multiplier, value_type = "percent"},
		},
		max_amount = 2,
		icon = "icon_property_speed_stamina_regen",
	},
	movespeed = {
		display_name = "properties_movespeed",
		plain_display_name = "properties_movespeed_plain",
		advanced_description = "description_properties_movespeed",
		buff_template = {
			buffs = {
				{
					apply_buff_func = "apply_movement_buff",
					remove_buff_func = "remove_movement_buff",
					path_to_movement_setting_to_modify = { "move_speed" },
				},
			},
		},
		description_values = {
			{value = MorrisBuffTweakData.movespeed.description_value, value_type = "percent"},
		},
		max_amount = 2,
		icon = "icon_property_movement_speed",
	},
	curse_resistance = {
		display_name = "properties_curse_resistance",
		plain_display_name = "properties_curse_resistance_plain",
		advanced_description = "description_properties_curse_resistance",
		buff_template = {
			buffs = {
				{
					stat_buff = "curse_protection",
				},
			},
		},
		description_values = {
			{value = MorrisBuffTweakData.curse_resistance.multiplier, value_type = "percent"},
		},
		max_amount = 1,
		icon = "icon_property_grimoire_resistance",
	},


	home_brewer = {
		display_name = "trait_ring_not_consume_potion",
		advanced_description = "description_trait_ring_not_consume_potion",
		buff_template = {
			buffs = {
				{
					dormant = true,
					stat_buff = "not_consume_potion",
				},
			},
		},
		description_values = {
			{value = MorrisBuffTweakData.home_brewer.proc_chance, value_type = "percent"}
		},
		max_amount = 1,
		icon = "charm_not_consume_potion",
	},
	decanter = {
		display_name = "trait_ring_potion_duration",
		advanced_description = "description_trait_ring_potion_duration",
		buff_template = {
			buffs = {
				{
					dormant = true,
					perks = { buff_perks.potion_duration },
				},
			},
		},
		description_values = {
			{value = MorrisBuffTweakData.decanter.multiplier, value_type = "percent"}
		},
		max_amount = 1,
		icon = "charm_potion_duration_increased",
	},
	














 
	
















 
	healers_touch = {
		display_name = "trait_necklace_not_consume_healing",
		advanced_description = "description_trait_necklace_not_consume_healing",
		buff_template = {
			buffs = {
				{
					dormant = true,
					stat_buff = "not_consume_medpack",
				},
			},
		},
		description_values = {
			{value = MorrisBuffTweakData.healers_touch.proc_chance, value_type = "percent"}
		},
		max_amount = 1,
		icon = "necklace_not_consume_healing",
	},
	hand_of_shallya = {


















		
		display_name = "trait_necklace_heal_self_on_heal_other",
		advanced_description = "conqueror_desc_3",
		buff_template = {
			buffs = {
				{
					dormant = true,
					name = "necklace_heal_share",
					event = "on_healed_consumeable",
					buff_func = "heal_other_players_percent_at_range",
					multiplier = 0.2,
					range = 10,
				},
			},
		},
		description_values = {
			{value = MorrisBuffTweakData.hand_of_shallya.multiplier, value_type = "percent"}
		},
		max_amount = 1,
		icon = "necklace_heal_self_on_heal_other",
		
	},
	power_up_of_shallya = {
		display_name = "trait_necklace_increased_healing_received",
		advanced_description = "description_trait_necklace_increased_healing_received",
		buff_template = {
			buffs = {
				{
					dormant = true,
					stat_buff = "healing_received",
					max_stacks = 1,
				},
			},
		},
		description_values = {
			{value = MorrisBuffTweakData.power_up_of_shallya.multiplier, value_type = "percent"}
		},
		max_amount = 1,
		icon = "necklace_increased_healing_received",
	},
	natural_bond = {
		display_name = "trait_necklace_no_healing_health_regen",
		advanced_description = "description_trait_necklace_no_healing_health_regen_2",
		buff_template = {
			buffs = {
				{
					dormant = true,
					update_func = "update_heal_ticks",
					max_stacks = 1,
					perks = { buff_perks.no_permanent_health }
				},
			},
		},
		description_values = {
			{value = MorrisBuffTweakData.natural_bond.heal_amount},
			{value = MorrisBuffTweakData.natural_bond.time_between_heals},
		},
		max_amount = 1,
		icon = "necklace_no_healing_health_regen",
	},
	barkskin = {
		display_name = "trait_necklace_damage_taken_reduction_on_heal",
		buff_name = "trait_necklace_damage_taken_reduction_on_heal",
		advanced_description = "description_trait_necklace_damage_taken_reduction_on_heal_2",
		buff_template = {
			buffs = {
				{
					dormant = true,
					event = "on_damage_taken",
					buff_func = "buff_defence_on_damage_taken",
				},
			},
		},
		description_values = {
			{ value = MorrisBuffTweakData.barkskin.multiplier, value_type = "percent" },
			{ value = MorrisBuffTweakData.barkskin.sub_buff_duration, value_type = "duration" },
			{ value = MorrisBuffTweakData.barkskin.sub_buff_duration, value_type = "duration" },
		},
		max_amount = 1,
		icon = "necklace_damage_taken_reduction_on_heal",
	},
	grenadier = {
		display_name = "trait_trinket_not_consume_grenade",
		buff_name = "trait_trinket_not_consume_grenade",
		advanced_description = "description_trait_trinket_not_consume_grenade",
		buff_template = {
			buffs = {
				{
					dormant = true,
					stat_buff = "not_consume_grenade",
				},
			},
		},
		description_values = {
			{value = MorrisBuffTweakData.grenadier.proc_chance, value_type = "percent"},
		},
		max_amount = 1,
		icon = "trait_trinket_not_consume_grenade",
	},
	explosive_ordinance = {
		display_name = "trait_trinket_increase_grenade_radius",
		advanced_description = "description_trait_trinket_increase_grenade_radius",
		buff_template = {
			buffs = {
				{
					dormant = true,
					stat_buff = "grenade_radius",
				},
			},
		},
		description_values = {
			{value = MorrisBuffTweakData.explosive_ordinance.multiplier, value_type = "percent"},
		},
		max_amount = 1,
		icon = "trinket_increase_grenade_radius",
	},
	shrapnel = {
		display_name = "trait_trinket_grenade_damage_taken",
		advanced_description = "description_trait_trinket_grenade_damage_taken",
		buff_template = {
			buffs = {
				{
					buff_func = "debuff_defence_grenade_hit",
					event = "on_hit",
				}
			},
		},
		description_values = {
			{ value = 0.2, value_type = "percent" },
			{ value = 10, value_type = "duration" },
		},
		max_amount = 1,
		icon = "trinket_reduce_radius_by_50_increase_power_by_50",
	},
	deus_transmute_into_coins = {
		display_name = "display_name_deus_transmute_into_coins",
		advanced_description = "description_deus_transmute_into_coins",
		buff_template = {
			buffs = {
				{
					name = "deus_transmute_into_coins",
					event = "on_hit",
					buff_func = "deus_transmute_into_coins",
					sound_event = "morris_power_ups_drop_coins"
				},
			}
		},
		description_values = {
		},
		max_amount = 1,
		icon = "icons_placeholder",
		rectangular_icon = true,
	},
	heal_on_dot_damage_dealt = {
		display_name = "display_name_heal_on_dot_damage_dealt",
		advanced_description = "description_heal_on_dot_damage_dealt",
		buff_template = {
			buffs = {
				{
					name = "heal_on_dot_damage_dealt",
					event = "on_dot_damage_dealt",
					buff_func = "heal_on_dot_damage_dealt",
					value = MorrisBuffTweakData.heal_on_dot_damage_dealt.heal_per_tick,
					authority = "server",
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.heal_on_dot_damage_dealt.heal_per_tick, value_type = "amount" },
		},
		max_amount = 1,
		icon = "heal_on_dot_damage_dealt",
		rectangular_icon = true,
	},
	explosive_kills_on_elite_kills = {
		display_name = "display_name_explosive_kills_on_elite_kills",
		advanced_description = "description_explosive_kills_on_elite_kills",
		buff_template = {
			buffs = {
				{
					name = "explosive_kills_on_elite_kills",
					event = "on_kill_elite_special",
					buff_func = "add_buff_on_melee_kills_proc",
					buff_to_add = "elites_on_kill_explosion_buff",
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.explosive_kills_on_elite_kills.amount_of_explosions, value_type = "amount" },
		},
		max_amount = 1,
		icon = "explosive_kills_on_elite_kills",
		rectangular_icon = true,
	},
	explosive_pushes_on_damage_taken = {
		display_name = "display_name_explosive_pushes_on_damage_taken",
		advanced_description = "description_explosive_pushes_on_damage_taken",
		buff_template = {
			buffs = {
				{
					name = "explosive_pushes_on_damage_taken",
					event = "on_damage_taken",
					buff_func = "add_buff_on_proc",
					buff_to_add = "explosive_pushes",
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.explosive_pushes.duration, value_type = "duration" },
		},
		max_amount = 1,
		icon = "icons_placeholder",
		rectangular_icon = true,
	},
	deus_crit_on_damage_taken = {
		display_name = "display_name_deus_crit_on_damage_taken",
		advanced_description = "description_deus_crit_on_damage_taken",
		buff_template = {
			buffs = {
				{
					name = "deus_crit_on_damage_taken",
					event = "on_damage_taken",
					buff_func = "add_buff_on_non_friendly_damage_taken",
					buff_to_add = "deus_crit_on_damage_taken_buff",
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.deus_crit_on_damage_taken_buff.duration, value_type = "duration" },
		},
		max_amount = 1,
		icon = "deus_icon_crit_on_damage_taken",
		rectangular_icon = true,
	},
	deus_damage_reduction_on_incapacitated = {
		display_name = "display_name_deus_damage_reduction_on_incapacitated",
		advanced_description = "description_deus_damage_reduction_on_incapacitated",
		buff_template = {
			buffs = {
				{
					name = "deus_damage_reduction_on_incapacitated",
					event = "on_damage_taken",
					buff_func = "deus_damage_reduction_on_incapacitated",
					buff_to_add = "deus_damage_reduction_on_incapacitated_buff",
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.deus_damage_reduction_on_incapacitated_buff.multiplier, value_type = "percent" },
			{ value = MorrisBuffTweakData.deus_damage_reduction_on_incapacitated_buff.duration, value_type = "duration" },
		},
		max_amount = 1,
		icon = "deus_icon_damage_reduction_on_incapacitated",
		rectangular_icon = true,
	},
	deus_powerup_attack_speed = {
		display_name = "display_name_deus_powerup_attack_speed",
		advanced_description = "description_deus_powerup_attack_speed",
		buff_template = {
			buffs = {
				{
					name = "deus_powerup_attack_speed",
					stat_buff = "attack_speed",
					multiplier = MorrisBuffTweakData.deus_powerup_attack_speed.multiplier,
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.deus_powerup_attack_speed.multiplier, value_type = "percent" },
		},
		max_amount = 1,
		icon = "deus_powerup_attack_speed",
		rectangular_icon = true,
	},
	deus_reckless_swings = {
		display_name = "display_name_deus_reckless_swings",
		advanced_description = "description_deus_reckless_swings",
		buff_template = {
			buffs = {
				{
					name = "deus_reckless_swings",
					update_func = "update_server_buff_on_health_percent",
					buff_to_add = "deus_reckless_swings_buff",
					update_frequency = 0.5,
					health_threshold = MorrisBuffTweakData.deus_reckless_swings_buff.health_threshold,
					authority = "server",
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.deus_reckless_swings_buff.health_threshold, value_type = "percent" },
			{ value = MorrisBuffTweakData.deus_reckless_swings_buff.multiplier, value_type = "percent" },
			{ value = MorrisBuffTweakData.deus_reckless_swings_buff.damage_to_deal, value_type = "amount" },
		},
		max_amount = 1,
		icon = "deus_reckless_swings",
		rectangular_icon = true,
	},
	deus_second_wind = {
		display_name = "display_name_deus_second_wind",
		advanced_description = "description_deus_second_wind",
		buff_template = {
			buffs = {
				{
					name = "deus_second_wind",
					max_stacks = 1,
					event = "on_damage_taken",
					buffs_to_add = {"deus_second_wind_attack_speed", "deus_second_wind_movement_speed"},
					buff_func = "deus_second_wind_on_hit",
					proc_weight = 10,
					health_threshold = MorrisBuffTweakData.deus_second_wind_attack_speed.health_threshold,
					authority = "server",
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.deus_second_wind_attack_speed.health_threshold, value_type = "percent" },
			{ value = MorrisBuffTweakData.deus_second_wind_attack_speed.multiplier, value_type = "percent" },
			{ value = MorrisBuffTweakData.deus_second_wind_attack_speed.duration, value_type = "duration" },
		},
		max_amount = 1,
		icon = "deus_second_wind",
		rectangular_icon = true,
	},
	deus_push_cost_reduction = {
		display_name = "display_name_deus_push_cost_reduction",
		advanced_description = "description_deus_push_cost_reduction",
		buff_template = {
			buffs = {
				{
					name = "deus_push_cost_reduction",
					perks = { buff_perks.slayer_stamina },
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.deus_push_cost_reduction.visualizer_number, value_type = "percent" },
		},
		max_amount = 1,
		icon = "deus_push_cost_reduction",
		rectangular_icon = true,
	},
	deus_guard_aura_check = {
		display_name = "display_name_deus_guard_aura_check",
		advanced_description = "description_deus_guard_aura_check",
		buff_template = {
			buffs = {
				{
					name = "deus_guard_aura_check",
					buff_to_add = "deus_guard_aura",
					update_func = "update_server_buff_on_health_percent",
					update_frequency = 0.5,
					health_threshold = MorrisBuffTweakData.deus_guard_buff.health_threshold,
					authority = "server",
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.deus_guard_buff.health_threshold, value_type = "percent" },
		},
		max_amount = 1,
		icon = "deus_icon_guard_aura_check",
		rectangular_icon = true,
	},
	deus_extra_stamina = {
		display_name = "display_name_deus_extra_stamina",
		advanced_description = "description_deus_extra_stamina",
		buff_template = {
			buffs = {
				{
					name = "deus_extra_stamina",
					stat_buff = "max_fatigue",
					bonus = MorrisBuffTweakData.deus_extra_stamina.extra_stamina,
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.deus_extra_stamina.visualizer_number, value_type = "amount" },
		},
		max_amount = 1,
		icon = "deus_icon_extra_stamina",
		rectangular_icon = true,
	},
	deus_parry_damage_immune = {
		display_name = "display_name_deus_parry_damage_immune",
		advanced_description = "description_deus_parry_damage_immune",
		buff_template = {
			buffs = {
				{
					name = "deus_parry_damage_immune",
					event = "on_timed_block",
					buff_func = "add_buff",
					buff_to_add = "deus_parry_damage_immune_buff",
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.deus_parry_damage_immune_buff.duration, value_type = "duration" },
		},
		max_amount = 1,
		icon = "deus_parry_damage_immune",
		rectangular_icon = true,
	},
	deus_skill_on_special_kill = {
		display_name = "display_name_deus_skill_on_special_kill",
		advanced_description = "description_deus_skill_on_special_kill",
		buff_template = {
			buffs = {
				{
					name = "deus_skill_on_special_kill",
					buff_func = "skill_on_special_kill",
					event = "on_special_killed",
					percent_restored = MorrisBuffTweakData.deus_skill_on_special_kill.percent_restored,
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.deus_skill_on_special_kill.percent_restored, value_type = "percent" },
		},
		max_amount = 1,
		icon = "deus_skill_on_special_kill",
		rectangular_icon = true,
	},

	drop_item_on_ability_use = {
		display_name = "display_name_drop_item_on_ability_use",
		advanced_description = "description_drop_item_on_ability_use",
		buff_template = {
			buffs = {
				{
					name = "drop_item_on_active_ability_use",
					event = "on_ability_cooldown_started",
					buff_func = "drop_item_on_ability_use",
					cooldown_buff = "drop_item_on_ability_use_cooldown",
					cooldown_durations = {
						holy_hand_grenade = 180,
						pockets_full_of_bombs_potion = 120,
						deus_rally_flag = 180,
					},
			
				},
			}
		},
		description_values = {
		},
		max_amount = 1,
		icon = "drop_item_on_ability_use",
		rectangular_icon = true,
	},
	movement_speed_on_active_ability_use = {
		display_name = "display_name_movement_speed_on_active_ability_use",
		advanced_description = "description_movement_speed_on_active_ability_use",
		buff_template = {
			buffs = {
				{
					name = "movement_speed_on_active_ability_use",
					event = "on_ability_cooldown_started",
					buff_func = "add_buff_on_proc",
					buff_to_add = "active_ability_movement_speed",
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.active_ability_movement_speed.visualizer_multiplier, value_type = "percent" },
			{ value = MorrisBuffTweakData.active_ability_movement_speed.duration, value_type = "duration" },
		},
		max_amount = 1,
		icon = "movement_speed_on_active_ability_use",
		rectangular_icon = true,
	},
	attack_speed_per_cooldown = {
		display_name = "display_name_attack_speed_per_cooldown",
		advanced_description = "description_attack_speed_per_cooldown",
		buff_template = {
			buffs = {
				{
					name = "attack_speed_per_cooldown",
					update_func = "update_attack_speed_per_cooldown",
					stat_buff = "attack_speed",
					value = MorrisBuffTweakData.attack_speed_per_cooldown.multiplier,
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.attack_speed_per_cooldown.multiplier, value_type = "percent" },
		},
		max_amount = 1,
		icon = "deus_icon_attack_speed_per_cooldown",
		rectangular_icon = true,
	},
	cooldown_on_friendly_ability = {
		display_name = "display_name_cooldown_on_friendly_ability",
		advanced_description = "description_cooldown_on_friendly_ability",
		buff_template = {
			buffs = {
				{
					name = "cooldown_on_friendly_ability",
					event = "on_ability_activated",
					buff_func = "cooldown_on_friendly_ability",
					range = 20,
					value = MorrisBuffTweakData.cooldown_on_friendly_ability.percent_restored,
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.cooldown_on_friendly_ability.percent_restored, value_type = "percent" },
		},
		max_amount = 1,
		icon = "deus_icon_cooldown_on_friendly_ability",
		rectangular_icon = true,
	},
	deus_push_increased_cleave = {
		display_name = "display_name_deus_push_increased_cleave",
		advanced_description = "description_deus_push_increased_cleave",
		buff_template = {
			buffs = {
				{
					name = "deus_push_increased_cleave",
					event = "on_push",
					buff_func = "add_buff",
					buff_to_add = "deus_push_increased_cleave_buff",
				}
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.deus_push_increased_cleave_buff.multiplier, value_type = "percent" },
			{ value = MorrisBuffTweakData.deus_push_increased_cleave_buff.duration, value_type = "duration" },
		},
		max_amount = 1,
		icon = "deus_push_increased_cleave",
		rectangular_icon = true,
	},
	deus_throw_speed_increase = {
		display_name = "display_name_deus_throw_speed_increase",
		advanced_description = "description_deus_throw_speed_increase",
		buff_template = {
			buffs = {
				{
					stat_buff = "throw_speed_increase",
					name = "deus_throw_speed_increase",
					multiplier = MorrisBuffTweakData.deus_throw_speed_increase.multiplier,
					max_stacks = 1,
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.deus_throw_speed_increase.multiplier, value_type = "percent" },
		},
		max_amount = 1,
		icon = "deus_utils",
		rectangular_icon = true,
	},
	deus_grenade_multi_throw = {
		display_name = "display_name_deus_grenade_multi_throw",
		advanced_description = "description_deus_grenade_multi_throw",
		buff_template = {
			buffs = {
				{
					name = "deus_grenade_multi_throw",
					stat_buff = "grenade_extra_shot",
					bonus = MorrisBuffTweakData.deus_grenade_multi_throw.bonus,
				}
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.deus_grenade_multi_throw.bonus, value_type = "bonus" },
		},
		max_amount = 1,
		icon = "deus_icon_grenade_multi_throw",
		rectangular_icon = true,
	},
	deus_knockdown_damage_immunity_aura = {
		display_name = "display_name_deus_knockdown_damage_immunity_aura",
		advanced_description = "description_deus_knockdown_damage_immunity_aura",
		buff_template = {
			buffs = {
				{
					name = "deus_knockdown_damage_immunity_aura",
					buff_to_add = "deus_knockdown_damage_immunity_buff",
					update_func = "deus_knockdown_damage_immunity_aura_func",
					remove_buff_func = "remove_aura_buff",
					range = 10,
					authority = "server",
				}
			}
		},
		description_values = {
			exotic = {
			},
		},
		max_amount = 1,
		icon = "deus_knockdown_damage_immunity_aura",
		rectangular_icon = true,
	},
	deus_coin_pickup_regen = {
		display_name = "display_name_deus_coin_pickup_regen",
		advanced_description = "description_deus_coin_pickup_regen",
		buff_template = {
			buffs = {
				{
					name = "deus_coin_pickup_regen",
					event = "on_consumable_picked_up",
					buff_func = "add_buff_on_pickup",
					pickup_types = {
						deus_soft_currency = {"deus_coin_pickup_regen_buff"},
					},
					authority = "server",
				}
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.deus_coin_pickup_regen_buff.duration, value_type = "duration" },
		},
		max_amount = 1,
		icon = "deus_healing",
		rectangular_icon = true,
	},
	deus_ammo_pickup_give_allies_ammo = {
		display_name = "display_name_deus_ammo_pickup_give_allies_ammo",
		advanced_description = "description_deus_ammo_pickup_give_allies_ammo",
		buff_template = {
			buffs = {
				{
					name = "deus_ammo_pickup_give_allies_ammo",
					event = "on_consumable_picked_up",
					buff_func = "ally_gain_ammo_on_pickup",
					pickup_types = {
						ammo = {
							max_range = 10,
							ammo_bonus_fraction = MorrisBuffTweakData.deus_ammo_pickup_give_allies_ammo.percent,
						},
					},
					authority = "server",
				}
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.deus_ammo_pickup_give_allies_ammo.percent, value_type = "percent" },
		},
		max_amount = 1,
		icon = "deus_icon_ammo_pickup_give_allies_ammo",
		rectangular_icon = true,
	},

	deus_target_full_health_damage_mult = {
		display_name = "display_name_deus_target_full_health_damage_mult",
		advanced_description = "description_deus_target_full_health_damage_mult",
		buff_template = {
			buffs = {
				{
					name = "deus_target_full_health_damage_mult",
					event = "on_player_damage_dealt",
					buff_func = "deus_target_full_health_damage_mult",
					authority = "server",
	
					damage_mult = MorrisBuffTweakData.deus_target_full_health_damage_mult.baked_multiplier, 
					valid_attack_types = { light_attack = true, heavy_attack = true }, 
				}
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.deus_target_full_health_damage_mult.visualizer_number, value_type = "percent" },
		},
		max_amount = 1,
		icon = "deus_target_full_health_damage_mult",
		rectangular_icon = true,
	},
	deus_barrel_power = {
		display_name = "display_name_deus_barrel_power",
		advanced_description = "description_deus_barrel_power",
		buff_template = {
			buffs = {
				{
					name = "deus_barrel_power",
					event = "on_damage_dealt",
					buff_func = "deus_damage_source_damage_mult",
	
					valid_damage_sources = {
						explosive_barrel = true,
						explosive_barrel_objective = true,
					},
					damage_mult = MorrisBuffTweakData.deus_barrel_power.multiplier,
				}
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.deus_barrel_power.visualizer_number, value_type = "percent" },
		},
		max_amount = 1,
		icon = "deus_icon_barrel_power",
		rectangular_icon = true,
	},
	deus_revive_regen = {
		display_name = "display_name_deus_revive_regen",
		advanced_description = "description_deus_revive_regen",
		buff_template = {
			buffs = {
				{
					name = "deus_revive_regen",
					event = "on_revived_ally",
					buff_func = "add_buff_on_ally_revived",
					buff_to_add = {"deus_revive_regen_buff"},
					buff_to_add_revived = {"deus_revive_regen_buff"},
					authority = "server",
				}
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.deus_revive_regen_buff.duration, value_type = "duration" },
		},
		max_amount = 1,
		icon = "deus_revive_regen",
		rectangular_icon = true,
	},
	deus_ammo_pickup_heal = {
		display_name = "display_name_deus_ammo_pickup_heal",
		advanced_description = "description_deus_ammo_pickup_heal",
		buff_template = {
			buffs = {
				{
					name = "deus_ammo_pickup_heal",
					event = "on_consumable_picked_up",
					buff_func = "heal_on_pickup",
					sound_event = "hud_player_buff_regen_health",
					pickup_types = {
						ammo = {
							type = "health_regen",
							amount = MorrisBuffTweakData.deus_ammo_pickup_heal.amount,
						},
					},
					authority = "server",
				}
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.deus_ammo_pickup_heal.amount, value_type = "amount" },
		},
		max_amount = 1,
		icon = "deus_icon_ammo_pickup_heal",
		rectangular_icon = true,
	},
	deus_max_health = {
		display_name = "display_name_deus_max_health",
		advanced_description = "description_deus_max_health",
		buff_template = {
			buffs = {
				{
					name = "deus_max_health",
					stat_buff = "max_health",
					multiplier = MorrisBuffTweakData.deus_max_health.multiplier,
				}
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.deus_max_health.multiplier, value_type = "percent" },
		},
		max_amount = 1,
		icon = "deus_max_health",
		rectangular_icon = true,
	},
	deus_health_regeneration = {
		display_name = "display_name_deus_health_regeneration",
		advanced_description = "description_deus_health_regeneration",
		buff_template = {
			buffs = {
				{
					name = "deus_health_regeneration",
					apply_buff_func = "health_regen_start",
					update_func = "health_regen_update",
					time_between_heal = MorrisBuffTweakData.deus_health_regeneration.frequency,
					heal = MorrisBuffTweakData.deus_health_regeneration.amount,
					heal_type = "health_regen",
					authority = "server",
				}
			}
		},
		description_values = {
			{ value =  MorrisBuffTweakData.deus_health_regeneration.amount, value_type = "duration" },
			{ value = MorrisBuffTweakData.deus_health_regeneration.frequency, value_type = "duration" },
		},
		max_amount = 1,
		icon = "deus_icon_health_regeneration",
		rectangular_icon = true,
	},
	deus_large_ammo_pickup_infinite_ammo = {
		display_name = "display_name_deus_large_ammo_pickup_infinite_ammo",
		advanced_description = "description_deus_large_ammo_pickup_infinite_ammo",
		buff_template = {
			buffs = {
				{
					name = "deus_large_ammo_pickup_infinite_ammo",
					event = "on_consumable_picked_up",
					buff_func = "add_buff_on_pickup",
					pickup_names = {
						all_ammo = {"deus_large_ammo_pickup_infinite_ammo_buff"},
						all_ammo_small = {"deus_large_ammo_pickup_infinite_ammo_buff"},
					},
					authority = "client",
				}
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.deus_large_ammo_pickup_infinite_ammo_buff.duration, value_type = "duration" },
		},
		max_amount = 1,
		icon = "deus_offense",
		rectangular_icon = true,
	},
	deus_larger_clip = {
		display_name = "display_name_deus_larger_clip",
		advanced_description = "description_deus_larger_clip",
		buff_template = {
			buffs = {
				{
					name = "deus_larger_clip",
					stat_buff = "clip_size",
					multiplier = MorrisBuffTweakData.deus_larger_clip.multiplier,
				},
				{
					name = "deus_larger_clip_update",
					apply_buff_func = "refresh_ranged_slot_buffs",
					remove_buff_func = "refresh_ranged_slot_buffs",
				}
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.deus_larger_clip.multiplier, value_type = "percent" },
		},
		max_amount = 1,
		icon = "deus_offense",
		rectangular_icon = true,
	},
	deus_timed_block_free_shot = {
		display_name = "display_name_deus_timed_block_free_shot",
		advanced_description = "description_deus_timed_block_free_shot",
		buff_template = {
			buffs = {
				{
					name = "deus_timed_block_free_shot",
					event = "on_timed_block",
					buff_func = "add_buff",
					buff_to_add = "deus_timed_block_free_shot_buff",
				}
			}
		},
		description_values = {
		},
		max_amount = 1,
		icon = "deus_utils",
		rectangular_icon = true,
	},
	deus_more_head_less_body_damage = {
		display_name = "display_name_deus_more_head_less_body_damage",
		advanced_description = "description_deus_more_head_less_body_damage",
		buff_template = {
			buffs = {
				{
					name = "deus_more_head_less_body_damage",
					stat_buff = "headshot_damage",
					multiplier = MorrisBuffTweakData.deus_more_head_less_body_damage.positive_multiplier,
				},
				{
					name = "deus_more_head_less_body_damage_negative",
					stat_buff = "non_headshot_damage",
					multiplier = MorrisBuffTweakData.deus_more_head_less_body_damage.negative_multiplier,
				}
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.deus_more_head_less_body_damage.positive_multiplier, value_type = "percent" },
			{ value = MorrisBuffTweakData.deus_more_head_less_body_damage.negative_multiplier, value_type = "percent" },
		},
		max_amount = 1,
		icon = "deus_more_head_less_body_damage",
		rectangular_icon = true,
	},
	friendly_cooldown_on_ability = {
		display_name = "display_name_friendly_cooldown_on_ability",
		advanced_description = "description_friendly_cooldown_on_ability",
		buff_template = {
			buffs = {
				{
					name = "friendly_cooldown_on_ability",
					event = "on_ability_activated",
					buff_func = "friendly_cooldown_on_ability",
					range = 20,
					value = MorrisBuffTweakData.friendly_cooldown_on_ability.percent,
					authority = "server",
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.friendly_cooldown_on_ability.percent, value_type = "percent" },
		},
		max_amount = 1,
		icon = "friendly_cooldown_on_ability",
		rectangular_icon = true,
	},
	triple_melee_headshot_power = {
		display_name = "display_name_triple_melee_headshot_power",
		advanced_description = "description_triple_melee_headshot_power",
		buff_template = {
			buffs = {
				{
					name = "triple_melee_headshot_power",
					event = "on_hit",
					buff_func = "triple_melee_headshot_power_counter",
					buff_to_add = "triple_melee_headshot_power_boost",
					hits = MorrisBuffTweakData.triple_melee_headshot_power_boost.count,
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.triple_melee_headshot_power_boost.count, value_type = "amount" },
			{ value = MorrisBuffTweakData.triple_melee_headshot_power_boost.multiplier, value_type = "percent" },
			{ value = MorrisBuffTweakData.triple_melee_headshot_power_boost.duration, value_type = "duration" },
		},
		max_amount = 1,
		icon = "triple_melee_headshot_power",
		rectangular_icon = true,
	},
	deus_cooldown_regen = {
		display_name = "display_name_deus_cooldown_regen",
		advanced_description = "description_deus_cooldown_regen",
		buff_template = {
			buffs = {
				{
					name = "deus_cooldown_regen",
					stat_buff = "cooldown_regen",
					multiplier = MorrisBuffTweakData.deus_cooldown_regen.multiplier,
					max_stacks = 10,
				},
			}
		},
		description_values = {
			{ value = 0.1, value_type = "percent" },
		},
		max_amount = 1,
		icon = "deus_icon_cooldown_regen",
		rectangular_icon = true,
	},
	deus_infinite_dodges = {
		display_name = "display_name_deus_infinite_dodges",
		advanced_description = "description_deus_infinite_dodges",
		buff_template = {
			buffs = {
				{
					name = "deus_infinite_dodges",
					perks = { buff_perks.infinite_dodge },
				},
			}
		},
		description_values = {
			exotic = {
			},
		},
		max_amount = 1,
		icon = "deus_infinite_dodges",
		rectangular_icon = true,
	},
	deus_uninterruptable_attacks = {
		display_name = "display_name_deus_uninterruptable_attacks",
		advanced_description = "description_deus_uninterruptable_attacks",
		buff_template = {
			buffs = {
				{
					name = "deus_uninterruptable_attacks",
					perks = { buff_perks.uninterruptible },
				},
			}
		},
		description_values = {
		},
		max_amount = 1,
		icon = "deus_uninterruptable_attacks",
		rectangular_icon = true,
	},
	deus_increased_healing_taken = {
		display_name = "display_name_deus_increased_healing_taken",
		advanced_description = "description_deus_increased_healing_taken",
		buff_template = {
			buffs = {
				{
					name = "deus_more_healing_received",
					stat_buff = "healing_received",
					multiplier = MorrisBuffTweakData.deus_increased_healing_taken.multiplier,
					max_stacks = 10,
					priority_buff = true,
				},
			}
		},
		description_values = {
			{ value =  MorrisBuffTweakData.deus_increased_healing_taken.multiplier, value_type = "percent" },
		},
		max_amount = 1,
		icon = "deus_increased_healing_taken",
		rectangular_icon = true,
	},
	last_player_standing_power_reg = {
		display_name = "display_name_last_player_standing_power_reg",
		advanced_description = "description_last_player_standing_power_reg",
		buff_template = {
			buffs = {
				{
					name = "last_player_standing_power_reg",
					event = "on_ally_knocked_down",
					buff_func = "last_player_standing_knocked_down_check",
					buff_to_add = "last_player_standing_power_reg_boost",
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.last_player_standing_power_reg_boost.multiplier, value_type = "percent" },
			{ value = MorrisBuffTweakData.last_player_standing_power_reg_boost.duration, value_type = "duration" },
		},
		max_amount = 1,
		icon = "last_player_standing_power_reg",
		rectangular_icon = true,
	},
	deus_cooldown_reg_not_hit = {
		display_name = "display_name_deus_cooldown_reg_not_hit",
		advanced_description = "description_deus_cooldown_reg_not_hit",
		buff_template = {
			buffs = {
				{
					name = "cooldown_reg_on_not_hit",
					event = "on_damage_taken",
					buff_func = "deus_cooldown_reg_not_hit_damage_taken",
					apply_buff_func = "deus_cooldown_reg_not_hit_init",
					update_func = "deus_cooldown_reg_not_hit_update",
					buff_to_add = "cooldown_reg_not_hit_buff",
					interval = MorrisBuffTweakData.cooldown_reg_not_hit_buff.frequency,
					authority = "server",
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.cooldown_reg_not_hit_buff.frequency, value_type = "amount" },
			{ value = MorrisBuffTweakData.cooldown_reg_not_hit_buff.multiplier, value_type = "percent" },
			{ value = MorrisBuffTweakData.cooldown_reg_not_hit_buff.max_stacks, value_type = "stacks" },
		},
		max_amount = 1,
		icon = "deus_icon_cooldown_reg_not_hit",
		rectangular_icon = true,
	},
	deus_push_charge = {
		display_name = "display_name_deus_push_charge",
		advanced_description = "description_deus_push_charge",
		buff_template = {
			buffs = {
				{
					name = "deus_push_charge",
					event = "on_push",
					buff_func = "deus_push_charge",
					authority = "client",
					sound_event = "dodge",
	
					lunge_settings = {
						initial_speed = 25,
						falloff_to_speed = 5,
						duration = 0.25,
					},
				},
			}
		},
		description_values = {
		},
		max_amount = 1,
		icon = "deus_push_charge",
		rectangular_icon = true,
	},
	transfer_temp_health_at_full = {
		display_name = "display_name_transfer_temp_health_at_full",
		advanced_description = "description_transfer_temp_health_at_full",
		buff_template = {
			buffs = {
				{
					name = "transfer_temp_health_at_full",
					event = "on_healed",
					buff_func = "transfer_temp_health_at_full",
					authority = "server",
					range = 20,
				},
			}
		},
		description_values = {
		},
		max_amount = 1,
		icon = "transfer_temp_health_at_full",
		rectangular_icon = true,
	},
	deus_standing_still_damage_reduction = {
		display_name = "display_name_deus_standing_still_damage_reduction",
		advanced_description = "description_deus_standing_still_damage_reduction",
		buff_template = {
			buffs = {
				{
					name = "deus_standing_still_damage_reduction",
					update_func = "deus_standing_still_damage_reduction_update",
					buff_to_add = "deus_standing_still_damage_reduction_buff",
					update_frequency = 0.2,
					authority = "server",
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.deus_standing_still_damage_reduction_buff.multiplier, value_type = "percent" },
		},
		max_amount = 1,
		icon = "deus_standing_still_damage_reduction",
		rectangular_icon = true,
	},
	deus_free_potion_use_on_ability = {
		display_name = "display_name_deus_free_potion_use_on_ability",
		advanced_description = "description_deus_free_potion_use_on_ability",
		buff_template = {
			buffs = {
				{
					name = "deus_free_potion_use_on_ability",
					event = "on_ability_cooldown_started",
					buff_func = "apply_held_potion_effect",
					proc_chance = MorrisBuffTweakData.deus_free_potion_use_on_ability.proc_chance,
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.deus_free_potion_use_on_ability.proc_chance, value_type = "percent" },
		},
		max_amount = 1,
		icon = "deus_icon_free_potion_use_on_ability",
		rectangular_icon = true,
	},
	deus_block_procs_parry = {
		display_name = "display_name_deus_block_procs_parry",
		advanced_description = "description_deus_block_procs_parry",
		buff_template = {
			buffs = {
				{
					name = "deus_block_procs_parry",
					event = "on_block",
					buff_func = "block_procs_parry",
				},
			}
		},
		description_values = {
		},
		max_amount = 1,
		icon = "deus_icon_block_procs_parry",
		rectangular_icon = true,
	},
	melee_killing_spree_speed = {
		display_name = "display_name_melee_killing_spree_speed",
		advanced_description = "description_melee_killing_spree_speed",
		buff_template = {
			buffs = {
				{
					name = "melee_killing_spree_speed",
					event = "on_kill",
					buff_func = "melee_killing_spree_speed_counter",
					update_func = "melee_killing_spree_speed_counter_update",
					buff_to_add = "melee_killing_spree_speed_boost",
					authority = "client",
					kills = MorrisBuffTweakData.melee_killing_spree_speed_boost.kill_amount,
					time = MorrisBuffTweakData.melee_killing_spree_speed_boost.kill_window,
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.melee_killing_spree_speed_boost.kill_amount, value_type = "amount" },
			{ value = MorrisBuffTweakData.melee_killing_spree_speed_boost.multiplier, value_type = "percent" },
			{ value = MorrisBuffTweakData.melee_killing_spree_speed_boost.duration, value_type = "amount" },
		},
		max_amount = 1,
		icon = "melee_killing_spree_speed",
		rectangular_icon = true,
	},
	boon_skulls_01 = {
		display_name = "display_name_boon_skulls_01",
		advanced_description = "description_boon_skulls_01",
		buff_template = {
			buffs = {
				{
					name = "boon_skulls_01",
					event = "on_melee_hit",
					buff_func = "boon_skulls_01_on_hit",
					buff_to_add = "boon_skulls_01_stack",
					authority = "client",
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.boon_skulls_01_data.attack_speed_per_stack, value_type = "percent" },
			{ value = MorrisBuffTweakData.boon_skulls_01_data.max_stacks },
			{ value = MorrisBuffTweakData.boon_skulls_01_data.max_stacks },
			{ value = MorrisBuffTweakData.boon_skulls_01_data.attack_speed_on_proc, value_type = "percent" },
			{ value = MorrisBuffTweakData.boon_skulls_01_data.duration },
		},
		max_amount = 1,
		icon = "boon_skulls_01",
		rectangular_icon = true,
	},
	boon_skulls_02 = {
		display_name = "display_name_boon_skulls_02",
		advanced_description = "description_boon_skulls_02",
		buff_template = {
			buffs = {
				{
					name = "boon_skulls_02",
					event = "on_kill",
					buff_func = "boon_skulls_02_on_kill",
					buff_to_add = "boon_skulls_02_stack",
					authority = "client",
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.boon_skulls_02_data.power_per_stack, value_type = "percent" },
			{ value = MorrisBuffTweakData.boon_skulls_02_data.max_stacks },
			{ value = MorrisBuffTweakData.boon_skulls_02_data.power_on_proc, value_type = "percent" },
			{ value = MorrisBuffTweakData.boon_skulls_02_data.duration },
		},
		max_amount = 1,
		icon = "boon_skulls_02",
		rectangular_icon = true,
	},
	boon_skulls_03 = {
		display_name = "display_name_boon_skulls_03",
		advanced_description = "description_boon_skulls_03",
		buff_template = {
			buffs = {
				{
					name = "boon_skulls_03",
					event = "on_timed_block",
					buff_func = "boon_skulls_03_on_parry",
					authority = "client",
					explosion_template_name = "boon_skulls_03",
					cooldown_buff_name = "boon_skulls_03_cooldown",
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.boon_skulls_03_data.cooldown, },
		},
		max_amount = 1,
		icon = "boon_skulls_03",
		rectangular_icon = true,
	},
	boon_skulls_04 = {
		display_name = "display_name_boon_skulls_04",
		advanced_description = "description_boon_skulls_04",
		buff_template = {
			buffs = {
				{
					name = "boon_skulls_04",
					event = "on_melee_hit",
					buff_func = "boon_skulls_04_on_hit",
					buff_to_add = "boon_skulls_04_regen",
					authority = "client",
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.boon_skulls_04_data.thp_on_hit },
			{ value = MorrisBuffTweakData.boon_skulls_04_data.total_thp_to_consume },
			{ value = MorrisBuffTweakData.boon_skulls_04_data.thp_per_second },
			{ value = MorrisBuffTweakData.boon_skulls_04_data.proc_cooldown_regen, value_type = "percent" },
			{ value = MorrisBuffTweakData.boon_skulls_04_data.proc_duration },
		},
		max_amount = 1,
		icon = "boon_skulls_04",
		rectangular_icon = true,
	},
	boon_skulls_05 = {
		display_name = "display_name_boon_skulls_05",
		advanced_description = "description_boon_skulls_05",
		buff_template = {
			buffs = {
				{
					name = "boon_skulls_05",
					event = "on_melee_hit",
					buff_func = "boon_skulls_05_on_hit",
					buff_to_add = "boon_skulls_05_stack",
					authority = "client",
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.boon_skulls_05_data.power_per_stack, value_type = "percent" },
			{ value = MorrisBuffTweakData.boon_skulls_05_data.duration },
			{ value = MorrisBuffTweakData.boon_skulls_05_data.max_stacks },
			{ value = MorrisBuffTweakData.boon_skulls_05_data.power_on_proc, value_type = "percent" },
			{ value = MorrisBuffTweakData.boon_skulls_05_data.duration },
		},
		max_amount = 1,
		icon = "boon_skulls_05",
		rectangular_icon = true,
	},
	
	boon_skulls_set_bonus_01 = {
		display_name = "display_name_boon_skulls_set_bonus_01",
		advanced_description = "description_boon_skulls_set_bonus_01",
		buff_template = {
			buffs = {
				{
					name = "boon_skulls_set_bonus_01",
					max_stacks = 1,
					
					
					
					
					
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.boon_skulls_set_bonus_01.effect_amplify_amount, value_type = "percent" },
			{ value = MorrisBuffTweakData.boon_skulls_set_bonus_01.duration_amplify_amount, value_type = "percent" },
		},
		max_amount = 1,
		icon = "boon_skulls_set_bonus_01",
		rectangular_icon = true,
	},
	boon_skulls_06 = {
		display_name = "display_name_boon_skulls_06",
		advanced_description = "description_boon_skulls_06",
		buff_template = {
			buffs = {
				{
					name = "boon_skulls_06",
					stat_buff = "power_level",
					multiplier = function(unit, buff_extension)
						local num_stacks = buff_extension:num_buff_stacks("skulls_2023_buff")
						local multiplier = MorrisBuffTweakData.boon_skulls_06_data.power_per_stack * num_stacks
						
						local has_full_set = buff_extension:num_buff_stacks("power_up_boon_skulls_set_bonus_02_event") > 0
						if has_full_set then
							multiplier = multiplier * (1+MorrisBuffTweakData.boon_skulls_set_bonus_02.effect_amplify_amount)
						end

						return multiplier
					end,
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.boon_skulls_06_data.power_per_stack, value_type = "percent" },
		},
		max_amount = 1,
		icon = "boon_skulls_06",
		rectangular_icon = true,
	},
	boon_skulls_07 = {
		display_name = "display_name_boon_skulls_07",
		advanced_description = "description_boon_skulls_07",
		buff_template = {
			buffs = {
				{
					name = "boon_skulls_07",
					event = "on_mutator_skull_picked_up",
					buff_func = "boon_skulls_07_on_skull_picked_up",
				}
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.boon_skulls_07.coins_to_gain },
		},
		max_amount = 1,
		icon = "boon_skulls_07",
		rectangular_icon = true,
	},
	boon_skulls_08 = {
		display_name = "display_name_boon_skulls_08",
		advanced_description = "description_boon_skulls_08",
		buff_template = {
			buffs = {
				{
					name = "boon_skulls_08",
					event = "on_mutator_skull_picked_up",
					buff_func = "boon_skulls_08_on_skull_picked_up",
					authority = "client",
				}
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.boon_skulls_08.cooldown_to_reduce, value_type = "percent" },
		},
		max_amount = 1,
		icon = "boon_skulls_08",
		rectangular_icon = true,
	},
	boon_skulls_set_bonus_02 = {
		display_name = "display_name_boon_skulls_set_bonus_02",
		advanced_description = "description_boon_skulls_set_bonus_02",
		buff_template = {
			buffs = {
				{
					name = "boon_skulls_set_bonus_02",
					max_stacks = 1,
				
				
				
				
				
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.boon_skulls_set_bonus_02.effect_amplify_amount, value_type = "percent" },
			{ value = MorrisBuffTweakData.boon_skulls_set_bonus_02.duration_amplify_amount, value_type = "percent" },
		},
		max_amount = 1,
		icon = "boon_skulls_set_bonus_02",
		rectangular_icon = true,
	},
	
	talent_1_1 = {
		talent = true,
		rectangular_icon = true,
		talent_tier = 1,
		talent_index = 1,
		max_amount = 1,
	},
	talent_1_2 = {
		talent = true,
		rectangular_icon = true,
		talent_tier = 1,
		talent_index = 2,
		max_amount = 1
	},
	talent_1_3 = {
		talent = true,
		rectangular_icon = true,
		talent_tier = 1,
		talent_index = 3,
		max_amount = 1
	},
	talent_2_1 = {
		talent = true,
		rectangular_icon = true,
		talent_tier = 2,
		talent_index = 1,
		max_amount = 1
	},
	talent_2_2 = {
		talent = true,
		rectangular_icon = true,
		talent_tier = 2,
		talent_index = 2,
		max_amount = 1
	},
	talent_2_3 = {
		talent = true,
		rectangular_icon = true,
		talent_tier = 2,
		talent_index = 3,
		max_amount = 1
	},
	talent_3_1 = {
		talent = true,
		rectangular_icon = true,
		talent_tier = 3,
		talent_index = 1,
		max_amount = 1
	},
	talent_3_2 = {
		talent = true,
		rectangular_icon = true,
		talent_tier = 3,
		talent_index = 2,
		max_amount = 1
	},
	talent_3_3 = {
		talent = true,
		rectangular_icon = true,
		talent_tier = 3,
		talent_index = 3,
		max_amount = 1
	},
	talent_4_1 = {
		talent = true,
		rectangular_icon = true,
		talent_tier = 4,
		talent_index = 1,
		max_amount = 1
	},
	talent_4_2 = {
		talent = true,
		rectangular_icon = true,
		talent_tier = 4,
		talent_index = 2,
		max_amount = 1
	},
	talent_4_3 = {
		talent = true,
		rectangular_icon = true,
		talent_tier = 4,
		talent_index = 3,
		max_amount = 1
	},
	talent_5_1 = {
		talent = true,
		rectangular_icon = true,
		talent_tier = 5,
		talent_index = 1,
		max_amount = 1
	},
	talent_5_2 = {
		talent = true,
		rectangular_icon = true,
		talent_tier = 5,
		talent_index = 2,
		max_amount = 1
	},
	talent_5_3 = {
		talent = true,
		rectangular_icon = true,
		talent_tier = 5,
		talent_index = 3,
		max_amount = 1
	},
	talent_6_1 = {
		talent = true,
		rectangular_icon = true,
		talent_tier = 6,
		talent_index = 1,
		max_amount = 1,
	},
	talent_6_2 = {
		talent = true,
		rectangular_icon = true,
		talent_tier = 6,
		talent_index = 2,
		max_amount = 1,
	},
	talent_6_3 = {
		talent = true,
		rectangular_icon = true,
		talent_tier = 6,
		talent_index = 3,
		max_amount = 1
	},
	deus_power_up_quest_granted_test_01 = {
		display_name = "display_name_deus_power_up_quest_granted_test_01",
		advanced_description = "description_deus_power_up_quest_granted_test_01",
		buff_template = {
			buffs = {
				{
					name = "deus_power_up_quest_granted_test_01",
					event = "on_kill",
					buff_func = "spawn_orb",
					orb_settings = {
						orb_name = "test_orb_01"
					}
				},
			}
		},
		description_values = {
		},
		max_amount = 1,
		icon = "melee_killing_spree_speed",
		rectangular_icon = true,
	},
	melee_wave = {
		display_name = "display_name_melee_wave",
		advanced_description = "description_melee_wave",
		buff_template = {
			create_parent_buff_shared_table = true,
			buffs = {
				{
					name = "melee_wave",
					event = "on_ability_activated",
					buff_func = "add_melee_wave_stacks",
					buff_to_add = "melee_wave_buff",
					stacks_to_add = MorrisBuffTweakData.melee_wave.stacks_to_add,
				},
				{
					name = "melee_wave_on_hit",
					event = "on_hit",
					buff_func = "melee_wave_effect",
					explosion_template = "melee_wave",
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.melee_wave.stacks_to_add, value_type = "amount" },
		},
		max_amount = 1,
		icon = "deus_icon_melee_wave",
		rectangular_icon = true,
	},
	money_magnet = {
		display_name = "display_name_money_magnet",
		advanced_description = "description_money_magnet",
		buff_template = {
			buffs = {
				{
					name = "money_magnet",
					apply_buff_func = "money_magnet_start",
					update_func = "money_magnet_update",
					magnet_distance = MorrisBuffTweakData.money_magnet.magnet_distance,
					update_every = 1,
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.money_magnet.magnet_distance, value_type = "amount" },
		},
		max_amount = 1,
		icon = "deus_icon_money_magnet",
		rectangular_icon = true,
	},
	skill_by_block = {
		display_name = "display_name_skill_by_block",
		advanced_description = "description_skill_by_block",
		buff_template = {
			buffs = {
				{
					name = "skill_by_block",
					event = "on_block",
					buff_func = "reduce_activated_ability_cooldown_on_block",
				},
			}
		},
		description_values = {
		},
		max_amount = 1,
		icon = "deus_icon_skill_by_block",
		rectangular_icon = true,
	},
	speed_over_stamina = {
		display_name = "display_name_speed_over_stamina",
		advanced_description = "description_speed_over_stamina",
		buff_template = {
			buffs = {
				{
					name = "speed_over_stamina",
					event = "on_block_broken",
					buff_func = "add_buff",
					buff_to_add = "speed_over_stamina_buff",
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.speed_over_stamina_buff.multiplier, value_type = "percent" },
			{ value = MorrisBuffTweakData.speed_over_stamina_buff.duration, value_type = "amount" },
		},
		max_amount = 1,
		icon = "deus_icon_speed_over_stamina",
		rectangular_icon = true,
	},
	missing_health_power_up = {
		display_name = "display_name_missing_health_power_up",
		advanced_description = "description_missing_health_power_up",
		buff_template = {
			buffs = {
				{
					name = "missing_health_power_up",
					buff_to_add = "missing_health_power_up_buff",
					chunk_size = MorrisBuffTweakData.missing_health_power_up_buff.chunk_size,
					max_stacks = MorrisBuffTweakData.missing_health_power_up_buff.max_stacks,
					update_func = "activate_buff_stacks_based_on_health_chunks",
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.missing_health_power_up_buff.multiplier, value_type = "percent" },
			{ value = MorrisBuffTweakData.missing_health_power_up_buff.chunk_size, value_type = "amount" },
			{ value = MorrisBuffTweakData.missing_health_power_up_buff.max_stacks, value_type = "amount" },
		},
		max_amount = 1,
		icon = "deus_icon_missing_health_power_up",
		rectangular_icon = true,
	},
	detect_weakness = {
		display_name = "display_name_detect_weakness",
		advanced_description = "description_detect_weakness",
		buff_template = {
			buffs = {
				{
					name = "detect_weakness",
					apply_buff_func = "apply_generic_aoe",
					update_func = "update_generic_aoe",
					remove_buff_func = "remove_generic_aoe",
					range_check = {
						update_rate = 0.5,
						radius = 10,
						only_ai = true,
						randomize_result = true,
						unit_entered_range_func = "detect_weakness_unit_entered_range",
						unit_left_range_func = "detect_weakness_unit_left_range",
					},
					mark_buff = "detect_weakness_marked_enemy",
					mark_cooldown = 20,
					markable_enemies = {
						skaven_slave = true,
						skaven_clan_rat = true,
						skaven_clan_rat_with_shield = true,
						skaven_plague_monk = true,
						skaven_storm_vermin = true,
						skaven_storm_vermin_commander = true,
						skaven_storm_vermin_champion = true,
						skaven_storm_vermin_with_shield = true,
			
						
						chaos_fanatic = true,
						chaos_marauder = true,
						chaos_marauder_with_shield = true,
						chaos_berzerker = true,
						chaos_raider = true,
						chaos_warrior = true,
			
						
						beastmen_ungor = true,
						beastmen_gor = true,
						beastmen_bestigor = true,
					}
				},
				{
					name = "detect_weakness_on_kill",
					event = "on_kill",
					buff_func = "detect_weakness_on_kill",
					mark_buff = "detect_weakness_marked_enemy",
					kill_buff = "detect_weakness_buff",
				}
			},
		},
		description_values = {
			{ value = MorrisBuffTweakData.detect_weakness_buff.multiplier, value_type = "percent" },
			{ value = MorrisBuffTweakData.detect_weakness_buff.duration, value_type = "amount" },
		},
		max_amount = 1,
		icon = "deus_icon_kill_the_marked",
		rectangular_icon = true,
	},
	squats = {
		display_name = "display_name_squats",
		advanced_description = "description_squats",
		buff_template = {
			buffs = {
				{
					name = "squats",
					event = "on_crouch",
					build_up_buff = "squats_build_up_buff",
					actual_buff = "squats_buff",
					buff_to_add = "squats_buff",
					buff_func = "squats_add_buff",
					stack_count_to_trigger_actual_buff = MorrisBuffTweakData.squats_build_up_buff.max_stacks
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.squats_buff.multiplier, value_type = "percent" },
			{ value = MorrisBuffTweakData.squats_buff.duration, value_type = "amount" },
			{ value = MorrisBuffTweakData.squats_buff.max_stacks, value_type = "amount" },
		},
		max_amount = 1,
		icon = "deus_icon_squats",
		rectangular_icon = true,
	},
	pyrotechnical_echo = {
		display_name = "display_name_pyrotechnical_echo",
		advanced_description = "description_pyrotechnical_echo",
		buff_template = {
			buffs = {
				{
					name = "pyrotechnical_echo",
					event = "on_grenade_exploded",
					buff_func = "pyrotechnical_echo_on_grenade_exploded",
					update_func = "pyrotechnical_echo_update",
					explosion_delay = 1
				},
			}
		},
		description_values = {
		},
		max_amount = 1,
		icon = "deus_icon_pyrotechnical_echo",
		rectangular_icon = true,
	},
	blazing_revenge = {
		display_name = "display_name_blazing_revenge",
		advanced_description = "description_blazing_revenge",
		buff_template = {
			create_parent_buff_shared_table = true,
			buffs = {
				{
					name = "blazing_revenge_on_knocked_down",
					event = "on_knocked_down",
					buff_func = "blazing_revenge_on_knocked_down",
					remove_buff_func = "blazing_revenge_clear_aoe",
					explosion_template = "blazing_revenge",
					radius = 2,
					sound_start_event = "boon_blazing_revenge_start",
					sound_end_event = "boon_blazing_revenge_end",
				},
				{
					name = "blazing_revenge_on_revived",
					event = "on_revived",
					buff_func = "blazing_revenge_clear_aoe",
					sound_end_event = "boon_blazing_revenge_end",
				},
				{
					name = "blazing_revenge_on_death",
					event = "on_death",
					buff_func = "blazing_revenge_clear_aoe",
					sound_end_event = "boon_blazing_revenge_end",
				},
			}
		},
		description_values = {
		},
		max_amount = 1,
		icon = "deus_icon_blazing_revenge",
		rectangular_icon = true,
	},
	cluster_barrel = {
		display_name = "display_name_cluster_barrel",
		advanced_description = "description_cluster_barrel",
		buff_template = {
			buffs = {
				{
					name = "cluster_barrel",
					event = "on_barrel_exploded",
					buff_func = "cluster_barrel_on_barrel_exploded",
					fuse_time = 3,
					explode_time = 2,
					random_explosion_delay = 0.8,
					max_horizontal_velocity = 4.0,
					vertical_velocity = 7.0,
					barrel_count = 4,
					item_name = "tiny_explosive_barrel",
				},
			}
		},
		description_values = {
		},
		max_amount = 1,
		icon = "deus_icon_cluster_barrel",
		rectangular_icon = true,
	},
	wolfpack = {
		display_name = "display_name_wolfpack",
		advanced_description = "description_wolfpack",
		buff_template = {
			buffs = {
				{
					name = "wolfpack",
					apply_buff_func = "wolfpack_apply",
					update_func = "wolfpack_update",
					remove_buff_func = "wolfpack_remove",
					buff_to_add = "wolfpack_buff",
					range_check = {
						update_rate = 3,
						radius = 20,
						only_players = true,
						unit_entered_range_func = "wolfpack_entered_range",
						unit_left_range_func = "wolfpack_left_range",
					},
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.wolfpack_buff.multiplier, value_type = "percent" },
		},
		max_amount = 1,
		icon = "deus_icon_wolfpack",
		rectangular_icon = true,
	},
	comradery = {
		display_name = "display_name_comradery",
		advanced_description = "description_comradery",
		buff_template = {
			buffs = {
				{
					name = "comradery",
					apply_buff_func = "comradery_apply",
					update_func = "comradery_update",
					remove_buff_func = "comradery_remove",
					buff_to_add = "comradery_buff",
					range_check = {
						update_rate = 3,
						radius = 10,
						only_players = true,
						unit_entered_range_func = "comradery_entered_range",
						unit_left_range_func = "comradery_left_range",
					},
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.comradery_buff.multiplier, value_type = "percent" },
		},
		max_amount = 1,
		icon = "deus_icon_comradery",
		rectangular_icon = true,
	},
	invigorating_strike = {
		display_name = "display_name_invigorating_strike",
		advanced_description = "description_invigorating_strike",
		buff_template = {
			create_parent_buff_shared_table = true,
			buffs = {
				{
					name = "invigorating_strike",
					event = "on_damage_dealt",
					buff_func = "invigorating_strike_on_damage_dealt",
					cooldown_buff = "invigorating_strike_cooldown",
					damage_to_heal_conversion_multiplier = 0.4
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.invigorating_strike_cooldown.duration, value_type = "amount" },
		},
		max_amount = 1,
		icon = "deus_icon_invigorating_strike",
		rectangular_icon = true,
	},
	staggering_force = {
		display_name = "display_name_staggering_force",
		advanced_description = "description_staggering_force",
		buff_template = {
			buffs = {
				{
					name = "staggering_force",
					event = "on_stagger",
					buff_func = "staggering_force_on_stagger",
					enemy_count = MorrisBuffTweakData.staggering_force.enemy_count,
					buff_to_add = "staggering_force_buff",
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.staggering_force.enemy_count, value_type = "amount" },
			{ value = MorrisBuffTweakData.staggering_force_buff.multiplier, value_type = "percent" },
			{ value = MorrisBuffTweakData.staggering_force_buff.duration, value_type = "amount" },
		},
		max_amount = 1,
		icon = "deus_icon_staggering_force",
		rectangular_icon = true,
	},
	thorn_skin = {
		display_name = "display_name_thorn_skin",
		advanced_description = "description_thorn_skin",
		buff_template = {
			buffs = {
				{
					name = "thorn_skin",
					event = "on_damage_taken",
					buff_func = "thorn_skin_effect",
					explosion_template = "thorn_skin",
				},
			}
		},
		description_values = {
		},
		max_amount = 1,
		icon = "deus_icon_thorn_skin",
		rectangular_icon = true,
	},
	pyrrhic_strength = {
		display_name = "display_name_pyrrhic_strength",
		advanced_description = "description_pyrrhic_strength",
		buff_template = {
			buffs = {
				{
					name = "pyrrhic_strength_power",
					stat_buff = "power_level",
					multiplier = MorrisBuffTweakData.pyrrhic_strength_power.multiplier,
				},
				{
					name = "pyrrhic_strength_health",
					stat_buff = "health_curse",
					bonus = MorrisBuffTweakData.pyrrhic_strength_health.bonus,
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.pyrrhic_strength_power.multiplier, value_type = "percent" },
			{ value = MorrisBuffTweakData.pyrrhic_strength_health.bonus, value_type = "percent" },
		},
		max_amount = 1,
		icon = "deus_icon_pyrrhic_strength",
		rectangular_icon = true,
	},
	tenacious = {
		display_name = "display_name_tenacious",
		advanced_description = "description_tenacious",
		buff_template = {
			buffs = {
				{
					name = "tenacious",
					tick = 1.0,
					health_per_tick = MorrisBuffTweakData.tenacious.health_per_tick,
					health_threshold = MorrisBuffTweakData.tenacious.health_threshold,
					update_func = "tenacious_update",
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.tenacious.health_per_tick, value_type = "amount" },
			{ value = MorrisBuffTweakData.tenacious.health_threshold, value_type = "percent" },
		},
		max_amount = 1,
		icon = "deus_icon_tenacious",
		rectangular_icon = true,
	},
	lucky = {
		display_name = "display_name_lucky",
		advanced_description = "description_lucky",
		buff_template = {
			create_parent_buff_shared_table = true,
			buffs = {
				{
					name = "lucky_on_non_crit",
					event = "on_non_critical_action",
					buff_func = "lucky_on_non_crit",
					buff_to_add = "lucky_buff",
				},
				{
					name = "lucky_on_crit",
					event = "on_critical_action",
					buff_func = "lucky_on_crit",
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.lucky_buff.bonus, value_type = "percent" },
		},
		max_amount = 1,
		icon = "deus_icon_lucky",
		rectangular_icon = true,
	},
	hidden_escape = {
		display_name = "display_name_hidden_escape",
		advanced_description = "description_hidden_escape",
		buff_template = {
			create_parent_buff_shared_table = true,
			buffs = {
				{
					name = "hidden_escape",
					event = "on_damage_taken",
					buff_func = "hidden_escape_on_damage_taken",
					buff_to_add = "hidden_escape_buff",
					cooldown_buff = "hidden_escape_cooldown_buff",
					invisibility_cooldown = 60,
					invalid_damage_sources = {
						ground_impact = true,
						overcharge = true,
						temporary_health_degen = true,
						life_drain = true,
						life_tap = true,
					}
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.hidden_escape_cooldown_buff.duration, value_type = "amount" },
			{ value = MorrisBuffTweakData.hidden_escape_buff.duration, value_type = "amount" },
		},
		max_amount = 1,
		icon = "deus_icon_hidden_escape",
		rectangular_icon = true,
	},
	curative_empowerment = {
		display_name = "display_name_curative_empowerment",
		advanced_description = "description_curative_empowerment",
		buff_template = {
			buffs = {
				{
					name = "curative_empowerment",
					event = "on_healed_ally",
					buff_func = "curative_empowerment_on_healed_ally",
					heal_type = "bandage",
					buff_to_add = "curative_empowerment_buff",
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.curative_empowerment_buff.multiplier, value_type = "percent" },
			{ value = MorrisBuffTweakData.curative_empowerment_buff.duration },
		},
		max_amount = 1,
		icon = "deus_icon_curative_empowerment",
		rectangular_icon = true,
	},
	pent_up_anger = {
		display_name = "display_name_pent_up_anger",
		advanced_description = "description_pent_up_anger",
		buff_template = {
			buffs = {
				{
					name = "pent_up_anger",
					event = "on_block",
					buff_func = "pent_up_anger_on_block",
					buff_to_add = "pent_up_anger_buff",
					crit_buff = "pent_up_anger_guaranteed_crit_buff",
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.pent_up_anger_buff.max_stacks, value_type = "amount" },
		},
		max_amount = 1,
		icon = "deus_icon_pent_up_anger",
		rectangular_icon = true,
	},
	surprise_strike = {
		display_name = "display_name_surprise_strike",
		advanced_description = "description_surprise_strike",
		buff_template = {
			buffs = {
				{
					name = "surprise_strike",
					event = "on_visible",
					buff_func = "surprise_strike_add_buff",
					buff_to_add = "surprise_strike_guaranteed_crit_buff",
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.surprise_strike_guaranteed_crit_buff.duration, value_type = "amount" },
		},
		max_amount = 1,
		icon = "deus_icon_surprise_strike",
		rectangular_icon = true,
	},
	bad_breath = {
		display_name = "display_name_bad_breath",
		advanced_description = "description_bad_breath",
		buff_template = {
			buffs = {
				{
					name = "bad_breath",
					update_func = "update_bad_breath",
					event = "on_player_disabled",
					buff_func = "start_bad_breath_timer",
					cooldown_buff = "bad_breath_cooldown_buff",
					rescue_delay = 0.5,
					rescuable_disable_types = {
						corruptor_grab = true,
						pack_master_grab = true,
						assassin_pounced = true,
					},
					explosion_template = "bad_breath",
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.bad_breath_cooldown_buff.duration, value_type = "amount" },
		},
		max_amount = 1,
		icon = "deus_icon_bad_breath",
		rectangular_icon = true,
	},
	boulder_bro = {
		display_name = "display_name_boulder_bro",
		advanced_description = "description_boulder_bro",
		buff_template = {
			buffs = {
				{
					name = "boulder_bro",
					apply_buff_func = "boulder_bro_add_buff",
					buff_to_add = "boulder_bro_buff"
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.boulder_bro_cooldown_buff.duration, value_type = "amount" },
		},
		max_amount = 1,
		icon = "deus_icon_boulder_bro",
		rectangular_icon = true,
	},
	static_blade = {
		display_name = "display_name_static_blade",
		advanced_description = "description_static_blade",
		buff_template = {
			buffs = {
				{
					name = "static_blade",
					event = "on_timed_block",
					buff_func = "static_blade_on_timed_block",
					cooldown_buff = "static_blade_cooldown_buff",
					fx = "fx/cw_chain_lightning",
					sound_event = "boon_static_blade",
					damage_profile_name = "static_blade",
					explosion_template = "static_blade",
					damage_source = "buff",
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.static_blade_cooldown_buff.duration, value_type = "amount" },
		},
		max_amount = 1,
		icon = "deus_icon_static_blade",
		rectangular_icon = true,
	},
	boon_bomb_heavy_01 = {
		display_name = "display_name_boon_bomb_heavy_01",
		advanced_description = "description_boon_bomb_heavy_01",
		buff_template = {
			buffs = {
				{
					name = "boon_bomb_heavy_01",
					stat_buff = "grenade_throw_range",
					multiplier = -0.5,
				},
				{
					name = "boon_bomb_heavy_01_radius",
					stat_buff = "explosion_radius",
					multiplier = 1,
				},
				{
					name = "boon_bomb_heavy_01_damage",
					stat_buff = "explosion_damage",
					multiplier = 1,
				},
			}
		},
		description_values = {
			{ value = math.abs(MorrisBuffTweakData.boon_bomb_heavy_01_data.throw_range), value_type = "percent" },
			{ value = MorrisBuffTweakData.boon_bomb_heavy_01_data.radius, value_type = "percent" },
		},
		max_amount = 1,
		icon = "deus_icon_boon_bomb_heavy_01",
		rectangular_icon = true,
	},

	
	
	
	
	
	
	
	
	
	
	
	
	

	

	boonset_drone_part1 = {
		display_name = "display_name_boonset_drone_part1",
		advanced_description = "description_boonset_drone_part1",
		buff_template = {
			buffs = {
				{
					name = "boonset_drone_part1",
					event = "on_damage_dealt",
					buff_func = "spawn_drones_proc_headshot",
					authority = "server",
					num_drones = MorrisBuffTweakData.boonset_drone_part1_data.num_drones,
					radius = MorrisBuffTweakData.boonset_drone_part1_data.radius,
					damage_profile_name = "deus_damage_drone",
				}
			}
		},
		description_values = {
			{value = MorrisBuffTweakData.boonset_drone_part1_data.num_drones},
		},
		max_amount = 1,
		icon = "deus_icon_drone_part1",
		rectangular_icon = true,
	},

	boonset_drone_part2 = {
		display_name = "display_name_boonset_drone_part2",
		advanced_description = "description_boonset_drone_part2",
		buff_template = {
			buffs = {
				{
					name = "boonset_drone_part2",
					event = "on_timed_block",
					buff_func = "spawn_drones_proc",
					authority = "client",
					num_drones = MorrisBuffTweakData.boonset_drone_part2_data.num_drones,
					radius = MorrisBuffTweakData.boonset_drone_part2_data.radius,
					damage_profile_name = "deus_damage_drone",
				}
			}
		},
		description_values = {
			{value = MorrisBuffTweakData.boonset_drone_part2_data.num_drones},
		},
		max_amount = 1,
		icon = "deus_icon_drone_part2",
		rectangular_icon = true,
	},

	boonset_drone_part3 = {
		display_name = "display_name_boonset_drone_part3",
		advanced_description = "description_boonset_drone_part3",
		buff_template = {
			buffs = {
				{
					name = "boonset_drone_part3",
					event = "on_critical_hit",
					buff_func = "spawn_drones_proc",
					authority = "server",
					num_drones = MorrisBuffTweakData.boonset_drone_part3_data.num_drones,
					radius = MorrisBuffTweakData.boonset_drone_part3_data.radius,
					damage_profile_name = "deus_damage_drone",
				}
			}
		},
		description_values = {
			{value = MorrisBuffTweakData.boonset_drone_part3_data.num_drones},
		},
		max_amount = 1,
		icon = "deus_icon_drone_part3",
		rectangular_icon = true,
	},

	boonset_drone_part4 = {
		display_name = "display_name_boonset_drone_part4",
		advanced_description = "description_boonset_drone_part4",
		buff_template = {
			buffs = {
				{
					name = "boonset_drone_part4",
					stat_buff = "increased_drone_count",
					bonus = MorrisBuffTweakData.boonset_drone_part4_data.num_extra_drones
				}
			}
		},
		description_values = {
			{value = MorrisBuffTweakData.boonset_drone_part4_data.num_extra_drones},
		},
		max_amount = 1,
		icon = "deus_icon_drone_part4",
		rectangular_icon = true,
	},

	boonset_crit_set_bonus = {
		display_name = "display_name_boonset_crit_set_bonus",
		advanced_description = "description_boonset_crit_set_bonus",
		buff_template = {
			buffs = {
				{
					name = "boonset_crit_set_bonus",
					stat_buff = "critical_strike_chance_heavy",
					bonus = 1,
				}
			}
		},
		max_amount = 1,
		icon = "deus_icon_crit_set_bonus",
		rectangular_icon = true,
	},

	boon_supportbomb_healing_01 = {
		display_name = "display_name_boon_supportbomb_healing_01",
		advanced_description = "description_boon_supportbomb_healing_01",
		buff_template = {
			buffs = {
				{
					name = "boon_supportbomb_healing_01",
					event = "on_grenade_exploded",
					buff_func = "grenade_explode_buff_area",
					buff_to_add = "boon_supportbomb_healing_01_zone",
					perks = { buff_perks.no_explosion_friendly_fire },
				}
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.boon_supportbomb_shared_data.duration },
			{ value = MorrisBuffTweakData.boon_supportbomb_healing_01_data.heal_amount },
		},
		max_amount = 1,
		icon = "deus_icon_supportbomb_healing_01",
		rectangular_icon = true,
	},

	boon_supportbomb_strenght_01 = {
		display_name = "display_name_boon_supportbomb_strenght_01",
		advanced_description = "description_boon_supportbomb_strenght_01",
		buff_template = {
			buffs = {
				{
					name = "boon_supportbomb_strenght_01",
					event = "on_grenade_exploded",
					buff_func = "grenade_explode_buff_area",
					buff_to_add = "boon_supportbomb_strenght_01_zone",
					perks = { buff_perks.no_explosion_friendly_fire },
				}
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.boon_supportbomb_shared_data.duration },
			{ value = MorrisBuffTweakData.boon_supportbomb_strenght_01_data.multiplier, value_type = "percent" },
		},
		max_amount = 1,
		icon = "deus_icon_supportbomb_strenght_01",
		rectangular_icon = true,
	},

	boon_supportbomb_speed_01 = {
		display_name = "display_name_boon_supportbomb_speed_01",
		advanced_description = "description_boon_supportbomb_speed_01",
		buff_template = {
			buffs = {
				{
					name = "boon_supportbomb_speed_01",
					event = "on_grenade_exploded",
					buff_func = "grenade_explode_buff_area",
					buff_to_add = "boon_supportbomb_speed_01_zone",
					perks = { buff_perks.no_explosion_friendly_fire },
				}
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.boon_supportbomb_shared_data.duration },
			{ value = MorrisBuffTweakData.boon_supportbomb_speed_01_data.multiplier, value_type = "percent" },
		},
		max_amount = 1,
		icon = "deus_icon_supportbomb_speed_01",
		rectangular_icon = true,
	},

	boon_supportbomb_concentration_01 = {
		display_name = "display_name_boon_supportbomb_concentration_01",
		advanced_description = "description_boon_supportbomb_concentration_01",
		buff_template = {
			buffs = {
				{
					name = "boon_supportbomb_concentration_01",
					event = "on_grenade_exploded",
					buff_func = "grenade_explode_buff_area",
					buff_to_add = "boon_supportbomb_concentration_01_zone",
					perks = { buff_perks.no_explosion_friendly_fire },
				}
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.boon_supportbomb_shared_data.duration },
			{ value = MorrisBuffTweakData.boon_supportbomb_concentration_01_data.multiplier, value_type = "percent" },
		},
		max_amount = 1,
		icon = "deus_icon_supportbomb_concentration_01",
		rectangular_icon = true,
	},

	boon_supportbomb_crit_01 = {
		display_name = "display_name_boon_supportbomb_crit_01",
		advanced_description = "description_boon_supportbomb_crit_01",
		buff_template = {
			buffs = {
				{
					name = "boon_supportbomb_crit_01",
					event = "on_grenade_exploded",
					buff_func = "grenade_explode_buff_area",
					buff_to_add = "boon_supportbomb_crit_01_zone",
					perks = { buff_perks.no_explosion_friendly_fire },
				}
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.boon_supportbomb_shared_data.duration },
			{ value = MorrisBuffTweakData.boon_supportbomb_crit_01_data.bonus, value_type = "percent" },
		},
		max_amount = 1,
		icon = "deus_icon_supportbomb_crit_01",
		rectangular_icon = true,
	},

	
	
	
	
	
	
	
	
	
	
	
	
	
	

	
	
	
	
	
	
	
	
	
	
	
	
	
	

	boon_careerskill_01 = {
		display_name = "display_name_boon_careerskill_01",
		advanced_description = "description_boon_careerskill_01",
		buff_template = {
			buffs = {
				{
					name = "boon_careerskill_01",
					event = "on_ability_activated",
					fx = "fx/cw_chain_lightning",
					buff_func = "lightning_adjecent_enemies",
					sound_event = "boon_static_blade",
					damage_profile_name = "boon_career_ability_lightning_aoe",
					explosion_template = "static_blade",
					damage_source = "buff",
					area_radius = MorrisBuffTweakData.boon_career_ability_lightning_aoe_data.radius,
				}
			}
		},
		max_amount = 1,
		icon = "deus_icon_careerskill_01",
		rectangular_icon = true,
	},

	boon_careerskill_02 = {
		display_name = "display_name_boon_careerskill_02",
		advanced_description = "description_boon_careerskill_02",
		buff_template = {
			buffs = {
				{
					name = "boon_careerskill_02",
					event = "on_ability_activated",
					dot_template_name = "boon_career_ability_burning_aoe",
					buff_func = "career_ability_apply_dot_to_adjecent_enemies",
					authority = "server",
					area_radius = MorrisBuffTweakData.boon_career_ability_burning_aoe_data.radius,
				}
			}
		},
		max_amount = 1,
		icon = "deus_icon_careerskill_02",
		rectangular_icon = true,
	},

	boon_careerskill_03 = {
		display_name = "display_name_boon_careerskill_03",
		advanced_description = "description_boon_careerskill_03",
		buff_template = {
			buffs = {
				{
					name = "boon_careerskill_03",
					event = "on_ability_activated",
					dot_template_name = "boon_career_ability_poison_aoe",
					buff_func = "career_ability_apply_dot_to_adjecent_enemies",
					authority = "server",
					area_radius = MorrisBuffTweakData.boon_career_ability_poison_aoe_data.radius,
				}
			}
		},
		max_amount = 1,
		icon = "deus_icon_careerskill_03",
		rectangular_icon = true,
	},

	boon_careerskill_04 = {
		display_name = "display_name_boon_careerskill_04",
		advanced_description = "description_boon_careerskill_04",
		buff_template = {
			buffs = {
				{
					name = "boon_careerskill_04",
					event = "on_ability_activated",
					dot_template_name = "boon_career_ability_bleed_aoe",
					buff_func = "career_ability_apply_dot_to_adjecent_enemies",
					authority = "server",
					area_radius = MorrisBuffTweakData.boon_career_ability_bleed_aoe_data.radius,
				}
			}
		},
		max_amount = 1,
		icon = "deus_icon_careerskill_04",
		rectangular_icon = true,
	},

	boon_careerskill_06 = {
		display_name = "display_name_boon_careerskill_06",
		advanced_description = "description_boon_careerskill_06",
		buff_template = {
			buffs = {
				{
					name = "boon_careerskill_06",
					stat_buff = "extra_ability_charges",
					bonus = MorrisBuffTweakData.boon_careerskill_06_data.bonus,
				}
			}
		},
		description_values = {
			{value = MorrisBuffTweakData.boon_careerskill_06_data.bonus},
		},
		max_amount = 1,
		icon = "deus_icon_careerskill_06",
		rectangular_icon = true,
	},

	boon_careerskill_07 = {
		display_name = "display_name_boon_careerskill_07",
		advanced_description = "description_boon_careerskill_07",
		buff_template = {
			buffs = {
				{
					name = "boon_careerskill_07",
					event = "on_ability_activated",
					buff_func = "spawn_drones_proc_ability",
					authority = "server",
					num_drones = MorrisBuffTweakData.boon_careerskill_07_data.num_drones,
					radius = MorrisBuffTweakData.boon_careerskill_07_data.radius,
					damage_profile_name = "deus_damage_drone",
				}
			}
		},
		description_values = {
			{value = MorrisBuffTweakData.boon_careerskill_07_data.num_drones},
		},
		max_amount = 1,
		icon = "deus_icon_careerskill_07",
		rectangular_icon = true,
	},
	boon_dot_burning_01 = {
		display_name = "display_name_boon_dot_burning_01",
		advanced_description = "description_boon_dot_burning_01",
		buff_template = {
			buffs = {
				{
					name = "boon_dot_burning_01",
					event = "on_kill",
					dot_template_name = "boon_career_ability_burning_aoe",
					buff_func = "boon_dot_burning_01_spread",
					authority = "server",
					area_radius = MorrisBuffTweakData.boon_dot_burning_01_data.radius,
				}
			}
		},
		max_amount = 1,
		icon = "deus_icon_dot_burning_01",
		rectangular_icon = true,
	},
	
	
	
	
	
	
	
	
	
	
	
	
	
	

	boon_teamaura_01 = {
		display_name = "display_name_boon_teamaura_01",
		advanced_description = "description_boon_teamaura_01",
		buff_template = {
			buffs = {
				{
					name = "boon_teamaura_01",
					event = "damage_calculation_started",
					buff_func = "extra_damage_near_teammates_check",
					distance_from_allies = MorrisBuffTweakData.boon_teamaura_01_data.distance_from_allies,
				},
				{
					name = "boon_teamaura_01_cleanup",
					event = "damage_calculation_ended",
					buff_func = "extra_damage_near_teammates_cleanup",
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.boon_teamaura_01_data.multiplier, value_type = "percent" },
		},
		max_amount = 1,
		icon = "deus_icon_teamaura_01",
		rectangular_icon = true,
	},

	boon_teamaura_02 = {
		display_name = "display_name_boon_teamaura_02",
		advanced_description = "description_boon_teamaura_02",
		buff_template = {
			buffs = {
				{
					name = "boon_teamaura_02",
					event = "stagger_calculation_started",
					buff_func = "extra_stagger_near_teammates_check",
					distance_from_allies = MorrisBuffTweakData.boon_teamaura_02_data.distance_from_allies,
				},
				{
					name = "boon_teamaura_02_cleanup",
					event = "stagger_calculation_ended",
					buff_func = "extra_stagger_near_teammates_cleanup",
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.boon_teamaura_02_data.multiplier, value_type = "percent" },
		},
		max_amount = 1,
		icon = "deus_icon_teamaura_02",
		rectangular_icon = true,
	},

	boon_aura_01 = {
		display_name = "display_name_boon_aura_01",
		advanced_description = "description_boon_aura_01",
		buff_template = {
			buffs = {
				{
					name = "boon_aura_01",
					
					apply_buff_func = "apply_generic_aoe",
					update_func = "update_generic_aoe",
					remove_buff_func = "remove_generic_aoe",
					
					range_check = {
						update_rate = 1,
						radius = 5,
						only_ai = true,
						server_only = true,
						unit_entered_range_func = "teammates_extra_damage_aura_enter",
						unit_left_range_func = "teammates_extra_damage_aura_leave",
					},
				},
				{
					name = "deus_damage_aura_reduce_own_damage",
					event = "damage_calculation_started",
					buff_func = "teammates_extra_damage_aura_reduce_own_damage",
				},
				{
					name = "deus_damage_aura_increase_own_damage",
					event = "damage_calculation_ended",
					buff_func = "teammates_extra_damage_aura_revert_own_damage",
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.boon_aura_01.multiplier, value_type = "percent" },
		},
		max_amount = 1,
		icon = "deus_icon_aura_01",
		rectangular_icon = true,
	},

	boon_aura_02 = {
		display_name = "display_name_boon_aura_02",
		advanced_description = "description_boon_aura_02",
		buff_template = {
			buffs = {
				{
					name = "boon_aura_02",
					
					apply_buff_func = "apply_generic_aoe",
					update_func = "update_generic_aoe",
					remove_buff_func = "remove_generic_aoe",
					
					range_check = {
						update_rate = 1,
						radius = 5,
						only_ai = true,
						server_only = true,
						unit_entered_range_func = "teammates_extra_stagger_aura_enter",
						unit_left_range_func = "teammates_extra_stagger_aura_leave",
					},
				},
				{
					name = "deus_stagger_aura_reduce_own_stagger",
					event = "stagger_calculation_started",
					buff_func = "teammates_extra_stagger_aura_reduce_own_stagger",
				},
				{
					name = "deus_stagger_aura_increase_own_stagger",
					event = "stagger_calculation_ended",
					buff_func = "teammates_extra_stagger_aura_revert_own_stagger",
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.boon_aura_02.multiplier, value_type = "percent" },
		},
		max_amount = 1,
		icon = "deus_icon_aura_02",
		rectangular_icon = true,
	},

	boon_aura_03 = {
		display_name = "display_name_boon_aura_03",
		advanced_description = "description_boon_aura_03",
		buff_template = {
			buffs = {
				{
					name = "boon_aura_03",
					update_func = "periodic_aoe_stagger",
					update_frequency = 5,
					explosion_template_name = "periodic_aoe_stagger",
					min_update_frequency = 2.5,
					min_update_frequency_at = 0.3, 
				}
			}
		},
		max_amount = 1,
		icon = "deus_icon_aura_03",
		rectangular_icon = true,
	},

	boon_aoe_02 = {
		display_name = "display_name_boon_aoe_02",
		advanced_description = "description_boon_aoe_02",
		buff_template = {
			buffs = {
				{
					name = "boon_aoe_02",
					event = "cursed_chest_running",
					buff_func = "cursed_chest_area_buff",
					buff_to_add = "boon_cursed_chest_damage_area_buff",
				}
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.boon_cursed_chest_damage_area_buff_data.damage_multiplier, value_type = "percent" },
			{ value = MorrisBuffTweakData.boon_cursed_chest_damage_area_buff_data.duration },
		},
		max_amount = 1,
		icon = "deus_icon_aoe_02",
		rectangular_icon = true,
	},

	boon_aoe_03 = {
		display_name = "display_name_boon_aoe_03",
		advanced_description = "description_boon_aoe_03",
		buff_template = {
			buffs = {
				{
					name = "boon_aoe_03",
					event = "cursed_chest_running",
					buff_func = "cursed_chest_area_buff",
					buff_to_add = "boon_cursed_chest_cooldown_area_buff",
				}
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.boon_cursed_chest_cooldown_area_buff_data.cooldown_multiplier, value_type = "percent" },
			{ value = MorrisBuffTweakData.boon_cursed_chest_cooldown_area_buff_data.duration },
		},
		max_amount = 1,
		icon = "deus_icon_aoe_03",
		rectangular_icon = true,
	},

	boon_meta_01 = {
		display_name = "display_name_boon_meta_01",
		advanced_description = "description_boon_meta_01",
		buff_template = {
			buffs = {
				{
					name = "boon_meta_01",
					event = "on_boon_granted",
					buff_func = "boon_meta_01_boon_granted",
					apply_buff_func = "boon_meta_01_apply",
				}
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.boon_meta_01_data.damage_multiplier_per_stack, value_type = "percent" },
			{ value = MorrisBuffTweakData.boon_meta_01_data.attack_speed_multiplier_per_stack, value_type = "percent" },
		},
		max_amount = 1,
		icon = "deus_icon_meta_01",
		rectangular_icon = true,
	},

	boon_weaponrarity_01 = {
		display_name = "display_name_boon_weaponrarity_01",
		advanced_description = "description_boon_weaponrarity_01",
		buff_template = {
			buffs = {
				{
					name = "boon_weaponrarity_01",
					event = "on_wield",
					buff_func = "boon_weaponrarity_01_weapon_wielded",
					apply_buff_func = "boon_weaponrarity_01_apply",
					authority = "client",

					stat_buff = "cooldown_regen",
					multiplier = MorrisBuffTweakData.boon_weaponrarity_01_data.base_multiplier,
				}
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.boon_weaponrarity_01_data.base_multiplier, value_type = "percent" },
			{ value = math.abs(MorrisBuffTweakData.boon_weaponrarity_01_data.multiplier_per_rarity), value_type = "percent" },
		},
		max_amount = 1,
		icon = "deus_icon_weaponrarity_01",
		rectangular_icon = true,
	},

	boon_weaponrarity_02 = {
		display_name = "display_name_boon_weaponrarity_02",
		advanced_description = "description_boon_weaponrarity_02",
		buff_template = {
			buffs = {
				{
					name = "boon_weaponrarity_02",
					event = "on_wield",
					buff_func = "boon_weaponrarity_02_weapon_wielded",
					apply_buff_func = "boon_weaponrarity_02_apply",
					authority = "client",

					stat_buff = "critical_strike_chance",
					bonus = MorrisBuffTweakData.boon_weaponrarity_02_data.base_bonus,
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.boon_weaponrarity_02_data.base_bonus, value_type = "percent" },
			{ value = math.abs(MorrisBuffTweakData.boon_weaponrarity_02_data.bonus_per_rarity), value_type = "percent" },
		},
		max_amount = 1,
		icon = "deus_icon_weaponrarity_02",
		rectangular_icon = true,
	},

	boon_range_01 = {
		display_name = "display_name_boon_range_01",
		advanced_description = "description_boon_range_01",
		buff_template = {
			buffs = {
				{
					name = "boon_range_01",
					stat_buff = "ammo_used_multiplier",
					multiplier = MorrisBuffTweakData.boon_range_01_data.ammo_usage_multiplier,
				},
				{
					name = "boon_range_01_damage",
					stat_buff = "increased_weapon_damage_ranged",
					multiplier = MorrisBuffTweakData.boon_range_01_data.damage_multiplier,
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.boon_range_01_data.damage_multiplier, value_type = "percent" },
			{ value = MorrisBuffTweakData.boon_range_01_data.ammo_usage_multiplier, value_type = "percent" },
		},
		max_amount = 1,
		icon = "deus_icon_range_01",
		rectangular_icon = true,
	},

	boon_range_02 = {
		display_name = "display_name_boon_range_02",
		advanced_description = "description_boon_range_02",
		buff_template = {
			buffs = {
				{
					name = "boon_range_02",
					event = "on_ranged_hit",
					buff_func = "boon_range_02_delayed_add_on_hit",
					authority = "server",
				},
				{
					name = "boon_range_02_damage_check",
					event = "damage_calculation_started",
					buff_func = "boon_range_02_damage_check",
				},
				{
					name = "boon_range_02_damage_cleanup",
					event = "damage_calculation_ended",
					buff_func = "boon_range_02_damage_cleanup",
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.boon_range_02_data.multiplier, value_type = "percent" },
			{ value = MorrisBuffTweakData.boon_range_02_data.duration },
		},
		max_amount = 1,
		icon = "deus_icon_ranged_02",
		rectangular_icon = true,
	},
	resolve = {
		display_name = "display_name_resolve",
		advanced_description = "description_resolve",
		buff_template = {
			buffs = {
				{
					name = "resolve",
					cooldown_buff = "resolve_cooldown_buff",
					full_heal_buff = "resolve_buff",
					update_func = "resolve_update",
					event = "on_revived",
					buff_func = "resolve_on_revived",
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.resolve.cooldown, value_type = "amount" },
		},
		max_amount = 1,
		icon = "deus_icon_resolve",
		rectangular_icon = true,
	},
	indomitable = {
		display_name = "display_name_indomitable",
		advanced_description = "description_indomitable",
		buff_template = {
			buffs = {
				{
					name = "indomitable",
					perks = { buff_perks.infinite_wounds },
				},
			}
		},
		description_values = {
		},
		max_amount = 1,
		icon = "deus_icon_indomitable",
		rectangular_icon = true,
	},
	health_orbs = {
		display_name = "display_name_health_orbs",
		advanced_description = "description_health_orbs",
		buff_template = {
			buffs = {
				{
					name = "health_orbs",
					event = "on_damage_taken",
					buff_func = "on_damage_taken_health_orbs",
					health_per_orb = MorrisBuffTweakData.health_orbs.health_per_orb,
					orb_settings = {
						orb_name = "health_orb"
					}
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.health_orbs.health_per_orb, value_type = "amount" },
			{ value = MorrisBuffTweakData.health_orbs.orb_health, value_type = "amount" },
		},
		max_amount = 1,
		icon = "deus_icon_health_orbs",
		rectangular_icon = true,
	},
	static_charge = {
		display_name = "display_name_static_charge",
		advanced_description = "description_static_charge",
		buff_template = {
			buffs = {
				{
					name = "static_charge",
					event = "on_kill",
					buff_func = "on_kill_static_charge",
					kills_per_orb = MorrisBuffTweakData.static_charge.kills_per_orb,
					orb_settings = {
						orb_name = "static_charge"
					}
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.static_charge.kills_per_orb, value_type = "amount" },
			{ value = MorrisBuffTweakData.static_charge.orb_duration, value_type = "amount" },
		},
		max_amount = 1,
		icon = "deus_icon_static_charge",
		rectangular_icon = true,
	},
	sharing_is_caring = {
		display_name = "display_name_sharing_is_caring",
		advanced_description = "description_sharing_is_caring",
		buff_template = {
			buffs = {
				{
					name = "sharing_is_caring",
					event = "on_potion_consumed",
					buff_func = "on_potion_consumed_sharing_is_caring",
				},
			}
		},
		description_values = {
		},
		max_amount = 1,
		icon = "deus_icon_sharing_is_caring",
		rectangular_icon = true,
	},
	protection_orbs = {
		display_name = "display_name_protection_orbs",
		advanced_description = "description_protection_orbs",
		buff_template = {
			buffs = {
				{
					name = "protection_orbs",
					event = "on_timed_block",
					buff_func = "on_timed_block_protection_orbs",
					cooldown = MorrisBuffTweakData.protection_orbs.trigger_cooldown,
					orb_settings = {
						orb_name = "protection_orb"
					}
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.protection_orbs.trigger_cooldown, value_type = "amount" },
			{ value = -MorrisBuffTweakData.protection_orb.multiplier, value_type = "percent" },
			{ value = MorrisBuffTweakData.protection_orb.duration, value_type = "amount" },
		},
		max_amount = 1,
		icon = "deus_icon_protection",
		rectangular_icon = true,
	},
	focused_accuracy = {
		display_name = "display_name_focused_accuracy",
		advanced_description = "description_focused_accuracy",
		buff_template = {
			buffs = {

				{
					name = "focused_accuracy",
					event = "on_hit",
					buff_func = "focused_accuracy_on_hit",
					cooldown_buff = "focused_accuracy_cooldown",
					orb_settings = {
						orb_name = "ability_cooldown_reduction_orb"
					}
				},
			}
		},
		description_values = {
			{ value = MorrisBuffTweakData.focused_accuracy.cooldown_duration, value_type = "amount" },
			{ value = MorrisBuffTweakData.ability_cooldown_reduction_orb.duration, value_type = "amount" },
		},
		max_amount = 1,
		icon = "deus_icon_focussed_accuracy",
		rectangular_icon = true,
	},
	boon_deus_coins_greed = {
		display_name = "properties_deus_coins_greed",
		plain_display_name = "properties_deus_coins_greed",
		advanced_description = "description_properties_deus_coins_greed",
		buff_template = {
			buffs = {
				{
					stat_buff = "deus_coins_greed",
				},
			},
		},
		description_values = {
			{ value = MorrisBuffTweakData.boon_deus_coins_greed.multiplier, value_type = "percent" },
		},
		max_amount = 1,
		icon = "bardin_ironbreaker_gromril_armour",
	},
}

DeusPowerUpIncompatibilityPairs = {
	wh_zealot = {
	},
	wh_bountyhunter = {
		{"talent_6_2", "talent_6_3"}
	},
	wh_captain = {
	},
	wh_priest = {
	},

	bw_scholar = {
	},
	bw_adept = {
	},
	bw_unchained = {
	},

	dr_ironbreaker = {
	},
	dr_slayer = {
	},
	dr_ranger = {
		{"talent_4_1", "talent_4_2"},
		{"talent_4_1", "talent_4_3"},
		{"talent_4_2", "talent_4_3"},
		{"talent_6_1", "talent_6_2"},
	},
	dr_engineer = {
		{"talent_4_1", "talent_4_3"},
		{"talent_6_1", "talent_6_2"}, 
		{"talent_6_1", "talent_6_3"}, 
	},

	we_shade = {
		{"talent_6_1", "talent_6_3"},
	},
	we_maidenguard = {
	},
	we_waywatcher = {
		{"talent_4_1", "talent_4_2"},
		{"talent_4_2", "talent_4_3"},
		{"talent_6_1", "talent_6_2"},
		{"talent_6_1", "talent_6_3"},
	},
	we_thornsister = {
		{"talent_6_1", "talent_6_2"},
		{"talent_6_2", "talent_6_3"},
	},
	es_huntsman = {
		{"talent_6_2", "talent_6_3"}
	},
	es_knight = {
		{"talent_4_1", "talent_4_2"},
		{"talent_4_1", "talent_4_3"},
		{"talent_4_2", "talent_4_3"},
	},
	es_mercenary = {
		{"talent_4_1", "talent_4_2"},
		{"talent_4_1", "talent_4_3"},
		{"talent_4_2", "talent_4_3"},
		{"talent_2_3", "lucky"}
	},
	es_questingknight = {
		{"talent_6_1", "talent_6_3"},
	},
}

DeusPowerUpExclusionList = DeusPowerUpExclusionList or {
	wh_zealot = {
		talent_3_1 = true,
		talent_3_2 = true,
		talent_3_3 = true,
	},
	wh_bountyhunter = {
		talent_3_1 = true,
		talent_3_2 = true,
		talent_3_3 = true,
	},
	wh_captain = {
		talent_3_1 = true,
		talent_3_2 = true,
		talent_3_3 = true,
	},
	wh_priest = {
		talent_3_1 = true,
		talent_3_2 = true,
		talent_3_3 = true,
		deus_ammo_pickup_give_allies_ammo = true,
		deus_ammo_pickup_heal = true,
		deus_large_ammo_pickup_infinite_ammo = true,
		deus_larger_clip = true,
		deus_timed_block_free_shot = true,
		boon_range_01 = true,
		boon_range_02 = true,
	},

	bw_scholar = {
		talent_3_1 = true,
		talent_3_2 = true,
		talent_3_3 = true,
		deus_ammo_pickup_heal = true,
	},
	bw_adept = {
		talent_3_1 = true,
		talent_3_2 = true,
		talent_3_3 = true,
		deus_ammo_pickup_heal = true,
	},
	bw_unchained = {
		talent_3_1 = true,
		talent_3_2 = true,
		talent_3_3 = true,
		deus_ammo_pickup_heal = true,
	},

	dr_ironbreaker = {
		talent_3_1 = true,
		talent_3_2 = true,
		talent_3_3 = true,
	},
	dr_slayer = {
		talent_3_1 = true,
		talent_3_2 = true,
		talent_3_3 = true,
		deus_ammo_pickup_heal = true,
		heal_on_dot_damage_dealt = true,
		deus_ammo_pickup_give_allies_ammo = true,
		deus_large_ammo_pickup_infinite_ammo = true,
		deus_larger_clip = true,
		deus_timed_block_free_shot = true,
	},
	dr_ranger = {
		talent_3_1 = true,
		talent_3_2 = true,
		talent_3_3 = true,
	},
	dr_engineer = {
		talent_3_1 = true,
		talent_3_2 = true,
		talent_3_3 = true,
		friendly_cooldown_on_ability = true,
		deus_cooldown_regen = true,
		deus_free_potion_use_on_ability = true,
		deus_cooldown_reg_not_hit = true,
		drop_item_on_ability_use = true,
		movement_speed_on_active_ability_use = true,
		boon_weaponrarity_01 = true,
	},

	we_shade = {
		talent_3_1 = true,
		talent_3_2 = true,
		talent_3_3 = true,
	},
	we_maidenguard = {
		talent_3_1 = true,
		talent_3_2 = true,
		talent_3_3 = true,
	},
	we_waywatcher = {
		talent_3_1 = true,
		talent_3_2 = true,
		talent_3_3 = true,
	},
	we_thornsister = {
		talent_3_1 = true,
		talent_3_2 = true,
		talent_3_3 = true,
	},
	es_huntsman = {
		talent_3_1 = true,
		talent_3_2 = true,
		talent_3_3 = true,
	},
	es_knight = {
		talent_3_1 = true,
		talent_3_2 = true,
		talent_3_3 = true,
	},
	es_mercenary = {
		talent_3_1 = true,
		talent_3_2 = true,
		talent_3_3 = true,
	},
	es_questingknight = {
		talent_3_1 = true,
		talent_3_2 = true,
		talent_3_3 = true,
		talent_4_1 = true,
		talent_4_2 = true,
		talent_4_3 = true,
		deus_ammo_pickup_heal = true,
		heal_on_dot_damage_dealt = true,
		deus_ammo_pickup_give_allies_ammo = true,
		deus_large_ammo_pickup_infinite_ammo = true,
		deus_larger_clip = true,
		deus_timed_block_free_shot = true,
		boon_range_01 = true,
		boon_range_02 = true,
	},
	bw_necromancer = {
		talent_3_1 = true,
		talent_3_2 = true,
		talent_3_3 = true,
		deus_ammo_pickup_heal = true,
	},
}

DeusPowerUpAvailabilityTypes = DeusPowerUpAvailabilityTypes or table.enum(
	"cursed_chest",
	"shrine",
	"terror_event",
	"weapon_chest"
)


DeusPowerUpRarityPool = DeusPowerUpRarityPool or {
	rare = {
		{"talent_2_1", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"talent_2_2", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"talent_2_3", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"talent_4_1", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"talent_4_2", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"talent_4_3", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"talent_5_1", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"talent_5_2", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"talent_5_3", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		
		
		{"attack_speed", {DeusPowerUpAvailabilityTypes.terror_event}, {}},
		{"stamina", {DeusPowerUpAvailabilityTypes.terror_event}, {}},
		{"crit_chance", {DeusPowerUpAvailabilityTypes.terror_event}, {}},
		{"push_block_arc", {DeusPowerUpAvailabilityTypes.terror_event}, {}},
		{"ability_cooldown_reduction", {DeusPowerUpAvailabilityTypes.terror_event}, {}},
		{"crit_boost", {DeusPowerUpAvailabilityTypes.terror_event}, {}},
		{"power_vs_skaven", {DeusPowerUpAvailabilityTypes.terror_event}, {}},
		{"power_vs_chaos", {DeusPowerUpAvailabilityTypes.terror_event}, {}},
		{"power_vs_unarmoured", {DeusPowerUpAvailabilityTypes.terror_event}, {}},
		{"power_vs_armoured", {DeusPowerUpAvailabilityTypes.terror_event}, {}},
		{"power_vs_large", {DeusPowerUpAvailabilityTypes.terror_event}, {}},
		{"power_vs_frenzy", {DeusPowerUpAvailabilityTypes.terror_event}, {}},
		{"health", {DeusPowerUpAvailabilityTypes.terror_event}, {}},
		{"block_cost", {DeusPowerUpAvailabilityTypes.terror_event}, {}},
		{"protection_skaven", {DeusPowerUpAvailabilityTypes.terror_event}, {}},
		{"protection_chaos", {DeusPowerUpAvailabilityTypes.terror_event}, {}},
		{"protection_aoe", {DeusPowerUpAvailabilityTypes.terror_event}, {}},
		{"respawn_speed", {DeusPowerUpAvailabilityTypes.terror_event}, {}},
		{"revive_speed", {DeusPowerUpAvailabilityTypes.terror_event}, {}},
		{"fatigue_regen", {DeusPowerUpAvailabilityTypes.terror_event}, {}},
		{"movespeed", {DeusPowerUpAvailabilityTypes.terror_event}, {}},
		
		{"home_brewer", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"decanter", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"healers_touch", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"hand_of_shallya", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"power_up_of_shallya", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"natural_bond", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"barkskin", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"grenadier", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"explosive_ordinance", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"shrapnel", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		
		{"deus_revive_regen", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"deus_ammo_pickup_heal", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}}, 
		{"deus_more_head_less_body_damage", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"friendly_cooldown_on_ability", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}}, 
		{"deus_skill_on_special_kill", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"triple_melee_headshot_power", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"deus_standing_still_damage_reduction", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"deus_damage_reduction_on_incapacitated", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"deus_cooldown_regen", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"deus_extra_stamina", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		
		
		
		{"money_magnet", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"speed_over_stamina", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"missing_health_power_up", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		
		{"cluster_barrel", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"wolfpack", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"comradery", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"staggering_force", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"tenacious", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"lucky", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"hidden_escape", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"pent_up_anger", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"surprise_strike", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"resolve", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"health_orbs", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"sharing_is_caring", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"protection_orbs", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"focused_accuracy", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},

		{"boon_supportbomb_concentration_01", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"boon_supportbomb_speed_01", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"boon_bomb_heavy_01", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"boon_aoe_02", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"boon_aoe_03", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"boon_careerskill_01", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"boon_careerskill_02", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"boon_careerskill_03", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"boon_careerskill_04", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"boonset_drone_part2", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"boon_careerskill_07", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"boon_aura_01", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"boon_aura_02", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"boon_meta_01", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"boon_weaponrarity_01", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"boon_teamaura_02", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"boon_range_02", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"boon_dot_burning_01", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		
		{"boon_deus_coins_greed", {DeusPowerUpAvailabilityTypes.terror_event}, {}},
	},
	exotic = {
		{"talent_1_1", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"talent_1_2", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"talent_1_3", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"talent_3_1", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"talent_3_2", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"talent_3_3", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		
		
		
		{"heal_on_dot_damage_dealt", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"explosive_kills_on_elite_kills", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		
		{"attack_speed_per_cooldown", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"cooldown_on_friendly_ability", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		
		
		{"deus_max_health", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"deus_health_regeneration", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		
		
		{"deus_powerup_attack_speed", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"deus_second_wind", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"deus_crit_on_damage_taken", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"deus_infinite_dodges", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"deus_uninterruptable_attacks", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"deus_increased_healing_taken", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"last_player_standing_power_reg", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"deus_cooldown_reg_not_hit", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"movement_speed_on_active_ability_use", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"deus_push_cost_reduction", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"deus_free_potion_use_on_ability", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"deus_block_procs_parry", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		
		
		{"deus_push_charge", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.shrine}, {}}, 
		{"deus_target_full_health_damage_mult", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"deus_barrel_power", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"deus_guard_aura_check", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		
		{"boulder_bro", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"static_charge", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"pyrrhic_strength", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"invigorating_strike", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"pyrotechnical_echo", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"blazing_revenge", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"detect_weakness", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"skill_by_block", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"melee_wave", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"static_blade", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		
		{"deus_power_up_quest_granted_test_01", {}, {}},
		
		{"boon_weaponrarity_02", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"boon_supportbomb_healing_01", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"boon_supportbomb_crit_01", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"boon_supportbomb_strenght_01", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"boonset_drone_part1", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"boonset_drone_part3", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"boon_aura_03", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"boon_range_01", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"boon_teamaura_01", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
	},
	unique = {
		{"talent_6_1", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"talent_6_2", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"talent_6_3", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		
		{"drop_item_on_ability_use", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"deus_grenade_multi_throw", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"deus_knockdown_damage_immunity_aura", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"transfer_temp_health_at_full", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"melee_killing_spree_speed", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"deus_reckless_swings", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"deus_parry_damage_immune", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"deus_push_increased_cleave", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"indomitable", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"bad_breath", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"curative_empowerment", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"thorn_skin", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},

		{"boon_careerskill_06", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {}},
		{"boonset_drone_part4", {}, {}},
		{"boonset_crit_set_bonus", {}, {}},
	},
	event = {
		{"boon_skulls_01", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {"skulls_2023"}},
		{"boon_skulls_02", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {"skulls_2023"}},
		{"boon_skulls_03", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {"skulls_2023"}},
		{"boon_skulls_04", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {"skulls_2023"}},
		{"boon_skulls_05", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {"skulls_2023"}},
		
		{"boon_skulls_set_bonus_01", {}, {"skulls_2023"}},
		{"boon_skulls_06", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {"skulls_2023"}},
		{"boon_skulls_07", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {"skulls_2023"}},
		{"boon_skulls_08", {DeusPowerUpAvailabilityTypes.cursed_chest, DeusPowerUpAvailabilityTypes.weapon_chest, DeusPowerUpAvailabilityTypes.shrine}, {"skulls_2023"}},
		{"boon_skulls_set_bonus_02", {}, {"skulls_2023"}},
		
	},
}








 
DeusPowerUpSets = {
	{
		pieces = {
			{name="pent_up_anger", rarity="rare"},
			{name="deus_crit_on_damage_taken", rarity="exotic"},
			{name="boon_supportbomb_crit_01", rarity="exotic"},
		},
		rewards = {
			{name="boonset_crit_set_bonus", rarity="unique"},
		},
		num_required_pieces = nil,
		completed_sfx = "hud_morris_boon_set_completed",
		progress_sfx = "hud_morris_boon_set_crit_layer",
	},
	{
		pieces = {
			{name="boonset_drone_part1", rarity="exotic"},
			{name="boonset_drone_part2", rarity="rare"},
			{name="boonset_drone_part3", rarity="exotic"},
			{name="boon_careerskill_07", rarity="rare"}
		},
		rewards = {
			{name="boonset_drone_part4", rarity="unique"},
		},

		num_required_pieces = nil, 
		completed_sfx = "hud_morris_boon_set_completed",
		progress_sfx = "hud_morris_boon_set_crit_layer",
	},
	
	{
		pieces = {
			{name="boon_skulls_01", rarity="event"},
			{name="boon_skulls_02", rarity="event"},
			{name="boon_skulls_03", rarity="event"},
			{name="boon_skulls_04", rarity="event"},
			{name="boon_skulls_05", rarity="event"},
		},
		rewards = {
			{name="boon_skulls_set_bonus_01", rarity="event"},
		},
		num_required_pieces = nil,
		completed_sfx = "hud_morris_boon_set_completed",
		progress_sfx = "hud_morris_boon_set_skulls2025_01_layer",
	},
	{
		pieces = {
			{name="boon_skulls_06", rarity="event"},
			{name="boon_skulls_07", rarity="event"},
			{name="boon_skulls_08", rarity="event"},
		},
		rewards = {
			{name="boon_skulls_set_bonus_02", rarity="event"},
		},
		num_required_pieces = nil,
		completed_sfx = "hud_morris_boon_set_completed",
		progress_sfx = "hud_morris_boon_set_skulls2025_02_layer",
	},
	
}


DeusPowerUpRarities = DeusPowerUpRarities or {
	"event",
	"rare",
	"exotic",
	"unique"
}

DeusPowerUpTalentLookup = {}

for power_up_name, power_up_settings in pairs(DeusPowerUpTemplates) do
	if power_up_settings.talent then
		local talent_tier = power_up_settings.talent_tier
		local talent_index = power_up_settings.talent_index
		
		local talent_tier_map = DeusPowerUpTalentLookup[talent_tier] or {}
		DeusPowerUpTalentLookup[talent_tier] = talent_tier_map
		
		talent_tier_map[talent_index] = power_up_name
	end
end




local is_valid = true
local error_message = "[DeusPowerUpSettings] One or more errors in power_up settings."


for _, power_up_configs in pairs(DeusPowerUpRarityPool) do
	for _, power_config in ipairs(power_up_configs) do
		local power_up_name = power_config[1]
		if not DeusPowerUpTemplates[power_up_name] then
			is_valid = false
			error_message = error_message .. string.format("\n'%s' is in rarity pool but has no template.", power_up_name)
		end
	end
end

if #DeusPowerUpRarities ~= table.size(DeusPowerUpRarityPool) then
	is_valid = false
	error_message = error_message .. string.format(
		"\nSizes of DeusPowerUpRarities (%d) and DeusPowerUpRarityPool (%d) are not the same! Make sure both tables have the same rarities!",
		#DeusPowerUpRarities,
		table.size(DeusPowerUpRarityPool)
	)
end

for _, rarity in ipairs(DeusPowerUpRarities) do
	if not DeusPowerUpRarityPool[rarity] then
		is_valid = false
		error_message = error_message .. string.format("\nDeusPowerUpRarities contains the rarity '%s' which is missing in DeusPowerUpRarityPool.", rarity)
	end
end


for _, rarity in ipairs(DeusPowerUpRarities) do
	local power_up_costs = DeusCostSettings.shop.power_ups
	if not power_up_costs[rarity] then
		error_message = error_message .. string.format("\nPower up with the rarity '%s' can be generated but there is no cost settings for that.", rarity)
	end
end

assert(is_valid, error_message)





DeusPowerUps = DeusPowerUps or {}
DeusPowerUpsArray = DeusPowerUpsArray or {}
DeusPowerUpsArrayByRarity = table.select_map(table.set(DeusPowerUpRarities), function(_, rarity) return {} end)
DeusPowerUpSetLookup = table.select_map(table.set(DeusPowerUpRarities), function(_, rarity) return {} end)
DeusPowerUpsLookup = {}

for career_name, incompatibility_list in pairs(DeusPowerUpIncompatibilityPairs) do
	for _, pair in ipairs(incompatibility_list) do
		local power_up_1 = pair[1]
		local power_up_2 = pair[2]

		local power_up_1_template = DeusPowerUpTemplates[power_up_1]
		local power_up_2_template = DeusPowerUpTemplates[power_up_2]

		assert(power_up_1_template, tostring(power_up_1) .. "in DeusPowerUpIncompatibilityPairs, but not in DeusPowerUpTemplates")
		assert(power_up_2_template, tostring(power_up_2) .. "in DeusPowerUpIncompatibilityPairs, but not in DeusPowerUpTemplates")

		local incompatibility_1 = power_up_1_template.incompatibility or {}
		local incompatibility_2 = power_up_2_template.incompatibility or {}

		local career_incompatibility_1 = incompatibility_1[career_name] or {}
		local career_incompatibility_2 = incompatibility_2[career_name] or {}

		career_incompatibility_1[#career_incompatibility_1 + 1] = power_up_2
		career_incompatibility_2[#career_incompatibility_2 + 1] = power_up_1

		incompatibility_1[career_name] = career_incompatibility_1
		incompatibility_2[career_name] = career_incompatibility_2

		power_up_1_template.incompatibility = incompatibility_1
		power_up_2_template.incompatibility = incompatibility_2
	end
end


for rarity, power_up_configs in pairs(DeusPowerUpRarityPool) do
	DeusPowerUps[rarity] = {}

	for _, power_up_config in ipairs(power_up_configs) do
		local power_up_name = power_up_config[1]
		local availability = power_up_config[2]
		local mutators = power_up_config[3]
		local template = DeusPowerUpTemplates[power_up_name]

		local new_power_up = Script.new_map(13)
		
		new_power_up.name = power_up_name
		new_power_up.rarity = rarity
		new_power_up.mutators = mutators
		new_power_up.availability = availability
		new_power_up.max_amount = template.max_amount or 1
		new_power_up.incompatibility = template.incompatibility
		new_power_up.weight = template.weight or DeusPowerUpSettings.weight_by_rarity[rarity]

		if template.talent then
			new_power_up.talent = true
			new_power_up.talent_tier = template.talent_tier
			new_power_up.talent_index = template.talent_index
		else
			new_power_up.display_name = template.display_name
			new_power_up.plain_display_name = template.plain_display_name
			new_power_up.buff_name = "power_up_" .. power_up_name .. "_" .. rarity
			new_power_up.advanced_description = template.advanced_description
			new_power_up.description_values = template.description_values
			new_power_up.icon = template.icon

			local buff_template = table.clone(template.buff_template)
			local tweak_data = MorrisBuffTweakData[power_up_name]
			if tweak_data then
				for key, value in pairs(tweak_data) do
					buff_template.buffs[1][key] = value
				end
			end
			buff_template.buffs[1].name = new_power_up.buff_name
			DeusPowerUpBuffTemplates[new_power_up.buff_name] = buff_template
		end

		DeusPowerUps[rarity][power_up_name] = new_power_up
		table.insert(DeusPowerUpsArray, new_power_up)
		DeusPowerUps[rarity][power_up_name].id = #DeusPowerUpsArray
		table.insert(DeusPowerUpsArrayByRarity[rarity], new_power_up)
		
		DeusPowerUps[rarity][power_up_name].lookup_id = #DeusPowerUpsLookup + 1
		DeusPowerUpsLookup[#DeusPowerUpsLookup + 1] = new_power_up
		DeusPowerUpsLookup[power_up_name] = new_power_up
	end
end

for _, power_up_set in pairs(DeusPowerUpSets) do
	for _, set_piece_settings in pairs(power_up_set.pieces) do
		local rarity = set_piece_settings.rarity
		local name = set_piece_settings.name
		DeusPowerUpSetLookup[rarity][name] = DeusPowerUpSetLookup[rarity][name] or {}



		table.insert(DeusPowerUpSetLookup[rarity][name], power_up_set)
	end

	for _, set_reward_settings in pairs(power_up_set.rewards) do
		local rarity = set_reward_settings.rarity
		local name = set_reward_settings.name
		DeusPowerUpSetLookup[rarity][name] = DeusPowerUpSetLookup[rarity][name] or {}



		table.insert(DeusPowerUpSetLookup[rarity][name], power_up_set)
	end
end














 
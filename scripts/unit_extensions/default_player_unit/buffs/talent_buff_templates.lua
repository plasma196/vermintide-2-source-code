	
	
	
	
	
	
OldTalentBuffTemplates = {
	increased_max_alive_health = {
		buffs = {
			{
				name = "increased_max_alive_health",
				stat_buff = "max_health_alive",
			}
		}
	},
	increased_healing_received = {
		buffs = {
			{
				name = "increased_healing_received",
				stat_buff = "healing_received",
			}
		}
	},
	increased_attack_speed = {
		buffs = {
			{
				max_stacks = 1,
				refresh_durations = true,
				name = "increased_attack_speed",
				stat_buff = "attack_speed",
			}
		}
	},
	increased_critical_hit_chance = {
		buffs = {
			{
				max_stacks = 1,
				refresh_durations = true,
				name = "increased_critical_hit_chance",
				stat_buff = "critical_strike_chance",
			}
		}
	},
	reduced_damage_taken = {
		buffs = {
			{
				name = "reduced_damage_taken",
				stat_buff = "damage_taken",
			}
		}
	},
	increased_damage = {
			buffs = {
			{
				name = "increased_damage",
				stat_buff = "increased_weapon_damage",
			}
		}
	},
	increased_max_fatigue = {
		buffs = {
			{
				name = "increased_max_fatigue",
				stat_buff = "max_fatigue",
			}
		}
	},
	increased_damage_melee = {
		buffs = {
			{
				name = "increased_damage_melee",
				stat_buff = "increased_weapon_damage_melee",
			}
		}
	},
	increased_movement_speed_from_proc = {
		buffs = {
			{
				icon = "ranged_movespeed_on_damage_taken",
				max_stacks = 1,
				refresh_durations = true,
				name = "movement",
				apply_buff_func = "apply_movement_buff",
				remove_buff_func = "remove_movement_buff",
				path_to_movement_setting_to_modify = { "move_speed" },
			}
		}
	},
	stamina_regen = {
		buffs = {
			{
				name = "stamina_regen",
				multiplier = 0.4,
				stat_buff = "fatigue_regen",
				max_stacks = 1,
				duration = 2,
				refresh_durations = true,
			}
		}
	},
}
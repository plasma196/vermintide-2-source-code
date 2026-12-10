local function numeric_incremented_value_table(min_val, max_val, step, optional_additional_values)
	local settings = {}
	settings[1] = min_val

	local num_steps = ((max_val - min_val) / step)

	for i = 1, num_steps do
			settings[i+1] = min_val + step * i
	end

	if optional_additional_values then
		for k,v in pairs(optional_additional_values) do
			settings[#settings+1] = v
		end

		table.clear(optional_additional_values)
	end

	return settings
end

local custom_game_settings_template = {
	{
		setting_name = "early_win_enabled",
		default = true,
		values =
		{
			true,
			false,
		},
	},
	{
		setting_name = "hero_bots_enabled",
		default = true,
		values =
		{
			true,
			false,
		},
	},
	{
		setting_name = "starting_as_heroes",
		default = "random",
		values =
		{
			1,
			2,
			"random"
		},
	},
	{
		setting_name = "wounds_amount",
		default = 3,
		values =
		{
			0,
			1,
			2,
			3,
			4,
			5,
			
		},
	},
	{
		setting_name = "knockdown_hp",
		default = 250,
		values = numeric_incremented_value_table(0, 500, 50) 
	},
	{
		setting_name = "round_time_limit",
		default = false,
		values = numeric_incremented_value_table(3, 20, 1, {false}) 
	},
	{
		setting_name = "horde_ability_recharge_rate_percent",
		default = 100,
		values = numeric_incremented_value_table(0, 500, 25) 
	},
	{
		setting_name = "friendly_fire",
		default = false,
		values =
		{
			false,
			"harder",
			"hardest"
		}
	},
	{
		setting_name = "pactsworn_respawn_timer",
		default = "default",
		values = numeric_incremented_value_table(0, 60, 5, {"default"}) 
	},
	{
		setting_name = "catch_up_with_heroes",
		default = 40,
		values = numeric_incremented_value_table(0, 100, 10) 
	},
	{
		setting_name = "hero_damage_taken",
		default = 1,
		values = numeric_incremented_value_table(0.1, 5, 0.1)
	},
	{
		setting_name = "hero_rescues_enabled",
		default = false,
		values =
		{
			true,
			false
		}
	},
	{
		setting_name = "special_spawn_range_distance",
		default = 8,
		values = numeric_incremented_value_table(0, 100, 2)
	},
	{
		setting_name = "boss_spawn_range_distance",
		default = 12,
		values = numeric_incremented_value_table(0, 100, 2)
	},
	{
		setting_name = "pactsworn_stagger_immunity",
		default = false,
		values =
		{
			true,
			false
		}
	},
	{
		setting_name = "num_pactsworn_picking_options",
		default = 2,
		values = numeric_incremented_value_table(1, 7, 1)
	},
	
	
	
	
	
	
	
	
	
	{
		setting_name = "vs_ratling_gunner_spawn_chance_multiplier",
		default = 1,
		values = numeric_incremented_value_table(0, 1, 0.1)
	},
	{
		setting_name = "vs_packmaster_spawn_chance_multiplier",
		default = 1,
		values = numeric_incremented_value_table(0, 1, 0.1)
	},
	{
		setting_name = "vs_gutter_runner_spawn_chance_multiplier",
		default = 1,
		values = numeric_incremented_value_table(0, 1, 0.1)
	},
	{
		setting_name = "vs_poison_wind_globadier_spawn_chance_multiplier",
		default = 1,
		values = numeric_incremented_value_table(0, 1, 0.1)
	},
	{
		setting_name = "vs_warpfire_thrower_spawn_chance_multiplier",
		default = 1,
		values = numeric_incremented_value_table(0, 1, 0.1)
	},
	{
		setting_name = "vs_chaos_troll_spawn_chance_multiplier",
		default = "default",
		values = numeric_incremented_value_table(0.1, 1, 0.1, {false, "default"})
	},
	{
		setting_name = "vs_rat_ogre_spawn_chance_multiplier",
		default = "default",
		values = numeric_incremented_value_table(0.1, 1, 0.1, {false, "default"})
	},
	{
		setting_name = "vs_ratling_gunner_hp",
		default = 50,
		values = numeric_incremented_value_table(10, 1000, 10)
	},
	{
		setting_name = "vs_packmaster_hp",
		default = 50,
		values = numeric_incremented_value_table(10, 1000, 10)
	},
	{
		setting_name = "vs_gutter_runner_hp",
		default = 30,
		values = numeric_incremented_value_table(10, 1000, 10)
	},
	{
		setting_name = "vs_poison_wind_globadier_hp",
		default = 30,
		values = numeric_incremented_value_table(10, 1000, 10)
	},
	{
		setting_name = "vs_warpfire_thrower_hp",
		default = 50,
		values = numeric_incremented_value_table(10, 1000, 10)
	},
	{
		setting_name = "vs_chaos_troll_hp",
		default = 800,
		values = numeric_incremented_value_table(100, 5000, 100)
	},
	{
		setting_name = "vs_rat_ogre_hp",
		default = 800,
		values = numeric_incremented_value_table(100, 5000, 100)
	},
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
}


local id = 0
for _, setting in ipairs(custom_game_settings_template) do
	id = id + 1
	setting.id = id
	custom_game_settings_template[setting.setting_name] = setting
	
	local values = setting.values
	setting.values_reverse_lookup = {}
	
	for k, v in pairs(values) do
		setting.values_reverse_lookup[v] = k
	end
end

return custom_game_settings_template
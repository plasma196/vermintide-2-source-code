
DifficultySettings = DifficultySettings or {}

DifficultySettings.normal = {
	max_hp = 150,
	wounds = 5,
	allow_respawns = true,
	display_name = "difficulty_normal",
	display_image = "difficulty_option_2",
	description = "difficulty_normal_desc",
	rank = 2,
	slot_healthkit = "potion_healing_draught_01",
	slot_potion = nil,
	slot_grenade = nil,
	friendly_fire_melee = false,
	friendly_fire_ranged = false,
	chance_of_shield_vermin_patrol = 0.3,
	amount_shield_vermin_patrol = 2,
	respawn = {
		health_percentage = 0.5,
		temporary_health_percentage = 0.0,
		ammo_melee = 0.5,
		ammo_ranged = 0.5,
	},
	stagger_modifier = 1.0,
	min_stagger_damage_coefficient = 1.0,
	stagger_damage_multiplier = 0.2,
	level_failed_reward = {
		token_type = "iron_tokens",
		token_amount=8
	},
	completed_frame_texture = "map_frame_01",
	required_power_level = 0,
	power_level_cap = 400,
	power_level_max_target = 400,
	xp_multiplier = 1,
	max_chest_power_level = 100,
	always_damage_heavy = true,
	knocked_down_damage_multiplier = 0.5,
	damage_percent_cap = 0.1, 
	weave_settings = {
		experience_reward_on_complete = 400,
	}
}

DifficultySettings.hard = {
	max_hp = 150,
	wounds = 3,
	allow_respawns = true,
	display_name = "difficulty_hard",
	display_image = "difficulty_option_3",
	description = "difficulty_hard_desc",
	rank = 3,
	slot_healthkit = nil,
	slot_potion = nil,
	slot_grenade = nil,
	friendly_fire_melee = false,
	friendly_fire_ranged = false,
	chance_of_shield_vermin_patrol = 0.7,
	amount_shield_vermin_patrol = 2,
	respawn = {
		health_percentage = 0.5,
		temporary_health_percentage = 0.0,
		ammo_melee = 0.5,
		ammo_ranged = 0.5,
	},
	stagger_modifier = 1.0,
	min_stagger_damage_coefficient = 1.0,
	stagger_damage_multiplier = 0.2,
	level_failed_reward = {
		token_type = "bronze_tokens",
		token_amount=8
	},
	intensity_overrides = { intensity_add_per_percent_dmg_taken = 0.75*2 },
	pacing_overrides = { peak_intensity_threshold = 50 },
	completed_frame_texture = "map_frame_02",
	required_power_level = 0,
	power_level_cap = 500,
	power_level_max_target = 500,
	xp_multiplier = 1.25,
	max_chest_power_level = 200,
	weave_settings = {
		experience_reward_on_complete = 400,
	}
}

DifficultySettings.harder = {
	max_hp = 150,
	wounds = 2,
	allow_respawns = true,
	display_name = "difficulty_harder",
	display_image = "difficulty_option_4",
	description = "difficulty_harder_desc",
	rank = 4,
	slot_healthkit = nil,
	slot_potion = nil,
	slot_grenade = nil,
	friendly_fire_melee = false,
	friendly_fire_ranged = true,
	friendly_fire_multiplier = 0.1,
	chance_of_shield_vermin_patrol = 1,
	amount_shield_vermin_patrol = 2,
	respawn = {
		health_percentage = 0.5,
		temporary_health_percentage = 0.0,
		ammo_melee = 0.5,
		ammo_ranged = 0.5,
	},
	stagger_modifier = 1.0,
	min_stagger_damage_coefficient = 1.0,
	stagger_damage_multiplier = 0.2,
	level_failed_reward = {
		token_type = "bronze_tokens",
		token_amount=8
	},
	intensity_overrides = { intensity_add_per_percent_dmg_taken = 0.5*2 },
	pacing_overrides = { peak_intensity_threshold = 55 },
	completed_frame_texture = "map_frame_03",
	required_power_level = 385,
	power_level_cap = 800,
	power_level_max_target = 300,
	xp_multiplier = 1.5,
	max_chest_power_level = 300,
	weave_settings = {
		experience_reward_on_complete = 400,
	}
}

DifficultySettings.hardest = {
	max_hp = 100,
	wounds = 2,
	allow_respawns = true,
	display_name = "difficulty_hardest",
	display_image = "difficulty_option_5",
	description = "difficulty_hardest_desc",
	rank = 5,
	slot_healthkit = nil,
	slot_potion = nil,
	slot_grenade = nil,
	friendly_fire_melee = false,
	friendly_fire_ranged = true,
	friendly_fire_multiplier = 0.25,
	chance_of_shield_vermin_patrol = 1,
	amount_shield_vermin_patrol = 2,
	respawn = {
		health_percentage = 0.5,
		temporary_health_percentage = 0.25,
		ammo_melee = 0.5,
		ammo_ranged = 0.5,
	},
	stagger_modifier = 0.9,
	min_stagger_damage_coefficient = 1.0,
	stagger_damage_multiplier = 0.2,
	level_failed_reward = {
		token_type = "silver_tokens",
		token_amount=8
	},
	intensity_overrides = { intensity_add_per_percent_dmg_taken = 0.25*2 },
	pacing_overrides = { peak_intensity_threshold = 70 },
	completed_frame_texture = "map_frame_04",
	required_power_level = 585,
	power_level_cap = 935,
	power_level_max_target = 400,
	xp_multiplier = 1.75,
	max_chest_power_level = 300,
	weave_settings = {
		experience_reward_on_complete = 400,
	}
}

DifficultySettings.cataclysm = {
	max_hp = 100,
	wounds = 2,
	allow_respawns = true,
	display_name = "difficulty_cataclysm",
	display_image = "difficulty_option_6",
	description = "difficulty_cataclysm_desc",
	rank = 6,
	slot_healthkit = nil,
	slot_potion = nil,
	slot_grenade = nil,
	friendly_fire_melee = false,
	friendly_fire_ranged = true,
	friendly_fire_multiplier = 0.25,
	chance_of_shield_vermin_patrol = 1,
	amount_shield_vermin_patrol = 2,
	respawn = {
		health_percentage = 0.5,
		temporary_health_percentage = 0.25,
		ammo_melee = 0.5,
		ammo_ranged = 0.5,
	},
	stagger_modifier = 0.75,
	min_stagger_damage_coefficient = 1.0,
	stagger_damage_multiplier = 0.2,
	level_failed_reward = {
		token_type = "silver_tokens",
		token_amount=8
	},
	intensity_overrides = { intensity_add_per_percent_dmg_taken = 0.25*2 },
	pacing_overrides = { peak_intensity_threshold = 70 },
	completed_frame_texture = "map_frame_05",
	required_power_level = 685,
	power_level_cap = 2000,
	power_level_max_target = 100,
	xp_multiplier = 1.75,
	max_chest_power_level = 300,
	weave_settings = {
		experience_reward_on_complete = 400,
	},
	dlc_requirement = "scorpion",
	extra_requirement_name = "kill_all_lords_on_legend",
	show_warning = true,
	button_textures = {
		background = "difficulty_cataclysm_button_background",
		lit_texture = "scorpion_icon_lit",
		unlit_texture = "scorpion_icon_unlit",
	},
}

DifficultySettings.cataclysm_2 = {
	fallback_difficulty = "cataclysm",
	max_hp = 100,
	wounds = 2,
	allow_respawns = true,
	display_name = "difficulty_cataclysm_2",
	display_image = "difficulty_option_6",
	description = "difficulty_cataclysm_desc",
	rank = 7,
	slot_healthkit = nil,
	slot_potion = nil,
	slot_grenade = nil,
	friendly_fire_melee = false,
	friendly_fire_ranged = true,
	friendly_fire_multiplier = 0.25,
	chance_of_shield_vermin_patrol = 1,
	amount_shield_vermin_patrol = 2,
	respawn = {
		health_percentage = 0.25,
		temporary_health_percentage = 0.5,
		ammo_melee = 0.5,
		ammo_ranged = 0.5,
	},
	stagger_modifier = 0.6,
	min_stagger_damage_coefficient = 1.0,
	stagger_damage_multiplier = 0.3,
	level_failed_reward = {
		token_type = "silver_tokens",
		token_amount=8
	},
	intensity_overrides = { intensity_add_per_percent_dmg_taken = 0.25*2 },
	pacing_overrides = { peak_intensity_threshold = 70 },
	completed_frame_texture = "map_frame_05",
	required_power_level = 685,
	power_level_cap = 2000,
	power_level_max_target = 100,
	xp_multiplier = 1.75,
	max_chest_power_level = 300,
	weave_settings = {
		experience_reward_on_complete = 400,
	},
	dlc_requirement = "scorpion",
	extra_requirement_name = "kill_all_lords_on_legend",
	show_warning = true,
	button_textures = {
		background = "difficulty_cataclysm_button_background",
		lit_texture = "scorpion_icon_lit",
		unlit_texture = "scorpion_icon_unlit",
	},
}

DifficultySettings.cataclysm_3 = {
	fallback_difficulty = "cataclysm",
	max_hp = 100,
	wounds = 2,
	allow_respawns = true,
	display_name = "difficulty_cataclysm_3",
	display_image = "difficulty_option_6",
	description = "difficulty_cataclysm_desc",
	rank = 8,
	slot_healthkit = nil,
	slot_potion = nil,
	slot_grenade = nil,
	friendly_fire_melee = false,
	friendly_fire_ranged = true,
	friendly_fire_multiplier = 0.25,
	chance_of_shield_vermin_patrol = 1,
	amount_shield_vermin_patrol = 2,
	respawn = {
		health_percentage = 0.1,
		temporary_health_percentage = 0.65,
		ammo_melee = 0.5,
		ammo_ranged = 0.5,
	},
	stagger_modifier = 0.6,
	min_stagger_damage_coefficient = 1.0,
	stagger_damage_multiplier = 0.5,
	level_failed_reward = {
		token_type = "silver_tokens",
		token_amount=8
	},
	intensity_overrides = { intensity_add_per_percent_dmg_taken = 0.25*2 },
	pacing_overrides = { peak_intensity_threshold = 70 },
	completed_frame_texture = "map_frame_05",
	required_power_level = 685,
	power_level_cap = 2000,
	xp_multiplier = 1.75,
	max_chest_power_level = 300,
	weave_settings = {
		experience_reward_on_complete = 400,
	},
	dlc_requirement = "scorpion",
	extra_requirement_name = "kill_all_lords_on_legend",
	show_warning = true,
	button_textures = {
		background = "difficulty_cataclysm_button_background",
		lit_texture = "scorpion_icon_lit",
		unlit_texture = "scorpion_icon_unlit",
	},
}

DifficultySettings.versus_base = {
	fallback_difficulty = "hard",
	rank = 9,

	max_hp = 150,
	wounds = 5,
	no_wound_dependent_temp_hp_degen = true,
	percent_health_on_revive = 0.25,
	percent_temp_health_on_revive = 0.25,
	allow_respawns = true,
	display_name = "difficulty_versus",
	display_image = "difficulty_option_2",
	description = "difficulty_versus_desc",
	slot_healthkit = nil,
	slot_potion = nil,
	slot_grenade = nil,
	friendly_fire_melee = false,
	friendly_fire_ranged = false,
	chance_of_shield_vermin_patrol = 0.3,
	amount_shield_vermin_patrol = 2,
	respawn = {
		health_percentage = 0.5,
		temporary_health_percentage = 0.0,
		ammo_melee = 0.5,
		ammo_ranged = 0.5,
	},
	stagger_modifier = 1.0,
	min_stagger_damage_coefficient = 1.0,
	stagger_damage_multiplier = 0.2,
	level_failed_reward = {
		token_type = "iron_tokens",
		token_amount=8
	},
	completed_frame_texture = "map_frame_01",
	required_power_level = 0,
	power_level_cap = 400,
	power_level_max_target = 400,
	xp_multiplier = 1,
	max_chest_power_level = 100,
	always_damage_heavy = true,
	knocked_down_damage_multiplier = 0.5,
	damage_percent_cap = 1, 
	weave_settings = {
		experience_reward_on_complete = 400,
	},	
}

do
	for name,setting in pairs(DifficultySettings) do
		setting.difficulty = name
	end
end

ExtraDifficultyRequirements = {
	kill_all_lords_on_legend = {
		requirement_function = function(joining_existing_game)
			if Development.parameter("unlock_all_difficulties")  then 
				return  true
			end

			if joining_existing_game then
				return true
			end
			
			local backend_stats = Managers.backend:get_stats()
			local champion_completed = 		( tonumber(backend_stats["kill_chaos_exalted_champion_scorpion_hardest"]) 	 	or 0) 	>= 5
			local sorcerer_completed = 		( tonumber(backend_stats["kill_chaos_exalted_sorcerer_scorpion_hardest"]) 	 	or 0) 	>= 5
			local gray_seer_completed = 	( tonumber(backend_stats["kill_skaven_grey_seer_scorpion_hardest"]) 			or 0) 	>= 5
			local storm_vermin_completed = 	( tonumber(backend_stats["kill_skaven_storm_vermin_warlord_scorpion_hardest"]) 	or 0) 	>= 5
			local difficulty_approved = champion_completed and sorcerer_completed and gray_seer_completed and storm_vermin_completed
			
			return difficulty_approved
		end,
		description_text = "achv_scorpion_cataclysm_unlock_kill_all_lords_desc",
	},
}


DifficultyRanks = {}
DifficultyRankLookup = {}

MinimumDifficultyRank = math.huge
MaximumDifficultyRank = 0

for key, settings in pairs( DifficultySettings ) do
	DifficultyRanks[#DifficultyRanks + 1] = settings.rank

	DifficultyRankLookup[settings.rank] = key
	DifficultyRankLookup[key] = settings.rank

	MinimumDifficultyRank = math.min(MinimumDifficultyRank, settings.rank)
	MaximumDifficultyRank = math.max(MaximumDifficultyRank, settings.rank)
end

Difficulties = {
	"normal",
	"hard",
	"harder",
	"hardest",
	"cataclysm",
	"cataclysm_2",
	"cataclysm_3",
	"versus_base", 
}

DefaultDifficulties = {
	"normal",
	"hard",
	"harder",
	"hardest",
	"cataclysm",
}

DifficultyMapping = {
	normal = "recruit",
	hard = "veteran",
	harder = "champion",
	hardest = "legend",
	cataclysm = "cataclysm"
}

DefaultDifficultyLookup = table.mirror_array(DefaultDifficulties)
DifficultyLookup = table.mirror_array(Difficulties)

DefaultStartingDifficulty = "hard"
DefaultQuickPlayStartingDifficulty = "normal"
DefaultAdventureModeStartingDifficulty = "normal"

require "scripts/settings/difficulty_tweak"

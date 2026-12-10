AchievementTemplates.achievements.scorpion_bestigor_charge_chaos_warrior = {
	name = "achv_scorpion_bestigor_charge_chaos_warrior_name",
	desc = "achv_scorpion_bestigor_charge_chaos_warrior_desc",
	
	icon = "achievement_trophy_scorpion_bestigor_charge_chaos_warrior",
	
	
	required_dlc = "scorpion",
	display_completion_ui = true,
	completed = function(statistics_db, stats_id)
		return statistics_db:get_persistent_stat(stats_id, "scorpion_bestigor_charge_chaos_warrior") > 0
	end,








}

AchievementTemplates.achievements.scorpion_kill_minotaur_farmlands_oak = {
	name = "achv_scorpion_kill_minotaur_farmlands_oak_name",
	desc = "achv_scorpion_kill_minotaur_farmlands_oak_desc",
	
	icon = "achievement_trophy_scorpion_kill_minotaur_farmlands_oak",
	
	
	required_dlc = "scorpion",
	display_completion_ui = true,
	completed = function(statistics_db, stats_id)
		return statistics_db:get_persistent_stat(stats_id, "scorpion_kill_minotaur_farmlands_oak") > 0
	end,








}

AchievementTemplates.achievements.scorpion_kill_archers_kill_minotaur = {
	name = "achv_scorpion_kill_archers_kill_minotaur_name",
	desc = "achv_scorpion_kill_archers_kill_minotaur_desc",
	
	icon = "achievement_trophy_scorpion_kill_archers_kill_minotaur",
	
	
	required_dlc = "scorpion",
	display_completion_ui = true,
	completed = function(statistics_db, stats_id)
		return statistics_db:get_persistent_stat(stats_id, "scorpion_kill_archers_kill_minotaur") > 0
	end,








}

AchievementTemplates.achievements.scorpion_keep_standard_bearer_alive = {
	name = "achv_scorpion_keep_standard_bearer_alive_name",
	desc = function()
		return string.format(Localize("achv_scorpion_keep_standard_bearer_alive_desc"), QuestSettings.standard_bearer_alive_seconds)
	end,
	
	icon = "achievement_trophy_scorpion_keep_standard_bearer_alive",
	
	
	required_dlc = "scorpion",
	display_completion_ui = true,
	completed = function(statistics_db, stats_id)
		return statistics_db:get_persistent_stat(stats_id, "scorpion_keep_standard_bearer_alive") > 0
	end,








}

AchievementTemplates.achievements.scorpion_slay_gors_warpfire_damage = {
	name = "achv_scorpion_slay_gors_warpfire_damage_name",
	desc = function()
		return string.format(Localize("achv_scorpion_slay_gors_warpfire_damage_desc"), QuestSettings.num_gors_killed_by_warpfire)
	end,
	
	icon = "achievement_trophy_scorpion_slay_gors_warpfire_damage",
	
	
	required_dlc = "scorpion",
	display_completion_ui = true,
	completed = function(statistics_db, stats_id)
		return statistics_db:get_persistent_stat(stats_id, "scorpion_slay_gors_warpfire_damage") > 0
	end,








}

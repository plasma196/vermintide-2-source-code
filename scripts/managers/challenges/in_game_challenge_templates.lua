InGameChallengeTemplates = InGameChallengeTemplates or {}











 

InGameChallengeTemplates.kill_enemies = {
	description = "challenge_description_kill_enemies_01",
	default_target = 3,
	events = {
		on_player_killed_enemy = function( t, data, killing_blow, breed_killed, ai_unit )
			return 1
		end,
	},
}

InGameChallengeTemplates.kill_elites = {
	description = "challenge_description_kill_elites_01",
	default_target = 20,
	events = {
		on_player_killed_enemy = function( t, data, killing_blow, breed_killed, ai_unit )
			if breed_killed.elite then
				return 1
			end
		end,
	},
}

InGameChallengeTemplates.kill_specials = {
	description = "challenge_description_kill_specials_01",
	default_target = 10,
	events = {
		on_player_killed_enemy = function( t, data, killing_blow, breed_killed, ai_unit )
			if breed_killed.special then
				return 1
			end
		end,
	},
}

InGameChallengeTemplates.kill_monsters = {
	description = "challenge_description_kill_monsters_01",
	default_target = 1,
	events = {
		on_player_killed_enemy = function( t, data, killing_blow, breed_killed, ai_unit )
			if breed_killed.boss then
				return 1
			end
		end,
	},
}

InGameChallengeTemplates.find_tome = {
	description = "challenge_description_find_tome_01",
	default_target = 1,
	events = {
		player_pickup_tome = function( t, data, player )
			return 1
		end,
	},
}

InGameChallengeTemplates.find_grimoire = {
	description = "challenge_description_find_grimoire_01",
	default_target = 1,
	events = {
		player_pickup_grimoire = function( t, data, player )
			return 1
		end,
	},
}

InGameChallengeTemplates.kill_roamers = {
	description = "challenge_description_kill_roamers_01",
	default_target = 1,
	events = {
		on_player_killed_enemy = function( t, data, killing_blow, breed_killed, ai_unit )
			if not (breed_killed.boss or breed_killed.special or breed_killed.elite) then
				return 1
			end
		end,
	},
}

for _, dlc in pairs(DLCSettings) do
	local ingame_challenge_templates = dlc.ingame_challenge_templates
	if ingame_challenge_templates then
		table.merge(InGameChallengeTemplates, ingame_challenge_templates)
	end
end
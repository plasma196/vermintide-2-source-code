MusicSettings = {
	combat_music = {
		start_event = "start_music_manager",		
		stop = { group="combat_intensity", state="battle_end", event = "stop_music_defensive_combat" },
		
		default_group_states = { combat_intensity="low_battle", game_state="explore", boss_state="no_boss", player_state="normal" },

		parameters = {},

		















 

		game_state_voice_thresholds = {
			default = -55,
			horde = -40,

		},

		set_flags = {"in_level", "combat_music_enabled"},
		unset_flags = {},

		ingame_only = true,
	},
}

CombatMusic = {
	minimum_enemies = 5,
	minimum_intensity = 40,
}

IntensityThresholds = {
	{threshold=0,  state="low_battle"},
	{threshold=10, state="med_battle"},
	{threshold=40, state="high_battle"},
}


SyncedMusicFlags =  {
	
}

SyncedMusicGroupFlags = table.mirror_array_inplace({
	"combat_intensity",
	"game_state",
	"boss_state",
	"override",
	"dlc_dwarf_fest", 
})


BossFightMusicIntensity = {
	{
		max_distance = 6,
		state = "close"
	},
	{
		max_distance = 10,
		state = "medium",
	},
	{
		max_distance = math.huge,
		state = "far",
	},
	default_state = "default",
	group_name = "boss_fight",
	additional_contributing_units = {
		"chaos_warrior",
	},
}
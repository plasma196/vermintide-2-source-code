









local base_character_states = {
	"EnemyCharacterStateDead",
	"EnemyCharacterStateInteracting",
	"EnemyCharacterStateInspecting",
	"EnemyCharacterStateDodging",
	"EnemyCharacterStateCatapulted",
	"EnemyCharacterStateStunned",
	"EnemyCharacterStateUsingTransport",
	"EnemyCharacterStateInVortex",
	"EnemyCharacterStateLunging",
	"EnemyCharacterStateLeaping",
	"EnemyCharacterStateClimbing",
	"EnemyCharacterStateTunneling",
	"EnemyCharacterStateSpawning",
	"EnemyCharacterStateJumpAcross",
	"EnemyCharacterStateStaggered",
}
local base_camera_states = {
	"CameraStateIdle",
	"CameraStateFollow",
	"CameraStateFollowThirdPerson",
	"CameraStateFollowAttract",
	"CameraStateFollowThirdPersonLedge",
	"CameraStateFollowThirdPersonOverShoulder",
	"CameraStateFollowThirdPersonSmartClimbing",
	"CameraStateFollowThirdPersonTunneling",
	"CameraStateFollowChaosSpawnGrabbed",
	"CameraStateObserver",
	"CameraStateInteraction",
}







                                                                     
local VSProfiles =
{
	
	{
		affiliation = "dark_pact",
		careers = {
			CareerSettings.vs_undecided,
		},
		
		display_name = "vs_undecided",
		character_vo = "vs_undecided",
		
		character_name = "vs_undecided",
		ingame_display_name = "vs_undecided",
		ingame_short_display_name = "vs_undecided",
		
		base_character_states = {"PlayerCharacterStateDead"},
		base_camera_states = base_camera_states,
		dialogue_faction = "enemy",
	},
	
	{
		affiliation = "dark_pact",
		role = "special",
		enemy_role = "area_damage",
		breed = PlayerBreeds.vs_poison_wind_globadier,
		player_check_for_jumps = true,
		display_name = "vs_poison_wind_globadier",
		character_vo = "vs_poison_wind_globadier",
		unit_name = "dwarf_ranger",
		career_voice_parameter = "dwarf_career_voice_effect",
		career_voice_parameter_values = {
			0,
			100,
			50,
		},
		character_name = "vs_poison_wind_globadier",
		ingame_display_name = "vs_poison_wind_globadier",
		ingame_short_display_name = "vs_poison_wind_globadier",
		ui_portrait = "unit_frame_portrait_vs_poison_wind_globadier",
		ui_portrait_small = "portrait_enemy_globadier_versus",

		default_wielded_slot = "slot_melee",
		room_profile = RoomProfiles.dwarf_ranger,
		first_person_heights = {
			stand = 1.5,
			crouch = 1.0,
			knocked_down = 0.7,
			grabbed_by_tentacle = 1.70,
		},
		careers = {
			CareerSettings.vs_poison_wind_globadier,
		},
		unit_template_name = "player_unit_dark_pact",
		aim_template = "enemy_character",
		mover_profile = "filter_player_mover_pactsworn",

		base_character_states = base_character_states,
		base_camera_states = base_camera_states,
		dialogue_faction = "enemy",
	},
	
	{
		affiliation = "dark_pact",
		role = "special",
		enemy_role = "disabler",
		breed = PlayerBreeds.vs_gutter_runner,
		player_check_for_jumps = true,
		display_name = "vs_gutter_runner",
		character_vo = "vs_gutter_runner", 
		unit_name = "witch_hunter",
		career_voice_parameter = "victor_career_voice_effect",
		career_voice_parameter_values = {
			0,
			100,
			50,
		},
		character_name = "vs_gutter_runner",
		ingame_display_name = "vs_gutter_runner",
		ingame_short_display_name = "vs_gutter_runner",
		ui_portrait = "unit_frame_portrait_vs_gutter_runner",
		ui_portrait_small = "portrait_enemy_gutter_runner_versus",

		default_wielded_slot = "slot_melee",
		room_profile = RoomProfiles.witch_hunter,
		first_person_heights = {
			stand = 1,
			crouch = 0.5,
			knocked_down = 1,
			grabbed_by_tentacle = 1.90,
		},
		careers = {
			CareerSettings.vs_gutter_runner,
		},
		unit_template_name = "player_unit_dark_pact",
		aim_template = "enemy_character",
		mover_profile = "filter_player_mover_pactsworn",

		base_character_states = base_character_states,
		base_camera_states = base_camera_states,
		dialogue_faction = "enemy",

		dead_player_destroy_time = 0,
	},
	
	{
		affiliation = "dark_pact",
		role = "special",
		enemy_role = "disabler",
		breed = PlayerBreeds.vs_packmaster,
		player_check_for_jumps = true,
		display_name = "vs_packmaster",
		character_vo = "vs_packmaster",
		unit_name = "way_watcher",
		career_voice_parameter = "kerillian_career_voice_effect",
		career_voice_parameter_values = {
			0,
			100,
			50,
		},
		character_name = "vs_packmaster",
		ingame_display_name = "vs_packmaster",
		ingame_short_display_name = "vs_packmaster",
		ui_portrait = "unit_frame_portrait_vs_packmaster",
		ui_portrait_small = "portrait_enemy_packmaster_versus",
		default_wielded_slot = "slot_melee",
		room_profile = RoomProfiles.wood_elf,
		first_person_heights = {
			stand = 1.2,
			crouch = 1,
			knocked_down = 1,
			grabbed_by_tentacle = 1.70,
		},
		careers = {
			CareerSettings.vs_packmaster,
		},
		unit_template_name = "player_unit_dark_pact",
		aim_template = "enemy_character",
		mover_profile = "filter_player_mover_pactsworn",

		base_character_states = base_character_states,
		base_camera_states = base_camera_states,
		dialogue_faction = "enemy",
	},



































































































































	
	{
		affiliation = "dark_pact",
		role = "special",
		enemy_role = "area_damage",
		breed = PlayerBreeds.vs_ratling_gunner,
		player_check_for_jumps = true,
		display_name = "vs_ratling_gunner",
		character_vo = "vs_ratling_gunner",
		unit_name = "dwarf_ranger",
		career_voice_parameter = "dwarf_career_voice_effect",
		career_voice_parameter_values = {
			0,
			100,
			50,
		},
		character_name = "vs_ratling_gunner",
		ingame_display_name = "vs_ratling_gunner",
		ingame_short_display_name = "vs_ratling_gunner",
		ui_portrait = "unit_frame_portrait_vs_ratling_gunner",
		ui_portrait_small = "unit_frame_portrait_enemy_ratling_gunner",

		default_wielded_slot = "slot_melee",
		room_profile = RoomProfiles.dwarf_ranger,
		first_person_heights = {
			stand = 1.5,
			crouch = 1.0,
			knocked_down = 0.7,
			grabbed_by_tentacle = 1.70,
		},
		careers = {
			CareerSettings.vs_ratling_gunner,
		},
		unit_template_name = "player_unit_dark_pact",
		aim_template = "enemy_character",
		mover_profile = "filter_player_mover_pactsworn",

		base_character_states = base_character_states,
		base_camera_states = base_camera_states,
		dialogue_faction = "enemy",
	},
	
	{
		affiliation = "dark_pact",
		role = "special",
		enemy_role = "area_damage",
		breed = PlayerBreeds.vs_warpfire_thrower,
		player_check_for_jumps = true,
		display_name = "vs_warpfire_thrower",
		character_vo = "vs_warpfire_thrower",
		unit_name = "dwarf_ranger",
		career_voice_parameter = "dwarf_career_voice_effect",
		career_voice_parameter_values = {
			0,
			100,
			50,
		},
		character_name = "vs_warpfire_thrower",
		ingame_display_name = "vs_warpfire_thrower",
		ingame_short_display_name = "vs_warpfire_thrower",
		ui_portrait = "unit_frame_portrait_vs_warpfire_thrower",
		ui_portrait_small = "portrait_enemy_warpfire_versus",

		default_wielded_slot = "slot_melee",
		room_profile = RoomProfiles.dwarf_ranger,
		first_person_heights = {
			stand = 1.5,
			crouch = 1.0,
			knocked_down = 0.7,
			grabbed_by_tentacle = 1.70,
		},
		careers = {
			CareerSettings.vs_warpfire_thrower,
		},
		unit_template_name = "player_unit_dark_pact",
		aim_template = "enemy_character",
		mover_profile = "filter_player_mover_pactsworn",

		base_character_states = base_character_states,
		base_camera_states = base_camera_states,
		dialogue_faction = "enemy",
	},
	
	{
		affiliation = "dark_pact",
		role = "boss",
		breed = PlayerBreeds.vs_chaos_troll,
		enemy_role = "boss",
		player_check_for_jumps = true,
		display_name = "vs_chaos_troll",
		character_vo = "vs_chaos_troll",
		unit_name = "dwarf_ranger",
		career_voice_parameter = "dwarf_career_voice_effect",
		career_voice_parameter_values = {
			0,
			100,
			50,
		},
		character_name = "vs_chaos_troll",
		ingame_display_name = "vs_chaos_troll",
		ingame_short_display_name = "vs_chaos_troll",
		ui_portrait = "unit_frame_portrait_vs_chaos_troll",
		ui_portrait_small = "unit_frame_portrait_enemy_chaos_troll",

		default_wielded_slot = "slot_melee",
		room_profile = RoomProfiles.dwarf_ranger,
		first_person_heights = {
			stand = 2.7,
			crouch = 1.5,
			knocked_down = 0.7,
			grabbed_by_tentacle = 1.70,
		},
		careers = {
			CareerSettings.vs_chaos_troll,
		},
		unit_template_name = "player_unit_dark_pact",
		aim_template = "enemy_character",
		mover_profile = "filter_player_mover_pactsworn",

		base_character_states = base_character_states,
		base_camera_states = base_camera_states,
		dialogue_faction = "enemy",
		supports_motion_sickness_modes = true,
	},






















































































	
	{
		affiliation = "dark_pact",
		role = "boss",
		breed = nil,
		enemy_role = "boss",
		player_check_for_jumps = true,
		display_name = "vs_rat_ogre",
		character_vo = "vs_rat_ogre",
		unit_name = "dwarf_ranger",
		career_voice_parameter = "dwarf_career_voice_effect",
		career_voice_parameter_values = {
			0,
			100,
			50,
		},
		character_name = "vs_rat_ogre",
		ingame_display_name = "vs_rat_ogre",
		ingame_short_display_name = "vs_rat_ogre",
		ui_portrait = "unit_frame_portrait_vs_rat_ogre",
		ui_portrait_small = "unit_frame_portrait_enemy_rat_ogre",

		default_wielded_slot = "slot_melee",
		room_profile = RoomProfiles.dwarf_ranger,
		first_person_heights = {
			stand = 2.2,
			crouch = 1.5,
			knocked_down = 0.7,
			grabbed_by_tentacle = 1.70,
		},
		careers = {
			CareerSettings.vs_rat_ogre,
		},
		unit_template_name = "player_unit_dark_pact",
		aim_template = "enemy_character",
		mover_profile = "filter_player_mover_pactsworn",

		base_character_states = base_character_states,
		base_camera_states = base_camera_states,
		dialogue_faction = "enemy",
	},
	
	
	{
		affiliation = "spectators",
		display_name = "spectator",
		role = "spectator",
		careers = {
			CareerSettings.spectator,
		},
		base_character_states = {"PlayerCharacterStateDead"},
		base_camera_states = {"CameraStateIdle", "CameraStateObserverSpectator"},
	},
}

return VSProfiles

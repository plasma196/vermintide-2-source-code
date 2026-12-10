local TerrorEventUtils = require("scripts/settings/terror_events/terror_event_utils")

local num_spawned_enemies = TerrorEventUtils.num_spawned_enemies

local terror_event_blueprints = {
    tutorial_spawn_manually = {
		{ "spawn_at_raw", spawner_id = "manual_spawner_01", breed_name="chaos_raider" },
	},

	tutorial_disable_pacing = {
		{ "control_pacing", enable = false },
		{ "control_specials", enable = false },
	},

	tutorial_enable_pacing = {
		{ "control_pacing", enable = true },
		{ "control_specials", enable = true },
	},

	tutorial_wave = {
		{ "set_master_event_running", name = "tutorial_wave" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "play_stinger", stinger_name = "enemy_horde_chaos_stinger"},
		{ "delay", duration = 2 },
		{ "event_horde", spawner_id = "directional", composition_type="plaza_wave_1_01" },
		{ "event_horde", spawner_id = "directional", composition_type="plaza_wave_1_02" },
		{ "delay", duration = 10 },
		{ "continue_when", condition = function( t ) return num_spawned_enemies() < 3 end, duration = 100 },
		{ "flow_event", flow_event_name="tutorial_wave_complete" },
	},

}

return { terror_event_blueprints }
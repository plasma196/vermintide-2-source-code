local TerrorEventUtils = require("scripts/settings/terror_events/terror_event_utils")

local count_event_breed = TerrorEventUtils.count_event_breed
local num_spawned_enemies = TerrorEventUtils.num_spawned_enemies

local HARD = TerrorEventUtils.HARD
local HARDER = TerrorEventUtils.HARDER
local HARDEST = TerrorEventUtils.HARDEST


local function setup_grudgemarked_stormfiend( optional_data, difficulty, breed_name, event, difficulty_tweak, enhancement_list )
	local base_grudgemark_name = "termite_base"
	local list = optional_data.enhancements or { }
	list[#list+1] = BreedEnhancements[base_grudgemark_name]
	
	optional_data.enhancements = list

	return optional_data
end


local terror_event_blueprints = {
	pacing_off = {
		{ "control_pacing", enable = false },
		{ "control_specials", enable = false },
		{ "control_hordes", enable = false },
	},

	pacing_on = {
		{ "control_pacing", enable = true },
		{ "control_specials", enable = true },
		{ "control_hordes", enable = true },
	},

	pacing_only_specials = {
		{ "control_pacing", enable = false },
		{ "control_specials", enable = true },
	},

	enable_special_pacing = {
		{ "control_specials", enable = true },
	},

	disable_special_pacing = {
		{ "control_specials", enable = false },
	},

	enable_hordes_pacing = {
		{ "control_hordes", enable = true },
	},

	disable_hordes_pacing = {
		{ "control_hordes", enable = false },
	},


	termite_lvl3_guards_start = {
		{ "spawn_at_raw", spawner_id = "start_guards_1", breed_name="skaven_storm_vermin_commander" },
	},


	spotlight_triggered_broken = {
		{ "set_master_event_running", name = "spotlight_triggered_broken" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "spawn_patrol", patrol_template="spline_patrol", formations = {"storm_vermin_two_column"}, splines = {"event_1"}, spline_type = "event" },
		{ "delay", duration = 5},
		
		{ "spawn_special", spawner_id = "broken_spotlight", breed_name={"skaven_ratling_gunner","skaven_gutter_runner"}, amount =  {1,2} },
		{ "delay", duration = 3, },
		{ "spawn_at_raw", spawner_id = "broken_spotlight", breed_name="skaven_storm_vermin_commander", difficulty_requirement = HARD },
		{ "delay", duration = 2, },
		{ "spawn_at_raw", spawner_id = "broken_spotlight", breed_name="skaven_pack_master", difficulty_requirement = HARDER },
		{ "delay", duration = 2, },
		{ "spawn_at_raw", spawner_id = "broken_spotlight", breed_name="skaven_poison_wind_globadier", difficulty_requirement = HARDEST },
		{ "delay", duration = 2, },
		
		{ "delay", duration = 5, },
		{ "control_specials", enable = true },
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 5 and count_event_breed( "skaven_slave"  ) < 5 and count_event_breed( "skaven_storm_vermin"  ) < 1 and count_event_breed( "skaven_storm_vermin_with_shield"  ) < 1 end, duration = 90 },
		{ "delay", duration = 30, },
		{ "flow_event", flow_event_name="spotlight_broken_done"},
	},


	spotlight_triggered_spot_1 = {
		{ "set_master_event_running", name = "spotlight_triggered_spot_1" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "spawn_patrol", patrol_template="spline_patrol", formations = {"storm_vermin_two_column"}, splines = {"event_2"}, spline_type = "event" },
		{ "delay", duration = 5},
		
		{ "spawn_special", spawner_id = "first_spotlight", breed_name={"skaven_ratling_gunner","skaven_gutter_runner"}, amount =  {1,2} },
		{ "delay", duration = 3, },
		{ "spawn_at_raw", spawner_id = "first_spotlight", breed_name="skaven_storm_vermin_commander", difficulty_requirement = HARD },
		{ "delay", duration = 2, },
		{ "spawn_at_raw", spawner_id = "first_spotlight", breed_name="skaven_pack_master", difficulty_requirement = HARDER },
		{ "delay", duration = 2, },
		{ "spawn_at_raw", spawner_id = "first_spotlight", breed_name="skaven_poison_wind_globadier", difficulty_requirement = HARDEST },
		{ "delay", duration = 2, },
		
		{ "delay", duration = 5, },
		{ "control_specials", enable = true },
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 5 and count_event_breed( "skaven_slave"  ) < 5 and count_event_breed( "skaven_storm_vermin"  ) < 1 and count_event_breed( "skaven_storm_vermin_with_shield"  ) < 1 end, duration = 90 },
		{ "delay", duration = 30, },
		{ "flow_event", flow_event_name="spotlight_spot_2_done"},
	},


	spotlight_triggered_spot_2 = {
		{ "set_master_event_running", name = "spotlight_triggered_spot_2" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "spawn_patrol", patrol_template="spline_patrol", formations = {"storm_vermin_two_column"}, splines = {"event_3"}, spline_type = "event" },
		{ "delay", duration = 5},
		
		{ "spawn_special", spawner_id = "second_spotlight", breed_name={"skaven_ratling_gunner","skaven_gutter_runner"}, amount =  {1,2} },
		{ "delay", duration = 3, },
		{ "spawn_at_raw", spawner_id = "second_spotlight", breed_name="skaven_storm_vermin_commander", difficulty_requirement = HARD },
		{ "delay", duration = 2, },
		{ "spawn_at_raw", spawner_id = "second_spotlight", breed_name="skaven_pack_master", difficulty_requirement = HARDER },
		{ "delay", duration = 2, },
		{ "spawn_at_raw", spawner_id = "second_spotlight", breed_name="skaven_poison_wind_globadier", difficulty_requirement = HARDEST },
		{ "delay", duration = 2, },
		
		{ "delay", duration = 5, },
		{ "control_specials", enable = true },
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 5 and count_event_breed( "skaven_slave"  ) < 5 and count_event_breed( "skaven_storm_vermin"  ) < 1 and count_event_breed( "skaven_storm_vermin_with_shield"  ) < 1 end, duration = 90 },
		{ "delay", duration = 30, },
		{ "flow_event", flow_event_name="spotlight_spot_3_done"},
	},

	spotlight_ratlings = {
		{ "set_master_event_running", name = "spotlight_ratlings" },
		{ "delay", duration = 1, },
		{ "spawn_at_raw", spawner_id = "second_ratling_1", breed_name="skaven_ratling_gunner" },
		{ "delay", duration = 1, },
		{ "spawn_at_raw", spawner_id = "second_ratling_2", breed_name="skaven_ratling_gunner" },
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_ratling_gunner"  ) < 2 end },
		{ "flow_event", flow_event_name="second_ratling_done"},
	},


	spotlight_triggered_spot_3 = {
		{ "set_master_event_running", name = "spotlight_triggered_spot_3" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "spawn_patrol", patrol_template="spline_patrol", formations = {"storm_vermin_two_column"}, splines = {"event_4"}, spline_type = "event" },
		{ "delay", duration = 5},
		
		{ "spawn_special", spawner_id = "third_spotlight", breed_name={"skaven_ratling_gunner","skaven_gutter_runner"}, amount =  {1,2} },
		{ "delay", duration = 3, },
		{ "spawn_at_raw", spawner_id = "third_spotlight", breed_name="skaven_storm_vermin_commander", difficulty_requirement = HARD },
		{ "delay", duration = 2, },
		{ "spawn_at_raw", spawner_id = "third_spotlight", breed_name="skaven_pack_master", difficulty_requirement = HARDER },
		{ "delay", duration = 2, },
		{ "spawn_at_raw", spawner_id = "third_spotlight", breed_name="skaven_poison_wind_globadier", difficulty_requirement = HARDEST },
		{ "delay", duration = 2, },
		
		{ "delay", duration = 5, },
		{ "control_specials", enable = true },
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 5 and count_event_breed( "skaven_slave"  ) < 5 and count_event_breed( "skaven_storm_vermin"  ) < 1 and count_event_breed( "skaven_storm_vermin_with_shield"  ) < 1 end, duration = 90 },
		{ "delay", duration = 30, },
		{ "flow_event", flow_event_name="spotlight_spot_4_done"},
	},


	monks_random_statues = {
		{ "set_master_event_running", name = "monks_random_statues" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "event_horde", spawner_id = "monks_statues", composition_type="plague_monks_medium", limit_spawners = 4},
		{ "delay", duration = 10 },
		{ "flow_event", flow_event_name="monks_random_statues_done"},
	},

	monks_random = {
		{ "set_master_event_running", name = "monks_random" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "event_horde", spawner_id = "plague_monks", composition_type="plague_monks_medium", limit_spawners = 4},
		{ "delay", duration = 10 },
		{ "flow_event", flow_event_name="monks_random_done"},
	},




	portal_view_linger = {
		{ "set_master_event_running", name = "portal_view_linger" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "spawn_patrol", patrol_template="spline_patrol", formations = {"storm_vermin_two_column"}, splines = {"event_5"}, spline_type = "event" },
		{ "flow_event", flow_event_name="portal_view_linger_done"},
	},

	termite_lvl3_stormfiend_extra_a = {
		{ "spawn_at_raw", spawner_id = "final_arena_first", breed_name="skaven_storm_vermin_commander" },
		{ "spawn_at_raw", spawner_id = "final_arena_first", breed_name="skaven_storm_vermin_commander" },
		{ "spawn_at_raw", spawner_id = "final_arena_first", breed_name="skaven_storm_vermin_commander", difficulty_requirement = HARD },
		{ "spawn_at_raw", spawner_id = "final_arena_first", breed_name="skaven_storm_vermin_commander", difficulty_requirement = HARDER },
		{ "spawn_at_raw", spawner_id = "final_arena_first", breed_name="skaven_storm_vermin_commander", difficulty_requirement = HARDEST },
		{ "spawn_at_raw", spawner_id = "final_arena_first", breed_name="skaven_storm_vermin_commander", difficulty_requirement = HARDEST },
	},

	termite_lvl3_stormfiend_extra_b = {
		{ "spawn_at_raw", spawner_id = "final_arena_first", breed_name="skaven_pack_master" },
		{ "spawn_at_raw", spawner_id = "final_arena_first", breed_name="skaven_ratling_gunner", difficulty_requirement = HARD },
		{ "spawn_at_raw", spawner_id = "final_arena_first", breed_name="skaven_gutter_runner", difficulty_requirement = HARDER },
		{ "spawn_at_raw", spawner_id = "final_arena_first", breed_name="skaven_pack_master", difficulty_requirement = HARDEST },
		{ "spawn_at_raw", spawner_id = "final_arena_first", breed_name="skaven_ratling_gunner", difficulty_requirement = HARDEST },
	},

	termite_lvl3_stormfiend_extra_c = {
		{ "spawn_at_raw", spawner_id = "final_arena_first", breed_name="skaven_gutter_runner" },
		{ "spawn_at_raw", spawner_id = "final_arena_first", breed_name="skaven_gutter_runner", difficulty_requirement = HARD },
		{ "spawn_at_raw", spawner_id = "final_arena_first", breed_name="skaven_gutter_runner", difficulty_requirement = HARDER },
		{ "spawn_at_raw", spawner_id = "final_arena_first", breed_name="skaven_pack_master", difficulty_requirement = HARDEST },
		{ "spawn_at_raw", spawner_id = "final_arena_first", breed_name="skaven_poison_wind_globadier", difficulty_requirement = HARDEST },
	},

	termite_3_spawn_stormfiends = {
		{ "set_master_event_running", name = "termite_3_stormfiends" },
		{ "spawn_at_raw", spawner_id = "spawner_stormvermin_normal", breed_name="skaven_stormfiend", {1, 1}, optional_data = { spawn_chance = 1, force_boss_health_ui = true }},
        { "delay", duration = 5, },
        { "spawn_at_raw", spawner_id = "spawner_stormvermin_new", breed_name="skaven_rat_ogre", {1, 1}, optional_data = { spawn_chance = 1, force_boss_health_ui = true }},
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_stormfiend"  ) < 1 or count_event_breed( "skaven_rat_ogre"  ) < 1 end },
		{ "flow_event", flow_event_name="termite_3_spawn_end_event_extras"},
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_stormfiend"  ) < 1 and count_event_breed( "skaven_rat_ogre"  ) < 1 end },
		{ "delay", duration = 5, },
		{ "flow_event", flow_event_name="termite_3_spawn_stormfiends_done"},
    },

	termite_3_end_event_1 = {
		{ "set_master_event_running", name = "termite_3_end_event_1" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "disable_kick" },
		{ "event_horde", spawner_id = "final_arena_first", composition_type="event_small" },
		{ "delay", duration = 5},
		{ "event_horde", spawner_id = "final_arena_first", composition_type="event_medium" },
		{ "delay", duration = 5, },
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 5 and count_event_breed( "skaven_slave"  ) < 5 end, duration = 120 },
		{ "flow_event", flow_event_name="termite_03_end_event_01_done"},
	},


	
	termite_3_stage_two = {
		{ "set_master_event_running", name = "termite_3_stage_two" },
		{ "set_freeze_condition", max_active_enemies = 50},
		{ "disable_kick" },
		{ "delay", duration = 3 },
		{ "event_horde", spawner_id = "final_arena_upper", composition_type="plaza_wave_4_04" },
		{ "event_horde", spawner_id = "end_pillar_spawns", composition_type="plaza_wave_4_04" },
		{ "delay", duration = 5 },
		{ "spawn_at_raw", spawner_id = "end_arena_lower", breed_name="skaven_ratling_gunner", difficulty_requirement = HARDEST },
		{ "spawn_at_raw", spawner_id = "final_arena_upper", breed_name="skaven_warpfire_thrower", difficulty_requirement = HARDEST },
		{ "event_horde", spawner_id = "final_arena_upper", composition_type="plaza_wave_4_04" },
		{ "event_horde", spawner_id = "end_arena_lower", composition_type="plaza_wave_4_05" },
		{ "delay", duration = 2 },
		{ "continue_when", condition = function( t ) return num_spawned_enemies() < 6 end, duration = 45 },
		{ "event_horde", spawner_id = "end_pillar_spawns", composition_type="plaza_wave_4_04" },
		{ "event_horde", spawner_id = "end_arena_lower", composition_type="plaza_wave_4_05" },
		{ "delay", duration = 2 },
		{ "spawn_at_raw", spawner_id = "final_arena_upper", breed_name="skaven_poison_wind_globadier" },
		{ "delay", duration = 1 },
		{ "spawn_at_raw", spawner_id = "end_arena_lower", breed_name="skaven_ratling_gunner" },
		{ "delay", duration = 1, difficulty_requirement = HARD },
		{ "spawn_at_raw", spawner_id = "end_arena_lower", breed_name="skaven_poison_wind_globadier", difficulty_requirement = HARD },
		{ "delay", duration = 1, difficulty_requirement = HARD },
		{ "spawn_at_raw", spawner_id = "final_arena_upper", breed_name="skaven_warpfire_thrower", difficulty_requirement = HARD },
		{ "delay", duration = 1, difficulty_requirement = HARDER },
		{ "spawn_at_raw", spawner_id = "end_arena_lower", breed_name="skaven_warpfire_thrower", difficulty_requirement = HARDER },
		{ "continue_when", condition = function( t ) return num_spawned_enemies() < 5 end, duration = 45 },
		{ "event_horde", spawner_id = "final_arena_upper", composition_type="plaza_wave_4_04" },
		{ "event_horde", spawner_id = "end_pillar_spawns", composition_type="plaza_wave_4_04" },
		{ "delay", duration = 2 },
		{ "spawn_at_raw", spawner_id = "final_arena_upper", breed_name="skaven_ratling_gunner" },
		{ "delay", duration = 1 },
		{ "spawn_at_raw", spawner_id = "final_arena_upper", breed_name="skaven_warpfire_thrower" },
		{ "delay", duration = 1 },
		{ "spawn_at_raw", spawner_id = "end_arena_lower", breed_name="skaven_ratling_gunner" },
		{ "delay", duration = 1, difficulty_requirement = HARD },
		{ "spawn_at_raw", spawner_id = "final_arena_upper", breed_name="skaven_warpfire_thrower", difficulty_requirement = HARD },
		{ "delay", duration = 1, difficulty_requirement = HARD },
		{ "spawn_at_raw", spawner_id = "end_arena_lower", breed_name="skaven_ratling_gunner", difficulty_requirement = HARD },
		{ "delay", duration = 2 },
		{ "continue_when", condition = function( t ) return num_spawned_enemies() < 6 end, duration = 45 },
		{ "event_horde", spawner_id = "final_arena_upper", composition_type="plaza_wave_4_05" },
		{ "event_horde", spawner_id = "end_arena_lower", composition_type="plaza_wave_4_05" },
		{ "event_horde", spawner_id = "end_pillar_spawns", composition_type="plaza_wave_4_04" },
		{ "delay", duration = 4 },
		{ "spawn_at_raw", spawner_id = "end_arena_lower", breed_name="skaven_gutter_runner" },
		{ "spawn_at_raw", spawner_id = "final_arena_upper", breed_name="skaven_ratling_gunner", difficulty_requirement = HARD },
		{ "spawn_at_raw", spawner_id = "end_arena_lower", breed_name="skaven_warpfire_thrower", difficulty_requirement = HARDEST },
		{ "continue_when", condition = function( t ) return num_spawned_enemies() < 5 end, duration = 45 },
		{ "flow_event", flow_event_name="termite_03_stage_two_done" },
	},

	termite_3_pillar_spawns = {
		{ "event_horde", spawner_id = "end_pillar_spawns", composition_type="event_medium", limit_spawners=5 },
		{ "delay", duration = 5, },
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 5 and count_event_breed( "skaven_slave"  ) < 5 end, duration = 120 },
		{ "flow_event", flow_event_name="termite_03_pillar_spawns_done"},
	},

	termite_lvl3_portal_guards = {
		{ "spawn_at_raw", spawner_id = "end_event_guards_1", breed_name="skaven_storm_vermin_commander" },
		{ "spawn_at_raw", spawner_id = "end_event_guards_2", breed_name="skaven_storm_vermin_commander" },
		{ "spawn_at_raw", spawner_id = "end_event_guards_3", breed_name="skaven_storm_vermin_commander" },
		{ "spawn_at_raw", spawner_id = "end_event_guards_4", breed_name="skaven_storm_vermin_commander" },
		{ "spawn_at_raw", spawner_id = "end_event_guards_5", breed_name="skaven_storm_vermin_commander", difficulty_requirement = HARD },
		{ "spawn_at_raw", spawner_id = "end_event_guards_6", breed_name="skaven_storm_vermin_commander", difficulty_requirement = HARD },
		{ "spawn_at_raw", spawner_id = "end_event_guards_7", breed_name="skaven_storm_vermin_commander", difficulty_requirement = HARDER },
		{ "spawn_at_raw", spawner_id = "end_event_guards_8", breed_name="skaven_storm_vermin_commander", difficulty_requirement = HARDER },
	},

	termite_lvl3_shield_guards = {
		{ "spawn_at_raw", spawner_id = "end_event_guard_shield_1", breed_name="skaven_storm_vermin_commander" },
		{ "spawn_at_raw", spawner_id = "end_event_guard_shield_1", breed_name="skaven_storm_vermin_with_shield" },
		{ "spawn_at_raw", spawner_id = "end_event_guard_shield_2", breed_name="skaven_storm_vermin_commander" },
		{ "spawn_at_raw", spawner_id = "end_event_guard_shield_2", breed_name="skaven_storm_vermin_with_shield" },
		{ "spawn_at_raw", spawner_id = "end_event_guard_shield_3", breed_name="skaven_storm_vermin_commander" },
		{ "spawn_at_raw", spawner_id = "end_event_guard_shield_3", breed_name="skaven_storm_vermin_with_shield" },
	},

	termite_3_escape_one = {
		{ "set_master_event_running", name = "termite_3_escape_one" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "disable_kick" },
		{ "event_horde", spawner_id = "escape_one", composition_type="event_small" },
		{ "delay", duration = 5, },
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 5 and count_event_breed( "skaven_slave"  ) < 5 end, duration = 20 },
		{ "flow_event", flow_event_name="termite_3_escape_one_done"},
	},

	termite_3_escape_two = {
		{ "set_master_event_running", name = "termite_3_escape_two" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "disable_kick" },
		{ "event_horde", spawner_id = "escape_two", composition_type="event_small" },
		{ "event_horde", spawner_id = "escape_climb", composition_type="plaza_wave_4_04", limit_spawners=3 },
		{ "delay", duration = 5, },
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 5 and count_event_breed( "skaven_slave"  ) < 5 end, duration = 20 },
		{ "flow_event", flow_event_name="termite_3_escape_two_done"},
	},

	termite_3_escape_ratapult = {
		{ "set_master_event_running", name = "termite_3_escape_ratapult" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "disable_kick" },
		{ "event_horde", spawner_id = "escape_climb_ratapult", composition_type="plaza_wave_4_04", limit_spawners=3 },
		{ "delay", duration = 5, },
		{ "event_horde", spawner_id = "escape_ratapult", composition_type="event_small"},
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 5 and count_event_breed( "skaven_slave"  ) < 5 end, duration = 20 },
		{ "flow_event", flow_event_name="termite_3_escape_ratapult_done"},
	},
}

return { terror_event_blueprints }
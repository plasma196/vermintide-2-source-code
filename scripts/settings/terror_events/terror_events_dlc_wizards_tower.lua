local TerrorEventUtils = require("scripts/settings/terror_events/terror_event_utils")

local count_event_breed = TerrorEventUtils.count_event_breed
local num_spawned_enemies = TerrorEventUtils.num_spawned_enemies

local HARD = TerrorEventUtils.HARD
local HARDER = TerrorEventUtils.HARDER
local HARDEST = TerrorEventUtils.HARDEST
local CATACLYSM = TerrorEventUtils.CATACLYSM

local weighted_random_terror_events = {
	wt_end_event_intro_wave = {"wt_end_event_intro_wave_a", 1, "wt_end_event_intro_wave_b", 1, "wt_end_event_intro_wave_c", 1,},
	wt_end_event_wave_01 = {"wt_end_event_wave_01_a", 1, "wt_end_event_wave_01_b", 1, "wt_end_event_wave_01_c", 1,},
	wt_end_event_wave_02 = {"wt_end_event_wave_02_a", 1, "wt_end_event_wave_02_b", 1, "wt_end_event_wave_02_c", 1,},
	wt_end_event_wave_03 = {"wt_end_event_wave_03_a", 1, "wt_end_event_wave_03_b", 1, "wt_end_event_wave_03_c", 1,},
	wt_end_event_wave_04 = {"wt_end_event_wave_04_a", 1, "wt_end_event_wave_04_b", 1, "wt_end_event_wave_04_c", 1,},
	wt_end_event_specials = {"wt_end_event_specials_01", 1, "wt_end_event_specials_02", 1, "wt_end_event_specials_03", 1,"wt_end_event_specials_04", 1,"wt_end_event_specials_05", 1,}
}

local function gutter_runner_ambush_spawn(unit, breed, optional_data)
	local blackboard = BLACKBOARDS[unit]
	if blackboard then
		
		blackboard.high_ground_opportunity = true
		blackboard.spawning_finished = true
		blackboard.instant_spawn = true

		
		local spawn_pos = POSITION_LOOKUP[unit]
		local jump_forward = Quaternion.forward(Unit.local_rotation(unit, 0))
		local jump_pos = spawn_pos + jump_forward * 5 + Vector3.down()
		blackboard.jump_data = {
			segment_list = {},
			jump_target_pos = Vector3Box( jump_pos ),
			jump_velocity_boxed = Vector3Box( jump_forward * 5 ),
			total_distance = Vector3.distance( jump_pos, spawn_pos ),
			delay_jump_start = false,
			instant_jump = true,
			enemy_spine_node = 0,
		}
	end
end

local terror_event_blueprints = {


	wt_disable_pacing = {
	{ "control_hordes", enable = false },
	{ "control_specials", enable = false },
	},

	wt_enable_pacing = {
	{ "control_hordes", enable = true },
	{ "control_specials", enable = true },
	},



painting_jumper_spawn_001 = {
    { "spawn_at_raw", spawner_id = "painting_jumper_spawn_001", breed_name="skaven_gutter_runner", optional_data = { spawned_func = gutter_runner_ambush_spawn } },
},

painting_jumper_spawn_002 = {
    { "spawn_at_raw", spawner_id = "painting_jumper_spawn_002", breed_name="skaven_gutter_runner", optional_data = { spawned_func = gutter_runner_ambush_spawn } },
},

painting_jumper_spawn_003 = {
    { "spawn_at_raw", spawner_id = "painting_jumper_spawn_003", breed_name="skaven_gutter_runner", optional_data = { spawned_func = gutter_runner_ambush_spawn } },
},



wt_library_event = {
	{ "enable_bots_in_carry_event" },
	{ "control_pacing", enable = false },
	{ "control_specials", enable = false },
	{ "delay", duration = 5, },
	{ "set_master_event_running", name = "wt_library" },
	{ "flow_event", flow_event_name="wt_library_starting" },
	{ "event_horde", spawner_id = "library_spawners", composition_type="event_smaller", limit_spawners=2},
	{ "event_horde", spawner_id = "library_spawners_side", composition_type="event_smaller", limit_spawners=2},
	{ "delay", duration = 5, },
	{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 4 and count_event_breed( "skaven_storm_vermin_commander"  ) < 2 end, duration = 60 },
	{ "event_horde", spawner_id = "library_spawners", composition_type="event_smaller", limit_spawners=2},
	{ "event_horde", spawner_id = "library_spawners", composition_type="event_small", limit_spawners=2},
	{ "delay", duration = 5, },
	{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 4 and count_event_breed( "skaven_storm_vermin_commander"  ) < 2 end, duration = 60 },

	
	{ "delay", duration = 2, },
	{ "flow_event", flow_event_name="wt_library_event_pause_a" },
	{ "delay", duration = 5, },
	{ "control_specials", enable = true },
	

	{ "event_horde", spawner_id = "library_spawners", composition_type="event_small", limit_spawners=2},
	{ "event_horde", spawner_id = "library_spawners", composition_type="event_smaller", limit_spawners=2},
	{ "delay", duration = 5, },
	{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 4 and count_event_breed( "skaven_storm_vermin_commander"  ) < 2 end, duration = 60 },
	{ "event_horde", spawner_id = "library_spawners", composition_type="event_smaller", limit_spawners=2},
	{ "event_horde", spawner_id = "library_spawners_side", composition_type="event_smaller", limit_spawners=2},
	{ "delay", duration = 5, },
	{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 4 and count_event_breed( "skaven_storm_vermin_commander"  ) < 2 end, duration = 60 },

	{ "delay", duration = 5, },
	{ "flow_event", flow_event_name="wt_alt_objectives" },
	{ "delay", duration = 7, },
	{ "event_horde", spawner_id = "library_spawners", composition_type="event_smaller" },
	{ "event_horde", spawner_id = "library_spawners", composition_type="event_smaller", limit_spawners=2},
	{ "continue_when", condition = function( t ) return count_event_breed( "skaven_slave"  ) < 4 end, duration = 80 },

	
	{ "delay", duration = 7, },
	{ "flow_event", flow_event_name="wt_library_event_pause_b" },
	{ "delay", duration = 10, },
	

	{ "delay", duration = 5, },
	{ "event_horde", spawner_id = "library_spawners_side", composition_type="event_smaller" },
	{ "continue_when", condition = function( t ) return count_event_breed( "skaven_slave"  ) < 4 end, duration = 80 },

	{ "event_horde", spawner_id = "library_spawners", composition_type="event_small" },
	{ "event_horde", spawner_id = "library_spawners", composition_type="event_small", limit_spawners=2},

	{ "continue_when", condition = function( t ) return count_event_breed( "skaven_slave"  ) < 4 end, duration = 80 },

	{ "delay", duration = 5, },
	
	{ "spawn", breed_name="skaven_poison_wind_globadier", {2, 4} },
	{ "delay", duration = 5, },
	{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 4 and count_event_breed( "skaven_storm_vermin_commander"  ) < 2 end, duration = 60 },

	
	{ "delay", duration = 7, },
	{ "flow_event", flow_event_name="wt_library_event_pause_c" },
	{ "delay", duration = 10, },
	

	{ "event_horde", spawner_id = "library_spawners", composition_type="event_smaller", limit_spawners=2},
	{ "event_horde", spawner_id = "library_spawners_side", composition_type="event_smaller", limit_spawners=2},
	{ "delay", duration = 5, },
	{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 4 and count_event_breed( "skaven_storm_vermin_commander"  ) < 2 end, duration = 60 },


	{ "event_horde", spawner_id = "library_spawners", composition_type="event_smaller", limit_spawners=2},
	{ "delay", duration = 3, },
	{ "event_horde", spawner_id = "library_spawners_side", composition_type="event_smaller" },
	{ "event_horde", spawner_id = "library_spawners_side", composition_type="event_smaller", limit_spawners=2},
	{ "event_horde", spawner_id = "library_spawners", composition_type="event_smaller" },
	{ "delay", duration = 7, },
	{ "continue_when", condition = function( t ) return count_event_breed( "skaven_slave"  ) < 4 end, duration = 120 },
	{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 4 and count_event_breed( "skaven_storm_vermin_commander"  ) < 2 end, duration = 60 },
			{ "delay", duration = 7, },
	{ "flow_event", flow_event_name="wt_library_event_done" },

	{ "control_pacing", enable = false },
	{ "disable_bots_in_carry_event" },
	{ "stop_master_event" },
	},


	wt_library_boss4 = {
		{ "spawn_at_raw", spawner_id = "library_manual_4", breed_name="skaven_ratling_gunner" },
	},
	wt_library_boss2 = {
		{ "spawn_at_raw", spawner_id = "library_manual_2", breed_name="skaven_pack_master" },
	},
	wt_library_boss3 = {
		{ "spawn_at_raw", spawner_id = "library_manual_3", breed_name="skaven_poison_wind_globadier" },
	},
	wt_library_boss1 = {
		{ "set_master_event_running", name = "wt_library_boss1" },
		{ "spawn_at_raw", spawner_id = "library_manual_1", breed_name="skaven_stormfiend" },
		{ "delay", duration = 10, },
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_stormfiend"  ) < 1 end, duration = 60 },
		{ "delay", duration = 10, },
		{ "flow_event", flow_event_name="wt_library_boss_dead" },
	},

	
	wt_dining_boss = {
		{ "spawn_at_raw", spawner_id = "dining_manual", breed_name="skaven_rat_ogre","skaven_stormfiend","chaos_troll","chaos_spawn"},
	},

	
	wt_end_event_intro_wave_a = {
		{ "enable_bots_in_carry_event" },
		{ "set_freeze_condition", max_active_enemies = 60},
		{ "set_master_event_running", name = "wt_end_event_intro_wave" },
		{ "control_pacing", enable = false },
		{ "event_horde", spawner_id = "wt_end_event", composition_type="event_medium", limit_spawners = 4},
		{ "event_horde", spawner_id = "wt_end_event", composition_type="event_small_chaos", limit_spawners = 6},
		{ "delay", duration = 10 },
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 2 and count_event_breed( "skaven_slave"  ) < 4 and count_event_breed( "chaos_marauder"  ) < 2 and count_event_breed( "chaos_marauder_with_shield"  ) < 2 end, duration = 100 },
		{ "flow_event", flow_event_name = "wt_end_event_intro_wave_done" },
	},
	wt_end_event_intro_wave_b = {
		{ "enable_bots_in_carry_event" },
		{ "set_freeze_condition", max_active_enemies = 60},
		{ "set_master_event_running", name = "wt_end_event_intro_wave" },
		{ "control_pacing", enable = false },
		{ "event_horde", spawner_id = "wt_end_event", composition_type = "event_medium_chaos", limit_spawners = 4},
		{ "delay", duration = 20},
		{ "continue_when", condition = function( t ) return count_event_breed( "chaos_marauder"  ) < 3 and count_event_breed( "chaos_fanatic"  ) < 3 and count_event_breed( "chaos_raider"  ) < 2 end, duration = 80 },
		{ "flow_event", flow_event_name = "wt_end_event_intro_wave_done" },
	},
	wt_end_event_intro_wave_c = {
		{ "enable_bots_in_carry_event" },
		{ "set_freeze_condition", max_active_enemies = 60},
		{ "set_master_event_running", name = "wt_end_event_intro_wave" },
		{ "control_pacing", enable = false },
		{ "event_horde", spawner_id = "wt_end_event", composition_type = "event_medium", limit_spawners = 4},
		{ "delay", duration = 20},
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 2 and count_event_breed( "skaven_slave"  ) < 4 end, duration = 100 },
		{ "flow_event", flow_event_name = "wt_end_event_intro_wave_done" },
	},

	wt_end_event_wave_01_a = {
		{ "enable_bots_in_carry_event" },
		{ "set_freeze_condition", max_active_enemies = 60},
		{ "set_master_event_running", name = "wt_end_event_wave_01" },
		{ "control_pacing", enable = false },
		{ "event_horde", spawner_id = "wt_end_event", composition_type = "event_medium_chaos", limit_spawners = 4},
		{ "delay", duration = 5},
		{ "continue_when", condition = function( t ) return num_spawned_enemies() < 15 end},
		{ "delay", duration = 5 },
		{ "flow_event", flow_event_name = "wt_end_event_wave_01_done" },
	},
	wt_end_event_wave_01_b = {
		{ "enable_bots_in_carry_event" },
		{ "set_freeze_condition", max_active_enemies = 60},
		{ "set_master_event_running", name = "wt_end_event_wave_01" },
		{ "control_pacing", enable = false },
		{ "event_horde", spawner_id = "wt_end_event", composition_type="event_small", limit_spawners = 4},
		{ "delay", duration = 5 },
		{ "event_horde", spawner_id = "wt_end_event", composition_type="event_extra_spice_medium", limit_spawners = 2},
		{ "delay", duration = 5 },
		{ "continue_when", condition = function( t ) return num_spawned_enemies() < 15 end},
		{ "delay", duration = 5 },
		{ "flow_event", flow_event_name = "wt_end_event_wave_01_done" },
	},
	wt_end_event_wave_01_c = {
		{ "enable_bots_in_carry_event" },
		{ "set_freeze_condition", max_active_enemies = 60},
		{ "set_master_event_running", name = "wt_end_event_wave_01" },
		{ "control_pacing", enable = false },
		{ "event_horde", spawner_id = "wt_end_event", composition_type="event_smaller", limit_spawners = 4},
		{ "event_horde", spawner_id = "wt_end_event", composition_type="chaos_warriors_small", limit_spawners = 6, difficulty_requirement = HARDER},
		{ "delay", duration = 5 },
		{ "continue_when", condition = function( t ) return count_event_breed( "chaos_warrior"  ) < 1 end},
		{ "delay", duration = 5 },
		{ "flow_event", flow_event_name = "wt_end_event_wave_01_done" },
	},

	wt_end_event_wave_02_a = {
		{ "enable_bots_in_carry_event" },
		{ "set_freeze_condition", max_active_enemies = 60},
		{ "set_master_event_running", name = "wt_end_event_wave_02" },
		{ "control_pacing", enable = false },
		{ "event_horde", spawner_id = "wt_end_event", composition_type="event_medium", limit_spawners = 6},
		{ "event_horde", spawner_id = "wt_end_event", composition_type="event_extra_spice_small", limit_spawners = 4},
		{ "delay", duration = 5 },
		{ "continue_when", condition = function( t ) return num_spawned_enemies() < 20 end},
		{ "delay", duration = 5 },
		{ "flow_event", flow_event_name = "wt_end_event_wave_02_done" },
	},
	wt_end_event_wave_02_b = {
		{ "enable_bots_in_carry_event" },
		{ "set_freeze_condition", max_active_enemies = 60},
		{ "set_master_event_running", name = "wt_end_event_wave_02" },
		{ "control_pacing", enable = false },
		{ "event_horde", spawner_id = "wt_end_event", composition_type = "event_medium_shield", limit_spawners = 6},
		{ "event_horde", spawner_id = "wt_end_event", composition_type = "plague_monks_small", limit_spawners = 6},
		{ "delay", duration = 5},
		{ "continue_when", condition = function( t ) return num_spawned_enemies() < 20 end},
		{ "delay", duration = 10 },
		{ "flow_event", flow_event_name = "wt_end_event_wave_02_done" },
	},
	wt_end_event_wave_02_c = {
		{ "enable_bots_in_carry_event" },
		{ "set_freeze_condition", max_active_enemies = 60},
		{ "set_master_event_running", name = "wt_end_event_wave_02" },
		{ "control_pacing", enable = false },
		{ "event_horde", spawner_id = "wt_end_event", composition_type="event_medium", limit_spawners = 6},
		{ "spawn_special", spawner_id = "wt_end_event", breed_name="skaven_poison_wind_globadier", amount = 1 },
		{ "spawn_special", spawner_id = "wt_end_event", breed_name="chaos_vortex_sorcerer", amount = 1 },
		{ "delay", duration = 5 },
		{ "continue_when", condition = function( t ) return num_spawned_enemies() < 20 end},
		{ "delay", duration = 5 },
		{ "flow_event", flow_event_name = "wt_end_event_wave_02_done" },
	},

	wt_end_event_wave_03_a = {
		{ "enable_bots_in_carry_event" },
		{ "set_freeze_condition", max_active_enemies = 60},
		{ "set_master_event_running", name = "wt_end_event_wave_02" },
		{ "control_pacing", enable = false },
		{ "event_horde", spawner_id = "wt_end_event", composition_type="event_medium", limit_spawners = 6},
		{ "event_horde", spawner_id = "wt_end_event", composition_type="chaos_warriors_small", limit_spawners = 2 },
		{ "delay", duration = 5 },
		{ "continue_when", condition = function( t ) return num_spawned_enemies() < 20 end, duration = 30},
		{ "delay", duration = 10 },
		{ "flow_event", flow_event_name = "wt_end_event_wave_03_done" },
	},
	wt_end_event_wave_03_b = {
		{ "enable_bots_in_carry_event" },
		{ "set_freeze_condition", max_active_enemies = 60},
		{ "set_master_event_running", name = "wt_end_event_wave_02" },
		{ "control_pacing", enable = false },
		{ "event_horde", spawner_id = "wt_end_event", composition_type="event_small", limit_spawners = 6},
		{ "event_horde", spawner_id = "wt_end_event", composition_type="storm_vermin_small", limit_spawners = 2 },
		{ "delay", duration = 5 },
		{ "continue_when", condition = function( t ) return num_spawned_enemies() < 20 end},
		{ "delay", duration = 5 },
		{ "flow_event", flow_event_name = "wt_end_event_wave_03_done" },
	},
	wt_end_event_wave_03_c = {
		{ "enable_bots_in_carry_event" },
		{ "set_freeze_condition", max_active_enemies = 60},
		{ "set_master_event_running", name = "wt_end_event_wave_02" },
		{ "control_pacing", enable = false },
		{ "event_horde", spawner_id = "wt_end_event", composition_type="crawl_end_event_chaos_small", limit_spawners = 6},
		{ "event_horde", spawner_id = "wt_end_event", composition_type="chaos_raiders_small", limit_spawners = 6},
		{ "event_horde", spawner_id = "wt_end_event", composition_type="chaos_berzerkers_small", limit_spawners = 2 },
		{ "delay", duration = 5 },
		{ "continue_when", condition = function( t ) return num_spawned_enemies() < 20 end},
		{ "delay", duration = 5 },
		{ "flow_event", flow_event_name = "wt_end_event_wave_03_done" },
	},

	wt_end_event_wave_04_a = {
		{ "enable_bots_in_carry_event" },
		{ "set_freeze_condition", max_active_enemies = 60},
		{ "set_master_event_running", name = "wt_end_event_wave_04" },
		{ "control_pacing", enable = false },
		{ "event_horde", spawner_id = "wt_end_event", composition_type = "event_large_chaos", limit_spawners = 4},
		{ "delay", duration = 5},
		{ "continue_when", condition = function( t ) return num_spawned_enemies() < 8 end, duration = 30 },
		{ "event_horde", spawner_id = "wtr_end_event", composition_type = "event_medium_chaos", limit_spawners = 4},
		{ "event_horde", spawner_id = "wtr_end_event", composition_type = "chaos_shields", limit_spawners = 4},
		{ "flow_event", flow_event_name = "wt_end_event_wave_04_repeat" },
		{ "continue_when", condition = function( t ) return count_event_breed( "chaos_marauder"  ) < 4 and count_event_breed( "chaos_fanatic"  ) < 4 end, duration = 80 },
		{ "flow_event", flow_event_name = "wt_end_event_wave_04_done" },
	},
	wt_end_event_wave_04_b = {
		{ "enable_bots_in_carry_event" },
		{ "set_freeze_condition", max_active_enemies = 60},
		{ "set_master_event_running", name = "wt_end_event_wave_04" },
		{ "control_pacing", enable = false },
		{ "event_horde", spawner_id = "wt_end_event", composition_type = "event_large_chaos", limit_spawners = 4},
		{ "delay", duration = 5},
		{ "continue_when", condition = function( t ) return num_spawned_enemies() < 8 end, duration = 30 },
		{ "event_horde", spawner_id = "wtr_end_event", composition_type = "event_medium_chaos", limit_spawners = 4},
		{ "flow_event", flow_event_name = "wt_end_event_wave_04_repeat" },
		{ "continue_when", condition = function( t ) return count_event_breed( "chaos_marauder"  ) < 4 and count_event_breed( "chaos_fanatic"  ) < 4 end, duration = 80 },
		{ "flow_event", flow_event_name = "wt_end_event_wave_04_done" },
	},
	wt_end_event_wave_04_c = {
		{ "enable_bots_in_carry_event" },
		{ "set_freeze_condition", max_active_enemies = 60},
		{ "set_master_event_running", name = "wt_end_event_wave_04" },
		{ "control_pacing", enable = false },
		{ "event_horde", spawner_id = "wt_end_event", composition_type = "event_large_chaos", limit_spawners = 4},
		{ "delay", duration = 5},
		{ "continue_when", condition = function( t ) return num_spawned_enemies() < 8 end, duration = 30 },
		{ "event_horde", spawner_id = "wtr_end_event", composition_type = "event_medium_chaos", limit_spawners = 4},
		{ "event_horde", spawner_id = "wtr_end_event", composition_type = "storm_vermin_shields_small", limit_spawners = 4},
		{ "flow_event", flow_event_name = "wt_end_event_wave_04_repeat" },
		{ "continue_when", condition = function( t ) return count_event_breed( "chaos_marauder"  ) < 4 and count_event_breed( "chaos_fanatic"  ) < 4 end, duration = 80 },
		{ "flow_event", flow_event_name = "wt_end_event_wave_04_done" },
	},

	wt_end_event_constant = {
		{ "enable_bots_in_carry_event" },
		{ "set_freeze_condition", max_active_enemies = 20},
		{ "set_master_event_running", name = "wt_end_event_constant" },
		{ "disable_kick" },
	    { "control_pacing", enable = false },
		{ "event_horde", spawner_id = "wt_end_event_pool", composition_type = "event_small_fanatics", limit_spawners = 8},
		{ "delay", duration = 5},
		{ "continue_when", condition = function( t ) return count_event_breed( "chaos_fanatic"  ) < 15 end, duration = 15 },
		{ "delay", duration = 5},
		{ "flow_event", flow_event_name = "wt_end_event_constant_done" },
	},


	wt_end_warriors = {
		{ "set_master_event_running", name = "end_warriors" },
		{ "spawn_at_raw", spawner_id = "end_event_warriors_recruit", breed_name = "chaos_warrior"},
		{ "delay", duration = 0.8,},
		{ "spawn_at_raw", spawner_id = "end_event_warriors_veteran", breed_name = "chaos_warrior", difficulty_requirement = HARD},
		{ "delay", duration = 0.8,},
		{ "spawn_at_raw", spawner_id = "end_event_warriors_champion", breed_name = "chaos_warrior", difficulty_requirement = HARDER},
		{ "delay", duration = 0.8,},
		{ "spawn_at_raw", spawner_id = "end_event_warriors_legend", breed_name = "chaos_warrior", difficulty_requirement = HARDEST},
		{ "delay", duration = 0.8,},
		{ "spawn_at_raw", spawner_id = "end_event_warriors_cataclysm", breed_name = "chaos_warrior", difficulty_requirement = CATACLYSM},
		{ "delay", duration = 0.8,},
		{ "spawn_at_raw", spawner_id = "end_event_warriors_cataclysm_02", breed_name = "chaos_warrior", difficulty_requirement = CATACLYSM},
		{ "delay", duration = 5.0,},
		{ "continue_when", condition = function( t ) return count_event_breed( "chaos_warrior"  ) < 1 end, duration = 240 },
		{ "flow_event", flow_event_name="end_warriors_dead"},
	},

	wt_end_event_specials_01 = {
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "set_master_event_running", name = "wt_end_event_specials" },
		{ "spawn_special", breed_name="skaven_gutter_runner", difficulty_amount = {normal = 1, hard = 1, harder = 1, hardest = 1, cataclysm = 1}},
		{ "spawn_special", breed_name="skaven_pack_master", amount = 1, difficulty_requirement = HARDEST },
		
		{ "delay", duration = 20 },
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_gutter_runner"  ) < 1 and count_event_breed( "skaven_pack_master"  ) < 1 end, duration = 120 },
		{ "delay", duration = 42 },
		{ "flow_event", flow_event_name="wt_end_event_specials_done"},
	},

	wt_end_event_specials_02 = {
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "set_master_event_running", name = "wt_end_event_specials" },
		{ "spawn_special", breed_name="skaven_warpfire_thrower", difficulty_amount = {normal = 1, hard = 1, harder = 1, hardest = 1, cataclysm = 1}},
		{ "spawn_special", breed_name="skaven_gutter_runner", amount = 1 },
		
		{ "delay", duration = 20 },
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_warpfire_thrower"  ) < 1 and count_event_breed( "skaven_gutter_runner"  ) < 1 end, duration = 120 },
		{ "delay", duration = 42 },
		{ "flow_event", flow_event_name="wt_end_event_specials_done"},
	},

	wt_end_event_specials_03 = {
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "set_master_event_running", name = "wt_end_event_specials" },
		{ "spawn_special", breed_name="skaven_ratling_gunner", difficulty_amount = {normal = 1, hard = 1, harder = 1, hardest = 1, cataclysm = 1}},
		{ "spawn_special", breed_name="chaos_corruptor_sorcerer", amount = 1 },
		
		{ "delay", duration = 10 },
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_ratling_gunner"  ) < 1 and count_event_breed( "skaven_pack_master"  ) < 1 end, duration = 120 },
		{ "delay", duration = 42 },
		{ "flow_event", flow_event_name="wt_end_event_specials_done"}
	},

	wt_end_event_specials_04 = {
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "set_master_event_running", name = "wt_end_event_specials" },
		{ "spawn_special", breed_name="chaos_corruptor_sorcerer", difficulty_amount = {normal = 1, hard = 1, harder = 1, hardest = 2, cataclysm = 2}},
		
		{ "delay", duration = 10 },
		{ "continue_when", condition = function( t ) return count_event_breed( "chaos_corruptor_sorcerer"  ) < 1 end, duration = 120 },
		{ "delay", duration = 42 },
		{ "flow_event", flow_event_name="wt_end_event_specials_done"}
	},

	wt_end_event_specials_05 = {
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "set_master_event_running", name = "wt_end_event_specials" },
		{ "spawn_special", breed_name="chaos_vortex_sorcerer", amount = 1 },
		{ "spawn_special", breed_name="chaos_vortex_sorcerer", amount = 1 },
		{ "delay", duration = 10 },
		{ "continue_when", condition = function( t ) return count_event_breed( "chaos_vortex_sorcerer"  ) < 1 end, duration = 120 },
		{ "delay", duration = 42 },
		{ "flow_event", flow_event_name="wt_end_event_specials_done"}
	},


	wt_end_event_boss = {
		{ "set_master_event_running", name = "wt_end_event_boss" },
		{ "spawn_at_raw", spawner_id = "event_minotaur", breed_name= "chaos_spawn" },
		{ "delay", duration = 10, },
		{ "continue_when", condition = function( t ) return count_event_breed( "chaos_spawn" ) < 1 end, duration = 60 },
		{ "delay", duration = 10, },
		{ "flow_event", flow_event_name="wt_end_event_boss_dead"},
	},


	wt_dining_sorcerers = {
		{ "spawn_at_raw", spawner_id = "sorcerer_1", breed_name="chaos_vortex_sorcerer" },
		{ "spawn_at_raw", spawner_id = "sorcerer_2", breed_name="chaos_vortex_sorcerer" },
	},



	wt_end_event_skeletons = {
		{ "enable_bots_in_carry_event" },
		{ "set_freeze_condition", max_active_enemies = 80},
		{ "set_master_event_running", name = "wt_end_event_skeletons" },
		{ "disable_kick" },
	    { "control_pacing", enable = false },
		{ "event_horde", spawner_id = "wt_end_event_skeletons", composition_type = "wt_end_event_skeletons_01", limit_spawners = 12},
		{ "delay", duration = 5},
		{ "continue_when", condition = function( t ) return count_event_breed( "ethereal_skeleton_with_hammer"  ) < 3 and count_event_breed( "ethereal_skeleton_with_shield"  ) < 3 end, duration = 20  },
		{ "delay", duration = 5},
		{ "flow_event", flow_event_name = "wt_end_event_skeletons_done" },
	},

	wt_end_event_skeletons_end = {
		{ "enable_bots_in_carry_event" },
		{ "set_freeze_condition", max_active_enemies = 80},
		{ "set_master_event_running", name = "wt_end_event_skeletons_end" },
		{ "disable_kick" },
	    { "control_pacing", enable = false },
		{ "event_horde", spawner_id = "wt_end_event_skeletons", composition_type = "wt_end_event_skeletons_01", limit_spawners = 12},
		{ "delay", duration = 5},
		{ "continue_when", condition = function( t ) return count_event_breed( "ethereal_skeleton_with_hammer"  ) < 3 and count_event_breed( "ethereal_skeleton_with_shield"  ) < 3 end, duration = 20  },
		{ "delay", duration = 5},
		{ "flow_event", flow_event_name = "wt_end_event_skeletons_end_done" },
	},

}
return { terror_event_blueprints, weighted_random_terror_events }
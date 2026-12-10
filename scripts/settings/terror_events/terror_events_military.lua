local TerrorEventUtils = require("scripts/settings/terror_events/terror_event_utils")

local count_event_breed = TerrorEventUtils.count_event_breed
local spawned_during_event = TerrorEventUtils.spawned_during_event

local HARDER = TerrorEventUtils.HARDER
local HARDEST = TerrorEventUtils.HARDEST
local CATACLYSM = TerrorEventUtils.CATACLYSM

local weighted_random_terror_events = {
	military_end_event_survival_01 = {"military_end_event_survival_01_back", 1, "military_end_event_survival_01_right", 1},
	military_end_event_survival_02 = {"military_end_event_survival_02_right", 5, "military_end_event_survival_02_left", 5, "military_end_event_survival_02_middle", 3, "military_end_event_survival_02_back", 5},
	military_end_event_survival_03 = {"military_end_event_survival_03_right", 5, "military_end_event_survival_03_left", 5, "military_end_event_survival_03_middle", 3, "military_end_event_survival_03_back", 5},
	military_end_event_survival_04 = {"military_end_event_survival_04_right", 5, "military_end_event_survival_04_left", 5, "military_end_event_survival_04_middle", 3, "military_end_event_survival_04_back", 5},
	military_end_event_survival_05 = {"military_end_event_survival_05_right", 5, "military_end_event_survival_05_left", 5, "military_end_event_survival_05_middle", 3, "military_end_event_survival_05_back", 5},
	military_end_event_specials = {"military_end_event_specials_01", 1, "military_end_event_specials_02", 1, "military_end_event_specials_03", 1, "military_end_event_specials_04", 1, "military_end_event_specials_05", 1, "military_end_event_specials_06", 1,},
	military_courtyard_event_specials = {"military_courtyard_event_specials_01", 1, "military_courtyard_event_specials_02", 1, "military_courtyard_event_specials_03", 1, "military_courtyard_event_specials_04", 1, "military_courtyard_event_specials_05", 1,},
	military_courtyard_event = {"military_courtyard_event_01", 1, "military_courtyard_event_02", 1,},
}


local terror_event_blueprints = {

	military_courtyard_event_start = {
		{ "control_hordes", enable = false },
	},

	military_courtyard_event_01 = {
		{ "control_hordes", enable = false },
		{ "set_master_event_running", name = "military_courtyard" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "play_stinger", stinger_name = "enemy_horde_chaos_stinger" },
		{ "event_horde", spawner_id = "courtyard_hidden", composition_type="event_small_chaos", limit_spawners = 4},
		{ "event_horde", spawner_id = "courtyard", composition_type="event_small", limit_spawners = 4},
		{ "delay", duration = 10 },
		{ "continue_when", condition = function( t ) return spawned_during_event() < 8 end, duration = 60 },
		{ "event_horde", spawner_id = "courtyard_hidden", composition_type="event_medium_chaos", limit_spawners = 8},
		{ "event_horde", spawner_id = "courtyard", composition_type="event_extra_spice_medium", limit_spawners = 2},
		{ "delay", duration = 10 },
		{ "continue_when", condition = function( t ) return spawned_during_event() < 10 end, duration = 40 },
		{ "event_horde", spawner_id = "courtyard_hidden", composition_type="storm_vermin_small", limit_spawners = 8, difficulty_requirement = CATACLYSM},
		{ "delay", duration = 10 },
		{ "event_horde", spawner_id = "courtyard_hidden", composition_type= "event_military_courtyard_plague_monks", limit_spawners = 2},
		{ "event_horde", spawner_id = "courtyard_hidden", composition_type="event_small_chaos", limit_spawners = 8},
		{ "delay", duration = 10 },
		{ "continue_when", condition = function( t )
									return
										count_event_breed( "skaven_plague_monk"  			) < 2
									and count_event_breed( "skaven_poison_wind_globadier"  	) < 1
									and count_event_breed( "chaos_corruptor_sorcerer"  		) < 1

									and count_event_breed( "skaven_warpfire_thrower"  		) < 1
									end, duration = 100 },

		{ "event_horde", spawner_id = "courtyard", composition_type="event_large", limit_spawners = 8},
		{ "event_horde", spawner_id = "courtyard", composition_type="event_extra_spice_medium", limit_spawners = 2},
		{ "delay", duration = 10 },
		{ "continue_when", condition = function( t ) return spawned_during_event() < 6 end, duration = 100 },
		{ "event_horde", spawner_id = "courtyard_hidden", composition_type="event_large_chaos", limit_spawners = 4},
		{ "delay", duration = 10 },
		{ "continue_when", condition = function( t ) return spawned_during_event() < 6 end, duration = 100 },
		{ "flow_event", flow_event_name="military_courtyard_event_done"},
	},
	
	military_courtyard_event_02 = {
		{ "control_hordes", enable = false },
		{ "set_master_event_running", name = "military_courtyard" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "play_stinger", stinger_name = "enemy_horde_chaos_stinger" },
		{ "event_horde", spawner_id = "courtyard_hidden", composition_type="event_large_chaos", limit_spawners = 4},
		{ "delay", duration = 10 },
		{ "continue_when", condition = function( t ) return spawned_during_event() < 8 end, duration = 60 },
		{ "event_horde", spawner_id = "courtyard", composition_type="event_medium", limit_spawners = 8},
		{ "event_horde", spawner_id = "courtyard", composition_type="event_extra_spice_medium", limit_spawners = 2},
		{ "delay", duration = 10 },
		{ "continue_when", condition = function( t ) return spawned_during_event() < 10 end, duration = 40 },
		{ "event_horde", spawner_id = "courtyard_hidden", composition_type="chaos_warriors", limit_spawners = 8, difficulty_requirement = CATACLYSM},
		{ "delay", duration = 10 },
		{ "event_horde", spawner_id = "courtyard_hidden", composition_type= "event_military_courtyard_plague_monks", limit_spawners = 2},
		{ "event_horde", spawner_id = "courtyard", composition_type="event_small", limit_spawners = 8},
		{ "delay", duration = 10 },
		{ "continue_when", condition = function( t )
									return
										count_event_breed( "skaven_plague_monk"  			) < 2
									and count_event_breed( "skaven_poison_wind_globadier"  	) < 1
									and count_event_breed( "chaos_corruptor_sorcerer"  		) < 1
									and count_event_breed( "chaos_vortex_sorcerer"  		) < 1
									and count_event_breed( "skaven_warpfire_thrower"  		) < 1
									end, duration = 100 },

		{ "event_horde", spawner_id = "courtyard_hidden", composition_type="event_large_chaos", limit_spawners = 4},
		{ "delay", duration = 10 },
		{ "continue_when", condition = function( t ) return spawned_during_event() < 6 end, duration = 100 },
		{ "event_horde", spawner_id = "courtyard", composition_type="event_large", limit_spawners = 8},
		{ "event_horde", spawner_id = "courtyard", composition_type="event_extra_spice_medium", limit_spawners = 2},
		{ "delay", duration = 10 },
		{ "continue_when", condition = function( t ) return spawned_during_event() < 6 end, duration = 100 },
		{ "flow_event", flow_event_name="military_courtyard_event_done"},
	},

	military_courtyard_event_end = {
		{ "control_pacing", enable = true },
		{ "control_specials", enable = true },
	},

	military_courtyard_event_specials_01 = {
		{ "set_master_event_running", name = "military_courtyard" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_plague_monk"  ) < 2 end, duration = 100 },
		{ "spawn_special", breed_name="skaven_poison_wind_globadier", difficulty_amount = {normal = 1, hard = 1, harder = 2, hardest = 2, cataclysm = 3}},
		{ "spawn_special", breed_name={"skaven_gutter_runner", "skaven_pack_master"}, amount = 1, difficulty_requirement = HARDEST},
		{ "spawn_special", breed_name="skaven_ratling_gunner", amount = 1, difficulty_requirement = CATACLYSM},
		{ "delay", duration = 10 },
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_poison_wind_globadier"  ) < 1 end, duration = 100 },
		{ "flow_event", flow_event_name="military_courtyard_event_specials_done"},
	},

	military_courtyard_event_specials_02 = {
		{ "set_master_event_running", name = "military_courtyard" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_plague_monk"  ) < 2 end, duration = 100 },
		{ "spawn_special", breed_name="chaos_vortex_sorcerer", difficulty_amount = {normal = 1, hard = 1, harder = 2, hardest = 2, cataclysm = 2}},
		{ "spawn_special", breed_name="chaos_corruptor_sorcerer", difficulty_amount = {normal = 1, hard = 1, harder = 2, hardest = 2, cataclysm = 2}},
		{ "spawn_special", breed_name={"skaven_gutter_runner", "skaven_poison_wind_globadier"}, amount = 1, difficulty_requirement = HARDEST},
		{ "delay", duration = 10 },
		{ "continue_when", condition = function( t ) return count_event_breed( "chaos_corruptor_sorcerer"  ) < 1 and count_event_breed( "chaos_vortex_sorcerer"  ) < 1 end, duration = 100 },
		{ "flow_event", flow_event_name="military_courtyard_event_specials_done"},
	},

	military_courtyard_event_specials_03 = {
		{ "set_master_event_running", name = "military_courtyard" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_plague_monk"  ) < 2 end, duration = 100 },
		{ "spawn_special", breed_name="chaos_vortex_sorcerer", difficulty_amount = {normal = 1, hard = 1, harder = 2, hardest = 2, cataclysm = 3}},
		{ "spawn_special", breed_name="skaven_ratling_gunner", amount = 1, difficulty_requirement = HARDEST},
		{ "spawn_special", breed_name="skaven_poison_wind_globadier", amount = 1, difficulty_requirement = CATACLYSM},
		{ "delay", duration = 10 },
		{ "continue_when", condition = function( t ) return count_event_breed( "chaos_vortex_sorcerer"  ) < 1 end, duration = 100 },
		{ "flow_event", flow_event_name="military_courtyard_event_specials_done"},
	},

	military_courtyard_event_specials_04 = {
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_plague_monk"  ) < 2 end, duration = 100 },
		{ "spawn_special", breed_name="skaven_warpfire_thrower", difficulty_amount = {normal = 1, hard = 1, harder = 2, hardest = 2, cataclysm = 2}},
		{ "spawn_special", breed_name="skaven_pack_master", difficulty_amount = {normal = 1, hard = 1, harder = 2, hardest = 1, cataclysm = 2}},
		{ "spawn_special", breed_name={"chaos_vortex_sorcerer", "skaven_ratling_gunner"}, amount = 1, difficulty_requirement = HARDEST},
		{ "delay", duration = 10 },
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_warpfire_thrower"  ) < 1 and count_event_breed( "skaven_pack_master"  ) < 1 end, duration = 100 },
		{ "flow_event", flow_event_name="military_courtyard_event_specials_done"},
	},

	military_courtyard_event_specials_05 = {
		{ "set_master_event_running", name = "military_courtyard" },
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_plague_monk"  ) < 2 end, duration = 100 },
		{ "spawn_special", breed_name="skaven_ratling_gunner", difficulty_amount = {normal = 1, hard = 1, harder = 2, hardest = 1, cataclysm = 2}},
		{ "spawn_special", breed_name="skaven_poison_wind_globadier", difficulty_amount = {normal = 1, hard = 1, harder = 2, hardest = 2, cataclysm = 2}},
		{ "spawn_special", breed_name={"skaven_gutter_runner", "skaven_pack_master"}, amount = 1, difficulty_requirement = HARDEST},
		{ "delay", duration = 10 },
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_ratling_gunner"  ) < 1 and count_event_breed( "skaven_poison_wind_globadier"  ) < 1 end, duration = 100 },
		{ "flow_event", flow_event_name="military_courtyard_event_specials_done"},
	},

	military_temple_guards = {
		{ "disable_kick" },
		{ "spawn_at_raw", spawner_id = "temple_guards02", breed_name="chaos_marauder" },
		{ "spawn_at_raw", spawner_id = "temple_guards05", breed_name="chaos_marauder_with_shield" },
		{ "spawn_at_raw", spawner_id = "temple_guards06", breed_name="chaos_marauder" },
		{ "spawn_at_raw", spawner_id = "temple_guards07", breed_name="chaos_marauder_with_shield" },
		{ "spawn_at_raw", spawner_id = "temple_guards09", breed_name="chaos_warrior" },
	},

	military_end_event_disable_pacing = {
		{ "control_pacing", enable = false },
		{ "control_specials", enable = false },
	},

	military_end_event_survival_start = {
		{ "set_master_event_running", name = "military_end_event_survival" },
		{ "disable_kick" },
		{ "play_stinger", stinger_name = "enemy_horde_stinger" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "event_horde", spawner_id = "end_event_start", composition_type="event_large", limit_spawners = 8},
		{ "event_horde", spawner_id = "end_event_start", composition_type="storm_vermin_small" },
		{ "delay", duration = 10},
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 5 and count_event_breed( "skaven_slave"  ) < 6 and count_event_breed( "skaven_storm_vermin_commander"  ) < 2 end, duration = 100 },
		{ "flow_event", flow_event_name="military_end_event_survival_start_done"},
	},

	military_end_event_survival_01_back = {
		{ "set_master_event_running", name = "military_end_event_survival" },
		{ "play_stinger", stinger_name = "enemy_horde_stinger" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "event_horde", spawner_id = "end_event_back", composition_type="event_medium", limit_spawners = 4},
		{ "event_horde", spawner_id = "end_event_back_hidden", composition_type="military_end_event_chaos_01", limit_spawners = 2},
		{ "delay", duration = 10, difficulty_requirement = CATACLYSM },
		{ "event_horde", spawner_id = "end_event_right_hidden", composition_type="chaos_warriors", limit_spawners = 2, difficulty_requirement = CATACLYSM},
		{ "delay", duration = 10 },
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 3 and count_event_breed( "skaven_slave"  ) < 5 and count_event_breed( "skaven_storm_vermin_commander"  ) < 2 and count_event_breed( "chaos_marauder"  ) < 2 and count_event_breed( "chaos_marauder_with_shield"  ) < 2 and count_event_breed( "chaos_fanatic"  ) < 4 and count_event_breed( "chaos_warrior" ) < 2 end, duration = 100 },
		{ "flow_event", flow_event_name="military_end_event_survival_01_done"},
	},

	military_end_event_survival_01_right = {
		{ "set_master_event_running", name = "military_end_event_survival" },
		{ "play_stinger", stinger_name = "enemy_horde_stinger" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "event_horde", spawner_id = "end_event_right", composition_type="event_medium", limit_spawners = 4},
		{ "event_horde", spawner_id = "end_event_right_hidden", composition_type="military_end_event_chaos_01", limit_spawners = 2},
		{ "delay", duration = 10, difficulty_requirement = CATACLYSM },
		{ "event_horde", spawner_id = "end_event_right_hidden", composition_type="chaos_warriors", limit_spawners = 2, difficulty_requirement = CATACLYSM},
		{ "delay", duration = 10 },
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 3 and count_event_breed( "skaven_slave"  ) < 5 and count_event_breed( "skaven_storm_vermin_commander"  ) < 2 and count_event_breed( "chaos_marauder"  ) < 2 and count_event_breed( "chaos_marauder_with_shield"  ) < 2 and count_event_breed( "chaos_fanatic"  ) < 4 end, duration = 100 },
		{ "flow_event", flow_event_name="military_end_event_survival_01_done"},
	},

	military_end_event_survival_02_left = {
		{ "set_master_event_running", name = "military_end_event_survival" },
		{ "play_stinger", stinger_name = "enemy_horde_stinger" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "event_horde", spawner_id = "end_event_left", composition_type="event_small", limit_spawners = 4},
		{ "delay", duration = 10},
		{ "event_horde", spawner_id = "end_event_left_hidden", composition_type="military_end_event_chaos_01", limit_spawners = 2},
		{ "delay", duration = 10},
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 3 and count_event_breed( "skaven_slave"  ) < 5 and count_event_breed( "skaven_storm_vermin_commander"  ) < 1 and count_event_breed( "chaos_marauder"  ) < 2 and count_event_breed( "chaos_marauder_with_shield"  ) < 2 and count_event_breed( "chaos_fanatic"  ) < 4 end, duration = 100 },
		{ "flow_event", flow_event_name="military_end_event_survival_02_done"},
	},

	military_end_event_survival_02_right = {
		{ "set_master_event_running", name = "military_end_event_survival" },
		{ "play_stinger", stinger_name = "enemy_horde_stinger" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "event_horde", spawner_id = "end_event_right", composition_type="event_small", limit_spawners = 4},
		{ "delay", duration = 10},
		{ "event_horde", spawner_id = "end_event_right_hidden", composition_type="military_end_event_chaos_01", limit_spawners = 2},
		{ "delay", duration = 10},
		{ "event_horde", spawner_id = "end_event_right_hidden", composition_type="chaos_warriors_small", limit_spawners = 2, difficulty_requirement = HARDER},
		{ "delay", duration = 10},
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 3 and count_event_breed( "skaven_slave"  ) < 5 and count_event_breed( "skaven_storm_vermin_commander"  ) < 1 and count_event_breed( "chaos_marauder"  ) < 2 and count_event_breed( "chaos_marauder_with_shield"  ) < 2 and count_event_breed( "chaos_fanatic"  ) < 4 and count_event_breed( "chaos_warrior" ) < 2 end, duration = 100 },
		{ "flow_event", flow_event_name="military_end_event_survival_02_done"},
	},

	military_end_event_survival_02_middle = {
		{ "set_master_event_running", name = "military_end_event_survival" },
		{ "play_stinger", stinger_name = "enemy_horde_stinger" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "event_horde", spawner_id = "end_event_middle", composition_type="event_small", limit_spawners = 4},
		{ "delay", duration = 10},
		{ "event_horde", spawner_id = "end_event_back_hidden", composition_type="military_end_event_chaos_01", limit_spawners = 2},
		{ "delay", duration = 10},
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 3 and count_event_breed( "skaven_slave"  ) < 5 and count_event_breed( "skaven_storm_vermin_commander"  ) < 1 and count_event_breed( "chaos_marauder"  ) < 2 and count_event_breed( "chaos_marauder_with_shield"  ) < 2 and count_event_breed( "chaos_fanatic"  ) < 4 end, duration = 100 },
		{ "flow_event", flow_event_name="military_end_event_survival_02_done"},
	},

	military_end_event_survival_02_back = {
		{ "set_master_event_running", name = "military_end_event_survival" },
		{ "play_stinger", stinger_name = "enemy_horde_stinger" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "event_horde", spawner_id = "end_event_back", composition_type="event_small", limit_spawners = 4},
		{ "delay", duration = 10},
		{ "event_horde", spawner_id = "end_event_back_hidden", composition_type="military_end_event_chaos_01", limit_spawners = 2},
		{ "delay", duration = 10},
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 3 and count_event_breed( "skaven_slave"  ) < 5 and count_event_breed( "skaven_storm_vermin_commander"  ) < 1 and count_event_breed( "chaos_marauder"  ) < 2 and count_event_breed( "chaos_marauder_with_shield"  ) < 2 and count_event_breed( "chaos_fanatic"  ) < 4 end, duration = 100 },
		{ "flow_event", flow_event_name="military_end_event_survival_02_done"},
	},

	military_end_event_survival_03_left = {
		{ "set_master_event_running", name = "military_end_event_survival" },
		{ "play_stinger", stinger_name = "enemy_horde_stinger" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "spawn_special", breed_name={"chaos_spawn", "skaven_rat_ogre", "chaos_troll", "skaven_stormfiend"}, amount = 1, difficulty_requirement = CATACLYSM },
		{ "event_horde", spawner_id = "end_event_left_hidden", composition_type="event_large", limit_spawners = 4},
		{ "delay", duration = 10},
		{ "event_horde", spawner_id = "end_event_left", composition_type="event_extra_spice_medium", limit_spawners = 2},
		{ "delay", duration = 10},
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 5 and count_event_breed( "skaven_slave"  ) < 6 and count_event_breed( "skaven_storm_vermin_commander"  ) < 2 end, duration = 100 },
		{ "flow_event", flow_event_name="military_end_event_survival_03_done"},
	},

	military_end_event_survival_03_right = {
		{ "set_master_event_running", name = "military_end_event_survival" },
		{ "play_stinger", stinger_name = "enemy_horde_stinger" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "spawn_special", breed_name={"chaos_spawn", "skaven_rat_ogre", "chaos_troll", "skaven_stormfiend"}, amount = 1, difficulty_requirement = CATACLYSM },
		{ "event_horde", spawner_id = "end_event_right", composition_type="event_large", limit_spawners = 4},
		{ "delay", duration = 10},
		{ "event_horde", spawner_id = "end_event_right", composition_type="event_extra_spice_medium", limit_spawners = 2},
		{ "delay", duration = 10},
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 5 and count_event_breed( "skaven_slave"  ) < 6 and count_event_breed( "skaven_storm_vermin_commander"  ) < 2 end, duration = 100 },
		{ "flow_event", flow_event_name="military_end_event_survival_03_done"},
	},

	military_end_event_survival_03_middle = {
		{ "set_master_event_running", name = "military_end_event_survival" },
		{ "play_stinger", stinger_name = "enemy_horde_stinger" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "spawn_special", breed_name={"chaos_spawn", "skaven_rat_ogre", "chaos_troll", "skaven_stormfiend"}, amount = 1, difficulty_requirement = CATACLYSM },
		{ "event_horde", spawner_id = "end_event_middle", composition_type="event_large", limit_spawners = 4},
		{ "delay", duration = 10},
		{ "event_horde", spawner_id = "end_event_middle", composition_type="event_extra_spice_medium", limit_spawners = 2},
		{ "delay", duration = 10},
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 5 and count_event_breed( "skaven_slave"  ) < 6 and count_event_breed( "skaven_storm_vermin_commander"  ) < 2 end, duration = 100 },
		{ "flow_event", flow_event_name="military_end_event_survival_03_done"},
	},

	military_end_event_survival_03_back = {
		{ "set_master_event_running", name = "military_end_event_survival" },
		{ "play_stinger", stinger_name = "enemy_horde_stinger" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "spawn_special", breed_name={"chaos_spawn", "skaven_rat_ogre", "chaos_troll", "skaven_stormfiend"}, amount = 1, difficulty_requirement = CATACLYSM },
		{ "event_horde", spawner_id = "end_event_back", composition_type="event_large", limit_spawners = 4},
		{ "delay", duration = 10},
		{ "event_horde", spawner_id = "end_event_back", composition_type="event_extra_spice_medium", limit_spawners = 2},
		{ "delay", duration = 10},
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 5 and count_event_breed( "skaven_slave"  ) < 6 and count_event_breed( "skaven_storm_vermin_commander"  ) < 2 end, duration = 100 },
		{ "flow_event", flow_event_name="military_end_event_survival_03_done"},
	},

	military_end_event_survival_04_left = {
		{ "set_master_event_running", name = "military_end_event_survival" },
		{ "play_stinger", stinger_name = "enemy_horde_stinger" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "event_horde", spawner_id = "end_event_left_hidden", composition_type="military_end_event_berzerkers", limit_spawners = 4},
		{ "event_horde", spawner_id = "end_event_left", composition_type="event_extra_spice_medium", limit_spawners = 2},
		{ "delay", duration = 10 },
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 4 and count_event_breed( "skaven_slave"  ) < 5 and count_event_breed( "skaven_storm_vermin_commander"  ) < 2 and count_event_breed( "chaos_berzerker"  ) < 2 and count_event_breed( "chaos_marauder"  ) < 2 and count_event_breed( "chaos_marauder_with_shield"  ) < 2 end, duration = 100 },
		{ "flow_event", flow_event_name="military_end_event_survival_04_done"},
	},

	military_end_event_survival_04_right = {
		{ "set_master_event_running", name = "military_end_event_survival" },
		{ "play_stinger", stinger_name = "enemy_horde_stinger" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "event_horde", spawner_id = "end_event_right_hidden", composition_type="military_end_event_berzerkers", limit_spawners = 4},
		{ "event_horde", spawner_id = "end_event_right", composition_type="event_extra_spice_medium", limit_spawners = 2},
		{ "delay", duration = 10 },
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 4 and count_event_breed( "skaven_slave"  ) < 5 and count_event_breed( "skaven_storm_vermin_commander"  ) < 2 and count_event_breed( "chaos_berzerker"  ) < 2 and count_event_breed( "chaos_marauder"  ) < 2 and count_event_breed( "chaos_marauder_with_shield"  ) < 2 end, duration = 100 },
		{ "flow_event", flow_event_name="military_end_event_survival_04_done"},
	},

	military_end_event_survival_04_middle = {
		{ "set_master_event_running", name = "military_end_event_survival" },
		{ "play_stinger", stinger_name = "enemy_horde_stinger" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "event_horde", spawner_id = "end_event_back_hidden", composition_type="military_end_event_berzerkers", limit_spawners = 4},
		{ "event_horde", spawner_id = "end_event_middle", composition_type="event_extra_spice_medium", limit_spawners = 2},
		{ "delay", duration = 10 },
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 4 and count_event_breed( "skaven_slave"  ) < 5 and count_event_breed( "skaven_storm_vermin_commander"  ) < 2 and count_event_breed( "chaos_berzerker"  ) < 2 and count_event_breed( "chaos_marauder"  ) < 2 and count_event_breed( "chaos_marauder_with_shield"  ) < 2 end, duration = 100 },
		{ "flow_event", flow_event_name="military_end_event_survival_04_done"},
	},

	military_end_event_survival_04_back = {
		{ "set_master_event_running", name = "military_end_event_survival" },
		{ "play_stinger", stinger_name = "enemy_horde_stinger" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "event_horde", spawner_id = "end_event_back_hidden", composition_type="military_end_event_berzerkers", limit_spawners = 4},
		{ "event_horde", spawner_id = "end_event_back", composition_type="event_extra_spice_medium", limit_spawners = 2},
		{ "delay", duration = 10 },
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 4 and count_event_breed( "skaven_slave"  ) < 5 and count_event_breed( "skaven_storm_vermin_commander"  ) < 2 and count_event_breed( "chaos_berzerker"  ) < 2 and count_event_breed( "chaos_marauder"  ) < 2 and count_event_breed( "chaos_marauder_with_shield"  ) < 2 end, duration = 100 },
		{ "flow_event", flow_event_name="military_end_event_survival_04_done"},
	},

	military_end_event_survival_05_left = {
		{ "set_master_event_running", name = "military_end_event_survival" },
		{ "play_stinger", stinger_name = "enemy_horde_stinger" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "event_horde", spawner_id = "end_event_left", composition_type="event_medium", limit_spawners = 4},
		{ "delay", duration = 10 },
		{ "event_horde", spawner_id = "end_event_left", composition_type="event_extra_spice_small", limit_spawners = 1},
		{ "delay", duration = 10 },
		{ "event_horde", spawner_id = "end_event_left_hidden", composition_type="plague_monks_small", limit_spawners = 2},
		{ "delay", duration = 10 },
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 5 and count_event_breed( "skaven_slave"  ) < 6 and count_event_breed( "skaven_storm_vermin_commander"  ) < 2 and count_event_breed( "skaven_plague_monk"  ) < 2 end, duration = 100 },
		{ "flow_event", flow_event_name="military_end_event_survival_05_done"},
	},

	military_end_event_survival_05_right = {
		{ "set_master_event_running", name = "military_end_event_survival" },
		{ "play_stinger", stinger_name = "enemy_horde_stinger" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "event_horde", spawner_id = "end_event_right", composition_type="event_medium", limit_spawners = 4},
		{ "delay", duration = 10 },
		{ "event_horde", spawner_id = "end_event_right", composition_type="event_extra_spice_small", limit_spawners = 1},
		{ "delay", duration = 10 },
		{ "event_horde", spawner_id = "end_event_right_hidden", composition_type="plague_monks_small", limit_spawners = 2},
		{ "delay", duration = 10 },
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 5 and count_event_breed( "skaven_slave"  ) < 6 and count_event_breed( "skaven_storm_vermin_commander"  ) < 2 and count_event_breed( "skaven_plague_monk"  ) < 2 end, duration = 100 },
		{ "flow_event", flow_event_name="military_end_event_survival_05_done"},
	},

	military_end_event_survival_05_middle = {
		{ "set_master_event_running", name = "military_end_event_survival" },
		{ "play_stinger", stinger_name = "enemy_horde_stinger" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "event_horde", spawner_id = "end_event_middle", composition_type="event_medium", limit_spawners = 4},
		{ "delay", duration = 10 },
		{ "event_horde", spawner_id = "end_event_middle", composition_type="event_extra_spice_small", limit_spawners = 1},
		{ "delay", duration = 10 },
		{ "event_horde", spawner_id = "end_event_back_hidden", composition_type="plague_monks_small", limit_spawners = 2},
		{ "delay", duration = 10 },
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 5 and count_event_breed( "skaven_slave"  ) < 6 and count_event_breed( "skaven_storm_vermin_commander"  ) < 2 and count_event_breed( "skaven_plague_monk"  ) < 2 end, duration = 100 },
		{ "flow_event", flow_event_name="military_end_event_survival_05_done"},
	},

	military_end_event_survival_05_back = {
		{ "set_master_event_running", name = "military_end_event_survival" },
		{ "play_stinger", stinger_name = "enemy_horde_stinger" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "event_horde", spawner_id = "end_event_back", composition_type="event_medium", limit_spawners = 4},
		{ "delay", duration = 10 },
		{ "event_horde", spawner_id = "end_event_back", composition_type="event_extra_spice_small", limit_spawners = 1},
		{ "delay", duration = 10 },
		{ "event_horde", spawner_id = "end_event_back_hidden", composition_type="plague_monks_small", limit_spawners = 2},
		{ "delay", duration = 10 },
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 5 and count_event_breed( "skaven_slave"  ) < 6 and count_event_breed( "skaven_storm_vermin_commander"  ) < 2 and count_event_breed( "skaven_plague_monk"  ) < 2 end, duration = 100 },
		{ "flow_event", flow_event_name="military_end_event_survival_05_done"},
	},

	military_end_event_survival_06_right = {
		{ "set_master_event_running", name = "military_end_event_survival" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "event_horde", spawner_id = "end_event_right", composition_type="event_small", limit_spawners = 4},
		{ "delay", duration = 10},
		{ "event_horde", spawner_id = "end_event_right_hidden", composition_type="event_small_chaos", limit_spawners = 2},
		{ "delay", duration = 10},
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 3 and count_event_breed( "skaven_slave"  ) < 5 and count_event_breed( "skaven_storm_vermin_commander"  ) < 1 and count_event_breed( "chaos_marauder"  ) < 2 and count_event_breed( "chaos_marauder_with_shield"  ) < 2 end, duration = 100 },
		{ "flow_event", flow_event_name="military_end_event_survival_06_done"},
	},

	military_end_event_survival_06_middle = {
		{ "set_master_event_running", name = "military_end_event_survival" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "event_horde", spawner_id = "end_event_middle", composition_type="event_small", limit_spawners = 4},
		{ "delay", duration = 10},
		{ "event_horde", spawner_id = "end_event_back_hidden", composition_type="event_small_chaos", limit_spawners = 2},
		{ "delay", duration = 10},
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 3 and count_event_breed( "skaven_slave"  ) < 5 and count_event_breed( "skaven_storm_vermin_commander"  ) < 1 and count_event_breed( "chaos_marauder"  ) < 2 and count_event_breed( "chaos_marauder_with_shield"  ) < 2 end, duration = 100 },
		{ "flow_event", flow_event_name="military_end_event_survival_06_done"},
	},

	military_end_event_survival_06_back = {
		{ "set_master_event_running", name = "military_end_event_survival" },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "event_horde", spawner_id = "end_event_back", composition_type="event_small", limit_spawners = 4},
		{ "delay", duration = 10},
		{ "event_horde", spawner_id = "end_event_back_hidden", composition_type="event_small_chaos", limit_spawners = 2},
		{ "delay", duration = 10},
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 3 and count_event_breed( "skaven_slave"  ) < 5 and count_event_breed( "skaven_storm_vermin_commander"  ) < 1 and count_event_breed( "chaos_marauder"  ) < 2 and count_event_breed( "chaos_marauder_with_shield"  ) < 2 end, duration = 100 },
		{ "flow_event", flow_event_name="military_end_event_survival_06_done"},
	},

	military_end_event_specials_01 = {
		{ "set_master_event_running", name = "military_end_event_survival" },
		{ "spawn_special", breed_name="skaven_poison_wind_globadier", difficulty_amount = {normal = 1, hard = 1, harder = 2, hardest = 2, cataclysm = 2}},
		
		{ "delay", duration = 10 },
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_poison_wind_globadier"  ) < 1 end, duration = 100 },
		{ "flow_event", flow_event_name="military_end_event_specials_done"},
	},

	military_end_event_specials_02 = {
		{ "set_master_event_running", name = "military_end_event_survival" },
		{ "spawn_special", breed_name="chaos_corruptor_sorcerer", difficulty_amount = {normal = 1, hard = 1, harder = 2, hardest = 2, cataclysm = 2}},
		{ "spawn_special", breed_name="skaven_poison_wind_globadier", difficulty_amount = {normal = 1, hard = 1, harder = 2, hardest = 1, cataclysm = 2}},
		
		{ "delay", duration = 10 },
		{ "continue_when", condition = function( t ) return count_event_breed( "chaos_corruptor_sorcerer"  ) < 1 and count_event_breed( "skaven_poison_wind_globadier"  ) < 1 end, duration = 100 },
		{ "flow_event", flow_event_name="military_end_event_specials_done"},
	},

	military_end_event_specials_03 = {
		{ "set_master_event_running", name = "military_end_event_survival" },
		{ "spawn_special", breed_name="skaven_warpfire_thrower", difficulty_amount = {normal = 1, hard = 1, harder = 2, hardest = 2, cataclysm = 2}},
		{ "spawn_special", breed_name="skaven_pack_master", difficulty_amount = {normal = 1, hard = 1, harder = 2, hardest = 1, cataclysm = 2}},
		
		{ "delay", duration = 10 },
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_warpfire_thrower"  ) < 1 and count_event_breed( "skaven_pack_master"  ) < 1 end, duration = 100 },
		{ "flow_event", flow_event_name="military_end_event_specials_done"},
	},

	military_end_event_specials_04 = {
		{ "set_master_event_running", name = "military_end_event_survival" },
		{ "spawn_special", breed_name="skaven_ratling_gunner", difficulty_amount = {normal = 1, hard = 1, harder = 2, hardest = 2, cataclysm = 2}},
		{ "spawn_special", breed_name="skaven_pack_master", difficulty_amount = {normal = 1, hard = 1, harder = 2, hardest = 1, cataclysm = 2}},
		
		{ "delay", duration = 10 },
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_ratling_gunner"  ) < 1 and count_event_breed( "skaven_pack_master"  ) < 1 end, duration = 100 },
		{ "flow_event", flow_event_name="military_end_event_specials_done"},
	},

	military_end_event_specials_05 = {
		{ "set_master_event_running", name = "military_end_event_survival" },
		{ "spawn_special", breed_name="skaven_warpfire_thrower", difficulty_amount = {normal = 1, hard = 1, harder = 2, hardest = 2, cataclysm = 2}},
		{ "spawn_special", breed_name="skaven_poison_wind_globadier", difficulty_amount = {normal = 1, hard = 1, harder = 2, hardest = 1, cataclysm = 2}},
		
		{ "delay", duration = 10 },
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_warpfire_thrower"  ) < 1 and count_event_breed( "skaven_poison_wind_globadier"  ) < 1 end, duration = 100 },
		{ "flow_event", flow_event_name="military_end_event_specials_done"},
	},

	military_end_event_specials_06 = {
		{ "set_master_event_running", name = "military_end_event_survival" },
		{ "spawn_special", breed_name="skaven_ratling_gunner", difficulty_amount = {normal = 1, hard = 1, harder = 2, hardest = 1, cataclysm = 2}},
		{ "spawn_special", breed_name="skaven_poison_wind_globadier", difficulty_amount = {normal = 1, hard = 1, harder = 2, hardest = 2, cataclysm = 2}},
		
		{ "delay", duration = 10 },
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_ratling_gunner"  ) < 1 and count_event_breed( "skaven_poison_wind_globadier"  ) < 1 end, duration = 100 },
		{ "flow_event", flow_event_name="military_end_event_specials_done"}
	},

	military_end_event_survival_escape = {
		{ "set_master_event_running", name = "military_end_event_survival" },
		{ "control_specials", enable = true },
		{ "set_freeze_condition", max_active_enemies = 100},
		{ "event_horde", spawner_id = "end_event_start", composition_type="event_medium", limit_spawners = 4},
		{ "delay", duration = 10},
		{ "continue_when", condition = function( t ) return count_event_breed( "skaven_clan_rat"  ) < 3 and count_event_breed( "skaven_slave"  ) < 4 end, duration = 100 },
		{ "flow_event", flow_event_name="military_end_event_survival_escape_done"},
	},

	military_benchmark_cut_1 = {
		{ "run_benchmark_func", func_name = "recycler_spawn_at", position = {122.242, 120.009, -13.67}, duration = 2 },
	},

	military_benchmark_cut_2 = {
		{ "run_benchmark_func", func_name = "recycler_spawn_at", position = {134.609, 72.881, -11.826}, duration = 2 },
	},

	military_benchmark_cut_3 = {
		{ "run_benchmark_func", func_name = "recycler_spawn_at", position = {149.89, 26.701, 59.579}, duration = 2 },
	},

	military_benchmark_cut_4 = {
		{ "run_benchmark_func", func_name = "recycler_spawn_at", position = {96.911, 46.139, 67.782}, duration = 2 },
	},

	military_benchmark_cut_5 = {
		{ "run_benchmark_func", func_name = "recycler_spawn_at", position = {-78.803, -76.952, 66.482}, duration = 2 },
	},

	military_benchmark_cut_6 = {
		{ "run_benchmark_func", func_name = "recycler_spawn_at", position = {-131.688, -85.017, 66.583}, duration = 2 },
	},

	military_benchmark_troll_sound = {
		{ "run_benchmark_func", func_name = "story_troll_sound" },
	},

	military_benchmark_1 = {

		
		{ "run_benchmark_func", func_name = "story_teleport_party", portal_id = "benchmark_fight1" },

		
		{ "delay", duration = 0.3},
		{ "event_horde", spawner_id = "benchmark_1_2", composition_type="ai_benchmark_cycle_stormvermin" },
		{ "delay", duration = 0.2},
		{ "event_horde", spawner_id = "benchmark_1_3", composition_type="ai_benchmark_cycle_chaos_berzerker" },
		{ "delay", duration = 0.2},
		{ "event_horde", spawner_id = "courtyard", composition_type="ai_benchmark_cycle_slaves" },

		{ "delay", duration = 30},
		{ "run_benchmark_func", func_name = "story_destroy_close_units", radius_squared = 30*30 },
		{ "run_benchmark_func", func_name = "story_teleport_party", portal_id = "Start" },
	},

	military_benchmark_2 = {

		
		{ "run_benchmark_func", func_name = "story_teleport_party", portal_id = "benchmark_fight2" },

		{ "event_horde", spawner_id = "benchmark_2_2", composition_type="ai_benchmark_cycle_plague_monks" },
		{ "delay", duration = 0.5},
		
		{ "delay", duration = 0.5},
		{ "event_horde", spawner_id = "benchmark_2_3", composition_type="ai_benchmark_cycle_chaos_marauder" },
		{ "delay", duration = 0.5},
		{ "event_horde", spawner_id = "benchmark_2_4", composition_type="ai_benchmark_cycle_slaves" },

		{ "delay", duration = 30},
		{ "run_benchmark_func", func_name = "story_destroy_close_units", radius_squared = 30*30 },
		{ "run_benchmark_func", func_name = "story_teleport_party", portal_id = "Start" },
	},

	military_benchmark_troll = {
		{ "run_benchmark_func", func_name = "story_spawn_and_animate_troll", ai_node_id = "benchmark_troll" },
	},

	military_benchmark_end = {
		{ "run_benchmark_func", func_name = "story_end_benchmark" },
	},
}

return { terror_event_blueprints, weighted_random_terror_events }
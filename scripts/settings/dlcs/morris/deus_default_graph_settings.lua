DeusDefaultGraphs =
	DeusDefaultGraphs or
	{
		DEFAULT_GRAPH_1 = {
			start = {
				level = "dlc_morris_map",
				path = 0,
				theme = "wastes",
				shop = "harmony",
				base_level = "dlc_morris_map",
				node_type = "start",
				layout_x = 0.0,
				layout_y = 0.0,
				level_seed = 111112,
				weapon_pickup_seed = 111112,
				system_seeds = {
					pickups = 111112,
					mutator = 123456,
					blessings = 123456,
					power_ups = 123456
				},
				run_progress = 0.0,
				conflict_settings = "disabled",
				next = {
					"forest_wastes"
				}
			},
			forest_wastes = {
				level = "pat_forest_wastes_path1",
				path = 1,
				level_type = "TRAVEL",
				theme = "wastes",
				shop = "strife",
				base_level = "pat_forest",
				node_type = "ingame",
				mutators = {"deus_pacing_tweak", "deus_difficulty_tweak"},
				level_seed = 111112,
				weapon_pickup_seed = 111112,
				system_seeds = {
					pickups = 111112,
					mutator = 123456,
					blessings = 123456,
					power_ups = 123456
				},
				layout_x = 0.1,
				layout_y = 0.3,
				run_progress = 0.2,
				conflict_settings = "deus_skaven_beastmen",
				next = {
					"gorge_khorne",
					"mountain_khorne"
				}
			},
			gorge_khorne = {
				level = "sig_gorge_khorne_path1",
				path = 1,
				level_type = "SIGNATURE",
				curse = "curse_khorne_champions",
				theme = "khorne",
				shop = "harmony",
				base_level = "sig_gorge",
				node_type = "ingame",
				mutators = {"deus_pacing_tweak", "deus_difficulty_tweak"},
				level_seed = 111112,
				weapon_pickup_seed = 111112,
				system_seeds = {
					pickups = 111112,
					mutator = 123456,
					blessings = 234567,
					power_ups = 234567
				},
				layout_x = 0.3,
				layout_y = 0.6,
				run_progress = 0.4,
				conflict_settings = "deus_skaven_chaos",
				next = {
					"town_nurgle",
					"bay_khorne"
				}
			},
			mountain_khorne = {
				level = "pat_mountain_khorne_path1",
				path = 1,
				level_type = "TRAVEL",
				curse = "curse_khorne_champions",
				theme = "khorne",
				shop = "harmony",
				base_level = "pat_mountain",
				node_type = "ingame",
				mutators = {"deus_pacing_tweak", "deus_difficulty_tweak"},
				level_seed = 111112,
				weapon_pickup_seed = 111112,
				system_seeds = {
					pickups = 111112,
					mutator = 123456,
					blessings = 345678,
					power_ups = 345678
				},
				layout_x = 0.3,
				layout_y = 0.2,
				run_progress = 0.4,
				conflict_settings = "deus_skaven_chaos",
				next = {
					"town_nurgle",
					"bay_khorne"
				}
			},
			town_nurgle = {
				level = "pat_town_nurgle_path4",
				path = 4,
				level_type = "TRAVEL",
				curse = "curse_corrupted_flesh",
				theme = "nurgle",
				shop = "fortune",
				base_level = "pat_town",
				node_type = "ingame",
				mutators = {"deus_pacing_tweak", "deus_difficulty_tweak"},
				level_seed = 111112,
				weapon_pickup_seed = 111112,
				system_seeds = {
					pickups = 111112,
					mutator = 654321,
					blessings = 567890,
					power_ups = 567890
				},
				layout_x = 0.6,
				layout_y = 0.6,
				run_progress = 0.8,
				conflict_settings = "deus_skaven_chaos",
				next = {
					"final"
				}
			},
			bay_khorne = {
				level = "pat_bay_khorne_path3",
				path = 3,
				level_type = "SIGNATURE",
				curse = "curse_khorne_champions",
				theme = "khorne",
				shop = "fortune",
				base_level = "pat_bay",
				node_type = "ingame",
				mutators = {"deus_pacing_tweak", "deus_difficulty_tweak"},
				level_seed = 111112,
				weapon_pickup_seed = 111112,
				system_seeds = {
					pickups = 111112,
					mutator = 654321,
					blessings = 567890,
					power_ups = 567890
				},
				layout_x = 0.8,
				layout_y = 0.2,
				run_progress = 0.8,
				conflict_settings = "deus_skaven_chaos",
				next = {
					"final"
				}
			},
			final = {
				level = "arena_ruin_khorne_path1",
				path = 1,
				level_type = "ARENA",
				curse = "curse_khorne_champions",
				theme = "khorne",
				base_level = "arena_ruin",
				node_type = "ingame",
				mutators = {"deus_pacing_tweak", "deus_difficulty_tweak"},
				level_seed = 111112,
				weapon_pickup_seed = 111112,
				system_seeds = {
					pickups = 111112,
					mutator = 654321,
					blessings = 567890,
					power_ups = 567890
				},
				layout_x = 0.9,
				layout_y = 0.9,
				run_progress = 0.9999999,
				conflict_settings = "deus_skaven_chaos",
				next = {}
			}
		},
		DEFAULT_GRAPH_2 = {
			start = {
				level = "dlc_morris_map",
				theme = "wastes",
				base_level = "dlc_morris_map",
				node_type = "start",
				layout_x = 0.0,
				layout_y = 0.0,
				level_seed = 111112,
				weapon_pickup_seed = 111112,
				system_seeds = {
					pickups = 111112,
					mutator = 123456,
					blessings = 123456,
					power_ups = 123456
				},
				run_progress = 0.0,
				conflict_settings = "disabled",
				next = {
					"town_wastes"
				}
			},
			town_wastes = {
				level = "pat_town_wastes_path5",
				path = 5,
				level_type = "TRAVEL",
				theme = "wastes",
				shop = "strife",
				base_level = "pat_town",
				node_type = "ingame",
				mutators = {"deus_pacing_tweak", "deus_difficulty_tweak"},
				level_seed = 222222,
				weapon_pickup_seed = 222222,
				system_seeds = {
					pickups = 222222,
					mutator = 222222,
					blessings = 222222,
					power_ups = 222222
				},
				layout_x = 0.1,
				layout_y = 0.1,
				run_progress = 0.2,
				conflict_settings = "deus_skaven_beastmen",
				next = {
					"gorge2",
					"bay2"
				}
			},
			gorge2 = {
				level = "sig_gorge_khorne_path2",
				path = 2,
				level_type = "SIGNATURE",
				curse = "curse_khorne_champions",
				theme = "khorne",
				shop = "harmony",
				base_level = "sig_gorge",
				node_type = "ingame",
				mutators = {"deus_pacing_tweak", "deus_difficulty_tweak"},
				level_seed = 222222,
				weapon_pickup_seed = 222222,
				system_seeds = {
					pickups = 222222,
					mutator = 222222,
					blessings = 222222,
					power_ups = 222222
				},
				layout_x = 0.2,
				layout_y = 0.2,
				run_progress = 0.4,
				conflict_settings = "deus_skaven_chaos",
				next = {
					"bay4",
					"forest2"
				}
			},
			bay2 = {
				level = "pat_bay_khorne_path2",
				path = 2,
				level_type = "SIGNATURE",
				curse = "curse_khorne_champions",
				theme = "khorne",
				shop = "harmony",
				base_level = "pat_bay",
				node_type = "ingame",
				mutators = {"deus_pacing_tweak", "deus_difficulty_tweak"},
				level_seed = 222222,
				weapon_pickup_seed = 222222,
				system_seeds = {
					pickups = 222222,
					mutator = 222222,
					blessings = 222222,
					power_ups = 222222
				},
				layout_x = 0.3,
				layout_y = 0.3,
				run_progress = 0.4,
				conflict_settings = "deus_skaven_chaos",
				next = {
					"forest2",
					"gorge3"
				}
			},
			bay4 = {
				level = "pat_bay_wastes_path4",
				path = 4,
				level_type = "SIGNATURE",
				theme = "wastes",
				shop = "harmony",
				base_level = "pat_bay",
				node_type = "ingame",
				mutators = {"deus_pacing_tweak", "deus_difficulty_tweak"},
				level_seed = 222222,
				weapon_pickup_seed = 222222,
				system_seeds = {
					pickups = 222222,
					mutator = 222222,
					blessings = 222222,
					power_ups = 222222
				},
				layout_x = 0.4,
				layout_y = 0.4,
				run_progress = 0.8,
				conflict_settings = "deus_skaven_chaos",
				next = {
					"final"
				}
			},
			forest2 = {
				level = "pat_forest_wastes_path2",
				path = 2,
				level_type = "TRAVEL",
				theme = "wastes",
				shop = "fortune",
				base_level = "pat_forest",
				node_type = "ingame",
				mutators = {"deus_pacing_tweak", "deus_difficulty_tweak"},
				level_seed = 222222,
				weapon_pickup_seed = 222222,
				system_seeds = {
					pickups = 222222,
					mutator = 222222,
					blessings = 222222,
					power_ups = 222222
				},
				layout_x = 0.5,
				layout_y = 0.5,
				run_progress = 0.7,
				conflict_settings = "deus_skaven_chaos",
				next = {
					"mountain5"
				}
			},
			mountain5 = {
				level = "pat_mountain_wastes_path5",
				path = 5,
				level_type = "TRAVEL",
				theme = "wastes",
				shop = "strife",
				base_level = "pat_mountain",
				node_type = "ingame",
				mutators = {"deus_pacing_tweak", "deus_difficulty_tweak"},
				level_seed = 222222,
				weapon_pickup_seed = 222222,
				system_seeds = {
					pickups = 222222,
					mutator = 222222,
					blessings = 222222,
					power_ups = 222222
				},
				layout_x = 0.6,
				layout_y = 0.6,
				run_progress = 0.9,
				conflict_settings = "deus_skaven_chaos",
				next = {
					"final"
				}
			},
			gorge3 = {
				level = "sig_gorge_nurgle_path3",
				path = 3,
				level_type = "SIGNATURE",
				curse = "curse_corrupted_flesh",
				theme = "nurgle",
				shop = "strife",
				base_level = "sig_gorge",
				node_type = "ingame",
				mutators = {"deus_pacing_tweak", "deus_difficulty_tweak"},
				level_seed = 222222,
				weapon_pickup_seed = 222222,
				system_seeds = {
					pickups = 222222,
					mutator = 222222,
					blessings = 222222,
					power_ups = 222222
				},
				layout_x = 0.7,
				layout_y = 0.7,
				run_progress = 0.8,
				conflict_settings = "deus_skaven_chaos",
				next = {
					"final"
				}
			},
			final = {
				level = "arena_cave_khorne_path1",
				path = 1,
				level_type = "ARENA",
				curse = "curse_khorne_champions",
				theme = "khorne",
				base_level = "arena_cave",
				node_type = "ingame",
				mutators = {"deus_pacing_tweak", "deus_difficulty_tweak"},
				level_seed = 222222,
				weapon_pickup_seed = 222222,
				system_seeds = {
					pickups = 222222,
					mutator = 222222,
					blessings = 222222,
					power_ups = 222222
				},
				layout_x = 1.0,
				layout_y = 1.0,
				run_progress = 0.99999,
				conflict_settings = "deus_skaven_chaos",
				next = {}
			}
		},
		ONE_NODE = {
			start = {
				key = "start",
				node_type = "ingame",
				mutators = {"deus_pacing_tweak", "deus_difficulty_tweak"},
				level = "sig_gorge_wastes_path1",
				path = 1,
				level_type = "SIGNATURE",
				theme = "wastes",
				base_level = "sig_gorge", 
				level_seed = 0,
				weapon_pickup_seed = 0,
				run_progress = 0.99,
				layout_x = 0.0,
				layout_y = 0.0,
				conflict_settings = "deus_skaven_chaos",
				system_seeds = {
					pickups = 0
				},
				next = {}
			}
		},
		TWO_NODES = {
			start = {
				key = "start",
				node_type = "ingame",
				mutators = {"deus_pacing_tweak", "deus_difficulty_tweak"},
				level = "sig_gorge_wastes_path1",
				path = 1,
				level_type = "SIGNATURE",
				theme = "wastes",
				base_level = "sig_gorge", 
				level_seed = 0,
				weapon_pickup_seed = 0,
				run_progress = 0.0,
				layout_x = 0.0,
				layout_y = 0.0,
				conflict_settings = "deus_skaven_chaos",
				system_seeds = {
					pickups = 0
				},
				next = {"final"}
			},
			final = {
				key = "start",
				node_type = "ingame",
				mutators = {"deus_pacing_tweak", "deus_difficulty_tweak"},
				level = "sig_gorge_wastes_path1",
				path = 1,
				level_type = "SIGNATURE",
				theme = "wastes",
				base_level = "sig_gorge", 
				level_seed = 0,
				weapon_pickup_seed = 0,
				run_progress = 0.0,
				layout_x = 0.5,
				layout_y = 0.5,
				conflict_settings = "deus_skaven_chaos",
				system_seeds = {
					pickups = 0
				},
				next = {}
			}
		},
		BENCHMARK_1 = {
			start = {
				level = "dlc_morris_map",
				path = 0,
				theme = "wastes",
				base_level = "dlc_morris_map",
				node_type = "start",
				layout_x = 0.0,
				layout_y = 0.0,
				level_seed = 0,
				weapon_pickup_seed = 0,
				system_seeds = {
					pickups = 0,
					mutator = 0,
					blessings = 0,
					power_ups = 0
				},
				run_progress = 0.0,
				conflict_settings = "disabled",
				next = {
					"pacing_benchmark_1"
				}
			},
			pacing_benchmark_1 = {
				level = "pat_pacing_benchmark",
				path = 0,
				level_type = "TRAVEL",
				theme = "wastes",
				shop = "strife",
				base_level = "pat_forest",
				node_type = "ingame",
				mutators = {},
				level_seed = 0,
				weapon_pickup_seed = 0,
				system_seeds = {
					pickups = 0,
					mutator = 0,
					blessings = 0,
					power_ups = 0
				},
				layout_x = 0.2,
				layout_y = 0.2,
				run_progress = 0.0,
				conflict_settings = "deus_skaven_chaos",
				next = {
					"pacing_benchmark_2"
				}
			},
			pacing_benchmark_2 = {
				level = "pat_pacing_benchmark",
				path = 0,
				level_type = "TRAVEL",
				theme = "wastes",
				shop = "harmony",
				base_level = "pat_forest",
				node_type = "ingame",
				mutators = {},
				level_seed = 0,
				weapon_pickup_seed = 0,
				system_seeds = {
					pickups = 0,
					mutator = 0,
					blessings = 0,
					power_ups = 0
				},
				layout_x = 0.5,
				layout_y = 0.5,
				run_progress = 0.3333,
				conflict_settings = "deus_skaven_chaos",
				next = {
					"pacing_benchmark_3"
				}
			},
			pacing_benchmark_3 = {
				level = "sig_pacing_benchmark",
				path = 0,
				level_type = "SIGNATURE",
				theme = "wastes",
				shop = "harmony",
				base_level = "sig_gorge",
				node_type = "ingame",
				mutators = {},
				level_seed = 0,
				weapon_pickup_seed = 0,
				system_seeds = {
					pickups = 0,
					mutator = 0,
					blessings = 0,
					power_ups = 0
				},
				layout_x = 0.7,
				layout_y = 0.7,
				run_progress = 0.6666,
				conflict_settings = "deus_skaven_chaos",
				next = {
					"final"
				}
			},
			final = {
				level = "arena_cave_khorne_path1",
				path = 1,
				level_type = "ARENA",
				theme = "wastes",
				base_level = "arena_cave",
				node_type = "ingame",
				mutators = {},
				level_seed = 0,
				weapon_pickup_seed = 0,
				system_seeds = {
					pickups = 0,
					mutator = 0,
					blessings = 0,
					power_ups = 0
				},
				layout_x = 1.0,
				layout_y = 1.0,
				run_progress = 0.9999,
				conflict_settings = "deus_skaven_chaos",
				next = {}
			}
		},
		BENCHMARK_2 = {
			start = {
				level = "dlc_morris_map",
				path = 0,
				theme = "wastes",
				base_level = "dlc_morris_map",
				node_type = "start",
				layout_x = 0.0,
				layout_y = 0.0,
				level_seed = 0,
				weapon_pickup_seed = 0,
				system_seeds = {
					pickups = 0,
					mutator = 0,
					blessings = 0,
					power_ups = 0
				},
				run_progress = 0.0,
				conflict_settings = "disabled",
				next = {
					"pacing_benchmark_1"
				}
			},
			pacing_benchmark_1 = {
				level = "pat_pacing_benchmark",
				path = 0,
				level_type = "TRAVEL",
				theme = "wastes",
				shop = "strife",
				base_level = "pat_forest",
				node_type = "ingame",
				mutators = {"deus_pacing_tweak", "deus_difficulty_tweak"},
				level_seed = 0,
				weapon_pickup_seed = 0,
				system_seeds = {
					pickups = 0,
					mutator = 0,
					blessings = 0,
					power_ups = 0
				},
				layout_x = 0.2,
				layout_y = 0.2,
				run_progress = 0.0,
				conflict_settings = "deus_skaven_chaos",
				next = {
					"pacing_benchmark_2"
				}
			},
			pacing_benchmark_2 = {
				level = "pat_pacing_benchmark",
				path = 0,
				level_type = "TRAVEL",
				theme = "wastes",
				shop = "harmony",
				base_level = "pat_forest",
				node_type = "ingame",
				mutators = {"deus_pacing_tweak", "deus_difficulty_tweak"},
				level_seed = 0,
				weapon_pickup_seed = 0,
				system_seeds = {
					pickups = 0,
					mutator = 0,
					blessings = 0,
					power_ups = 0
				},
				layout_x = 0.5,
				layout_y = 0.5,
				run_progress = 0.3333,
				conflict_settings = "deus_skaven_chaos",
				next = {
					"pacing_benchmark_3"
				}
			},
			pacing_benchmark_3 = {
				level = "sig_pacing_benchmark",
				path = 0,
				level_type = "SIGNATURE",
				theme = "wastes",
				shop = "harmony",
				base_level = "sig_gorge",
				node_type = "ingame",
				mutators = {"deus_pacing_tweak", "deus_difficulty_tweak"},
				level_seed = 0,
				weapon_pickup_seed = 0,
				system_seeds = {
					pickups = 0,
					mutator = 0,
					blessings = 0,
					power_ups = 0
				},
				layout_x = 0.7,
				layout_y = 0.7,
				run_progress = 0.6666,
				conflict_settings = "deus_skaven_chaos",
				next = {
					"final"
				}
			},
			final = {
				level = "arena_cave_khorne_path1",
				path = 1,
				level_type = "ARENA",
				theme = "wastes",
				base_level = "arena_cave",
				node_type = "ingame",
				mutators = {},
				level_seed = 0,
				weapon_pickup_seed = 0,
				system_seeds = {
					pickups = 0,
					mutator = 0,
					blessings = 0,
					power_ups = 0
				},
				layout_x = 1.0,
				layout_y = 1.0,
				run_progress = 0.9999,
				conflict_settings = "deus_skaven_chaos",
				next = {}
			}
		},
		BENCHMARK_3 = {
			start = {
				level = "dlc_morris_map",
				path = 0,
				theme = "wastes",
				base_level = "dlc_morris_map",
				node_type = "start",
				layout_x = 0.0,
				layout_y = 0.0,
				level_seed = 0,
				weapon_pickup_seed = 0,
				system_seeds = {
					pickups = 0,
					mutator = 0,
					blessings = 0,
					power_ups = 0
				},
				run_progress = 0.0,
				conflict_settings = "disabled",
				next = {
					"pacing_benchmark_1"
				}
			},
			pacing_benchmark_1 = {
				level = "pat_pacing_benchmark",
				path = 0,
				level_type = "TRAVEL",
				theme = "wastes",
				shop = "strife",
				base_level = "pat_forest",
				node_type = "ingame",
				mutators = {"deus_pacing_tweak", "deus_difficulty_tweak", "easier_hordes"},
				level_seed = 0,
				weapon_pickup_seed = 0,
				system_seeds = {
					pickups = 0,
					mutator = 0,
					blessings = 0,
					power_ups = 0
				},
				layout_x = 0.2,
				layout_y = 0.2,
				run_progress = 0.0,
				conflict_settings = "deus_skaven_chaos",
				next = {
					"pacing_benchmark_2"
				}
			},
			pacing_benchmark_2 = {
				level = "pat_pacing_benchmark",
				path = 0,
				level_type = "TRAVEL",
				theme = "wastes",
				shop = "harmony",
				base_level = "pat_forest",
				node_type = "ingame",
				mutators = {"deus_pacing_tweak", "deus_difficulty_tweak", "easier_hordes"},
				level_seed = 0,
				weapon_pickup_seed = 0,
				system_seeds = {
					pickups = 0,
					mutator = 0,
					blessings = 0,
					power_ups = 0
				},
				layout_x = 0.5,
				layout_y = 0.5,
				run_progress = 0.3333,
				conflict_settings = "deus_skaven_chaos",
				next = {
					"pacing_benchmark_3"
				}
			},
			pacing_benchmark_3 = {
				level = "sig_pacing_benchmark",
				path = 0,
				level_type = "SIGNATURE",
				theme = "wastes",
				shop = "harmony",
				base_level = "sig_gorge",
				node_type = "ingame",
				mutators = {"deus_pacing_tweak", "deus_difficulty_tweak"},
				level_seed = 0,
				weapon_pickup_seed = 0,
				system_seeds = {
					pickups = 0,
					mutator = 0,
					blessings = 0,
					power_ups = 0
				},
				layout_x = 0.7,
				layout_y = 0.7,
				run_progress = 0.6666,
				conflict_settings = "deus_skaven_chaos",
				next = {
					"final"
				}
			},
			final = {
				level = "arena_cave_khorne_path1",
				path = 1,
				level_type = "ARENA",
				theme = "wastes",
				base_level = "arena_cave",
				node_type = "ingame",
				mutators = {},
				level_seed = 0,
				weapon_pickup_seed = 0,
				system_seeds = {
					pickups = 0,
					mutator = 0,
					blessings = 0,
					power_ups = 0
				},
				layout_x = 1.0,
				layout_y = 1.0,
				run_progress = 0.9999,
				conflict_settings = "deus_skaven_chaos",
				next = {}
			}
		},
		CURSED_WORLD = {
			start = {
				level = "dlc_morris_map",
				path = 0,
				theme = "wastes",
				shop = "harmony",
				base_level = "dlc_morris_map",
				node_type = "start",
				layout_x = 0.0,
				layout_y = 0.0,
				level_seed = 111112,
				weapon_pickup_seed = 111112,
				system_seeds = {
					pickups = 111112,
					mutator = 123456,
					blessings = 123456,
					power_ups = 123456
				},
				run_progress = 0.0,
				conflict_settings = "disabled",
				next = {
					"forest_tzeentch"
				}
			},
			forest_tzeentch = {
				level = "pat_forest_wastes_path1",
				path = 1,
				level_type = "TRAVEL",
				theme = "tzeentch",
				curse = "curse_egg_of_tzeentch",
				shop = "strife",
				base_level = "pat_forest",
				node_type = "ingame",
				mutators = {"deus_pacing_tweak", "deus_difficulty_tweak"},
				level_seed = 111112,
				weapon_pickup_seed = 111112,
				system_seeds = {
					pickups = 111112,
					mutator = 123456,
					blessings = 123456,
					power_ups = 123456
				},
				layout_x = 0.1,
				layout_y = 0.3,
				run_progress = 0.2,
				conflict_settings = "deus_skaven_beastmen",
				next = {
					"gorge_nurgle"
				}
			},
			gorge_nurgle = {
				level = "sig_gorge_khorne_path1",
				path = 1,
				level_type = "SIGNATURE",
				theme = "nurgle",
				curse = "curse_corrupted_flesh",
				shop = "harmony",
				base_level = "sig_gorge",
				node_type = "ingame",
				mutators = {"deus_pacing_tweak", "deus_difficulty_tweak"},
				level_seed = 111112,
				weapon_pickup_seed = 111112,
				system_seeds = {
					pickups = 111112,
					mutator = 123456,
					blessings = 234567,
					power_ups = 234567
				},
				layout_x = 0.3,
				layout_y = 0.6,
				run_progress = 0.4,
				conflict_settings = "deus_skaven_chaos",
				next = {
					"bay_khorne"
				}
			},
			bay_khorne = {
				level = "pat_bay_khorne_path3",
				path = 3,
				level_type = "SIGNATURE",
				theme = "khorne",
				curse = "curse_skulls_of_fury",
				shop = "fortune",
				base_level = "pat_bay",
				node_type = "ingame",
				mutators = {"deus_pacing_tweak", "deus_difficulty_tweak"},
				level_seed = 111112,
				weapon_pickup_seed = 111112,
				system_seeds = {
					pickups = 111112,
					mutator = 654321,
					blessings = 567890,
					power_ups = 567890
				},
				layout_x = 0.8,
				layout_y = 0.2,
				run_progress = 0.8,
				conflict_settings = "deus_skaven_chaos",
				next = {
					"final"
				}
			},
			final = {
				level = "arena_ruin_khorne_path1",
				path = 1,
				level_type = "ARENA",
				theme = "slaanesh",
				curse = "curse_empathy",
				base_level = "arena_ruin",
				node_type = "ingame",
				mutators = {"deus_pacing_tweak", "deus_difficulty_tweak"},
				level_seed = 111112,
				weapon_pickup_seed = 111112,
				system_seeds = {
					pickups = 111112,
					mutator = 654321,
					blessings = 567890,
					power_ups = 567890
				},
				layout_x = 0.9,
				layout_y = 0.9,
				run_progress = 0.9999999,
				conflict_settings = "deus_skaven_chaos",
				next = {}
			}
		},
		SHOPPING_WORLD = {
			start = {
				level = "dlc_morris_map",
				path = 0,
				theme = "wastes",
				shop = "harmony",
				base_level = "dlc_morris_map",
				node_type = "start",
				layout_x = 0.0,
				layout_y = 0.0,
				level_seed = 111112,
				weapon_pickup_seed = 111112,
				system_seeds = {
					pickups = 111112,
					mutator = 123456,
					blessings = 123456,
					power_ups = 123456
				},
				run_progress = 0.0,
				conflict_settings = "disabled",
				next = {
					"forest_wastes"
				}
			},
			forest_wastes = {
				level = "shop_strife",
				path = 0,
				level_type = "SHOP",
				theme = "wastes",
				shop = "strife",
				base_level = "shop_strife",
				node_type = "shop",
				mutators = {"deus_pacing_tweak", "deus_difficulty_tweak"},
				level_seed = 111112,
				weapon_pickup_seed = 111112,
				system_seeds = {
					pickups = 111112,
					mutator = 123456,
					blessings = 123456,
					power_ups = 123456
				},
				layout_x = 0.1,
				layout_y = 0.3,
				run_progress = 0.2,
				conflict_settings = "deus_skaven_beastmen",
				next = {
					"gorge_khorne",
					"mountain_khorne"
				}
			},
			gorge_khorne = {
				level = "shop_strife",
				path = 0,
				level_type = "SHOP",
				theme = "wastes",
				base_level = "shop_strife",
				node_type = "shop",
				mutators = {"deus_pacing_tweak", "deus_difficulty_tweak"},
				level_seed = 111112,
				weapon_pickup_seed = 111112,
				system_seeds = {
					pickups = 111112,
					mutator = 123456,
					blessings = 234567,
					power_ups = 234567
				},
				layout_x = 0.3,
				layout_y = 0.6,
				run_progress = 0.4,
				conflict_settings = "deus_skaven_chaos",
				next = {
					"town_nurgle",
					"bay_khorne"
				}
			},
			mountain_khorne = {
				level = "shop_strife",
				path = 0,
				level_type = "SHOP",
				theme = "wastes",
				base_level = "shop_strife",
				node_type = "shop",
				node_type = "ingame",
				mutators = {"deus_pacing_tweak", "deus_difficulty_tweak"},
				level_seed = 111112,
				weapon_pickup_seed = 111112,
				system_seeds = {
					pickups = 111112,
					mutator = 123456,
					blessings = 345678,
					power_ups = 345678
				},
				layout_x = 0.3,
				layout_y = 0.2,
				run_progress = 0.4,
				conflict_settings = "deus_skaven_chaos",
				next = {
					"town_nurgle",
					"bay_khorne"
				}
			},
			town_nurgle = {
				level = "shop_strife",
				path = 0,
				level_type = "SHOP",
				theme = "wastes",
				base_level = "shop_strife",
				node_type = "shop",
				mutators = {"deus_pacing_tweak", "deus_difficulty_tweak"},
				level_seed = 111112,
				weapon_pickup_seed = 111112,
				system_seeds = {
					pickups = 111112,
					mutator = 654321,
					blessings = 567890,
					power_ups = 567890
				},
				layout_x = 0.6,
				layout_y = 0.6,
				run_progress = 0.8,
				conflict_settings = "deus_skaven_chaos",
				next = {
					"final"
				}
			},
			bay_khorne = {
				level = "shop_strife",
				path = 0,
				level_type = "SHOP",
				theme = "wastes",
				base_level = "shop_strife",
				node_type = "shop",
				mutators = {"deus_pacing_tweak", "deus_difficulty_tweak"},
				level_seed = 111112,
				weapon_pickup_seed = 111112,
				system_seeds = {
					pickups = 111112,
					mutator = 654321,
					blessings = 567890,
					power_ups = 567890
				},
				layout_x = 0.8,
				layout_y = 0.2,
				run_progress = 0.8,
				conflict_settings = "deus_skaven_chaos",
				next = {
					"final"
				}
			},
			final = {
				level = "arena_ruin_khorne_path1",
				path = 1,
				level_type = "ARENA",
				curse = "curse_khorne_champions",
				theme = "khorne",
				base_level = "arena_ruin",
				node_type = "ingame",
				mutators = {"deus_pacing_tweak", "deus_difficulty_tweak"},
				level_seed = 111112,
				weapon_pickup_seed = 111112,
				system_seeds = {
					pickups = 111112,
					mutator = 654321,
					blessings = 567890,
					power_ups = 567890
				},
				layout_x = 0.9,
				layout_y = 0.9,
				run_progress = 0.9999999,
				conflict_settings = "deus_skaven_chaos",
				next = {}
			}
		},
		BELAKOR_VERTICAL_SLICE = {
			start = {
				level = "dlc_morris_map",
				path = 0,
				theme = "wastes",
				base_level = "dlc_morris_map",
				node_type = "start",
				layout_x = 0.1,
				layout_y = 0.1,
				level_seed = 0,
				weapon_pickup_seed = 0,
				system_seeds = {
					pickups = 0,
					mutator = 0,
					blessings = 0,
					power_ups = 0
				},
				run_progress = 0.0,
				conflict_settings = "disabled",
				next = {
					"node_1"
				}
			},
			node_1 = {
				level = "sig_gorge_belakor_path4",
				path = 0,
				level_type = "SIGNATURE",
				theme = "belakor",
				base_level = "sig_gorge",
				node_type = "ingame",
				mutators = {
					"deus_pacing_tweak",
					"deus_difficulty_tweak",
				},
				curse = "curse_shadow_homing_skulls",
				level_seed = 0,
				weapon_pickup_seed = 0,
				system_seeds = {
					pickups = 0,
					mutator = 0,
					blessings = 0,
					power_ups = 0
				},
				layout_x = 0.3,
				layout_y = 0.3,
				run_progress = 0.0,
				conflict_settings = "deus_skaven_chaos",
				next = {
					"node_2"
				}
			},
			node_2 = {
				level = "sig_gorge_belakor_path4",
				path = 0,
				level_type = "SIGNATURE",
				theme = "belakor",
				base_level = "sig_gorge",
				node_type = "ingame",
				mutators = {
					"deus_pacing_tweak",
					"deus_difficulty_tweak",
				},
				curse = "curse_belakor_totems",
				level_seed = 0,
				weapon_pickup_seed = 0,
				system_seeds = {
					pickups = 0,
					mutator = 0,
					blessings = 0,
					power_ups = 0
				},
				layout_x = 0.5,
				layout_y = 0.5,
				run_progress = 0.3,
				conflict_settings = "deus_skaven_chaos",
				next = {
					"final"
				}
			},
			final = {
				level = "arena_belakor",
				path = 0,
				level_type = "ARENA",
				theme = "belakor",
				base_level = "arena_belakor",
				node_type = "ingame",
				mutators = {},
				level_seed = 0,
				weapon_pickup_seed = 0,
				system_seeds = {
					pickups = 0,
					mutator = 0,
					blessings = 0,
					power_ups = 0
				},
				layout_x = 0.9,
				layout_y = 0.9,
				run_progress = 0.9999,
				conflict_settings = "deus_skaven_chaos",
				next = {}
			},
		},
		BELAKOR_ONLY_NEW_ARENA = {
			start = {
				level = "dlc_morris_map",
				path = 0,
				theme = "wastes",
				base_level = "dlc_morris_map",
				node_type = "start",
				layout_x = 0.1,
				layout_y = 0.1,
				level_seed = 0,
				weapon_pickup_seed = 0,
				system_seeds = {
					pickups = 0,
					mutator = 0,
					blessings = 0,
					power_ups = 0
				},
				run_progress = 0.0,
				conflict_settings = "disabled",
				next = {
					"node_1"
				}
			},
			node_1 = {
				level = "arena_belakor",
				path = 0,
				level_type = "ARENA",
				theme = "belakor",
				base_level = "arena_belakor",
				node_type = "ingame",
				mutators = {
				},
				level_seed = 0,
				weapon_pickup_seed = 0,
				system_seeds = {
					pickups = 0,
					mutator = 0,
					blessings = 0,
					power_ups = 0
				},
				layout_x = 0.3,
				layout_y = 0.3,
				grant_random_power_up_count = 2,
				terror_event_power_up_rarity = "unique",
				run_progress = 0.0,
				conflict_settings = "deus_skaven_chaos",
				next = {
					"final"
				}
			},
			final = {
				level = "arena_ruin_khorne_path1",
				path = 1,
				level_type = "ARENA",
				curse = "curse_khorne_champions",
				theme = "khorne",
				base_level = "arena_ruin",
				node_type = "ingame",
				mutators = {},
				level_seed = 111112,
				weapon_pickup_seed = 111112,
				system_seeds = {
					pickups = 111112,
					mutator = 654321,
					blessings = 567890,
					power_ups = 567890
				},
				layout_x = 0.9,
				layout_y = 0.9,
				run_progress = 0.9999999,
				conflict_settings = "deus_skaven_chaos",
				next = {}
			}
		}
	}

DeusDebugShrineNodeGraph =
	DeusDebugShrineNodeGraph or
	{
		start = {
			level = "dlc_morris_map",
			path = 0,
			level_type = "START",
			theme = "wastes",
			base_level = "dlc_morris_map",
			node_type = "start",
			layout_x = 0.0,
			layout_y = 0.0,
			level_seed = 111112,
			weapon_pickup_seed = 111112,
			system_seeds = {
				pickups = 111112,
				mutator = 123456,
				blessings = 123456,
				power_ups = 123456
			},
			run_progress = 0.0,
			conflict_settings = "disabled",
			next = {
				"shrine1",
				"shrine2",
				"shrine3"
			}
		},
		shrine1 = {
			level = "shop_strife",
			path = 0,
			level_type = "SHOP",
			theme = "wastes",
			base_level = "shop_strife",
			node_type = "shop",
			layout_x = 0.0,
			layout_y = 0.5,
			level_seed = 111112,
			weapon_pickup_seed = 111112,
			system_seeds = {
				pickups = 111112,
				mutator = 123456,
				blessings = 123456,
				power_ups = 123456
			},
			run_progress = 0.0,
			conflict_settings = "deus_skaven_beastmen",
			next = {
				"final"
			}
		},
		shrine2 = {
			level = "shop_harmony",
			path = 0,
			level_type = "SHOP",
			theme = "wastes",
			base_level = "shop_harmony",
			node_type = "shop",
			layout_x = 0.5,
			layout_y = 0.5,
			level_seed = 111112,
			weapon_pickup_seed = 111112,
			system_seeds = {
				pickups = 111112,
				mutator = 123456,
				blessings = 123456,
				power_ups = 123456
			},
			run_progress = 0.0,
			conflict_settings = "deus_skaven_beastmen",
			next = {
				"final"
			}
		},
		shrine3 = {
			level = "shop_fortune",
			path = 0,
			level_type = "SHOP",
			theme = "wastes",
			base_level = "shop_fortune",
			node_type = "shop",
			layout_x = 0.5,
			layout_y = 0.0,
			level_seed = 111112,
			weapon_pickup_seed = 111112,
			system_seeds = {
				pickups = 111112,
				mutator = 123456,
				blessings = 123456,
				power_ups = 123456
			},
			run_progress = 0.0,
			conflict_settings = "deus_skaven_beastmen",
			next = {
				"final"
			}
		},
		final = {
			key = "final",
			node_type = "ingame",
			mutators = {"deus_pacing_tweak", "deus_difficulty_tweak"},
			level = "sig_gorge_wastes_path1",
			path = 1,
			level_type = "SIGNATURE",
			theme = "wastes",
			base_level = "sig_gorge", 
			level_seed = 0,
			weapon_pickup_seed = 0,
			run_progress = 0.0,
			layout_x = 1.0,
			layout_y = 1.0,
			conflict_settings = "deus_skaven_chaos",
			system_seeds = {
				pickups = 0
			},
			next = {}
		}
	}

DeusDebugSpecificNodeGraph =
	DeusDebugSpecificNodeGraph or
	{
		start = {
			key = "start",
			path = 0,
			node_type = "ingame",
			theme = "wastes",
			mutators = {"deus_pacing_tweak", "deus_difficulty_tweak"},
			level = "TO_BE_REPLACED_IN_CODE",
			level_type = "TO_BE_REPLACED_IN_CODE",
			base_level = "arena_cave", 
			level_seed = 0,
			weapon_pickup_seed = 0,
			run_progress = 0.0,
			layout_x = 0.0,
			layout_y = 0.0,
			conflict_settings = "deus_skaven_chaos",
			terror_event_power_up = "stamina",
			terror_event_power_up_rarity = "rare",
			system_seeds = {
				pickups = 0
			},
			next = {}
		}
	}

for seed, graph in pairs(DeusDefaultGraphs) do
	for id, node_data in pairs(graph) do
		node_data.key = id
	end
end

return {
	[0] = {
		node_19 = {
			type = "SIGNATURE",
			layout_y = 0.87004557067596922,
			label = 3,
			connected_to = 1,
			prev = {
				[1] = "node_18",
				[2] = "node_21",
			},
			next = {
				[1] = "node_10",
			},
			name = "node_19",
			layout_x = 0.71211969033348643,
		},
		node_9 = {
			layout_y = 0.35660611714673907,
			type = "SIGNATURE",
			label = 4,
			connected_to = 1,
			prev = {
				[1] = "node_4",
				[2] = "node_13",
			},
			next = {
				[1] = "node_10",
			},
			name = "node_9",
			layout_x = 0.68747606816383755,
		},
		node_14 = {
			layout_y = 0.60982933552414886,
			type = "SIGNATURE",
			label = 5,
			connected_to = 1,
			prev = {
				[1] = "node_13",
				[2] = "node_18",
			},
			next = {
				[1] = "node_10",
			},
			name = "node_14",
			layout_x = 0.67443337350114985,
		},
		final = {
			type = "ARENA",
			layout_y = 0.43822087213376271,
			prev = {
				[1] = "node_6",
				[2] = "node_8",
				[3] = "node_10",
			},
			next = {
			},
			name = "final",
			layout_x = 1,
		},
		node_12 = {
			layout_y = 0.30026192712652816,
			type = "SHOP",
			connected_to = 2,
			prev = {
				[1] = "node_11",
			},
			next = {
				[1] = "node_4",
				[2] = "node_13",
			},
			name = "node_12",
			layout_x = 0.42581040720501506,
		},
		node_4 = {
			layout_y = 0.1256461738854647,
			type = "TRAVEL",
			label = 2,
			connected_to = 2,
			prev = {
				[1] = "node_3",
				[2] = "node_12",
			},
			next = {
				[1] = "node_5",
				[2] = "node_9",
			},
			name = "node_4",
			layout_x = 0.56565742680294118,
		},
		node_13 = {
			layout_y = 0.42140224331503956,
			type = "TRAVEL",
			label = 4,
			connected_to = 2,
			prev = {
				[1] = "node_12",
			},
			next = {
				[1] = "node_9",
				[2] = "node_14",
			},
			name = "node_13",
			layout_x = 0.55874413616065854,
		},
		node_20 = {
			layout_y = 0.91897626160071144,
			type = "SHOP",
			connected_to = 2,
			prev = {
				[1] = "node_16",
			},
			next = {
				[1] = "node_18",
				[2] = "node_21",
			},
			name = "node_20",
			layout_x = 0.41616794969072879,
		},
		start = {
			name = "start",
			type = "START",
			connected_to = 2,
			layout_y = 0.45491304855521508,
			next = {
				[1] = "node_1",
				[2] = "node_15",
			},
			layout_x = 0,
			prev = {
			},
		},
		node_2 = {
			layout_y = 0.09215524278486302,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_1",
			},
			next = {
				[1] = "node_3",
			},
			name = "node_2",
			layout_x = 0.23957172948797498,
		},
		node_11 = {
			layout_y = 0.39905977580293217,
			type = "TRAVEL",
			label = 3,
			connected_to = 1,
			prev = {
				[1] = "node_1",
			},
			next = {
				[1] = "node_12",
			},
			name = "node_11",
			layout_x = 0.2632427623467295,
		},
		node_3 = {
			layout_y = 0,
			type = "TRAVEL",
			label = 1,
			connected_to = 1,
			prev = {
				[1] = "node_2",
			},
			next = {
				[1] = "node_4",
			},
			name = "node_3",
			layout_x = 0.40373354846275239,
		},
		node_16 = {
			layout_y = 0.81033692290250392,
			type = "TRAVEL",
			label = 6,
			connected_to = 2,
			prev = {
				[1] = "node_15",
			},
			next = {
				[1] = "node_17",
				[2] = "node_20",
			},
			name = "node_16",
			layout_x = 0.25624676765604432,
		},
		node_8 = {
			layout_y = 0.36969595325682081,
			type = "SIGNATURE",
			label = 3,
			connected_to = 1,
			prev = {
				[1] = "node_5",
			},
			next = {
				[1] = "final",
			},
			name = "node_8",
			layout_x = 0.86864190154855803,
		},
		node_17 = {
			layout_y = 0.67163443136227796,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_16",
			},
			next = {
				[1] = "node_18",
			},
			name = "node_17",
			layout_x = 0.38104785891741144,
		},
		node_1 = {
			layout_y = 0.28592432658312167,
			type = "SIGNATURE",
			label = 1,
			connected_to = 2,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_2",
				[2] = "node_11",
			},
			name = "node_1",
			layout_x = 0.12872723028946012,
		},
		node_6 = {
			layout_y = 0.17549970420798361,
			type = "SIGNATURE",
			label = 2,
			connected_to = 1,
			prev = {
				[1] = "node_5",
			},
			next = {
				[1] = "final",
			},
			name = "node_6",
			layout_x = 0.91793204666658823,
		},
		node_15 = {
			layout_y = 0.68022943795679569,
			type = "TRAVEL",
			label = 5,
			connected_to = 1,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_16",
			},
			name = "node_15",
			layout_x = 0.10115931984107129,
		},
		node_18 = {
			layout_y = 0.74760215733339652,
			type = "SIGNATURE",
			label = 4,
			connected_to = 2,
			prev = {
				[1] = "node_17",
				[2] = "node_20",
			},
			next = {
				[1] = "node_14",
				[2] = "node_19",
			},
			name = "node_18",
			layout_x = 0.54543441464042497,
		},
		node_5 = {
			layout_y = 0.11304105854721103,
			type = "SHOP",
			connected_to = 2,
			prev = {
				[1] = "node_4",
			},
			next = {
				[1] = "node_6",
				[2] = "node_8",
			},
			name = "node_5",
			layout_x = 0.75786370032386785,
		},
		node_10 = {
			layout_y = 0.6437056354842976,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_9",
				[2] = "node_14",
				[3] = "node_19",
			},
			next = {
				[1] = "final",
			},
			name = "node_10",
			layout_x = 0.83220613820924472,
		},
		node_21 = {
			layout_y = 1,
			type = "SIGNATURE",
			label = 2,
			connected_to = 1,
			prev = {
				[1] = "node_20",
			},
			next = {
				[1] = "node_19",
			},
			name = "node_21",
			layout_x = 0.57044361213150174,
		},
	},
	[1] = {
		node_9 = {
			layout_y = 0.5412142648305438,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_2",
				[2] = "node_14",
			},
			next = {
				[1] = "node_10",
			},
			name = "node_9",
			layout_x = 0.41725796702459594,
		},
		node_14 = {
			layout_y = 0.71256905129152226,
			type = "TRAVEL",
			label = 4,
			connected_to = 2,
			prev = {
				[1] = "node_1",
				[2] = "node_16",
			},
			next = {
				[1] = "node_9",
				[2] = "node_15",
			},
			name = "node_14",
			layout_x = 0.28159647903684659,
		},
		final = {
			type = "ARENA",
			layout_y = 0.4685563899319462,
			prev = {
				[1] = "node_6",
				[2] = "node_8",
				[3] = "node_12",
			},
			next = {
			},
			name = "final",
			layout_x = 1,
		},
		node_12 = {
			layout_y = 0.80043923382364512,
			type = "SIGNATURE",
			label = 2,
			connected_to = 1,
			prev = {
				[1] = "node_11",
				[2] = "node_13",
			},
			next = {
				[1] = "final",
			},
			name = "node_12",
			layout_x = 0.85748081842770818,
		},
		node_4 = {
			layout_y = 0.14811686651677589,
			type = "TRAVEL",
			label = 2,
			connected_to = 1,
			prev = {
				[1] = "node_3",
			},
			next = {
				[1] = "node_5",
			},
			name = "node_4",
			layout_x = 0.56286668189601985,
		},
		node_13 = {
			layout_y = 1,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_10",
			},
			next = {
				[1] = "node_12",
			},
			name = "node_13",
			layout_x = 0.69901314035506246,
		},
		start = {
			name = "start",
			type = "START",
			connected_to = 2,
			layout_y = 0.48654070218259227,
			next = {
				[1] = "node_1",
				[2] = "node_16",
			},
			layout_x = 0,
			prev = {
			},
		},
		node_2 = {
			layout_y = 0.24225130469603678,
			type = "TRAVEL",
			label = 1,
			connected_to = 2,
			prev = {
				[1] = "node_1",
			},
			next = {
				[1] = "node_3",
				[2] = "node_9",
			},
			name = "node_2",
			layout_x = 0.32409938491909196,
		},
		node_11 = {
			layout_y = 0.63681662400826655,
			type = "SHOP",
			connected_to = 2,
			prev = {
				[1] = "node_10",
			},
			next = {
				[1] = "node_8",
				[2] = "node_12",
			},
			name = "node_11",
			layout_x = 0.7091464987527607,
		},
		node_3 = {
			layout_y = 0,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_2",
			},
			next = {
				[1] = "node_4",
			},
			name = "node_3",
			layout_x = 0.42220382567762998,
		},
		node_16 = {
			layout_y = 0.76238538352335838,
			type = "SIGNATURE",
			label = 4,
			connected_to = 1,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_14",
			},
			name = "node_16",
			layout_x = 0.11209659729735519,
		},
		node_8 = {
			layout_y = 0.42123374600027597,
			type = "SIGNATURE",
			label = 3,
			connected_to = 1,
			prev = {
				[1] = "node_5",
				[2] = "node_11",
			},
			next = {
				[1] = "final",
			},
			name = "node_8",
			layout_x = 0.82190429163253154,
		},
		node_1 = {
			layout_y = 0.38049049242773414,
			type = "SIGNATURE",
			label = 1,
			connected_to = 2,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_2",
				[2] = "node_14",
			},
			name = "node_1",
			layout_x = 0.17093676289741302,
		},
		node_6 = {
			layout_y = 0.14967710300936726,
			type = "SIGNATURE",
			label = 2,
			connected_to = 1,
			prev = {
				[1] = "node_5",
			},
			next = {
				[1] = "final",
			},
			name = "node_6",
			layout_x = 0.90765686508291521,
		},
		node_15 = {
			layout_y = 0.98220826785047755,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_14",
			},
			next = {
				[1] = "node_10",
			},
			name = "node_15",
			layout_x = 0.40563091791859507,
		},
		node_5 = {
			layout_y = 0.1283091058307011,
			type = "SHOP",
			connected_to = 2,
			prev = {
				[1] = "node_4",
			},
			next = {
				[1] = "node_6",
				[2] = "node_8",
			},
			name = "node_5",
			layout_x = 0.73422380673846754,
		},
		node_10 = {
			layout_y = 0.80126648287232394,
			type = "TRAVEL",
			label = 3,
			connected_to = 2,
			prev = {
				[1] = "node_9",
				[2] = "node_15",
			},
			next = {
				[1] = "node_11",
				[2] = "node_13",
			},
			name = "node_10",
			layout_x = 0.55074256518490072,
		},
	},
	[3] = {
		node_19 = {
			layout_y = 0.93804946147051782,
			type = "TRAVEL",
			label = 3,
			connected_to = 2,
			prev = {
				[1] = "node_18",
			},
			next = {
				[1] = "node_14",
				[2] = "node_20",
			},
			name = "node_19",
			layout_x = 0.43018792979808534,
		},
		node_9 = {
			layout_y = 0.20031147055969789,
			type = "TRAVEL",
			label = 3,
			connected_to = 1,
			prev = {
				[1] = "node_2",
			},
			next = {
				[1] = "node_4",
			},
			name = "node_9",
			layout_x = 0.39902743679429287,
		},
		node_14 = {
			layout_y = 0.74156458211090193,
			type = "SIGNATURE",
			label = 4,
			connected_to = 1,
			prev = {
				[1] = "node_13",
				[2] = "node_19",
			},
			next = {
				[1] = "node_15",
			},
			name = "node_14",
			layout_x = 0.55212468291030903,
		},
		final = {
			type = "ARENA",
			layout_y = 0.47277561281846781,
			prev = {
				[1] = "node_6",
				[2] = "node_8",
				[3] = "node_16",
			},
			next = {
			},
			name = "final",
			layout_x = 1,
		},
		node_12 = {
			layout_y = 0.42801073580024912,
			type = "TRAVEL",
			label = 5,
			connected_to = 1,
			prev = {
				[1] = "node_11",
				[2] = "node_13",
			},
			next = {
				[1] = "node_5",
			},
			name = "node_12",
			layout_x = 0.57506148667788437,
		},
		node_4 = {
			layout_y = 0.15738957872473397,
			type = "TRAVEL",
			label = 2,
			connected_to = 1,
			prev = {
				[1] = "node_3",
				[2] = "node_9",
				[3] = "node_11",
			},
			next = {
				[1] = "node_5",
			},
			name = "node_4",
			layout_x = 0.54437907278418951,
		},
		node_13 = {
			layout_y = 0.63042043811974713,
			type = "SHOP",
			connected_to = 2,
			prev = {
				[1] = "node_10",
			},
			next = {
				[1] = "node_12",
				[2] = "node_14",
			},
			name = "node_13",
			layout_x = 0.42604153180265697,
		},
		node_20 = {
			layout_y = 1,
			type = "TRAVEL",
			label = 5,
			connected_to = 1,
			prev = {
				[1] = "node_19",
			},
			next = {
				[1] = "node_21",
			},
			name = "node_20",
			layout_x = 0.59444605375898163,
		},
		start = {
			name = "start",
			type = "START",
			connected_to = 2,
			layout_y = 0.48896515842172694,
			next = {
				[1] = "node_1",
				[2] = "node_17",
			},
			layout_x = 0,
			prev = {
			},
		},
		node_2 = {
			layout_y = 0.14910785888992437,
			type = "SHOP",
			connected_to = 2,
			prev = {
				[1] = "node_1",
			},
			next = {
				[1] = "node_3",
				[2] = "node_9",
			},
			name = "node_2",
			layout_x = 0.2531770941317078,
		},
		node_11 = {
			layout_y = 0.40683799231660989,
			type = "SHOP",
			connected_to = 2,
			prev = {
				[1] = "node_10",
			},
			next = {
				[1] = "node_4",
				[2] = "node_12",
			},
			name = "node_11",
			layout_x = 0.43038938596181897,
		},
		node_3 = {
			layout_y = 0,
			type = "TRAVEL",
			label = 1,
			connected_to = 1,
			prev = {
				[1] = "node_2",
			},
			next = {
				[1] = "node_4",
			},
			name = "node_3",
			layout_x = 0.4068742173359074,
		},
		node_16 = {
			layout_y = 0.72016148225082854,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_15",
				[2] = "node_21",
			},
			next = {
				[1] = "final",
			},
			name = "node_16",
			layout_x = 0.88011095161448849,
		},
		node_8 = {
			layout_y = 0.42481893586828984,
			type = "SIGNATURE",
			label = 3,
			connected_to = 1,
			prev = {
				[1] = "node_5",
			},
			next = {
				[1] = "final",
			},
			name = "node_8",
			layout_x = 0.85385667159870116,
		},
		node_17 = {
			layout_y = 0.68688347514965997,
			type = "SIGNATURE",
			label = 5,
			connected_to = 2,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_10",
				[2] = "node_18",
			},
			name = "node_17",
			layout_x = 0.12833979555160752,
		},
		node_1 = {
			layout_y = 0.34867981914050483,
			type = "SIGNATURE",
			label = 1,
			connected_to = 2,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_2",
				[2] = "node_10",
			},
			name = "node_1",
			layout_x = 0.13875252598904139,
		},
		node_6 = {
			layout_y = 0.232569348029043,
			type = "SIGNATURE",
			label = 2,
			connected_to = 1,
			prev = {
				[1] = "node_5",
			},
			next = {
				[1] = "final",
			},
			name = "node_6",
			layout_x = 0.90329256476691422,
		},
		node_15 = {
			layout_y = 0.64457825893833687,
			type = "TRAVEL",
			label = 6,
			connected_to = 1,
			prev = {
				[1] = "node_14",
			},
			next = {
				[1] = "node_16",
			},
			name = "node_15",
			layout_x = 0.72085032961657747,
		},
		node_18 = {
			layout_y = 0.88273633281835373,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_17",
			},
			next = {
				[1] = "node_19",
			},
			name = "node_18",
			layout_x = 0.24476515438051136,
		},
		node_5 = {
			layout_y = 0.25678677355457541,
			type = "SHOP",
			connected_to = 2,
			prev = {
				[1] = "node_4",
				[2] = "node_12",
			},
			next = {
				[1] = "node_6",
				[2] = "node_8",
			},
			name = "node_5",
			layout_x = 0.72289127681541476,
		},
		node_10 = {
			layout_y = 0.53208200162232011,
			type = "TRAVEL",
			label = 4,
			connected_to = 2,
			prev = {
				[1] = "node_1",
				[2] = "node_17",
			},
			next = {
				[1] = "node_11",
				[2] = "node_13",
			},
			name = "node_10",
			layout_x = 0.26159331097763716,
		},
		node_21 = {
			layout_y = 0.90259208066353269,
			type = "SIGNATURE",
			label = 3,
			connected_to = 1,
			prev = {
				[1] = "node_20",
			},
			next = {
				[1] = "node_16",
			},
			name = "node_21",
			layout_x = 0.75671909193872655,
		},
	},
	[4] = {
		node_9 = {
			layout_y = 0.58046554517267568,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_4",
				[2] = "node_14",
			},
			next = {
				[1] = "node_10",
			},
			name = "node_9",
			layout_x = 0.67525754427478968,
		},
		node_14 = {
			layout_y = 0.79556982012678812,
			type = "TRAVEL",
			label = 5,
			connected_to = 2,
			prev = {
				[1] = "node_13",
				[2] = "node_18",
			},
			next = {
				[1] = "node_9",
				[2] = "node_15",
			},
			name = "node_14",
			layout_x = 0.56909425630424737,
		},
		final = {
			type = "ARENA",
			layout_y = 0.45373281878084865,
			prev = {
				[1] = "node_6",
				[2] = "node_8",
				[3] = "node_10",
			},
			next = {
			},
			name = "final",
			layout_x = 1,
		},
		node_12 = {
			layout_y = 0.52662379925280478,
			type = "TRAVEL",
			label = 4,
			connected_to = 1,
			prev = {
				[1] = "node_1",
				[2] = "node_16",
			},
			next = {
				[1] = "node_13",
			},
			name = "node_12",
			layout_x = 0.25112220805203755,
		},
		node_4 = {
			layout_y = 0.29922607848755955,
			type = "TRAVEL",
			label = 2,
			connected_to = 2,
			prev = {
				[1] = "node_3",
				[2] = "node_11",
				[3] = "node_13",
			},
			next = {
				[1] = "node_5",
				[2] = "node_9",
			},
			name = "node_4",
			layout_x = 0.56652867033088139,
		},
		node_13 = {
			layout_y = 0.57489825164116526,
			type = "SHOP",
			connected_to = 2,
			prev = {
				[1] = "node_12",
			},
			next = {
				[1] = "node_4",
				[2] = "node_14",
			},
			name = "node_13",
			layout_x = 0.44775408498021557,
		},
		start = {
			name = "start",
			type = "START",
			connected_to = 2,
			layout_y = 0.46330851827612968,
			next = {
				[1] = "node_1",
				[2] = "node_16",
			},
			layout_x = 0,
			prev = {
			},
		},
		node_2 = {
			layout_y = 0.088426299437515135,
			type = "SHOP",
			connected_to = 2,
			prev = {
				[1] = "node_1",
			},
			next = {
				[1] = "node_3",
				[2] = "node_11",
			},
			name = "node_2",
			layout_x = 0.29543532877875411,
		},
		node_11 = {
			layout_y = 0.2566122914338147,
			type = "TRAVEL",
			label = 3,
			connected_to = 1,
			prev = {
				[1] = "node_2",
			},
			next = {
				[1] = "node_4",
			},
			name = "node_11",
			layout_x = 0.40895659646227978,
		},
		node_3 = {
			layout_y = 0,
			type = "TRAVEL",
			label = 1,
			connected_to = 1,
			prev = {
				[1] = "node_2",
			},
			next = {
				[1] = "node_4",
			},
			name = "node_3",
			layout_x = 0.47204079351446276,
		},
		node_16 = {
			layout_y = 0.71138085203655932,
			type = "SIGNATURE",
			label = 4,
			connected_to = 2,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_12",
				[2] = "node_17",
			},
			name = "node_16",
			layout_x = 0.13630946717500755,
		},
		node_8 = {
			layout_y = 0.39265355254601059,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_5",
			},
			next = {
				[1] = "final",
			},
			name = "node_8",
			layout_x = 0.84771584485432272,
		},
		node_17 = {
			layout_y = 0.92886799819987242,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_16",
			},
			next = {
				[1] = "node_18",
			},
			name = "node_17",
			layout_x = 0.27247356843025605,
		},
		node_1 = {
			layout_y = 0.2888605492983855,
			type = "SIGNATURE",
			label = 1,
			connected_to = 2,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_2",
				[2] = "node_12",
			},
			name = "node_1",
			layout_x = 0.14837402727165402,
		},
		node_6 = {
			layout_y = 0.16224586960399767,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_5",
			},
			next = {
				[1] = "final",
			},
			name = "node_6",
			layout_x = 0.90701800009831457,
		},
		node_15 = {
			layout_y = 0.93797938366405764,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_14",
			},
			next = {
				[1] = "node_10",
			},
			name = "node_15",
			layout_x = 0.72394135607012333,
		},
		node_5 = {
			layout_y = 0.1603557411937005,
			type = "SIGNATURE",
			label = 2,
			connected_to = 2,
			prev = {
				[1] = "node_4",
			},
			next = {
				[1] = "node_6",
				[2] = "node_8",
			},
			name = "node_5",
			layout_x = 0.73633034957747323,
		},
		node_10 = {
			layout_y = 0.73524873915885569,
			type = "SIGNATURE",
			label = 3,
			connected_to = 1,
			prev = {
				[1] = "node_9",
				[2] = "node_15",
			},
			next = {
				[1] = "final",
			},
			name = "node_10",
			layout_x = 0.85247859585248653,
		},
		node_18 = {
			layout_y = 1,
			type = "TRAVEL",
			label = 1,
			connected_to = 1,
			prev = {
				[1] = "node_17",
			},
			next = {
				[1] = "node_14",
			},
			name = "node_18",
			layout_x = 0.44710099737601361,
		},
	},
	[7] = {
		node_11 = {
			layout_y = 0.63654939054786186,
			type = "SHOP",
			connected_to = 2,
			prev = {
				[1] = "node_2",
			},
			next = {
				[1] = "node_4",
				[2] = "node_12",
			},
			name = "node_11",
			layout_x = 0.40069801138495775,
		},
		node_3 = {
			layout_y = 0.055244130963820297,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_2",
			},
			next = {
				[1] = "node_4",
			},
			name = "node_3",
			layout_x = 0.3806399665505118,
		},
		node_8 = {
			layout_y = 0.29902822035204818,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_5",
			},
			next = {
				[1] = "final",
			},
			name = "node_8",
			layout_x = 0.83339235773882214,
		},
		node_1 = {
			layout_y = 0.16399641517091759,
			type = "TRAVEL",
			label = 1,
			connected_to = 1,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_2",
			},
			name = "node_1",
			layout_x = 0.14296941964904808,
		},
		node_9 = {
			layout_y = 0.54366335435543056,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_4",
				[2] = "node_12",
			},
			next = {
				[1] = "node_10",
			},
			name = "node_9",
			layout_x = 0.64926663041790789,
		},
		node_14 = {
			layout_y = 0.66680714226421789,
			type = "TRAVEL",
			label = 3,
			connected_to = 1,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_2",
			},
			name = "node_14",
			layout_x = 0.14120890356411417,
		},
		node_6 = {
			layout_y = 0,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_5",
			},
			next = {
				[1] = "final",
			},
			name = "node_6",
			layout_x = 0.8815565082296376,
		},
		node_10 = {
			layout_y = 0.73939940242957902,
			type = "SIGNATURE",
			label = 3,
			connected_to = 1,
			prev = {
				[1] = "node_9",
				[2] = "node_13",
			},
			next = {
				[1] = "final",
			},
			name = "node_10",
			layout_x = 0.83387160319105214,
		},
		final = {
			type = "ARENA",
			layout_y = 0.37177653496311402,
			prev = {
				[1] = "node_6",
				[2] = "node_8",
				[3] = "node_10",
			},
			next = {
			},
			name = "final",
			layout_x = 1,
		},
		node_12 = {
			layout_y = 0.80671929914610507,
			type = "SIGNATURE",
			label = 4,
			connected_to = 2,
			prev = {
				[1] = "node_11",
			},
			next = {
				[1] = "node_9",
				[2] = "node_13",
			},
			name = "node_12",
			layout_x = 0.54655963973982236,
		},
		node_4 = {
			layout_y = 0.25858060575208303,
			type = "SIGNATURE",
			label = 1,
			connected_to = 2,
			prev = {
				[1] = "node_3",
				[2] = "node_11",
			},
			next = {
				[1] = "node_5",
				[2] = "node_9",
			},
			name = "node_4",
			layout_x = 0.52576797834217537,
		},
		node_13 = {
			layout_y = 1,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_12",
			},
			next = {
				[1] = "node_10",
			},
			name = "node_13",
			layout_x = 0.68427161369980527,
		},
		node_5 = {
			layout_y = 0.01844589656296499,
			type = "SIGNATURE",
			label = 2,
			connected_to = 2,
			prev = {
				[1] = "node_4",
			},
			next = {
				[1] = "node_6",
				[2] = "node_8",
			},
			name = "node_5",
			layout_x = 0.69307046864088584,
		},
		start = {
			name = "start",
			type = "START",
			connected_to = 2,
			layout_y = 0.38720212972999846,
			next = {
				[1] = "node_1",
				[2] = "node_14",
			},
			layout_x = 0,
			prev = {
			},
		},
		node_2 = {
			layout_y = 0.39412330276976215,
			type = "TRAVEL",
			label = 2,
			connected_to = 2,
			prev = {
				[1] = "node_1",
				[2] = "node_14",
			},
			next = {
				[1] = "node_3",
				[2] = "node_11",
			},
			name = "node_2",
			layout_x = 0.2754634302253966,
		},
	},
	[8] = {
		node_9 = {
			layout_y = 0.68492863608695931,
			type = "SIGNATURE",
			label = 4,
			connected_to = 1,
			prev = {
				[1] = "node_4",
				[2] = "node_11",
				[3] = "node_14",
			},
			next = {
				[1] = "node_10",
			},
			name = "node_9",
			layout_x = 0.66251032360620121,
		},
		node_14 = {
			layout_y = 1,
			type = "TRAVEL",
			label = 5,
			connected_to = 1,
			prev = {
				[1] = "node_13",
			},
			next = {
				[1] = "node_9",
			},
			name = "node_14",
			layout_x = 0.57102611051650998,
		},
		final = {
			type = "ARENA",
			layout_y = 0.45503143443094901,
			prev = {
				[1] = "node_6",
				[2] = "node_8",
				[3] = "node_10",
			},
			next = {
			},
			name = "final",
			layout_x = 1,
		},
		node_12 = {
			layout_y = 0.5000945353615347,
			type = "TRAVEL",
			label = 4,
			connected_to = 2,
			prev = {
				[1] = "node_1",
				[2] = "node_15",
			},
			next = {
				[1] = "node_3",
				[2] = "node_13",
			},
			name = "node_12",
			layout_x = 0.28430187332030149,
		},
		node_4 = {
			layout_y = 0.14573594333813306,
			type = "TRAVEL",
			label = 2,
			connected_to = 2,
			prev = {
				[1] = "node_3",
			},
			next = {
				[1] = "node_5",
				[2] = "node_9",
			},
			name = "node_4",
			layout_x = 0.58388250949578346,
		},
		node_13 = {
			layout_y = 0.79382525247237468,
			type = "SHOP",
			connected_to = 2,
			prev = {
				[1] = "node_12",
				[2] = "node_16",
			},
			next = {
				[1] = "node_11",
				[2] = "node_14",
			},
			name = "node_13",
			layout_x = 0.41905895609494681,
		},
		start = {
			name = "start",
			type = "START",
			connected_to = 2,
			layout_y = 0.44946429144038585,
			next = {
				[1] = "node_1",
				[2] = "node_15",
			},
			layout_x = 0,
			prev = {
			},
		},
		node_2 = {
			layout_y = 0,
			type = "TRAVEL",
			label = 1,
			connected_to = 1,
			prev = {
				[1] = "node_1",
			},
			next = {
				[1] = "node_3",
			},
			name = "node_2",
			layout_x = 0.29163691672290798,
		},
		node_11 = {
			layout_y = 0.53002960133705901,
			type = "TRAVEL",
			label = 3,
			connected_to = 1,
			prev = {
				[1] = "node_3",
				[2] = "node_13",
			},
			next = {
				[1] = "node_9",
			},
			name = "node_11",
			layout_x = 0.52082456864328119,
		},
		node_3 = {
			layout_y = 0.23654645408023664,
			type = "SHOP",
			connected_to = 2,
			prev = {
				[1] = "node_2",
				[2] = "node_12",
			},
			next = {
				[1] = "node_4",
				[2] = "node_11",
			},
			name = "node_3",
			layout_x = 0.41890310586805757,
		},
		node_16 = {
			layout_y = 0.98698364044847098,
			type = "TRAVEL",
			label = 6,
			connected_to = 1,
			prev = {
				[1] = "node_15",
			},
			next = {
				[1] = "node_13",
			},
			name = "node_16",
			layout_x = 0.27874705232807223,
		},
		node_8 = {
			layout_y = 0.43833519906427559,
			type = "SIGNATURE",
			label = 3,
			connected_to = 1,
			prev = {
				[1] = "node_5",
			},
			next = {
				[1] = "final",
			},
			name = "node_8",
			layout_x = 0.84226366823696597,
		},
		node_1 = {
			layout_y = 0.23955892226231604,
			type = "SIGNATURE",
			label = 1,
			connected_to = 2,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_2",
				[2] = "node_12",
			},
			name = "node_1",
			layout_x = 0.15717393660720511,
		},
		node_6 = {
			layout_y = 0.10689864510924942,
			type = "SIGNATURE",
			label = 2,
			connected_to = 1,
			prev = {
				[1] = "node_5",
			},
			next = {
				[1] = "final",
			},
			name = "node_6",
			layout_x = 0.89719870380544464,
		},
		node_15 = {
			layout_y = 0.729760299008403,
			type = "SIGNATURE",
			label = 5,
			connected_to = 2,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_12",
				[2] = "node_16",
			},
			name = "node_15",
			layout_x = 0.14717173439474665,
		},
		node_5 = {
			layout_y = 0.18147406269993452,
			type = "SHOP",
			connected_to = 2,
			prev = {
				[1] = "node_4",
			},
			next = {
				[1] = "node_6",
				[2] = "node_8",
			},
			name = "node_5",
			layout_x = 0.73970513707115715,
		},
		node_10 = {
			layout_y = 0.81813762547707425,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_9",
			},
			next = {
				[1] = "final",
			},
			name = "node_10",
			layout_x = 0.86247533116496933,
		},
	},
	[12] = {
		node_11 = {
			layout_y = 0.84547947943095403,
			type = "TRAVEL",
			label = 4,
			connected_to = 1,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_2",
			},
			name = "node_11",
			layout_x = 0.15976560580001734,
		},
		node_3 = {
			layout_y = 0.50026242601683335,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_2",
			},
			next = {
				[1] = "node_4",
			},
			name = "node_3",
			layout_x = 0.4199811023643944,
		},
		node_8 = {
			layout_y = 0.41277106363215671,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_5",
			},
			next = {
				[1] = "final",
			},
			name = "node_8",
			layout_x = 0.81512701852090397,
		},
		node_9 = {
			layout_y = 1,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_4",
			},
			next = {
				[1] = "node_10",
			},
			name = "node_9",
			layout_x = 0.62938971877980221,
		},
		final = {
			type = "ARENA",
			layout_y = 0.44765691146149605,
			prev = {
				[1] = "node_6",
				[2] = "node_8",
				[3] = "node_10",
			},
			next = {
			},
			name = "final",
			layout_x = 1,
		},
		node_1 = {
			layout_y = 0.13665031021452043,
			type = "TRAVEL",
			label = 1,
			connected_to = 1,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_2",
			},
			name = "node_1",
			layout_x = 0.17305816387530312,
		},
		start = {
			name = "start",
			type = "START",
			connected_to = 2,
			layout_y = 0.44263094888832433,
			next = {
				[1] = "node_1",
				[2] = "node_11",
			},
			layout_x = 0,
			prev = {
			},
		},
		node_4 = {
			layout_y = 0.55266905071769412,
			type = "SIGNATURE",
			label = 2,
			connected_to = 2,
			prev = {
				[1] = "node_3",
			},
			next = {
				[1] = "node_5",
				[2] = "node_9",
			},
			name = "node_4",
			layout_x = 0.58595453233782369,
		},
		node_6 = {
			layout_y = 0,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_5",
			},
			next = {
				[1] = "final",
			},
			name = "node_6",
			layout_x = 0.85150167503768714,
		},
		node_5 = {
			layout_y = 0.1180666152269934,
			type = "TRAVEL",
			label = 2,
			connected_to = 2,
			prev = {
				[1] = "node_4",
			},
			next = {
				[1] = "node_6",
				[2] = "node_8",
			},
			name = "node_5",
			layout_x = 0.66070246710831293,
		},
		node_10 = {
			layout_y = 0.95284728649706263,
			type = "TRAVEL",
			label = 3,
			connected_to = 1,
			prev = {
				[1] = "node_9",
			},
			next = {
				[1] = "final",
			},
			name = "node_10",
			layout_x = 0.84454388794165924,
		},
		node_2 = {
			layout_y = 0.50473511126095483,
			type = "SIGNATURE",
			label = 1,
			connected_to = 1,
			prev = {
				[1] = "node_1",
				[2] = "node_11",
			},
			next = {
				[1] = "node_3",
			},
			name = "node_2",
			layout_x = 0.24978196717548917,
		},
	},
	[14] = {
		node_11 = {
			layout_y = 1,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_10",
			},
			next = {
				[1] = "node_12",
			},
			name = "node_11",
			layout_x = 0.66196931136144899,
		},
		node_3 = {
			layout_y = 0.50453451232215973,
			type = "SIGNATURE",
			label = 2,
			connected_to = 2,
			prev = {
				[1] = "node_2",
			},
			next = {
				[1] = "node_4",
				[2] = "node_10",
			},
			name = "node_3",
			layout_x = 0.42036988886779436,
		},
		node_8 = {
			layout_y = 0.50350970431293951,
			type = "TRAVEL",
			label = 3,
			connected_to = 1,
			prev = {
				[1] = "node_4",
				[2] = "node_10",
			},
			next = {
				[1] = "node_9",
			},
			name = "node_8",
			layout_x = 0.62541854416016651,
		},
		node_9 = {
			layout_y = 0.49937293611552547,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_8",
			},
			next = {
				[1] = "final",
			},
			name = "node_9",
			layout_x = 0.82102812699601813,
		},
		node_1 = {
			layout_y = 0.22957688348837121,
			type = "SIGNATURE",
			label = 1,
			connected_to = 1,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_2",
			},
			name = "node_1",
			layout_x = 0.15732375596379436,
		},
		final = {
			type = "ARENA",
			layout_y = 0.4599685817107978,
			prev = {
				[1] = "node_6",
				[2] = "node_9",
				[3] = "node_12",
			},
			next = {
			},
			name = "final",
			layout_x = 1,
		},
		start = {
			name = "start",
			type = "START",
			connected_to = 2,
			layout_y = 0.45474029128107429,
			next = {
				[1] = "node_1",
				[2] = "node_13",
			},
			layout_x = 0,
			prev = {
			},
		},
		node_6 = {
			layout_y = 0.1221248376676715,
			type = "TRAVEL",
			label = 2,
			connected_to = 1,
			prev = {
				[1] = "node_5",
			},
			next = {
				[1] = "final",
			},
			name = "node_6",
			layout_x = 0.860540872786134,
		},
		node_12 = {
			layout_y = 0.85873473985399962,
			type = "TRAVEL",
			label = 2,
			connected_to = 1,
			prev = {
				[1] = "node_11",
			},
			next = {
				[1] = "final",
			},
			name = "node_12",
			layout_x = 0.86611107363002937,
		},
		node_4 = {
			layout_y = 0.20970089778420847,
			type = "TRAVEL",
			label = 1,
			connected_to = 2,
			prev = {
				[1] = "node_3",
			},
			next = {
				[1] = "node_5",
				[2] = "node_8",
			},
			name = "node_4",
			layout_x = 0.5119322150258756,
		},
		node_13 = {
			layout_y = 0.75103397595967725,
			type = "SIGNATURE",
			label = 3,
			connected_to = 1,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_2",
			},
			name = "node_13",
			layout_x = 0.14574594530125393,
		},
		node_5 = {
			layout_y = 0,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_4",
			},
			next = {
				[1] = "node_6",
			},
			name = "node_5",
			layout_x = 0.65785445284318689,
		},
		node_10 = {
			layout_y = 0.79773405487725579,
			type = "TRAVEL",
			label = 4,
			connected_to = 2,
			prev = {
				[1] = "node_3",
			},
			next = {
				[1] = "node_8",
				[2] = "node_11",
			},
			name = "node_10",
			layout_x = 0.51177712210211446,
		},
		node_2 = {
			layout_y = 0.50157042056507051,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_1",
				[2] = "node_13",
			},
			next = {
				[1] = "node_3",
			},
			name = "node_2",
			layout_x = 0.24492771221310233,
		},
	},
	[19] = {
		node_11 = {
			layout_y = 0.84547947943095403,
			type = "TRAVEL",
			label = 3,
			connected_to = 1,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_2",
			},
			name = "node_11",
			layout_x = 0.15976560580001734,
		},
		node_3 = {
			layout_y = 0.50026242601683335,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_2",
			},
			next = {
				[1] = "node_4",
			},
			name = "node_3",
			layout_x = 0.4199811023643944,
		},
		node_8 = {
			layout_y = 0.41277106363215671,
			type = "SIGNATURE",
			label = 3,
			connected_to = 1,
			prev = {
				[1] = "node_5",
			},
			next = {
				[1] = "final",
			},
			name = "node_8",
			layout_x = 0.81512701852090397,
		},
		node_9 = {
			layout_y = 1,
			type = "SIGNATURE",
			label = 4,
			connected_to = 1,
			prev = {
				[1] = "node_4",
			},
			next = {
				[1] = "node_10",
			},
			name = "node_9",
			layout_x = 0.62938971877980221,
		},
		final = {
			type = "ARENA",
			layout_y = 0.44765691146149605,
			prev = {
				[1] = "node_6",
				[2] = "node_8",
				[3] = "node_10",
			},
			next = {
			},
			name = "final",
			layout_x = 1,
		},
		node_1 = {
			layout_y = 0.13665031021452043,
			type = "TRAVEL",
			label = 1,
			connected_to = 1,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_2",
			},
			name = "node_1",
			layout_x = 0.17305816387530312,
		},
		start = {
			name = "start",
			type = "START",
			connected_to = 2,
			layout_y = 0.44263094888832433,
			next = {
				[1] = "node_1",
				[2] = "node_11",
			},
			layout_x = 0,
			prev = {
			},
		},
		node_4 = {
			layout_y = 0.55266905071769412,
			type = "SIGNATURE",
			label = 1,
			connected_to = 2,
			prev = {
				[1] = "node_3",
			},
			next = {
				[1] = "node_5",
				[2] = "node_9",
			},
			name = "node_4",
			layout_x = 0.58595453233782369,
		},
		node_6 = {
			layout_y = 0,
			type = "SIGNATURE",
			label = 2,
			connected_to = 1,
			prev = {
				[1] = "node_5",
			},
			next = {
				[1] = "final",
			},
			name = "node_6",
			layout_x = 0.85150167503768714,
		},
		node_5 = {
			layout_y = 0.1180666152269934,
			type = "SHOP",
			connected_to = 2,
			prev = {
				[1] = "node_4",
			},
			next = {
				[1] = "node_6",
				[2] = "node_8",
			},
			name = "node_5",
			layout_x = 0.66070246710831293,
		},
		node_10 = {
			layout_y = 0.95284728649706263,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_9",
			},
			next = {
				[1] = "final",
			},
			name = "node_10",
			layout_x = 0.84454388794165924,
		},
		node_2 = {
			layout_y = 0.50473511126095483,
			type = "TRAVEL",
			label = 2,
			connected_to = 1,
			prev = {
				[1] = "node_1",
				[2] = "node_11",
			},
			next = {
				[1] = "node_3",
			},
			name = "node_2",
			layout_x = 0.24978196717548917,
		},
	},
	[24] = {
		node_9 = {
			layout_y = 0.31239165860744172,
			type = "SHOP",
			connected_to = 2,
			prev = {
				[1] = "node_2",
				[2] = "node_11",
			},
			next = {
				[1] = "node_4",
				[2] = "node_10",
			},
			name = "node_9",
			layout_x = 0.4432089063951708,
		},
		node_14 = {
			layout_y = 0.6852104407319104,
			type = "SIGNATURE",
			label = 3,
			connected_to = 2,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_11",
				[2] = "node_15",
			},
			name = "node_14",
			layout_x = 0.14955646072827278,
		},
		final = {
			type = "ARENA",
			layout_y = 0.46466515989736529,
			prev = {
				[1] = "node_6",
				[2] = "node_8",
			},
			next = {
			},
			name = "final",
			layout_x = 1,
		},
		node_12 = {
			layout_y = 0.69126467612877596,
			type = "SHOP",
			connected_to = 2,
			prev = {
				[1] = "node_11",
				[2] = "node_15",
			},
			next = {
				[1] = "node_10",
				[2] = "node_13",
			},
			name = "node_12",
			layout_x = 0.44275866621612348,
		},
		node_4 = {
			layout_y = 0.18938019754761448,
			type = "TRAVEL",
			label = 2,
			connected_to = 1,
			prev = {
				[1] = "node_3",
				[2] = "node_9",
			},
			next = {
				[1] = "node_5",
			},
			name = "node_4",
			layout_x = 0.61422669238543259,
		},
		node_13 = {
			layout_y = 0.81330033654272116,
			type = "TRAVEL",
			label = 5,
			connected_to = 1,
			prev = {
				[1] = "node_12",
				[2] = "node_16",
			},
			next = {
				[1] = "node_5",
			},
			name = "node_13",
			layout_x = 0.61581764183612397,
		},
		start = {
			name = "start",
			type = "START",
			connected_to = 2,
			layout_y = 0.46513278703216404,
			next = {
				[1] = "node_1",
				[2] = "node_14",
			},
			layout_x = 0,
			prev = {
			},
		},
		node_2 = {
			layout_y = 0.12532681308003282,
			type = "TRAVEL",
			label = 1,
			connected_to = 2,
			prev = {
				[1] = "node_1",
			},
			next = {
				[1] = "node_3",
				[2] = "node_9",
			},
			name = "node_2",
			layout_x = 0.31294322536323999,
		},
		node_11 = {
			layout_y = 0.50080002159229253,
			type = "TRAVEL",
			label = 4,
			connected_to = 2,
			prev = {
				[1] = "node_1",
				[2] = "node_14",
			},
			next = {
				[1] = "node_9",
				[2] = "node_12",
			},
			name = "node_11",
			layout_x = 0.28866831575775964,
		},
		node_3 = {
			layout_y = 0,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_2",
			},
			next = {
				[1] = "node_4",
			},
			name = "node_3",
			layout_x = 0.4792407810040421,
		},
		node_16 = {
			layout_y = 1,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_15",
			},
			next = {
				[1] = "node_13",
			},
			name = "node_16",
			layout_x = 0.4778900474051489,
		},
		node_8 = {
			layout_y = 0.67828776258131918,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_5",
			},
			next = {
				[1] = "final",
			},
			name = "node_8",
			layout_x = 0.87240859154680372,
		},
		node_1 = {
			layout_y = 0.30123540592053738,
			type = "SIGNATURE",
			label = 1,
			connected_to = 2,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_2",
				[2] = "node_11",
			},
			name = "node_1",
			layout_x = 0.15679040186907589,
		},
		node_6 = {
			layout_y = 0.30356572582820091,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_5",
			},
			next = {
				[1] = "final",
			},
			name = "node_6",
			layout_x = 0.86271460888122686,
		},
		node_15 = {
			layout_y = 0.8726589929412838,
			type = "TRAVEL",
			label = 6,
			connected_to = 2,
			prev = {
				[1] = "node_14",
			},
			next = {
				[1] = "node_12",
				[2] = "node_16",
			},
			name = "node_15",
			layout_x = 0.30895178577039156,
		},
		node_5 = {
			layout_y = 0.50079714482624205,
			type = "SIGNATURE",
			label = 2,
			connected_to = 2,
			prev = {
				[1] = "node_4",
				[2] = "node_10",
				[3] = "node_13",
			},
			next = {
				[1] = "node_6",
				[2] = "node_8",
			},
			name = "node_5",
			layout_x = 0.72673280236093896,
		},
		node_10 = {
			layout_y = 0.50251133124805947,
			type = "TRAVEL",
			label = 3,
			connected_to = 1,
			prev = {
				[1] = "node_9",
				[2] = "node_12",
			},
			next = {
				[1] = "node_5",
			},
			name = "node_10",
			layout_x = 0.56039477217398692,
		},
	},
	[29] = {
		node_11 = {
			layout_y = 1,
			type = "SIGNATURE",
			label = 3,
			connected_to = 1,
			prev = {
				[1] = "node_10",
			},
			next = {
				[1] = "node_3",
			},
			name = "node_11",
			layout_x = 0.34087035649918473,
		},
		node_3 = {
			layout_y = 0.50433658498644995,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_2",
				[2] = "node_11",
			},
			next = {
				[1] = "node_4",
			},
			name = "node_3",
			layout_x = 0.40644544296583229,
		},
		node_8 = {
			layout_y = 0.99999999999999967,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_4",
			},
			next = {
				[1] = "node_9",
			},
			name = "node_8",
			layout_x = 0.65912964350081493,
		},
		node_9 = {
			layout_y = 0.87528333720531293,
			type = "TRAVEL",
			label = 3,
			connected_to = 1,
			prev = {
				[1] = "node_8",
			},
			next = {
				[1] = "final",
			},
			name = "node_9",
			layout_x = 0.84898419085947885,
		},
		final = {
			type = "ARENA",
			layout_y = 0.43319249246751523,
			prev = {
				[1] = "node_6",
				[2] = "node_9",
			},
			next = {
			},
			name = "final",
			layout_x = 1,
		},
		node_1 = {
			layout_y = 0.0868728025422634,
			type = "SIGNATURE",
			label = 1,
			connected_to = 1,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_2",
			},
			name = "node_1",
			layout_x = 0.15918070278628621,
		},
		start = {
			name = "start",
			type = "START",
			connected_to = 2,
			layout_y = 0.4331924924675154,
			next = {
				[1] = "node_1",
				[2] = "node_10",
			},
			layout_x = 0,
			prev = {
			},
		},
		node_4 = {
			layout_y = 0.50433658498644984,
			type = "SIGNATURE",
			label = 2,
			connected_to = 2,
			prev = {
				[1] = "node_3",
			},
			next = {
				[1] = "node_5",
				[2] = "node_8",
			},
			name = "node_4",
			layout_x = 0.59355455703416704,
		},
		node_6 = {
			layout_y = 0.086872802542263705,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_5",
			},
			next = {
				[1] = "final",
			},
			name = "node_6",
			layout_x = 0.8408192972137134,
		},
		node_5 = {
			layout_y = 0,
			type = "TRAVEL",
			label = 2,
			connected_to = 1,
			prev = {
				[1] = "node_4",
			},
			next = {
				[1] = "node_6",
			},
			name = "node_5",
			layout_x = 0.65335212770062834,
		},
		node_10 = {
			layout_y = 0.87528333720531326,
			type = "TRAVEL",
			label = 4,
			connected_to = 1,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_11",
			},
			name = "node_10",
			layout_x = 0.15101580914052098,
		},
		node_2 = {
			layout_y = 0,
			type = "TRAVEL",
			label = 1,
			connected_to = 1,
			prev = {
				[1] = "node_1",
			},
			next = {
				[1] = "node_3",
			},
			name = "node_2",
			layout_x = 0.34664787229937111,
		},
	},
	[31] = {
		node_11 = {
			layout_y = 0.5384300426873827,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_10",
			},
			next = {
				[1] = "node_4",
			},
			name = "node_11",
			layout_x = 0.41553304460316293,
		},
		node_3 = {
			layout_y = 0,
			type = "TRAVEL",
			label = 1,
			connected_to = 1,
			prev = {
				[1] = "node_2",
			},
			next = {
				[1] = "node_4",
			},
			name = "node_3",
			layout_x = 0.49461230965158737,
		},
		node_8 = {
			layout_y = 0.66379226618281961,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_5",
				[2] = "node_9",
			},
			next = {
				[1] = "final",
			},
			name = "node_8",
			layout_x = 0.8285025442622399,
		},
		node_9 = {
			layout_y = 0.90033982576422655,
			type = "SIGNATURE",
			label = 3,
			connected_to = 1,
			prev = {
				[1] = "node_4",
			},
			next = {
				[1] = "node_8",
			},
			name = "node_9",
			layout_x = 0.68967382812267197,
		},
		node_1 = {
			layout_y = 0.31534515428730342,
			type = "SIGNATURE",
			label = 1,
			connected_to = 2,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_2",
				[2] = "node_10",
			},
			name = "node_1",
			layout_x = 0.18252763747581821,
		},
		final = {
			type = "ARENA",
			layout_y = 0.42924541731327642,
			prev = {
				[1] = "node_6",
				[2] = "node_8",
			},
			next = {
			},
			name = "final",
			layout_x = 1,
		},
		start = {
			name = "start",
			type = "START",
			connected_to = 2,
			layout_y = 0.461057313658431,
			next = {
				[1] = "node_1",
				[2] = "node_13",
			},
			layout_x = 0,
			prev = {
			},
		},
		node_6 = {
			layout_y = 0.14007699254324654,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_5",
			},
			next = {
				[1] = "final",
			},
			name = "node_6",
			layout_x = 0.86829257979748997,
		},
		node_12 = {
			layout_y = 1,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_10",
			},
			next = {
				[1] = "node_4",
			},
			name = "node_12",
			layout_x = 0.46133039863644015,
		},
		node_4 = {
			layout_y = 0.53676314778307033,
			type = "TRAVEL",
			label = 2,
			connected_to = 2,
			prev = {
				[1] = "node_3",
				[2] = "node_11",
				[3] = "node_12",
			},
			next = {
				[1] = "node_5",
				[2] = "node_9",
			},
			name = "node_4",
			layout_x = 0.57188106664492189,
		},
		node_13 = {
			layout_y = 0.82579239996184395,
			type = "SIGNATURE",
			label = 4,
			connected_to = 1,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_10",
			},
			name = "node_13",
			layout_x = 0.12016687886037433,
		},
		node_5 = {
			layout_y = 0.2837414222882057,
			type = "SIGNATURE",
			label = 2,
			connected_to = 2,
			prev = {
				[1] = "node_4",
			},
			next = {
				[1] = "node_6",
				[2] = "node_8",
			},
			name = "node_5",
			layout_x = 0.71423946669508298,
		},
		node_10 = {
			layout_y = 0.76854898583738362,
			type = "TRAVEL",
			label = 3,
			connected_to = 2,
			prev = {
				[1] = "node_1",
				[2] = "node_13",
			},
			next = {
				[1] = "node_11",
				[2] = "node_12",
			},
			name = "node_10",
			layout_x = 0.29392556928210856,
		},
		node_2 = {
			layout_y = 0.0090383645018028858,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_1",
			},
			next = {
				[1] = "node_3",
			},
			name = "node_2",
			layout_x = 0.31474092631095041,
		},
	},
	[35] = {
		node_9 = {
			layout_y = 0.39619303351440849,
			type = "TRAVEL",
			label = 3,
			connected_to = 1,
			prev = {
				[1] = "node_3",
			},
			next = {
				[1] = "node_10",
			},
			name = "node_9",
			layout_x = 0.56328480166837547,
		},
		node_14 = {
			layout_y = 0.69708191751440818,
			type = "SIGNATURE",
			label = 3,
			connected_to = 1,
			prev = {
				[1] = "node_13",
			},
			next = {
				[1] = "node_10",
			},
			name = "node_14",
			layout_x = 0.52144598695223798,
		},
		final = {
			type = "ARENA",
			layout_y = 0.48150216788190214,
			prev = {
				[1] = "node_6",
				[2] = "node_8",
				[3] = "node_11",
			},
			next = {
			},
			name = "final",
			layout_x = 1,
		},
		node_12 = {
			layout_y = 0.67099024818460229,
			type = "TRAVEL",
			label = 5,
			connected_to = 1,
			prev = {
				[1] = "node_1",
				[2] = "node_17",
			},
			next = {
				[1] = "node_13",
			},
			name = "node_12",
			layout_x = 0.25777484708354365,
		},
		node_4 = {
			layout_y = 0,
			type = "TRAVEL",
			label = 1,
			connected_to = 1,
			prev = {
				[1] = "node_3",
			},
			next = {
				[1] = "node_5",
			},
			name = "node_4",
			layout_x = 0.55528510472239878,
		},
		node_13 = {
			layout_y = 0.86294265779845392,
			type = "SHOP",
			connected_to = 2,
			prev = {
				[1] = "node_12",
			},
			next = {
				[1] = "node_14",
				[2] = "node_15",
			},
			name = "node_13",
			layout_x = 0.40140733093325476,
		},
		start = {
			name = "start",
			type = "START",
			connected_to = 2,
			layout_y = 0.50820055304431211,
			next = {
				[1] = "node_1",
				[2] = "node_17",
			},
			layout_x = 0,
			prev = {
			},
		},
		node_2 = {
			layout_y = 0.22392047605616508,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_1",
			},
			next = {
				[1] = "node_3",
			},
			name = "node_2",
			layout_x = 0.27854843776409155,
		},
		node_11 = {
			layout_y = 0.78405334381297942,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_10",
				[2] = "node_16",
			},
			next = {
				[1] = "final",
			},
			name = "node_11",
			layout_x = 0.86691729482081648,
		},
		node_3 = {
			layout_y = 0.19118735956075364,
			type = "SIGNATURE",
			label = 2,
			connected_to = 2,
			prev = {
				[1] = "node_2",
			},
			next = {
				[1] = "node_4",
				[2] = "node_9",
			},
			name = "node_3",
			layout_x = 0.44405148054986826,
		},
		node_16 = {
			type = "TRAVEL",
			layout_y = 1,
			label = 1,
			connected_to = 1,
			prev = {
				[1] = "node_15",
			},
			next = {
				[1] = "node_11",
			},
			name = "node_16",
			layout_x = 0.73526695501250983,
		},
		node_8 = {
			layout_y = 0.44503333798442313,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_5",
				[2] = "node_10",
			},
			next = {
				[1] = "final",
			},
			name = "node_8",
			layout_x = 0.82111402191196847,
		},
		node_17 = {
			layout_y = 0.76162384815196282,
			type = "SIGNATURE",
			label = 5,
			connected_to = 1,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_12",
			},
			name = "node_17",
			layout_x = 0.10818242259295895,
		},
		node_1 = {
			layout_y = 0.39869768287541435,
			type = "SIGNATURE",
			label = 1,
			connected_to = 2,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_2",
				[2] = "node_12",
			},
			name = "node_1",
			layout_x = 0.15867770873047249,
		},
		node_6 = {
			layout_y = 0.19245982819554244,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_5",
			},
			next = {
				[1] = "final",
			},
			name = "node_6",
			layout_x = 0.90980546030171294,
		},
		node_15 = {
			layout_y = 0.97887474097310678,
			type = "SIGNATURE",
			label = 4,
			connected_to = 2,
			prev = {
				[1] = "node_13",
			},
			next = {
				[1] = "node_10",
				[2] = "node_16",
			},
			name = "node_15",
			layout_x = 0.566536171040949,
		},
		node_5 = {
			layout_y = 0.14532329296180219,
			type = "TRAVEL",
			label = 2,
			connected_to = 2,
			prev = {
				[1] = "node_4",
			},
			next = {
				[1] = "node_6",
				[2] = "node_8",
			},
			name = "node_5",
			layout_x = 0.73520436445206305,
		},
		node_10 = {
			layout_y = 0.65852323079542163,
			type = "TRAVEL",
			label = 4,
			connected_to = 2,
			prev = {
				[1] = "node_9",
				[2] = "node_14",
				[3] = "node_15",
			},
			next = {
				[1] = "node_8",
				[2] = "node_11",
			},
			name = "node_10",
			layout_x = 0.68483487678946642,
		},
	},
	[39] = {
		node_19 = {
			type = "SIGNATURE",
			layout_y = 0.7274024282428182,
			label = 4,
			connected_to = 1,
			prev = {
				[1] = "node_18",
			},
			next = {
				[1] = "node_10",
			},
			name = "node_19",
			layout_x = 0.69725193047914336,
		},
		node_9 = {
			layout_y = 0.4279840246320511,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_8",
			},
			next = {
				[1] = "final",
			},
			name = "node_9",
			layout_x = 0.85686863221290288,
		},
		node_14 = {
			layout_y = 0.40572933170422948,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_13",
			},
			next = {
				[1] = "node_15",
			},
			name = "node_14",
			layout_x = 0.3863085587407048,
		},
		final = {
			type = "ARENA",
			layout_y = 0.42553551679295215,
			prev = {
				[1] = "node_6",
				[2] = "node_9",
				[3] = "node_10",
			},
			next = {
			},
			name = "final",
			layout_x = 1,
		},
		node_12 = {
			layout_y = 0.64994527035426375,
			type = "TRAVEL",
			label = 5,
			connected_to = 2,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_13",
				[2] = "node_16",
			},
			name = "node_12",
			layout_x = 0.12465517664047293,
		},
		node_4 = {
			layout_y = 0.030902818848825592,
			type = "TRAVEL",
			label = 1,
			connected_to = 2,
			prev = {
				[1] = "node_3",
			},
			next = {
				[1] = "node_5",
				[2] = "node_8",
			},
			name = "node_4",
			layout_x = 0.6033160129773375,
		},
		node_13 = {
			layout_y = 0.49130706822336762,
			type = "SIGNATURE",
			label = 3,
			connected_to = 1,
			prev = {
				[1] = "node_12",
			},
			next = {
				[1] = "node_14",
			},
			name = "node_13",
			layout_x = 0.24213708271760065,
		},
		node_20 = {
			type = "SIGNATURE",
			layout_y = 0.94474217280076611,
			label = 5,
			connected_to = 1,
			prev = {
				[1] = "node_18",
			},
			next = {
				[1] = "node_10",
			},
			name = "node_20",
			layout_x = 0.74223800177755062,
		},
		start = {
			name = "start",
			type = "START",
			connected_to = 2,
			layout_y = 0.43056080779528355,
			next = {
				[1] = "node_1",
				[2] = "node_12",
			},
			layout_x = 0,
			prev = {
			},
		},
		node_2 = {
			layout_y = 0.067581785155270704,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_1",
			},
			next = {
				[1] = "node_3",
			},
			name = "node_2",
			layout_x = 0.24930170934733759,
		},
		node_11 = {
			layout_y = 0.22827600551072946,
			type = "TRAVEL",
			label = 4,
			connected_to = 1,
			prev = {
				[1] = "node_3",
			},
			next = {
				[1] = "node_8",
			},
			name = "node_11",
			layout_x = 0.54511312918193899,
		},
		node_3 = {
			layout_y = 0.030430027311674806,
			type = "SIGNATURE",
			label = 2,
			connected_to = 2,
			prev = {
				[1] = "node_2",
			},
			next = {
				[1] = "node_4",
				[2] = "node_11",
			},
			name = "node_3",
			layout_x = 0.42829679503729662,
		},
		node_16 = {
			layout_y = 0.84519402473538452,
			type = "TRAVEL",
			label = 6,
			connected_to = 2,
			prev = {
				[1] = "node_12",
			},
			next = {
				[1] = "node_17",
				[2] = "node_21",
			},
			name = "node_16",
			layout_x = 0.25891933874206252,
		},
		node_8 = {
			layout_y = 0.3699893732214522,
			type = "TRAVEL",
			label = 3,
			connected_to = 2,
			prev = {
				[1] = "node_4",
				[2] = "node_11",
				[3] = "node_15",
			},
			next = {
				[1] = "node_9",
				[2] = "node_10",
			},
			name = "node_8",
			layout_x = 0.69199731668171915,
		},
		node_17 = {
			layout_y = 0.75358480359535474,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_16",
			},
			next = {
				[1] = "node_18",
			},
			name = "node_17",
			layout_x = 0.40829537471190319,
		},
		node_1 = {
			layout_y = 0.22341785028393754,
			type = "SIGNATURE",
			label = 1,
			connected_to = 1,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_2",
			},
			name = "node_1",
			layout_x = 0.10851526535803557,
		},
		node_6 = {
			layout_y = 0.15699458239053152,
			type = "TRAVEL",
			label = 2,
			connected_to = 1,
			prev = {
				[1] = "node_5",
			},
			next = {
				[1] = "final",
			},
			name = "node_6",
			layout_x = 0.90620330319145481,
		},
		node_15 = {
			layout_y = 0.49327371886926247,
			type = "SIGNATURE",
			label = 2,
			connected_to = 1,
			prev = {
				[1] = "node_14",
			},
			next = {
				[1] = "node_8",
			},
			name = "node_15",
			layout_x = 0.54478369854746544,
		},
		node_18 = {
			layout_y = 0.88653198794855648,
			type = "SIGNATURE",
			label = 2,
			connected_to = 2,
			prev = {
				[1] = "node_17",
				[2] = "node_21",
			},
			next = {
				[1] = "node_19",
				[2] = "node_20",
			},
			name = "node_18",
			layout_x = 0.56222462896401693,
		},
		node_5 = {
			layout_y = 0,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_4",
			},
			next = {
				[1] = "node_6",
			},
			name = "node_5",
			layout_x = 0.75995552824997958,
		},
		node_10 = {
			layout_y = 0.67655262746613243,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_8",
				[2] = "node_19",
				[3] = "node_20",
			},
			next = {
				[1] = "final",
			},
			name = "node_10",
			layout_x = 0.84495919498064853,
		},
		node_21 = {
			layout_y = 1,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_16",
			},
			next = {
				[1] = "node_18",
			},
			name = "node_21",
			layout_x = 0.40012221502112544,
		},
	},
	[47] = {
		node_9 = {
			layout_y = 0.45533094406805208,
			type = "TRAVEL",
			label = 4,
			connected_to = 1,
			prev = {
				[1] = "node_3",
				[2] = "node_13",
			},
			next = {
				[1] = "node_10",
			},
			name = "node_9",
			layout_x = 0.50239650182996676,
		},
		node_14 = {
			layout_y = 0.91065160547177781,
			type = "SIGNATURE",
			label = 4,
			connected_to = 2,
			prev = {
				[1] = "node_13",
			},
			next = {
				[1] = "node_15",
				[2] = "node_16",
			},
			name = "node_14",
			layout_x = 0.54380629187444285,
		},
		final = {
			type = "ARENA",
			layout_y = 0.42566918971644341,
			prev = {
				[1] = "node_6",
				[2] = "node_8",
				[3] = "node_11",
			},
			next = {
			},
			name = "final",
			layout_x = 1,
		},
		node_12 = {
			layout_y = 0.43648527722013447,
			type = "TRAVEL",
			label = 5,
			connected_to = 2,
			prev = {
				[1] = "node_1",
			},
			next = {
				[1] = "node_3",
				[2] = "node_13",
			},
			name = "node_12",
			layout_x = 0.29151045870581915,
		},
		node_4 = {
			layout_y = 0,
			type = "SIGNATURE",
			label = 2,
			connected_to = 1,
			prev = {
				[1] = "node_3",
			},
			next = {
				[1] = "node_5",
			},
			name = "node_4",
			layout_x = 0.53948438192312975,
		},
		node_13 = {
			layout_y = 0.70324221222854866,
			type = "SHOP",
			connected_to = 2,
			prev = {
				[1] = "node_12",
				[2] = "node_18",
			},
			next = {
				[1] = "node_9",
				[2] = "node_14",
			},
			name = "node_13",
			layout_x = 0.39738792395588812,
		},
		start = {
			name = "start",
			type = "START",
			connected_to = 2,
			layout_y = 0.44541744731494026,
			next = {
				[1] = "node_1",
				[2] = "node_17",
			},
			layout_x = 0,
			prev = {
			},
		},
		node_2 = {
			layout_y = 0.045815949207546718,
			type = "TRAVEL",
			label = 1,
			connected_to = 1,
			prev = {
				[1] = "node_1",
			},
			next = {
				[1] = "node_3",
			},
			name = "node_2",
			layout_x = 0.26801546560822914,
		},
		node_11 = {
			layout_y = 0.7040787747645918,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_10",
				[2] = "node_15",
				[3] = "node_16",
			},
			next = {
				[1] = "final",
			},
			name = "node_11",
			layout_x = 0.83015220013792856,
		},
		node_3 = {
			layout_y = 0.21183540073020152,
			type = "SHOP",
			connected_to = 2,
			prev = {
				[1] = "node_2",
				[2] = "node_12",
			},
			next = {
				[1] = "node_4",
				[2] = "node_9",
			},
			name = "node_3",
			layout_x = 0.40875567544267949,
		},
		node_16 = {
			layout_y = 1,
			type = "TRAVEL",
			label = 2,
			connected_to = 1,
			prev = {
				[1] = "node_14",
			},
			next = {
				[1] = "node_11",
			},
			name = "node_16",
			layout_x = 0.71621368304139343,
		},
		node_8 = {
			layout_y = 0.34559100586740427,
			type = "TRAVEL",
			label = 3,
			connected_to = 1,
			prev = {
				[1] = "node_5",
			},
			next = {
				[1] = "final",
			},
			name = "node_8",
			layout_x = 0.85467309598686958,
		},
		node_17 = {
			layout_y = 0.72351173770722532,
			type = "TRAVEL",
			label = 6,
			connected_to = 1,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_18",
			},
			name = "node_17",
			layout_x = 0.11178186980290929,
		},
		node_1 = {
			layout_y = 0.25829523775086044,
			type = "SIGNATURE",
			label = 1,
			connected_to = 2,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_2",
				[2] = "node_12",
			},
			name = "node_1",
			layout_x = 0.14777371481228976,
		},
		node_6 = {
			layout_y = 0.1159943749701961,
			type = "TRAVEL",
			label = 2,
			connected_to = 1,
			prev = {
				[1] = "node_5",
			},
			next = {
				[1] = "final",
			},
			name = "node_6",
			layout_x = 0.90223714847736936,
		},
		node_15 = {
			layout_y = 0.74981929035265027,
			type = "TRAVEL",
			label = 3,
			connected_to = 1,
			prev = {
				[1] = "node_14",
			},
			next = {
				[1] = "node_11",
			},
			name = "node_15",
			layout_x = 0.67400417324701467,
		},
		node_5 = {
			layout_y = 0.059453179047134937,
			type = "SHOP",
			connected_to = 2,
			prev = {
				[1] = "node_4",
			},
			next = {
				[1] = "node_6",
				[2] = "node_8",
			},
			name = "node_5",
			layout_x = 0.73097570836735726,
		},
		node_10 = {
			layout_y = 0.44822084410881441,
			type = "SIGNATURE",
			label = 3,
			connected_to = 1,
			prev = {
				[1] = "node_9",
			},
			next = {
				[1] = "node_11",
			},
			name = "node_10",
			layout_x = 0.67548252123184493,
		},
		node_18 = {
			layout_y = 0.89364047642312905,
			type = "SIGNATURE",
			label = 5,
			connected_to = 1,
			prev = {
				[1] = "node_17",
			},
			next = {
				[1] = "node_13",
			},
			name = "node_18",
			layout_x = 0.2635858331364232,
		},
	},
}

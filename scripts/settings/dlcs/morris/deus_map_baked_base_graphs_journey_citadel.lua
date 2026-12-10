return {
	[0] = {
		node_11 = {
			layout_y = 0.8712633315512156,
			type = "TRAVEL",
			label = 4,
			connected_to = 2,
			prev = {
				[1] = "node_10",
			},
			next = {
				[1] = "node_8",
				[2] = "node_12",
			},
			name = "node_11",
			layout_x = 0.58372279994586407,
		},
		node_3 = {
			layout_y = 0.12360361498958282,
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
			layout_x = 0.42872948819096118,
		},
		node_8 = {
			layout_y = 0.56772383038530405,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_4",
				[2] = "node_11",
			},
			next = {
				[1] = "node_6",
			},
			name = "node_8",
			layout_x = 0.64965136944021917,
		},
		node_9 = {
			layout_y = 0.55315341318312439,
			type = "TRAVEL",
			label = 3,
			connected_to = 1,
			prev = {
				[1] = "node_1",
				[2] = "node_13",
			},
			next = {
				[1] = "node_10",
			},
			name = "node_9",
			layout_x = 0.26286811360234597,
		},
		node_1 = {
			layout_y = 0.26868027184869525,
			type = "SIGNATURE",
			label = 1,
			connected_to = 2,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_2",
				[2] = "node_9",
			},
			name = "node_1",
			layout_x = 0.1573749850602629,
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
				[1] = "node_10",
			},
			name = "node_14",
			layout_x = 0.30241506896117465,
		},
		final = {
			type = "ARENA",
			layout_y = 0.45460947761619269,
			prev = {
				[1] = "node_6",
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
			layout_y = 0.48202251538537705,
			next = {
				[1] = "node_1",
				[2] = "node_13",
			},
			layout_x = 0,
			prev = {
			},
		},
		node_6 = {
			layout_y = 0.52289907380169576,
			type = "SIGNATURE",
			label = 2,
			connected_to = 1,
			prev = {
				[1] = "node_5",
				[2] = "node_8",
				[3] = "node_12",
			},
			next = {
				[1] = "final",
			},
			name = "node_6",
			layout_x = 0.81240420946936143,
		},
		node_12 = {
			layout_y = 0.92465631621202016,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_11",
			},
			next = {
				[1] = "node_6",
			},
			name = "node_12",
			layout_x = 0.7497939893927339,
		},
		node_4 = {
			layout_y = 0.32113028797511917,
			type = "TRAVEL",
			label = 2,
			connected_to = 2,
			prev = {
				[1] = "node_3",
				[2] = "node_10",
			},
			next = {
				[1] = "node_5",
				[2] = "node_8",
			},
			name = "node_4",
			layout_x = 0.55800319279591848,
		},
		node_13 = {
			layout_y = 0.78134267183631301,
			type = "SIGNATURE",
			label = 3,
			connected_to = 2,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_9",
				[2] = "node_14",
			},
			name = "node_13",
			layout_x = 0.14767448857343971,
		},
		node_5 = {
			layout_y = 0.1492982311711086,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_4",
			},
			next = {
				[1] = "node_6",
			},
			name = "node_5",
			layout_x = 0.72538377256543729,
		},
		node_10 = {
			layout_y = 0.71234416088322505,
			type = "SHOP",
			connected_to = 2,
			prev = {
				[1] = "node_9",
				[2] = "node_14",
			},
			next = {
				[1] = "node_4",
				[2] = "node_11",
			},
			name = "node_10",
			layout_x = 0.42624046658006948,
		},
		node_2 = {
			layout_y = 0,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_1",
			},
			next = {
				[1] = "node_3",
			},
			name = "node_2",
			layout_x = 0.28076232254211814,
		},
	},
	[2] = {
		node_11 = {
			layout_y = 0.74476620087572087,
			type = "TRAVEL",
			label = 5,
			connected_to = 1,
			prev = {
				[1] = "node_1",
				[2] = "node_13",
			},
			next = {
				[1] = "node_12",
			},
			name = "node_11",
			layout_x = 0.27072109282968709,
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
			layout_x = 0.46401820573718749,
		},
		node_8 = {
			layout_y = 0.67827392578244927,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_4",
				[2] = "node_10",
			},
			next = {
				[1] = "node_6",
			},
			name = "node_8",
			layout_x = 0.69924702473920619,
		},
		node_9 = {
			layout_y = 0.49966292279038127,
			type = "TRAVEL",
			label = 3,
			connected_to = 1,
			prev = {
				[1] = "node_2",
			},
			next = {
				[1] = "node_10",
			},
			name = "node_9",
			layout_x = 0.44060195246329015,
		},
		node_1 = {
			layout_y = 0.35716251930903581,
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
			layout_x = 0.17704688826062803,
		},
		final = {
			type = "ARENA",
			layout_y = 0.43881013131329438,
			prev = {
				[1] = "node_6",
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
			layout_y = 0.45792763124477026,
			next = {
				[1] = "node_1",
				[2] = "node_13",
			},
			layout_x = 0,
			prev = {
			},
		},
		node_6 = {
			layout_y = 0.46962450417320772,
			type = "SIGNATURE",
			label = 2,
			connected_to = 1,
			prev = {
				[1] = "node_5",
				[2] = "node_8",
			},
			next = {
				[1] = "final",
			},
			name = "node_6",
			layout_x = 0.82084122440805274,
		},
		node_12 = {
			layout_y = 1,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_11",
			},
			next = {
				[1] = "node_10",
			},
			name = "node_12",
			layout_x = 0.41896336581249616,
		},
		node_4 = {
			layout_y = 0.26334842118946605,
			type = "TRAVEL",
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
			layout_x = 0.60627824386498497,
		},
		node_13 = {
			layout_y = 0.75543576668758916,
			type = "SIGNATURE",
			label = 3,
			connected_to = 1,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_11",
			},
			name = "node_13",
			layout_x = 0.10943419727658593,
		},
		node_5 = {
			layout_y = 0.16148434298340786,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_4",
			},
			next = {
				[1] = "node_6",
			},
			name = "node_5",
			layout_x = 0.75138710341431991,
		},
		node_10 = {
			layout_y = 0.79923429970715065,
			type = "TRAVEL",
			label = 4,
			connected_to = 1,
			prev = {
				[1] = "node_9",
				[2] = "node_12",
			},
			next = {
				[1] = "node_8",
			},
			name = "node_10",
			layout_x = 0.54444333249148646,
		},
		node_2 = {
			layout_y = 0.20359844724699711,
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
			layout_x = 0.33417724118728365,
		},
	},
	[6] = {
		node_11 = {
			layout_y = 0.83005818115588514,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_9",
				[2] = "node_13",
			},
			next = {
				[1] = "node_4",
			},
			name = "node_11",
			layout_x = 0.45519240939162525,
		},
		node_3 = {
			layout_y = 0.066148752439559685,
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
			layout_x = 0.49915885532317761,
		},
		node_8 = {
			layout_y = 0.7812253864936286,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_4",
			},
			next = {
				[1] = "node_6",
			},
			name = "node_8",
			layout_x = 0.71755143543541655,
		},
		node_9 = {
			layout_y = 0.53575530204683286,
			type = "TRAVEL",
			label = 3,
			connected_to = 2,
			prev = {
				[1] = "node_1",
			},
			next = {
				[1] = "node_10",
				[2] = "node_11",
			},
			name = "node_9",
			layout_x = 0.30429268812171562,
		},
		node_1 = {
			layout_y = 0.25332374557289516,
			type = "SIGNATURE",
			label = 1,
			connected_to = 2,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_2",
				[2] = "node_9",
			},
			name = "node_1",
			layout_x = 0.1717687798765419,
		},
		final = {
			type = "ARENA",
			layout_y = 0.43159913195013572,
			prev = {
				[1] = "node_6",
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
			layout_y = 0.45650239643147034,
			next = {
				[1] = "node_1",
				[2] = "node_12",
			},
			layout_x = 0,
			prev = {
			},
		},
		node_6 = {
			layout_y = 0.50432195926367174,
			type = "SIGNATURE",
			label = 2,
			connected_to = 1,
			prev = {
				[1] = "node_5",
				[2] = "node_8",
			},
			next = {
				[1] = "final",
			},
			name = "node_6",
			layout_x = 0.82060368115325932,
		},
		node_12 = {
			layout_y = 0.79970685042513689,
			type = "TRAVEL",
			label = 4,
			connected_to = 1,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_13",
			},
			name = "node_12",
			layout_x = 0.12280755402777842,
		},
		node_4 = {
			layout_y = 0.48579170387609782,
			type = "TRAVEL",
			label = 2,
			connected_to = 2,
			prev = {
				[1] = "node_3",
				[2] = "node_10",
				[3] = "node_11",
			},
			next = {
				[1] = "node_5",
				[2] = "node_8",
			},
			name = "node_4",
			layout_x = 0.5942085931500013,
		},
		node_13 = {
			layout_y = 1,
			type = "SIGNATURE",
			label = 3,
			connected_to = 1,
			prev = {
				[1] = "node_12",
			},
			next = {
				[1] = "node_11",
			},
			name = "node_13",
			layout_x = 0.29860140841226424,
		},
		node_5 = {
			layout_y = 0.22445146270685545,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_4",
			},
			next = {
				[1] = "node_6",
			},
			name = "node_5",
			layout_x = 0.72248060821530635,
		},
		node_10 = {
			layout_y = 0.4670142911008508,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_9",
			},
			next = {
				[1] = "node_4",
			},
			name = "node_10",
			layout_x = 0.44717363272014221,
		},
		node_2 = {
			layout_y = 0,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_1",
			},
			next = {
				[1] = "node_3",
			},
			name = "node_2",
			layout_x = 0.31442307136384579,
		},
	},
	[9] = {
		node_11 = {
			layout_y = 0.86798888334778046,
			type = "SIGNATURE",
			label = 4,
			connected_to = 1,
			prev = {
				[1] = "node_10",
				[2] = "node_13",
			},
			next = {
				[1] = "node_8",
			},
			name = "node_11",
			layout_x = 0.55042440627540901,
		},
		node_3 = {
			layout_y = 0,
			type = "SHOP",
			connected_to = 2,
			prev = {
				[1] = "node_2",
			},
			next = {
				[1] = "node_4",
				[2] = "node_9",
			},
			name = "node_3",
			layout_x = 0.46129255783859835,
		},
		node_8 = {
			layout_y = 0.58248611789369586,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_4",
				[2] = "node_9",
				[3] = "node_11",
			},
			next = {
				[1] = "node_6",
			},
			name = "node_8",
			layout_x = 0.67394342633818671,
		},
		node_1 = {
			layout_y = 0.29176161027086922,
			type = "TRAVEL",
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
			layout_x = 0.16607330890162983,
		},
		node_9 = {
			layout_y = 0.35944136292474388,
			type = "SIGNATURE",
			label = 3,
			connected_to = 1,
			prev = {
				[1] = "node_3",
			},
			next = {
				[1] = "node_8",
			},
			name = "node_9",
			layout_x = 0.56777898811437744,
		},
		node_14 = {
			layout_y = 0.72973573778380796,
			type = "TRAVEL",
			label = 4,
			connected_to = 1,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_12",
			},
			name = "node_14",
			layout_x = 0.10747362847450014,
		},
		final = {
			type = "ARENA",
			layout_y = 0.39654150148468503,
			prev = {
				[1] = "node_6",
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
			layout_y = 0.41208862950479952,
			next = {
				[1] = "node_1",
				[2] = "node_14",
			},
			layout_x = 0,
			prev = {
			},
		},
		node_6 = {
			layout_y = 0.43298668143027702,
			type = "SIGNATURE",
			label = 2,
			connected_to = 1,
			prev = {
				[1] = "node_5",
				[2] = "node_8",
			},
			next = {
				[1] = "final",
			},
			name = "node_6",
			layout_x = 0.8279066023596735,
		},
		node_12 = {
			layout_y = 0.68820025438929744,
			type = "TRAVEL",
			label = 3,
			connected_to = 2,
			prev = {
				[1] = "node_1",
				[2] = "node_14",
			},
			next = {
				[1] = "node_10",
				[2] = "node_13",
			},
			name = "node_12",
			layout_x = 0.26923606335453026,
		},
		node_4 = {
			layout_y = 0.06255913915585834,
			type = "SIGNATURE",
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
			layout_x = 0.61962105316945348,
		},
		node_13 = {
			layout_y = 1,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_12",
			},
			next = {
				[1] = "node_11",
			},
			name = "node_13",
			layout_x = 0.39682438579720009,
		},
		node_5 = {
			layout_y = 0.093696886075662983,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_4",
			},
			next = {
				[1] = "node_6",
			},
			name = "node_5",
			layout_x = 0.77178467163192321,
		},
		node_10 = {
			layout_y = 0.54627105718703428,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_2",
				[2] = "node_12",
			},
			next = {
				[1] = "node_11",
			},
			name = "node_10",
			layout_x = 0.40437553001659926,
		},
		node_2 = {
			layout_y = 0.16706135996561353,
			type = "TRAVEL",
			label = 2,
			connected_to = 2,
			prev = {
				[1] = "node_1",
			},
			next = {
				[1] = "node_3",
				[2] = "node_10",
			},
			name = "node_2",
			layout_x = 0.31945936141995679,
		},
	},
	[10] = {
		node_11 = {
			layout_y = 0.51712961634659826,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_2",
				[2] = "node_13",
			},
			next = {
				[1] = "node_8",
			},
			name = "node_11",
			layout_x = 0.37277481069121143,
		},
		node_3 = {
			layout_y = 0.14609949812868916,
			type = "SHOP",
			connected_to = 2,
			prev = {
				[1] = "node_2",
			},
			next = {
				[1] = "node_4",
				[2] = "node_8",
			},
			name = "node_3",
			layout_x = 0.43344209140045581,
		},
		node_10 = {
			layout_y = 0.78129204390912887,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_8",
				[2] = "node_15",
			},
			next = {
				[1] = "node_6",
			},
			name = "node_10",
			layout_x = 0.70780921920840412,
		},
		node_8 = {
			layout_y = 0.56286273704709866,
			type = "TRAVEL",
			label = 3,
			connected_to = 2,
			prev = {
				[1] = "node_3",
				[2] = "node_11",
				[3] = "node_14",
			},
			next = {
				[1] = "node_9",
				[2] = "node_10",
			},
			name = "node_8",
			layout_x = 0.52929779807493305,
		},
		node_1 = {
			layout_y = 0.20434062837686717,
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
			layout_x = 0.11859721176428013,
		},
		node_9 = {
			layout_y = 0.45958173287340864,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_8",
			},
			next = {
				[1] = "node_6",
			},
			name = "node_9",
			layout_x = 0.6735746812975324,
		},
		node_14 = {
			layout_y = 0.90397224021842348,
			type = "SHOP",
			connected_to = 2,
			prev = {
				[1] = "node_13",
			},
			next = {
				[1] = "node_8",
				[2] = "node_15",
			},
			name = "node_14",
			layout_x = 0.43886984163624321,
		},
		final = {
			type = "ARENA",
			layout_y = 0.43027141042154654,
			prev = {
				[1] = "node_6",
			},
			next = {
			},
			name = "final",
			layout_x = 1,
		},
		node_15 = {
			layout_y = 1,
			type = "TRAVEL",
			label = 2,
			connected_to = 1,
			prev = {
				[1] = "node_14",
			},
			next = {
				[1] = "node_10",
			},
			name = "node_15",
			layout_x = 0.59049102181127344,
		},
		node_6 = {
			layout_y = 0.47368223999162073,
			type = "SIGNATURE",
			label = 2,
			connected_to = 1,
			prev = {
				[1] = "node_5",
				[2] = "node_9",
				[3] = "node_10",
			},
			next = {
				[1] = "final",
			},
			name = "node_6",
			layout_x = 0.82127208833938448,
		},
		node_12 = {
			layout_y = 0.61460442670388216,
			type = "SIGNATURE",
			label = 3,
			connected_to = 2,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_2",
				[2] = "node_13",
			},
			name = "node_12",
			layout_x = 0.14862983293551557,
		},
		node_4 = {
			layout_y = 0,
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
			layout_x = 0.58165371842883895,
		},
		node_13 = {
			layout_y = 0.77897796490426585,
			type = "TRAVEL",
			label = 4,
			connected_to = 2,
			prev = {
				[1] = "node_12",
			},
			next = {
				[1] = "node_11",
				[2] = "node_14",
			},
			name = "node_13",
			layout_x = 0.29036245324729737,
		},
		node_5 = {
			layout_y = 0.12296902497936674,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_4",
			},
			next = {
				[1] = "node_6",
			},
			name = "node_5",
			layout_x = 0.74659436794248468,
		},
		start = {
			name = "start",
			type = "START",
			connected_to = 2,
			layout_y = 0.42891151058196081,
			next = {
				[1] = "node_1",
				[2] = "node_12",
			},
			layout_x = 0,
			prev = {
			},
		},
		node_2 = {
			layout_y = 0.30385344973731893,
			type = "TRAVEL",
			label = 1,
			connected_to = 2,
			prev = {
				[1] = "node_1",
				[2] = "node_12",
			},
			next = {
				[1] = "node_3",
				[2] = "node_11",
			},
			name = "node_2",
			layout_x = 0.2705747754082472,
		},
	},
	[11] = {
		node_11 = {
			layout_y = 0.58155775212235838,
			type = "SIGNATURE",
			label = 3,
			connected_to = 2,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_2",
				[2] = "node_12",
			},
			name = "node_11",
			layout_x = 0.15578834363147445,
		},
		node_3 = {
			layout_y = 0.17315518815317846,
			type = "SHOP",
			connected_to = 2,
			prev = {
				[1] = "node_2",
			},
			next = {
				[1] = "node_4",
				[2] = "node_9",
			},
			name = "node_3",
			layout_x = 0.4345563036719981,
		},
		node_8 = {
			layout_y = 0.29710911307392929,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_4",
			},
			next = {
				[1] = "node_6",
			},
			name = "node_8",
			layout_x = 0.67211916940918681,
		},
		node_10 = {
			layout_y = 0.76020613919827251,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_9",
				[2] = "node_14",
			},
			next = {
				[1] = "node_6",
			},
			name = "node_10",
			layout_x = 0.68959973446401646,
		},
		node_9 = {
			layout_y = 0.53283793946407376,
			type = "TRAVEL",
			label = 3,
			connected_to = 1,
			prev = {
				[1] = "node_3",
				[2] = "node_13",
			},
			next = {
				[1] = "node_10",
			},
			name = "node_9",
			layout_x = 0.516307156181667,
		},
		node_14 = {
			layout_y = 1,
			type = "TRAVEL",
			label = 2,
			connected_to = 1,
			prev = {
				[1] = "node_13",
			},
			next = {
				[1] = "node_10",
			},
			name = "node_14",
			layout_x = 0.56550449696110738,
		},
		final = {
			type = "ARENA",
			layout_y = 0.3923304329690594,
			prev = {
				[1] = "node_6",
			},
			next = {
			},
			name = "final",
			layout_x = 1,
		},
		node_1 = {
			layout_y = 0.13916862704642738,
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
			layout_x = 0.12156712221170694,
		},
		node_6 = {
			layout_y = 0.43797445125150136,
			type = "SIGNATURE",
			label = 2,
			connected_to = 1,
			prev = {
				[1] = "node_5",
				[2] = "node_8",
				[3] = "node_10",
			},
			next = {
				[1] = "final",
			},
			name = "node_6",
			layout_x = 0.8117017773232712,
		},
		node_12 = {
			layout_y = 0.82332933638581784,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_11",
			},
			next = {
				[1] = "node_13",
			},
			name = "node_12",
			layout_x = 0.27094655503003373,
		},
		node_4 = {
			layout_y = 0,
			type = "TRAVEL",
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
			layout_x = 0.58171627301136608,
		},
		node_13 = {
			layout_y = 0.80312950105971403,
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
			layout_x = 0.43778215015082173,
		},
		node_5 = {
			layout_y = 0.035924235522634664,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_4",
			},
			next = {
				[1] = "node_6",
			},
			name = "node_5",
			layout_x = 0.75332370475505717,
		},
		start = {
			name = "start",
			type = "START",
			connected_to = 2,
			layout_y = 0.38141328746451986,
			next = {
				[1] = "node_1",
				[2] = "node_11",
			},
			layout_x = 0,
			prev = {
			},
		},
		node_2 = {
			layout_y = 0.26720061008976997,
			type = "TRAVEL",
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
			layout_x = 0.2647994833051871,
		},
	},
	[14] = {
		node_11 = {
			layout_y = 0.53302710465804992,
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
			layout_x = 0.44890312974061036,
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
			layout_x = 0.41574535388157224,
		},
		node_8 = {
			layout_y = 0.47920102373990175,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_4",
				[2] = "node_12",
			},
			next = {
				[1] = "node_6",
			},
			name = "node_8",
			layout_x = 0.65012749857210306,
		},
		node_1 = {
			layout_y = 0.19272590387020075,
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
			layout_x = 0.11816540555485971,
		},
		node_9 = {
			layout_y = 0.59884731521386847,
			type = "SIGNATURE",
			label = 3,
			connected_to = 2,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_2",
				[2] = "node_10",
			},
			name = "node_9",
			layout_x = 0.16507971116110401,
		},
		node_14 = {
			layout_y = 1,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_10",
			},
			next = {
				[1] = "node_12",
			},
			name = "node_14",
			layout_x = 0.43231600530683828,
		},
		node_6 = {
			layout_y = 0.47603874171145755,
			type = "SIGNATURE",
			label = 2,
			connected_to = 1,
			prev = {
				[1] = "node_5",
				[2] = "node_8",
				[3] = "node_13",
			},
			next = {
				[1] = "final",
			},
			name = "node_6",
			layout_x = 0.8133403252845689,
		},
		node_10 = {
			layout_y = 0.77503199917449872,
			type = "TRAVEL",
			label = 3,
			connected_to = 2,
			prev = {
				[1] = "node_9",
			},
			next = {
				[1] = "node_11",
				[2] = "node_14",
			},
			name = "node_10",
			layout_x = 0.31539711688650052,
		},
		final = {
			type = "ARENA",
			layout_y = 0.41586455597898436,
			prev = {
				[1] = "node_6",
			},
			next = {
			},
			name = "final",
			layout_x = 1,
		},
		node_12 = {
			layout_y = 0.77571980127825368,
			type = "TRAVEL",
			label = 4,
			connected_to = 2,
			prev = {
				[1] = "node_11",
				[2] = "node_14",
			},
			next = {
				[1] = "node_8",
				[2] = "node_13",
			},
			name = "node_12",
			layout_x = 0.5678795879081614,
		},
		node_4 = {
			layout_y = 0.20850375294265824,
			type = "TRAVEL",
			label = 2,
			connected_to = 2,
			prev = {
				[1] = "node_3",
				[2] = "node_11",
			},
			next = {
				[1] = "node_5",
				[2] = "node_8",
			},
			name = "node_4",
			layout_x = 0.55558297593833428,
		},
		node_13 = {
			layout_y = 0.84400679102609322,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_12",
			},
			next = {
				[1] = "node_6",
			},
			name = "node_13",
			layout_x = 0.74202213731499311,
		},
		node_5 = {
			layout_y = 0.11564465763572915,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_4",
			},
			next = {
				[1] = "node_6",
			},
			name = "node_5",
			layout_x = 0.73172963818530379,
		},
		start = {
			name = "start",
			type = "START",
			connected_to = 2,
			layout_y = 0.42397840432741873,
			next = {
				[1] = "node_1",
				[2] = "node_9",
			},
			layout_x = 0,
			prev = {
			},
		},
		node_2 = {
			layout_y = 0.24310322257224992,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_1",
				[2] = "node_9",
			},
			next = {
				[1] = "node_3",
			},
			name = "node_2",
			layout_x = 0.27243730848141301,
		},
	},
	[15] = {
		node_9 = {
			layout_y = 0.70367371512913846,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_8",
				[2] = "node_11",
				[3] = "node_15",
			},
			next = {
				[1] = "node_6",
			},
			name = "node_9",
			layout_x = 0.70069375895582742,
		},
		node_14 = {
			layout_y = 0.95268556156365203,
			type = "SHOP",
			connected_to = 2,
			prev = {
				[1] = "node_12",
			},
			next = {
				[1] = "node_11",
				[2] = "node_15",
			},
			name = "node_14",
			layout_x = 0.43436956241923591,
		},
		final = {
			type = "ARENA",
			layout_y = 0.4598667822257213,
			prev = {
				[1] = "node_6",
			},
			next = {
			},
			name = "final",
			layout_x = 1,
		},
		node_12 = {
			layout_y = 0.73037596764459745,
			type = "TRAVEL",
			label = 6,
			connected_to = 2,
			prev = {
				[1] = "node_1",
				[2] = "node_16",
			},
			next = {
				[1] = "node_13",
				[2] = "node_14",
			},
			name = "node_12",
			layout_x = 0.25641453351614568,
		},
		node_4 = {
			layout_y = 0,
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
			layout_x = 0.61787156994080594,
		},
		node_13 = {
			layout_y = 0.68731351791790218,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_12",
			},
			next = {
				[1] = "node_11",
			},
			name = "node_13",
			layout_x = 0.3959347374306898,
		},
		start = {
			name = "start",
			type = "START",
			connected_to = 2,
			layout_y = 0.47880582057748011,
			next = {
				[1] = "node_1",
				[2] = "node_16",
			},
			layout_x = 0,
			prev = {
			},
		},
		node_2 = {
			layout_y = 0.19782379876855513,
			type = "SHOP",
			connected_to = 2,
			prev = {
				[1] = "node_1",
			},
			next = {
				[1] = "node_3",
				[2] = "node_10",
			},
			name = "node_2",
			layout_x = 0.30013759584366756,
		},
		node_11 = {
			layout_y = 0.69180971341542796,
			type = "TRAVEL",
			label = 5,
			connected_to = 1,
			prev = {
				[1] = "node_10",
				[2] = "node_13",
				[3] = "node_14",
			},
			next = {
				[1] = "node_9",
			},
			name = "node_11",
			layout_x = 0.53437165010124399,
		},
		node_3 = {
			layout_y = 0.072701966477702523,
			type = "TRAVEL",
			label = 1,
			connected_to = 2,
			prev = {
				[1] = "node_2",
			},
			next = {
				[1] = "node_4",
				[2] = "node_8",
			},
			name = "node_3",
			layout_x = 0.46207448509220833,
		},
		node_16 = {
			layout_y = 0.73377822804810122,
			type = "SIGNATURE",
			label = 3,
			connected_to = 1,
			prev = {
				[1] = "start",
			},
			next = {
				[1] = "node_12",
			},
			name = "node_16",
			layout_x = 0.096603353951918727,
		},
		node_8 = {
			layout_y = 0.34700851051210552,
			type = "TRAVEL",
			label = 3,
			connected_to = 2,
			prev = {
				[1] = "node_3",
			},
			next = {
				[1] = "node_5",
				[2] = "node_9",
			},
			name = "node_8",
			layout_x = 0.62029485531339834,
		},
		node_1 = {
			layout_y = 0.38912193998811673,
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
			layout_x = 0.16400395702147755,
		},
		node_6 = {
			layout_y = 0.49609791559013722,
			type = "SIGNATURE",
			label = 2,
			connected_to = 1,
			prev = {
				[1] = "node_5",
				[2] = "node_9",
			},
			next = {
				[1] = "final",
			},
			name = "node_6",
			layout_x = 0.82879948984406748,
		},
		node_15 = {
			layout_y = 1,
			type = "TRAVEL",
			label = 3,
			connected_to = 1,
			prev = {
				[1] = "node_14",
			},
			next = {
				[1] = "node_9",
			},
			name = "node_15",
			layout_x = 0.61539346796887784,
		},
		node_5 = {
			layout_y = 0.21372237039666384,
			type = "SHOP",
			connected_to = 1,
			prev = {
				[1] = "node_4",
				[2] = "node_8",
			},
			next = {
				[1] = "node_6",
			},
			name = "node_5",
			layout_x = 0.74623830441668215,
		},
		node_10 = {
			layout_y = 0.3982161239003032,
			type = "TRAVEL",
			label = 4,
			connected_to = 1,
			prev = {
				[1] = "node_2",
			},
			next = {
				[1] = "node_11",
			},
			name = "node_10",
			layout_x = 0.42040277658072872,
		},
	},
}


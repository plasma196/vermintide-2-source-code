


local push_radius = 2
local time_mod = 1.0

local weapon_template = {}
weapon_template.actions = {
	action_one = {
		default = {
			anim_event = "attack_swing_charge_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "melee_start",
			attack_hold_input = "action_one_hold",
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.65,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_spell"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.2, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 1.2, action="action_one", sub_action = "heavy_attack_spell"},

			},
			aim_assist_ramp_multiplier = 0.1, 
			aim_assist_max_ramp_multiplier = 0.3, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_right_heavy = {
			anim_event = "attack_swing_charge",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			anim_time_scale = time_mod * 1.25,
			kind = "melee_start",
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.65,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.7, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.4, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 1.2, action="action_one", sub_action = "heavy_attack_left"},

			},
			aim_assist_ramp_multiplier = 0.1, 
			aim_assist_max_ramp_multiplier = 0.3, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_right = {
			anim_event = "attack_swing_charge_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			anim_time_scale = time_mod * 1.25,
			kind = "melee_start",
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.65,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right"},
				{ input="action_one_release", start_time = 0.7, action="action_one", sub_action = "heavy_attack_spell"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.4, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 1.2, action="action_one", sub_action = "heavy_attack_spell"},

			},
			aim_assist_ramp_multiplier = 0.1, 
			aim_assist_max_ramp_multiplier = 0.3, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_left = {
			anim_event = "attack_swing_charge",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "melee_start",
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.65,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_stab"},
				{ input="action_one_release", start_time = 0.7, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.8, action="action_one", sub_action = "heavy_attack_left"},

			},
			aim_assist_ramp_multiplier = 0.1, 
			aim_assist_max_ramp_multiplier = 0.3, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		
		heavy_attack_left = {
			uninterruptible = false,
			anim_event = "attack_swing_heavy",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			anim_time_scale = time_mod * 1.25,
			range_mod = 1.2,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.25,
				end_time = 0.25,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.5, end_time = 1.05, action="action_one", sub_action = "default_right", release_required = "action_one_hold"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.05, action="action_one", sub_action = "default_right", release_required = "action_one_hold"},
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default" },
				{ input="action_one_hold", start_time = 1.0, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},

			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.13,
			damage_window_end = 0.27,
			
			dedicated_target_range = 2,
			hit_effect = "melee_hit_sword_1h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "fire_hit",
			no_damage_impact_sound_event = "fire_hit_armour",
			
			charge_value = "heavy_attack",

			headshot_multiplier = 2,

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			
			damage_profile = "medium_burning_tank",

			baked_sweep = {
				{ 0.096666666666666679, 0.35146903991699219, 0.33273100852966309, -0.034290790557861328, -0.25229150056838989, -0.38465610146522522, 0.12526637315750122, -0.87903189659118652 },
				{ 0.13111111111111112, 0.31368160247802734, 0.48519277572631836, -0.076219558715820313, -0.12383133918046951, -0.45107904076576233, 0.0018399995751678944, -0.8838496208190918 },
				{ 0.16555555555555557, 0.17178440093994141, 0.7300727367401123, -0.13850510120391846, 0.11848443746566772, -0.54049432277679443, -0.2550818920135498, -0.79294419288635254 },
				{ 0.20000000000000001, -0.10924434661865234, 0.7579188346862793, -0.2084968090057373, 0.50334382057189941, -0.38424941897392273, -0.42592078447341919, -0.64621120691299438 },
				{ 0.23444444444444446, -0.35388946533203125, 0.5941004753112793, -0.22377657890319824, 0.66753554344177246, -0.22438958287239075, -0.53128105401992798, -0.47094172239303589 },
				{ 0.2688888888888889, -0.49177360534667969, 0.38134622573852539, -0.25626707077026367, 0.74323606491088867, -0.15243867039680481, -0.5775076150894165, -0.30140948295593262 },
				{ 0.30333333333333334, -0.54000568389892578, 0.21253085136413574, -0.3230125904083252, 0.79188770055770874, -0.042673099786043167, -0.57846713066101074, -0.19096779823303223 },
			 },			
		},
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
			
		
		
		
			
		

		

		

		
			
		
			
		
		
		heavy_attack_spell = {
			uninterruptible = false,
			anim_event = "attack_swing_right_spell",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod * 1.4,
			kind = "shield_slam",
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.1,
				end_time = 0.2,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, end_time = 1.25, action="action_one", sub_action = "default_right_heavy", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.65, end_time = 1.25, action="action_one", sub_action = "default_right_heavy", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.55, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},

			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			push_radius = 2.5,
			dedicated_target_range = 3.5,
			forward_offset = 0.75,
			damage_window_start = 0.2,
			damage_window_end = 0.25,
			hit_effect = "fireball_impact",

			additional_critical_strike_chance = 0.0,
			critical_strike = {
			},
			
			
			impact_sound_event = "fire_hit",
			no_damage_impact_sound_event = "fire_hit_armour",
			armor_impact_sound_event = "fire_hit_armour",
			
			
			impact_particle_effect = "fx/wpnfx_staff_spark_impact",
			
			
			damage_profile_target = "dagger_burning_slam_target",
			damage_profile = "dagger_burning_slam",
			damage_profile_aoe =  "dagger_burning_slam_aoe",
			fatigue_cost = "action_stun_push",
			hit_time = 0.35,
			charge_value = "heavy_attack",
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		
		light_attack_left = {
			anim_event = "attack_swing_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.25,
			total_time = 2.1,
			range_mod = 1.15,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.7,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, end_time = 1.2, action="action_one", sub_action = "default_right" },
				{ input="action_one_hold", start_time = 0.6, end_time = 1.2, action="action_one", sub_action = "default_right" },
				{ input="action_one", start_time = 1.2, action="action_one", sub_action = "default"},
				{ input="action_one_hold", start_time = 1.2, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},

			},
			damage_window_start = 0.38,
			damage_window_end = 0.52,
			
			dedicated_target_range = 2.5,
			hit_effect = "melee_hit_sword_1h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "fire_hit",
			no_damage_impact_sound_event = "fire_hit_armour",
			
			charge_value = "light_attack",

			headshot_multiplier = 2,

			additional_critical_strike_chance = 0.0,
			
			damage_profile = "light_slashing_linesman",

			baked_sweep = {
				{ 0.34666666666666668, 0.46577548980712891, 0.52730560302734375, 0.020771980285644531, -0.35978838801383972, -0.54688137769699097, 0.32715544104576111, -0.6815001368522644 },
				{ 0.38111111111111112, 0.33832073211669922, 0.61106300354003906, 0.0041522979736328125, -0.23574098944664001, -0.60166919231414795, 0.22084307670593262, -0.73051267862319946 },
				{ 0.41555555555555557, 0.12978267669677734, 0.69726300239562988, -0.025915622711181641, 0.031607311218976974, -0.62693345546722412, -0.017598303034901619, -0.77823245525360107 },
				{ 0.45000000000000001, -0.23976898193359375, 0.62619161605834961, -0.12541675567626953, 0.47304370999336243, -0.42360082268714905, -0.48293912410736084, -0.60296094417572021 },
				{ 0.48444444444444446, -0.40660190582275391, 0.41369295120239258, -0.24376320838928223, -0.66348099708557129, 0.15693870186805725, 0.66965854167938232, 0.29448384046554565 },
				{ 0.51888888888888896, -0.43577289581298828, 0.29536938667297363, -0.3423537015914917, -0.61306107044219971, 0.039428569376468658, 0.74454104900360107, 0.26126644015312195 },
				{ 0.55333333333333334, -0.41528606414794922, 0.21646237373352051, -0.41587352752685547, -0.61785787343978882, -0.074271805584430695, 0.74018806219100952, 0.25467053055763245 },
			 },			
		},
		
		light_attack_right = {
			anim_event = "attack_swing_right_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.05,
			total_time = 1.0,
			range_mod = 1.15,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.7,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.5, end_time = 1.2, action="action_one", sub_action = "default_left" },
				{ input="action_one_hold", start_time = 0.5, end_time = 1.2, action="action_one", sub_action = "default_left" },
				{ input="action_one", start_time = 1.2, action="action_one", sub_action = "default"},
				{ input="action_one_hold", start_time = 1.2, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},

			},
			damage_window_start = 0.38,
			damage_window_end = 0.5,
			
			dedicated_target_range = 2.5,
			hit_effect = "melee_hit_sword_1h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "fire_hit",
			no_damage_impact_sound_event = "fire_hit_armour",

			additional_critical_strike_chance = 0.0,
			
			damage_profile = "light_slashing_linesman",

			baked_sweep = {
				{ 0.34666666666666668, -0.28259086608886719, 0.26093554496765137, 0.069957256317138672, 0.81131142377853394, -0.14746445417404175, 0.27870145440101624, 0.49229410290718079 },
				{ 0.37777777777777777, -0.19243526458740234, 0.47191190719604492, 0.054947137832641602, -0.64112609624862671, 0.3053993284702301, -0.13480240106582642, -0.69102603197097778 },
				{ 0.40888888888888891, -0.041226387023925781, 0.65507292747497559, -0.037884235382080078, -0.21332438290119171, 0.42557740211486816, 0.0090771792456507683, -0.8793715238571167 },
				{ 0.44, 0.43316745758056641, 0.66533446311950684, -0.34046053886413574, 0.58853387832641602, 0.30948346853256226, 0.35564443469047546, -0.6567838191986084 },
				{ 0.47111111111111109, 0.76089000701904297, 0.4028019905090332, -0.51374542713165283, 0.68148469924926758, 0.29625546932220459, 0.50052458047866821, -0.4441693127155304 },
				{ 0.50222222222222224, 0.85638904571533203, 0.16071319580078125, -0.61235260963439941, 0.63394618034362793, 0.44670990109443665, 0.5287824273109436, -0.34489372372627258 },
				{ 0.53333333333333333, 0.76713085174560547, -0.036623954772949219, -0.65210497379302979, 0.81411105394363403, 0.36373382806777954, 0.41385135054588318, -0.18343381583690643 },
			 },			
		},
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
			
		
		
		

		
			
		
		
		
		light_attack_stab = {
			anim_event = "attack_swing_stab",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.25,
			total_time = 2.1,
			range_mod = 1.2,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.7,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.55, action="action_one", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.55, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},

			},
			damage_window_start = 0.25,
			damage_window_end = 0.40,
			
			dedicated_target_range = 2.5,
			hit_effect = "melee_hit_sword_1h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "fire_hit",
			no_damage_impact_sound_event = "fire_hit_armour",

			additional_critical_strike_chance = 0.0,
			
			damage_profile = "light_slashing_smiter_stab",

			baked_sweep = {
				{ 0.21666666666666667, 0.46565532684326172, -0.45135331153869629, -0.0012369155883789063, 0.28785580396652222, 0.65183454751968384, 0.54584419727325439, -0.44080045819282532 },
				{ 0.25277777777777777, 0.26422977447509766, 0.33213996887207031, 0.00890350341796875, 0.32437780499458313, 0.57151389122009277, 0.57755434513092041, -0.48433664441108704 },
				{ 0.28888888888888892, 0.10209274291992188, 0.63457608222961426, -0.039950370788574219, 0.30253013968467712, 0.61809003353118896, 0.58264100551605225, -0.43239995837211609 },
				{ 0.32500000000000001, 0.12235260009765625, 0.57783293724060059, -0.044600486755371094, 0.3064437210559845, 0.61759179830551147, 0.57981979846954346, -0.4341447651386261 },
				{ 0.36111111111111116, 0.12273216247558594, 0.58077669143676758, -0.042690277099609375, 0.30806899070739746, 0.6168057918548584, 0.57966083288192749, -0.4343242347240448 },
				{ 0.39722222222222225, 0.11798191070556641, 0.58304953575134277, -0.04127192497253418, 0.30609965324401855, 0.61765623092651367, 0.57845371961593628, -0.43611350655555725 },
				{ 0.43333333333333335, 0.11384677886962891, 0.58528614044189453, -0.040695905685424805, 0.30551245808601379, 0.61645472049713135, 0.57924705743789673, -0.43717113137245178 },
			 },			
		},
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
			
		
		
		
			
		

		

		
			
		
			
		
		
		
		
		
		light_attack_bopp = {
			anim_event = "attack_swing_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.4,
			total_time = 2.1,
			kind = "sweep",
			range_mod = 1.15,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.7,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, action="action_one", sub_action = "default_right", release_required = "action_one_hold" },
				{ input="action_two_hold", start_time = 0.6, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.6, action="action_wield", sub_action = "default"},

			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.38,
			damage_window_end = 0.5,
			
			dedicated_target_range = 2.5,
			hit_effect = "melee_hit_sword_1h",
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",

			additional_critical_strike_chance = 0.0,
			
			damage_profile = "light_slashing_linesman_burn",

			baked_sweep = {
				{ 0.34666666666666668, 0.49561023712158203, 0.46784734725952148, 0.060698986053466797, -0.67984771728515625, -0.28850153088569641, 0.13889923691749573, -0.65975826978683472 },
				{ 0.37777777777777777, 0.4115142822265625, 0.57039999961853027, 0.047956705093383789, -0.52582097053527832, -0.3913578987121582, 0.14064864814281464, -0.74200356006622314 },
				{ 0.40888888888888891, 0.24289226531982422, 0.69331192970275879, -0.013110637664794922, -0.25872910022735596, -0.47719275951385498, 0.037119828164577484, -0.83902829885482788 },
				{ 0.44, -0.07282257080078125, 0.73924660682678223, -0.14329922199249268, 0.2208050936460495, -0.44775423407554626, -0.27640452980995178, -0.82119536399841309 },
				{ 0.47111111111111109, -0.34864997863769531, 0.53654026985168457, -0.29885220527648926, 0.75378024578094482, -0.236281618475914, -0.47599470615386963, -0.38654300570487976 },
				{ 0.50222222222222224, -0.44447898864746094, 0.2701728343963623, -0.3612980842590332, 0.88849812746047974, -0.10335046052932739, -0.44673582911491394, -0.017800265923142433 },
				{ 0.53333333333333333, -0.44311809539794922, 0.12943172454833984, -0.35439682006835938, 0.89002811908721924, -0.085769742727279663, -0.43976259231567383, 0.084275633096694946 },
			 },			
		},
		push = {
			anim_event = "attack_push",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 0.8,
			kind = "push_stagger",
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.25,
				end_time = 0.2,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.3, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window = 0.0},
				{ input="action_one_hold", start_time = 0.3, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window = 0.0},
				{ input="action_one_hold", start_time = 0.2, end_time = 0.8, action="action_one", sub_action = "light_attack_bopp", doubleclick_window = 0.0, hold_required = {"action_two_hold","action_one_hold"} },
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default", send_buffer = true},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},

			},
			push_radius = push_radius,
			push_angle = 100,
			outer_push_angle = 180,
			dedicated_target_range = 2,
			damage_window_start = 0.05,
			damage_window_end = 0.2,
			hit_effect = "melee_hit_sword_1h",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			chain_condition_func = function( attacker_unit, input_extension )
				local status_extension = ScriptUnit.extension( attacker_unit, "status_system" )

				return not status_extension:fatigued()
			end,
			
			damage_profile_inner = "medium_push",
			damage_profile_outer = "light_push",
			
			charge_value = "action_push",
			weapon_action_hand = "right",
		},
	},
	action_two = {
		default = {
			anim_event = "parry_pose",
			anim_end_event = "parry_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			total_time = math.huge,
			hold_input = "action_two_hold",
			minimum_hold_time = 0.2,
			cooldown = 0.15,
			kind = "block",
			enter_function = function(attacker_unit, input_extension, remaining_time)
				return input_extension:reset_release_input_with_delay(remaining_time)
			end,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.80,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.2, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.2, action="action_one", sub_action = "push", hold_required = {"action_two_hold"}, doubleclick_window = 0.0},
				{ input="action_one", start_time = 0.2, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window = 0.0},

			},
		},
	},















































































	
    action_inspect = ActionTemplates.action_inspect,
    action_wield = ActionTemplates.wield,
}



weapon_template.right_hand_unit = "units/weapons/player/wpn_empire_short_sword/wpn_empire_short_sword"
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.one_handed_melee_weapon.right
weapon_template.display_unit = "units/weapons/weapon_display/display_1h_swords_wizard"
weapon_template.wield_anim = "to_1h_weapon_spells"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/1h_weapon_spells"
weapon_template.buff_type = "MELEE_1H"
weapon_template.weapon_type = "SWORD_1H"
weapon_template.max_fatigue_points = 6
weapon_template.dodge_count = 3
weapon_template.block_angle = 90
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.5
weapon_template.outer_block_fatigue_point_multiplier = 2
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.2 },
	change_dodge_speed = { external_optional_multiplier = 1.2 },
}

weapon_template.attack_meta_data = {
	tap_attack = {
		arc = 2,
	},
	hold_attack = {
		arc = 2,
	}
}
weapon_template.aim_assist_settings = {
	base_multiplier = 0.025,
	no_aim_input_multiplier = 0,
	max_range = 5,
	effective_max_range = 3,
	
	breed_scalars = {
		skaven_storm_vermin = 0.25,
		skaven_slave = 1,  
		skaven_clan_rat = 1,
	},
}

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	1,
		[DamageTypes.CLEAVE] = 			4,
		[DamageTypes.SPEED] = 			4,
		[DamageTypes.STAGGER] = 		1,
		[DamageTypes.DAMAGE] = 			4,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	2,
		[DamageTypes.CLEAVE] = 			5,
		[DamageTypes.SPEED] = 			2,
		[DamageTypes.STAGGER] = 		2,
		[DamageTypes.DAMAGE] = 			3,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_wide_sweeps",
	"weapon_keyword_crowd_control",
	"weapon_keyword_damage_over_time",
}

weapon_template.tooltip_compare = {
	light = {
		action_name = "action_one",
		sub_action_name = "light_attack_left",
	},
	heavy = {
		action_name = "action_one",
		sub_action_name = "heavy_attack_spell",
	},
}

weapon_template.tooltip_detail = {
	light = {
		action_name = "action_one",
		sub_action_name = "default",
	},
	heavy = {
		action_name = "action_one",
		sub_action_name = "default",
	},
	push = {
		action_name = "action_one",
		sub_action_name = "push",
	},
}







weapon_template.wwise_dep_right_hand = { "wwise/one_handed_swords" }

return { ["flaming_sword_template_1"] = weapon_template }
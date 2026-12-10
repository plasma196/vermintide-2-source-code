


local push_radius = 2.0
local time_mod = 0.9

local weapon_template = {}
weapon_template.actions = {
	action_one = {
		default = {
			anim_event = "attack_swing_charge_down",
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
				
				external_multiplier = 0.35,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack"},

			},
		},
		default_right = {
			anim_event = "attack_swing_charge_right",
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
				
				external_multiplier = 0.35,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right_uppercut"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_2"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 1.0, action="action_one", sub_action = "heavy_attack_2"},

			},
		},
		default_down = {
			anim_event = "attack_swing_charge_down",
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
				
				external_multiplier = 0.35,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_down"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack"},

			},
		},
		default_left = {
			anim_event = "attack_swing_charge_left",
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
				
				external_multiplier = 0.35,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left_diagonal"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_3"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 1.0, action="action_one", sub_action = "heavy_attack_3"},

			},
		},
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		heavy_attack = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_down",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			kind = "sweep",
			anim_time_scale = time_mod *1.15,
			range_mod = 1.2,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.1,
				end_time = 0.15,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, end_time = 1.1, action="action_one", sub_action = "default_right", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.6, end_time = 1.1, action="action_one", sub_action = "default_right", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.1, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},

			},
			enter_function = function(attacker_unit, input_extension)
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.20,
			damage_window_end = 0.30,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			dual_hit_stop_anims = {
				left = "shake_hit",
				right = "attack_hit",
			},
			
			
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			
			weapon_action_hand = "both",
			charge_value = "heavy_attack",
			
			use_precision_sweep = false,

			additional_critical_strike_chance = 0.0,
			
			damage_profile_left = "light_blunt_smiter_dual",
			damage_profile_right = "light_blunt_smiter_dual",

			baked_sweep_right = {
				{ 0.16666666666666669, 0.15340900421142578, 0.022681236267089844, 0.31192725896835327, -0.66694796085357666, 0.15328240394592285, 0.037133511155843735, -0.72822117805480957 },
				{ 0.19444444444444445, 0.26247024536132813, 0.056777000427246094, 0.29408079385757446, -0.57688730955123901, 0.029039764776825905, 0.082132309675216675, -0.8121650218963623 },
				{ 0.22222222222222224, 0.26246070861816406, 0.24053955078125, 0.22662550210952759, -0.46749746799468994, -0.028498703613877296, 0.13691098988056183, -0.87286269664764404 },
				{ 0.25, 0.17998886108398438, 0.51453924179077148, 0.07952648401260376, -0.24201716482639313, -0.031336657702922821, 0.16409756243228912, -0.95578122138977051 },
				{ 0.27777777777777779, 0.087973594665527344, 0.68780517578125, -0.11817085742950439, 0.31712836027145386, 0.046609111130237579, 0.043663360178470612, -0.94622975587844849 },
				{ 0.30555555555555558, 0.061356544494628906, 0.68182086944580078, -0.32158070802688599, 0.77804404497146606, -0.058241374790668488, -0.059088706970214844, -0.62270689010620117 },
				{ 0.33333333333333331, 0.052669525146484375, 0.61286115646362305, -0.50493377447128296, 0.82119494676589966, -0.032821964472532272, -0.04387543722987175, -0.56801104545593262 },
			 },
			baked_sweep_left = {
				{ 0.16666666666666669, -0.25355052947998047, -0.010162353515625, 0.33458298444747925, -0.66655945777893066, 0.031296946108341217, -0.1015719473361969, -0.73783612251281738 },
				{ 0.19444444444444445, -0.24542713165283203, 0.12862157821655273, 0.27509063482284546, -0.54187548160552979, 0.16467265784740448, -0.11314110457897186, -0.81636571884155273 },
				{ 0.22222222222222224, -0.24040412902832031, 0.25894641876220703, 0.19186967611312866, -0.4603138267993927, 0.20598518848419189, -0.11556581407785416, -0.85576039552688599 },
				{ 0.25, -0.17955684661865234, 0.46997785568237305, 0.072311639785766602, -0.30395480990409851, 0.14505678415298462, -0.012773843482136726, -0.94149184226989746 },
				{ 0.27777777777777779, -0.16126346588134766, 0.67191457748413086, -0.20129901170730591, 0.35210618376731873, 0.10027950257062912, 0.052932903170585632, -0.92906588315963745 },
				{ 0.30555555555555558, -0.16443443298339844, 0.58485126495361328, -0.53916043043136597, 0.82409244775772095, 0.033354438841342926, 0.0017702712211757898, -0.56546980142593384 },
				{ 0.33333333333333331, -0.18922805786132813, 0.37192249298095703, -0.67494416236877441, 0.82155156135559082, -0.018470251932740211, -0.015835640951991081, -0.56961488723754883 },
			 },			
		},
		
		heavy_attack_2 = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_right_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			kind = "sweep",
			anim_time_scale = time_mod *1.15,
			range_mod = 1.3,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.85,
				end_time = 0.15,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.75, end_time = 1.1, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.7, end_time = 1.1, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.1, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},

			},
			enter_function = function(attacker_unit, input_extension)
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.30,
			damage_window_end = 0.42,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			dual_hit_stop_anims = {
				left = "attack_hit",
				right = "shake_hit",
			},
			
			
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			weapon_action_hand = "both",
			
			use_precision_sweep = false,
			charge_value = "heavy_attack",

			hit_mass_count = TANK_HIT_MASS_COUNT,
			additional_critical_strike_chance = 0.0,

			damage_profile_left = "medium_blunt_tank_dual",
			damage_profile_right = "medium_blunt_tank_dual",

			baked_sweep_right = {
				{ 0.26666666666666666, -0.26355361938476563, 0.27184057235717773, 0.025840461254119873, -0.66718184947967529, 0.23083731532096863, -0.38711094856262207, -0.59306633472442627 },
				{ 0.29777777777777775, -0.16925144195556641, 0.50483179092407227, -0.00068145990371704102, -0.44546645879745483, 0.31339338421821594, -0.24814286828041077, -0.8011050820350647 },
				{ 0.3288888888888889, 0.11806869506835938, 0.68575954437255859, -0.14524978399276733, 0.2261364758014679, 0.48219504952430725, 0.16742253303527832, -0.82965052127838135 },
				{ 0.35999999999999999, 0.43651866912841797, 0.63302135467529297, -0.2516171932220459, 0.5659300684928894, 0.41861715912818909, 0.40372100472450256, -0.58437329530715942 },
				{ 0.39111111111111108, 0.61140251159667969, 0.49735593795776367, -0.29768830537796021, 0.64224040508270264, 0.33721718192100525, 0.46660974621772766, -0.50605064630508423 },
				{ 0.42222222222222217, 0.70048713684082031, 0.38867092132568359, -0.32048830389976501, 0.68437767028808594, 0.26842507719993591, 0.51363903284072876, -0.44243654608726501 },
				{ 0.45333333333333331, 0.73581886291503906, 0.2819976806640625, -0.33288669586181641, 0.71063488721847534, 0.20749461650848389, 0.54020613431930542, -0.40015175938606262 },
			 },
			baked_sweep_left = {
				{ 0.26666666666666666, -0.52102565765380859, 0.31786870956420898, -0.025054991245269775, -0.36007502675056458, 0.22908616065979004, -0.17506703734397888, -0.8872525691986084 },
				{ 0.29777777777777775, -0.46316719055175781, 0.36718988418579102, 0.010269701480865479, -0.40607976913452148, 0.25402069091796875, -0.17718006670475006, -0.8597557544708252 },
				{ 0.3288888888888889, -0.38015651702880859, 0.44712162017822266, 0.051908373832702637, -0.40758657455444336, 0.28340387344360352, -0.14520356059074402, -0.85584539175033569 },
				{ 0.35999999999999999, -0.28679847717285156, 0.54482316970825195, 0.063324272632598877, -0.2767917811870575, 0.3240962028503418, -0.04443756490945816, -0.90353375673294067 },
				{ 0.39111111111111108, -0.15889644622802734, 0.64541482925415039, 0.0055406689643859863, 0.063352160155773163, 0.33790352940559387, 0.14789940416812897, -0.92732596397399902 },
				{ 0.42222222222222217, 0.10578060150146484, 0.66451883316040039, -0.14985769987106323, 0.48432064056396484, 0.32833471894264221, 0.3837050199508667, -0.71442306041717529 },
				{ 0.45333333333333331, 0.43294811248779297, 0.48763513565063477, -0.33312076330184937, 0.71999812126159668, 0.31597712635993958, 0.51630240678787231, -0.33940106630325317 },
			 },			
		},
		
		heavy_attack_3 = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			kind = "sweep",
			anim_time_scale = time_mod *1.15,
			range_mod = 1.3,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.85,
				end_time = 0.15,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.75, end_time = 1.1, action="action_one", sub_action = "default", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.7, end_time = 1.1, action="action_one", sub_action = "default", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.1, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},

			},
			enter_function = function(attacker_unit, input_extension)
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.30,
			damage_window_end = 0.42,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			dual_hit_stop_anims = {
				left = "shake_hit",
				right = "attack_hit",
			},
			
			
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			weapon_action_hand = "both",
			
			use_precision_sweep = false,
			charge_value = "heavy_attack",

			additional_critical_strike_chance = 0.0,
			hit_mass_count = TANK_HIT_MASS_COUNT,

			damage_profile_left = "medium_blunt_tank_dual",
			damage_profile_right = "medium_blunt_tank_dual",

			baked_sweep_right = {
				{ 0.26666666666666666, 0.51598358154296875, 0.33590936660766602, 0.13469535112380981, -0.59866642951965332, -0.22196927666664124, 0.15760773420333862, -0.75331795215606689 },
				{ 0.29777777777777775, 0.48156833648681641, 0.44315052032470703, 0.1052362322807312, -0.48131772875785828, -0.27839094400405884, 0.070501223206520081, -0.8281673789024353 },
				{ 0.3288888888888889, 0.42522144317626953, 0.55823516845703125, 0.050464987754821777, -0.32423874735832214, -0.33436110615730286, -0.013259543105959892, -0.88481414318084717 },
				{ 0.35999999999999999, 0.34302330017089844, 0.64197254180908203, 0.017975389957427979, -0.16361278295516968, -0.38203465938568115, -0.11320219933986664, -0.90247750282287598 },
				{ 0.39111111111111108, 0.23041439056396484, 0.66018438339233398, -0.097024619579315186, 0.11198609322309494, -0.41556796431541443, -0.17444746196269989, -0.88562434911727905 },
				{ 0.42222222222222217, 0.057826042175292969, 0.65024328231811523, -0.17595112323760986, 0.40240731835365295, -0.40088760852813721, -0.27752122282981873, -0.77481579780578613 },
				{ 0.45333333333333331, -0.15530490875244141, 0.56164884567260742, -0.26309889554977417, 0.66766452789306641, -0.32221457362174988, -0.37100347876548767, -0.55924803018569946 },
			 },
			baked_sweep_left = {
				{ 0.26666666666666666, 0.28891944885253906, 0.34432220458984375, 0.022870004177093506, -0.71123319864273071, -0.28147014975547791, 0.32855603098869324, -0.55405128002166748 },
				{ 0.29777777777777775, 0.22621440887451172, 0.50967788696289063, 0.011641323566436768, -0.46250513195991516, -0.4156496524810791, 0.21353645622730255, -0.75347632169723511 },
				{ 0.3288888888888889, -0.004611968994140625, 0.76438236236572266, -0.11498332023620605, 0.19557605683803558, -0.47286203503608704, -0.062383107841014862, -0.85688966512680054 },
				{ 0.35999999999999999, -0.30275440216064453, 0.71182489395141602, -0.29532033205032349, 0.56344503164291382, -0.3315998911857605, -0.28148120641708374, -0.70238137245178223 },
				{ 0.39111111111111108, -0.46537971496582031, 0.41956615447998047, -0.43613597750663757, 0.6702195405960083, -0.28042450547218323, -0.35347336530685425, -0.58925753831863403 },
				{ 0.42222222222222217, -0.53355216979980469, 0.12540531158447266, -0.47935646772384644, 0.75368618965148926, -0.2346968799829483, -0.39009711146354675, -0.47402405738830566 },
				{ 0.45333333333333331, -0.55414009094238281, 0.015500068664550781, -0.51821458339691162, 0.80142438411712646, -0.20546598732471466, -0.37823784351348877, -0.41525754332542419 },
			 },			
		},
		
		light_attack_left = {
			anim_event = "attack_swing_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod *1.15,
			kind = "sweep",
			range_mod = 1.2,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.25,
				end_time = 0.3,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.9,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.5, end_time = 1.2, action="action_one", sub_action = "default_right"},
				{ input="action_one", start_time = 1.2, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},

			},
			damage_window_start = 0.37,
			damage_window_end = 0.49,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			weapon_action_hand = "right",
			
			hit_mass_count = TANK_HIT_MASS_COUNT,
			
			additional_critical_strike_chance = 0.0,
			
			damage_profile = "light_blunt_tank_dual",

			baked_sweep = {
				{ 0.33666666666666667, 0.49268341064453125, 0.50508022308349609, 0.019431173801422119, -0.3810240626335144, -0.53435176610946655, 0.34831249713897705, -0.66930359601974487 },
				{ 0.36777777777777776, 0.39540863037109375, 0.57721948623657227, 0.012752830982208252, -0.29641193151473999, -0.58056014776229858, 0.27243527770042419, -0.70772093534469604 },
				{ 0.3988888888888889, 0.24529266357421875, 0.65589666366577148, -0.0079273581504821777, -0.1230495348572731, -0.62294244766235352, 0.11886893957853317, -0.76332932710647583 },
				{ 0.42999999999999999, -0.0068569183349609375, 0.71221542358398438, -0.056346476078033447, 0.20588494837284088, -0.5898888111114502, -0.18633556365966797, -0.75823593139648438 },
				{ 0.46111111111111108, -0.32750129699707031, 0.54839754104614258, -0.16830521821975708, -0.57523483037948608, 0.31354090571403503, 0.58482027053833008, 0.4783119261264801 },
				{ 0.49222222222222223, -0.41654682159423828, 0.38853216171264648, -0.26182299852371216, -0.66366446018218994, 0.12978851795196533, 0.68387657403945923, 0.27389270067214966 },
				{ 0.52333333333333332, -0.43499851226806641, 0.28367280960083008, -0.35316953063011169, -0.60875892639160156, 0.026772819459438324, 0.74879437685012817, 0.26077330112457275 },
			 },			
		},
		
		light_attack_down = {
			anim_event = "attack_swing_down",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod *1.15,
			kind = "sweep",
			range_mod = 1.2,
			width_mod = 30,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.25,
				end_time = 0.3,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.9,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, end_time = 1.0, action="action_one", sub_action = "default"},
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},

			},
			damage_window_start = 0.35,
			damage_window_end = 0.45,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			weapon_action_hand = "right",
			
			use_precision_sweep = true,
			
			additional_critical_strike_chance = 0.0,
			
			damage_profile = "light_blunt_smiter",

			baked_sweep = {
				{ 0.31666666666666665, -0.23073196411132813, 0.28692483901977539, 0.16343933343887329, -0.6650090217590332, 0.2825893759727478, -0.31443515419960022, -0.61565965414047241 },
				{ 0.34444444444444444, -0.21551227569580078, 0.29799842834472656, 0.17677819728851318, -0.7026667594909668, 0.22465533018112183, -0.24483148753643036, -0.62916368246078491 },
				{ 0.37222222222222223, -0.17770290374755859, 0.45689630508422852, 0.18194949626922607, -0.58103609085083008, 0.21810263395309448, -0.1575038880109787, -0.7681281566619873 },
				{ 0.40000000000000002, -0.0858612060546875, 0.66504430770874023, 0.10940158367156982, -0.17823755741119385, 0.19992311298847198, -0.087950132787227631, -0.95944094657897949 },
				{ 0.42777777777777776, 0.023102760314941406, 0.76287126541137695, -0.13127058744430542, 0.4326539933681488, 0.11554987728595734, 0.041989240795373917, -0.89313811063766479 },
				{ 0.45555555555555555, 0.36954116821289063, 0.35389328002929688, -0.80351454019546509, 0.84152758121490479, 0.18500065803527832, 0.11772825568914413, -0.49370652437210083 },
				{ 0.48333333333333334, 0.79059982299804688, 0.25870466232299805, -0.6461794376373291, 0.64746779203414917, 0.41005852818489075, 0.48333966732025146, -0.42310795187950134 },
			 },			
		},
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
			
		
		
		
			
		
		
			
		
			
		
			
		
		
		
		light_attack_left_diagonal = {
			anim_event = "attack_swing_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod *1.1,
			kind = "sweep",
			range_mod = 1.2,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.25,
				end_time = 0.2,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.75,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, end_time = 1.1, action="action_one", sub_action = "default"},
				{ input="action_one", start_time = 1.1, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},

			},
			damage_window_start = 0.30,
			damage_window_end = 0.40,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			weapon_action_hand = "left",
			
			hit_mass_count = TANK_HIT_MASS_COUNT,
			
			additional_critical_strike_chance = 0.0,
			
			damage_profile = "light_blunt_tank_dual_diag",

			baked_sweep = {
				{ 0.26666666666666666, 0.26074314117431641, 0.40701961517333984, 0.031665027141571045, -0.71311402320861816, -0.28544795513153076, 0.33157908916473389, -0.54776191711425781 },
				{ 0.29444444444444445, 0.17911052703857422, 0.54136037826538086, 0.0064957141876220703, -0.52679812908172607, -0.38747337460517883, 0.23789443075656891, -0.71816045045852661 },
				{ 0.32222222222222224, -0.061207771301269531, 0.73354482650756836, -0.12642496824264526, 0.090806327760219574, -0.45466688275337219, -0.03872467577457428, -0.88517379760742188 },
				{ 0.34999999999999998, -0.28833293914794922, 0.7065577507019043, -0.26912581920623779, 0.52251243591308594, -0.39100080728530884, -0.21608887612819672, -0.7262263298034668 },
				{ 0.37777777777777777, -0.45212554931640625, 0.50895023345947266, -0.39814606308937073, 0.70835757255554199, -0.39198592305183411, -0.2561168372631073, -0.52818626165390015 },
				{ 0.40555555555555556, -0.57764911651611328, 0.18810319900512695, -0.46436387300491333, 0.76151829957962036, -0.302379310131073, -0.33445411920547485, -0.4656146764755249 },
				{ 0.43333333333333335, -0.5703277587890625, 0.010406494140625, -0.50368589162826538, 0.76443183422088623, -0.2096608579158783, -0.38957467675209045, -0.46895402669906616 },
			},
		
		},
		
		light_attack_right_uppercut = {
			anim_event = "attack_swing_up",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod *1.1,
			kind = "sweep",
			range_mod = 1.2,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.25,
				end_time = 0.2,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.75,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.5, end_time = 1.1, action="action_one", sub_action = "default_left"},
				{ input="action_one", start_time = 1.1, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},

			},
			damage_window_start = 0.30,
			damage_window_end = 0.41,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			weapon_action_hand = "left",
			
			hit_mass_count = TANK_HIT_MASS_COUNT,
			
			additional_critical_strike_chance = 0.0,
			
			damage_profile = "light_blunt_tank_dual_upper",

			baked_sweep = {
				{ 0.26666666666666666, -0.33081340789794922, 0.57770609855651855, -0.28180515766143799, -0.14319734275341034, 0.82491052150726318, -0.0031086339149624109, -0.54681575298309326 },
				{ 0.2961111111111111, -0.30989742279052734, 0.62633204460144043, -0.2674676775932312, -0.1314697265625, 0.84835207462310791, 0.10143688321113586, -0.50271773338317871 },
				{ 0.32555555555555554, -0.25639533996582031, 0.68170595169067383, -0.22608017921447754, -0.078507140278816223, 0.83846020698547363, 0.19743022322654724, -0.5018390417098999 },
				{ 0.35499999999999998, -0.11140155792236328, 0.71830964088439941, -0.13786888122558594, 0.094309411942958832, 0.74033349752426147, 0.40895822644233704, -0.52513355016708374 },
				{ 0.38444444444444442, 0.18275833129882813, 0.62438726425170898, 0.020175397396087646, 0.2894614040851593, 0.52169257402420044, 0.72172462940216064, -0.35094526410102844 },
				{ 0.41388888888888886, 0.45080089569091797, 0.29636383056640625, 0.081708848476409912, 0.53021711111068726, 0.13583981990814209, 0.80413526296615601, -0.23191338777542114 },
				{ 0.4433333333333333, 0.50215339660644531, 0.024261713027954102, -0.10945528745651245, 0.47266903519630432, -0.54049766063690186, 0.4802544116973877, -0.50378763675689697 },
			 },			
		},
		
		light_attack_bopp = {
			anim_event = "attack_swing_stab",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod *1.4,
			kind = "sweep",
			range_mod = 1.05,
			width_mod = 30,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.25,
				end_time = 0.3,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.9,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.45, end_time = 1.35, action="action_one", sub_action = "default_down" },
				{ input="action_one_hold", start_time = 0.45, end_time = 1.35, action="action_one", sub_action = "default_down" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},

			},
			damage_window_start = 0.15,
			damage_window_end = 0.25,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			weapon_action_hand = "right",			
			
			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			
			damage_profile = "light_blunt_smiter_stab",

			baked_sweep = {
				{ 0.11666666666666667, 0.38030624389648438, -0.4722442626953125, 0.048414826393127441, 0.19110064208507538, 0.68688422441482544, 0.65312784910202026, -0.25513637065887451 },
				{ 0.14444444444444443, 0.40807151794433594, -0.43961310386657715, 0.016216397285461426, 0.20809993147850037, 0.67839288711547852, 0.63957011699676514, -0.29568150639533997 },
				{ 0.17222222222222222, 0.41220569610595703, -0.36382532119750977, 0.0019752979278564453, 0.21969567239284515, 0.66900593042373657, 0.6294548511505127, -0.3285597562789917 },
				{ 0.20000000000000001, 0.37469387054443359, -0.19627475738525391, -0.011227965354919434, 0.23000429570674896, 0.6687665581703186, 0.61183285713195801, -0.35427370667457581 },
				{ 0.22777777777777777, 0.28075599670410156, 0.13073396682739258, -0.022794723510742188, 0.24400974810123444, 0.6647036075592041, 0.60609567165374756, -0.36232081055641174 },
				{ 0.25555555555555554, 0.160614013671875, 0.45720124244689941, -0.014931678771972656, 0.2482590526342392, 0.64573991298675537, 0.62604939937591553, -0.35979098081588745 },
				{ 0.28333333333333333, 0.093100547790527344, 0.56353259086608887, -0.023715555667877197, 0.20893104374408722, 0.66621452569961548, 0.63291710615158081, -0.33454743027687073 },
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
			anim_time_scale = time_mod *1.2,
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
				{ input="action_one", start_time = 0.3, action="action_one", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_one_hold", start_time = 0.3, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window= 0.0},
				{ input="action_one_hold", start_time = 0.3, end_time = 0.8, action = "action_one", sub_action = "light_attack_bopp", doubleclick_window= 0.0, hold_required = {"action_two_hold","action_one_hold"} },
				{ input="action_two_hold", start_time = 0.3, action="action_two", sub_action = "default", send_buffer = true},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},

			},
			push_radius = push_radius,
			push_angle = 100,
			outer_push_angle = 180,
			dedicated_target_range = 2,
			damage_window_start = 0.05,
			damage_window_end = 0.2,
			hit_effect = "melee_hit_hammers_1h",
			
			
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			chain_condition_func = function(attacker_unit, input_extension)
				local status_extension = ScriptUnit.extension(attacker_unit, "status_system")

				return not status_extension:fatigued()
			end,
			
			damage_profile_inner = "medium_push",
			damage_profile_outer = "light_push",
			
			charge_value = "action_push",
			weapon_action_hand = "left",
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
				
				external_multiplier = 0.85,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.2, action="action_one", sub_action = "push", hold_required = {"action_two_hold"}, doubleclick_window = 0.0},
				{ input="action_one", start_time = 0.2, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window = 0.0},
				{ input="action_wield", start_time = 0.2, action="action_wield", sub_action = "default"},

			},
		},
	},



































































    action_inspect = ActionTemplates.action_inspect,
    action_wield = ActionTemplates.wield,
}

weapon_template.right_hand_unit = "units/weapons/player/wpn_empire_short_sword/wpn_empire_short_sword"
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.one_handed_melee_weapon.right
weapon_template.left_hand_unit = "units/weapons/player/wpn_empire_short_sword/wpn_empire_short_sword"
weapon_template.left_hand_attachment_node_linking = AttachmentNodeLinking.one_handed_melee_weapon.left
weapon_template.display_unit = "units/weapons/weapon_display/display_dual_hammers"
weapon_template.buff_type = "MELEE_1H"
weapon_template.weapon_type = "MACE_1H"
weapon_template.max_fatigue_points = 8
weapon_template.dodge_count = 3
weapon_template.block_angle = 90
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.5
weapon_template.outer_block_fatigue_point_multiplier = 2
weapon_template.sound_event_block_within_arc = "weapon_foley_blunt_1h_block_wood"
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.15 },
	change_dodge_speed = { external_optional_multiplier = 1.15 },
}


weapon_template.wield_anim = "to_dual_hammers"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/dual_hammers"

weapon_template.attack_meta_data = {
	tap_attack = {
		arc = 0,
	},
	hold_attack = {
		arc = 0,
	}
}
weapon_template.aim_assist_settings = {
	base_multiplier = 0,
	no_aim_input_multiplier = 0,
	max_range = 5,
	effective_max_range = 4,
	target_node = "j_neck",
	breed_scalars = {
		skaven_storm_vermin = 1,
		skaven_slave = 0.5,  
		skaven_clan_rat = 0.5,
	},
}

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	1,
		[DamageTypes.CLEAVE] = 			5,
		[DamageTypes.SPEED] = 			5,
		[DamageTypes.STAGGER] = 		3,
		[DamageTypes.DAMAGE] = 			2,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	3,
		[DamageTypes.CLEAVE] = 			4,
		[DamageTypes.SPEED] = 			3,
		[DamageTypes.STAGGER] = 		3,
		[DamageTypes.DAMAGE] = 			5,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_crowd_control",
	"weapon_keyword_fast_attacks",
	"weapon_keyword_wide_sweeps",
}

weapon_template.tooltip_compare = {
	light = {
		action_name = "action_one",
		sub_action_name = "light_attack_left",
	},
	heavy = {
		action_name = "action_one",
		sub_action_name = "heavy_attack_2",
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






weapon_template.wwise_dep_left_hand = { "wwise/one_handed_hammers" }
weapon_template.wwise_dep_right_hand = { "wwise/one_handed_hammers" }





return { ["dual_wield_hammers_template"] = weapon_template }
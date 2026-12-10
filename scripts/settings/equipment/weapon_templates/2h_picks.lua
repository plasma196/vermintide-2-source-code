


local push_radius = 2.5
local extra_range_add = 1.1
local time_mod = 0.9

local weapon_template = {}
weapon_template.actions = {
	action_one = {
		default = {
			uninterruptible = true, 
			anim_event = "attack_swing_charge_left_down",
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
				end_time = 0.5,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.6,
				
				external_multiplier = 0.6,
				end_time = 0.7,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 1.0,
				

				external_multiplier = 1.4, 
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.4, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.4, end_time =  0.9, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_one_release", start_time = 0.9, action="action_one", sub_action = "heavy_attack_left_charged"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},

				{ input="action_one_hold", start_time = 0.75, end_time = 2.6, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 1.8, action="action_one", sub_action = "heavy_attack_left_charged"},
			},
		},
		default_left = {
			uninterruptible = true, 
			anim_event = "attack_swing_charge_right_down",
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
				end_time = 0.5,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.5,
				
				external_multiplier = 0.6,
				end_time = 0.7,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 1.0,
				
				external_multiplier = 1.5,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.4, action="action_one", sub_action = "light_attack_right"},
				{ input="action_one_release", start_time = 0.4, end_time = 0.9, action="action_one", sub_action = "heavy_attack_right"},
				{ input="action_one_release", start_time = 0.9, action="action_one", sub_action = "heavy_attack_right_charged"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.75, end_time = 2.25, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 1.8, action="action_one", sub_action = "heavy_attack_right_charged"},
			},
		},
		default_right = {
			uninterruptible = true, 
			anim_event = "attack_swing_charge_left_down_pose",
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
				end_time = 0.5,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.5,
				
				external_multiplier = 0.6,
				end_time = 0.7,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 1.0,
				
				external_multiplier = 1.5,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.4, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.4, end_time = 0.9, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_one_release", start_time = 0.9, action="action_one", sub_action = "heavy_attack_left_charged"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.75, end_time = 2.25, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 1.8, action="action_one", sub_action = "heavy_attack_left_charged"},
			},
		},
		
		default_left_sweep = {
			uninterruptible = true,
			anim_event = "attack_swing_charge_left_down_pose",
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
				
				external_multiplier = 0.6,
				end_time = 0.3,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.6,
				end_time = 0.7,
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.45, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.45, end_time = 1.1, action="action_one", sub_action = "heavy_attack_left_sweep"},
				{ input="action_one_release", start_time = 1.1, action="action_one", sub_action = "heavy_attack_left_charged"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.75, end_time = 2.25, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 1.8, action="action_one", sub_action = "heavy_attack_left_charged"},
			},
		},
		
		
		light_attack_right = {
			uninterruptible = true,
			anim_event = "attack_swing_right_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			anim_time_scale = time_mod * 0.95,
			kind = "sweep",
			range_mod = extra_range_add * 1.4,
			buff_data =
			{









				
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.2,
				
				external_multiplier = 1.2,
				end_time = 0.4,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.4,
				
				external_multiplier = 0.8,
				end_time = 0.5,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.5,
				
				external_multiplier = 0.6,
				end_time = 1,
				},
				
			},
			allowed_chain_actions = {


				{ input="action_one", start_time = 0.75, action="action_one", sub_action = "default_left_sweep", release_required = "action_one_hold"}, 
				{ input="action_one_hold", start_time = 0.75, action="action_one", sub_action = "default_left_sweep", release_required = "action_one_hold"}, 
				{ input="action_two_hold", start_time = 0.6, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.3,
			damage_window_end = 0.5,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
				
			hit_effect = "melee_hit_hammers_2h",


			additional_critical_strike_chance = 0.1, 

			use_precision_sweep = false,
			

			damage_profile = "pickaxe_medium_tank_diag", 

			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			baked_sweep = {
				{ 0.26666666666666666, -0.21923255920410156, 0.37432646751403809, -0.19371604919433594, -0.44178745150566101, 0.33795738220214844, -0.35762766003608704, -0.75014078617095947 },
				{ 0.31111111111111112, -0.16449642181396484, 0.45460748672485352, -0.14265692234039307, -0.44723206758499146, 0.34435421228408813, -0.28949406743049622, -0.7730439305305481 },
				{ 0.35555555555555557, 0.041920661926269531, 0.5181114673614502, -0.16515755653381348, -0.27025061845779419, 0.46275833249092102, -0.14605851471424103, -0.83155655860900879 },
				{ 0.40000000000000002, 0.22762775421142578, 0.47535800933837891, -0.21295785903930664, 0.014786711893975735, 0.51445466279983521, 0.025166140869259834, -0.85702067613601685 },
				{ 0.44444444444444442, 0.28041744232177734, 0.29813480377197266, -0.24711406230926514, 0.35955962538719177, 0.46046516299247742, 0.21436968445777893, -0.78277349472045898 },
				{ 0.48888888888888893, 0.32744312286376953, 0.014079093933105469, -0.32995092868804932, 0.72410112619400024, 0.20285665988922119, 0.45833417773246765, -0.47376853227615356 },
				{ 0.53333333333333333, 0.33909988403320313, -0.13434338569641113, -0.37374782562255859, 0.80367988348007202, 0.12081733345985413, 0.52930909395217896, -0.24358531832695007 },
			 },
			
		},
		
		light_attack_left = {
			uninterruptible = true,
			anim_event = "attack_swing_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			anim_time_scale = time_mod * 0.95,
			kind = "sweep",
			range_mod = extra_range_add * 1.4,
			buff_data =
			{









				
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.2,
				
				external_multiplier = 1.2,
				end_time = 0.4,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.4,
				
				external_multiplier = 0.8,
				end_time = 0.5,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.5,
				
				external_multiplier = 0.6,
				end_time = 1,
				},
				
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.75, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.75, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_two_hold", start_time = 0.6, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			damage_window_start = 0.3,
			damage_window_end = 0.5,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",
			
			
			impact_sound_event = "blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_2h",
			charge_value = "light_attack",


			additional_critical_strike_chance = 0.1, 
			critical_strike = {
			},

			use_precision_sweep = false,
			

			damage_profile = "pickaxe_medium_tank_diag", 

			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			baked_sweep = {
				{ 0.26666666666666666, 0.35898685455322266, 0.61145734786987305, -0.0085921287536621094, -0.57972782850265503, -0.33736714720726013, 0.30817422270774841, -0.67463147640228271 },
				{ 0.31111111111111112, 0.18803691864013672, 0.70107102394104004, -0.1019740104675293, -0.45234900712966919, -0.39028310775756836, 0.23490452766418457, -0.76673293113708496 },
				{ 0.35555555555555557, -0.07299041748046875, 0.63037490844726563, -0.30383920669555664, -0.053056072443723679, -0.41683697700500488, 0.069321967661380768, -0.90477979183197021 },
				{ 0.40000000000000002, -0.030704498291015625, 0.20516467094421387, -0.22923934459686279, 0.73637115955352783, -0.13598422706127167, -0.497658371925354, -0.4377235472202301 },
				{ 0.44444444444444442, -0.087117195129394531, 0.16465520858764648, -0.24212849140167236, 0.78900986909866333, -0.06509021669626236, -0.54734611511230469, -0.27136498689651489 },
				{ 0.48888888888888893, -0.13386631011962891, 0.038577795028686523, -0.26799392700195313, 0.79351741075515747, -0.072388708591461182, -0.53979045152664185, -0.27150744199752808 },
				{ 0.53333333333333333, -0.099706649780273438, 0.068842411041259766, -0.2585296630859375, 0.81795197725296021, -0.032737512141466141, -0.56447190046310425, -0.10608638823032379 },
			 },
			
		},
		
		heavy_attack_left_charged = {
			uninterruptible = true,
			anim_event = "attack_swing_down_left_axe",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.5,
			anim_time_scale = time_mod * 1,
			kind = "sweep",
			range_mod = 1.35,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.4,
				end_time = 0.2,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.2,
				
				external_multiplier = 1.4,
				end_time = 0.35,
				},
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.35,
				
				external_multiplier = 0.4,
				end_time = 0.8,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.75, end_time = 1.8, action="action_one", sub_action = "default_left" },
				{ input="action_one_hold", start_time = 1.0, end_time = 1.8, action="action_one", sub_action = "default_left" },
				{ input="action_one", start_time = 1.5, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.75, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.75, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.30,
			damage_window_end = 0.45,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "attack_hit_alt_effect",
			hit_shield_stop_anim = "attack_hit_shield",
			
			
			impact_sound_event = "pick_axe_heavy_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_effect = "melee_hit_axes_2h",
			charge_value = "heavy_attack",


			additional_critical_strike_chance = 0.0,
			use_precision_sweep = true,
			

			damage_profile = "pickaxe_heavy_smiter_vertical_charged", 
			ignore_armour_hit = true, 


			baked_sweep = {
				{ 0.26666666666666666, 0.20303821563720703, 0.5599367618560791, 0.11351382732391357, -0.68276184797286987, -0.14973545074462891, 0.17384018003940582, -0.69368231296539307 },
				{ 0.30277777777777776, 0.18014717102050781, 0.6037132740020752, 0.05536353588104248, -0.63583052158355713, -0.1180415078997612, 0.15899978578090668, -0.74599254131317139 },
				{ 0.33888888888888891, 0.12834739685058594, 0.70885825157165527, -0.069868922233581543, -0.52817893028259277, -0.096388593316078186, 0.14311297237873077, -0.83141744136810303 },
				{ 0.375, 0.018903732299804688, 0.66768860816955566, -0.34325134754180908, -0.17833150923252106, -0.09766031801700592, 0.080962091684341431, -0.97575896978378296 },
				{ 0.41111111111111109, -0.047519683837890625, 0.33346128463745117, -0.41596329212188721, 0.46187031269073486, -0.095349319279193878, -0.057822231203317642, -0.87990963459014893 },
				{ 0.44722222222222224, -0.058797836303710938, 0.2349095344543457, -0.30024349689483643, 0.78550058603286743, -0.088826633989810944, -0.13163235783576965, -0.59814023971557617 },
				{ 0.48333333333333334, -0.15559673309326172, 0.07162165641784668, -0.28233671188354492, 0.94140207767486572, -0.066910453140735626, -0.18283326923847198, -0.27542179822921753 },
			 },
			
		},
		
		heavy_attack_left = {
			anim_event = "attack_swing_down_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.5,
			anim_time_scale = time_mod * 1,
			kind = "sweep",
			range_mod = 1.35,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.4,
				end_time = 0.2,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.2,
				
				external_multiplier = 1.4,
				end_time = 0.35,
				},
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.35,
				
				external_multiplier = 0.4,
				end_time = 0.8,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.75, end_time = 1.8, action="action_one", sub_action = "default_left" },
				{ input="action_one_hold", start_time = 0.75, end_time = 1.8, action="action_one", sub_action = "default_left" },
				{ input="action_one", start_time = 1.5, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.75, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.75, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.30,
			damage_window_end = 0.45,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "attack_hit_alt_effect",
			hit_shield_stop_anim = "attack_hit_shield",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_effect = "melee_hit_axes_2h",

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			charge_value = "heavy_attack",
			

			damage_profile = "pickaxe_heavy_smiter_vertical", 


			baked_sweep = {
				{ 0.26666666666666666, 0.20205593109130859, 0.56047749519348145, 0.11166036128997803, -0.68123722076416016, -0.14822328090667725, 0.17295196652412415, -0.69572502374649048 },
				{ 0.30277777777777776, 0.18012237548828125, 0.60379266738891602, 0.055290937423706055, -0.63577038049697876, -0.11801514029502869, 0.15899193286895752, -0.74604964256286621 },
				{ 0.33888888888888891, 0.12152290344238281, 0.71675634384155273, -0.085937976837158203, -0.51265394687652588, -0.094761922955513, 0.14014521241188049, -0.84176331758499146 },
				{ 0.375, 0.0069913864135742188, 0.64240312576293945, -0.36951452493667603, -0.12535668909549713, -0.099385924637317657, 0.07028459757566452, -0.98461580276489258 },
				{ 0.41111111111111109, -0.047468185424804688, 0.33206677436828613, -0.4149315357208252, 0.46572244167327881, -0.095200978219509125, -0.058525793254375458, -0.87784630060195923 },
				{ 0.44722222222222224, -0.058017730712890625, 0.23655486106872559, -0.30116569995880127, 0.78278374671936035, -0.089003294706344604, -0.13090421259403229, -0.60182404518127441 },
				{ 0.48333333333333334, -0.15684032440185547, 0.069822549819946289, -0.28268158435821533, 0.94243252277374268, -0.066443562507629395, -0.1831362247467041, -0.27178558707237244 },
			 },
		},
		
		heavy_attack_right_charged = {
			uninterruptible = true,
			anim_event = "attack_swing_down_right_axe",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.5,
			anim_time_scale = time_mod * 1,
			kind = "sweep",
			range_mod = 1.35,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.4,
				end_time = 0.2,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.2,
				
				external_multiplier = 1.4,
				end_time = 0.35,
				},
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.5,
				
				external_multiplier = 0.4,
				end_time = 0.8,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.75, end_time = 1.8, action="action_one", sub_action = "default_right" },
				{ input="action_one_hold", start_time = 0.75, end_time = 1.8, action="action_one", sub_action = "default_right" },
				{ input="action_one", start_time = 1.5, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.75, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.75, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.35,
			damage_window_end = 0.53,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "attack_hit_alt_effect",
			hit_shield_stop_anim = "attack_hit_shield",
			
			
			impact_sound_event = "pick_axe_heavy_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_effect = "melee_hit_axes_2h",
			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			charge_value = "heavy_attack",
			

			damage_profile = "pickaxe_heavy_smiter_vertical_charged", 
			ignore_armour_hit = true, 


			baked_sweep = {
				{ 0.31666666666666665, -0.1702117919921875, 0.42560696601867676, 0.11266803741455078, -0.6472744345664978, -0.034282363951206207, 0.075933627784252167, -0.75769037008285522 },
				{ 0.35777777777777775, -0.083102226257324219, 0.52643394470214844, 0.04398190975189209, -0.56398701667785645, 0.17332607507705688, -0.03584158793091774, -0.80659294128417969 },
				{ 0.3988888888888889, 0.02324676513671875, 0.59505033493041992, -0.063140869140625, -0.40584611892700195, 0.31625112891197205, -0.093393228948116302, -0.85238015651702881 },
				{ 0.44, 0.12738800048828125, 0.52040433883666992, -0.25911259651184082, -0.091058246791362762, 0.29160380363464355, 0.032910522073507309, -0.95162630081176758 },
				{ 0.48111111111111116, 0.079131126403808594, 0.10782837867736816, -0.25886166095733643, 0.80010044574737549, 0.10355043411254883, 0.22260075807571411, -0.54732578992843628 },
				{ 0.52222222222222225, 0.15398120880126953, -0.071140527725219727, -0.3809894323348999, 0.90483945608139038, 0.04092726856470108, 0.22243015468120575, -0.36071518063545227 },
				{ 0.56333333333333335, 0.22562599182128906, -0.22006869316101074, -0.51169991493225098, 0.8889155387878418, 0.01794762909412384, 0.17759065330028534, -0.42186334729194641 },
			 },
			
		},
		
		heavy_attack_right = {
			anim_event = "attack_swing_down_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.5,
			anim_time_scale = time_mod * 1,
			kind = "sweep",
			range_mod = 1.35,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.4,
				end_time = 0.2,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.2,
				
				external_multiplier = 1.4,
				end_time = 0.35,
				},
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.5,
				
				external_multiplier = 0.4,
				end_time = 0.8,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.75, end_time = 1.8, action="action_one", sub_action = "default_right" },
				{ input="action_one_hold", start_time = 0.75, end_time = 1.8, action="action_one", sub_action = "default_right" },
				{ input="action_one", start_time = 1.5, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.75, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.75, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.35,
			damage_window_end = 0.53,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "attack_hit_alt_effect",
			hit_shield_stop_anim = "attack_hit_shield",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_effect = "melee_hit_axes_2h",

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			charge_value = "heavy_attack",
			

			damage_profile = "pickaxe_heavy_smiter_vertical", 


			baked_sweep = {
				{ 0.31666666666666665, -0.16615867614746094, 0.43129348754882813, 0.109275221824646, -0.64341175556182861, -0.022541884332895279, 0.06862226128578186, -0.76210510730743408 },
				{ 0.35777777777777775, -0.089029312133789063, 0.5208592414855957, 0.048597216606140137, -0.57021015882492065, 0.16220270097255707, -0.030254552140831947, -0.80475795269012451 },
				{ 0.3988888888888889, 0.015761375427246094, 0.59295749664306641, -0.053558588027954102, -0.41909021139144897, 0.31132486462593079, -0.093586653470993042, -0.84775102138519287 },
				{ 0.44, 0.12693595886230469, 0.52290940284729004, -0.25700283050537109, -0.096810445189476013, 0.29247069358825684, 0.031524874269962311, -0.95083904266357422 },
				{ 0.48111111111111116, 0.080290794372558594, 0.12511634826660156, -0.26328492164611816, 0.76996392011642456, 0.11260958760976791, 0.20686089992523193, -0.5930289626121521 },
				{ 0.52222222222222225, 0.14482975006103516, -0.05430293083190918, -0.36540812253952026, 0.90544813871383667, 0.043599352240562439, 0.22801563143730164, -0.35534718632698059 },
				{ 0.56333333333333335, 0.22480201721191406, -0.21793770790100098, -0.50988936424255371, 0.88886761665344238, 0.018464749678969383, 0.17830304801464081, -0.42164140939712524 },
			 },
		},
		
		
		heavy_attack_left_sweep = {
			uninterruptible = true,
			anim_event = "attack_swing_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.5,
			anim_time_scale = time_mod * 1.2,
			kind = "sweep",
			range_mod = extra_range_add * 1.3,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.2,
				end_time = 0.3,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.8,
				end_time = 0.5,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.5,
				
				external_multiplier = 0.6,
				end_time = 1,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.75, end_time = 1.8, action="action_one", sub_action = "default_left", release_required = "action_two_hold"  },
				{ input="action_one_hold", start_time = 0.75, end_time = 1.8, action="action_one", sub_action = "default_left", release_required = "action_two_hold"  },
				{ input="action_one", start_time = 1.5, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.65, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.65, action="action_wield", sub_action = "default"},
			},
			
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			damage_window_start = 0.33,
			damage_window_end = 0.50,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",
			
			
			impact_sound_event = "axe_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_axes_2h",

			additional_critical_strike_chance = 0.1,

			hit_mass_count = TANK_HIT_MASS_COUNT,
			
			use_precision_sweep = false,
			slide_armour_hit = true,
			
			damage_profile = "pickaxe_heavy_linesman_horizontal",


			baked_sweep = {
				{ 0.29666666666666669, 0.20238113403320313, 0.62238121032714844, -0.18375670909881592, -0.33266404271125793, -0.63646018505096436, 0.26370996236801147, -0.64397990703582764 },
				{ 0.33611111111111114, -0.010900497436523438, 0.57354855537414551, -0.17968058586120605, -0.1529889702796936, -0.68317580223083496, 0.084304682910442352, -0.70905429124832153 },
				{ 0.37555555555555559, -0.12724399566650391, 0.29529762268066406, -0.16421043872833252, 0.22720196843147278, -0.63475769758224487, -0.34948575496673584, -0.65063178539276123 },
				{ 0.41500000000000004, -0.034844398498535156, 0.13646721839904785, -0.15845990180969238, -0.58329129219055176, 0.28090828657150269, 0.70805299282073975, 0.2819979190826416 },
				{ 0.45444444444444443, -0.075557708740234375, 0.10351800918579102, -0.16368401050567627, -0.60836881399154663, 0.19595175981521606, 0.72728389501571655, 0.25009703636169434 },
				{ 0.49388888888888893, -0.11349105834960938, 0.059519290924072266, -0.17954337596893311, -0.62034499645233154, 0.16500848531723022, 0.72610920667648315, 0.24639354646205902 },
				{ 0.53333333333333333, -0.098944664001464844, 0.080315828323364258, -0.2095111608505249, -0.63525056838989258, 0.13616043329238892, 0.74542582035064697, 0.14918938279151917 },
			 },
			
		},
		
		
		light_attack_bopp = {
			anim_event = "attack_swing_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.5,
			anim_time_scale = time_mod * 1.4,
			kind = "sweep",
			range_mod = extra_range_add * 1.3,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.4,
				end_time = 0.2,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.2,
				
				external_multiplier = 1.4,
				end_time = 0.35,
				},
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.5,
				
				external_multiplier = 0.4,
				end_time = 0.8,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.75, end_time = 1.8, action="action_one", sub_action = "default_left", release_required = "action_two_hold"  },
				{ input="action_one_hold", start_time = 0.75, end_time = 1.8, action="action_one", sub_action = "default_left", release_required = "action_two_hold"  },
				{ input="action_one", start_time = 1.5, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.65, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.65, action="action_wield", sub_action = "default"},
			},
			
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			damage_window_start = 0.33,
			damage_window_end = 0.50,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "attack_hit_alt_effect",
			
			
			impact_sound_event = "axe_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_axes_2h",

			
			

			damage_profile = "pickaxe_medium_smiter_horizontal", 


			baked_sweep = {
				{ 0.29666666666666669, 0.20238113403320313, 0.62238121032714844, -0.18375670909881592, -0.33266404271125793, -0.63646018505096436, 0.26370996236801147, -0.64397990703582764 },
				{ 0.33611111111111114, -0.010900497436523438, 0.57354855537414551, -0.17968058586120605, -0.1529889702796936, -0.68317580223083496, 0.084304682910442352, -0.70905429124832153 },
				{ 0.37555555555555559, -0.12724399566650391, 0.29529762268066406, -0.16421043872833252, 0.22720196843147278, -0.63475769758224487, -0.34948575496673584, -0.65063178539276123 },
				{ 0.41500000000000004, -0.034844398498535156, 0.13646721839904785, -0.15845990180969238, -0.58329129219055176, 0.28090828657150269, 0.70805299282073975, 0.2819979190826416 },
				{ 0.45444444444444443, -0.075557708740234375, 0.10351800918579102, -0.16368401050567627, -0.60836881399154663, 0.19595175981521606, 0.72728389501571655, 0.25009703636169434 },
				{ 0.49388888888888893, -0.11349105834960938, 0.059519290924072266, -0.17954337596893311, -0.62034499645233154, 0.16500848531723022, 0.72610920667648315, 0.24639354646205902 },
				{ 0.53333333333333333, -0.098944664001464844, 0.080315828323364258, -0.2095111608505249, -0.63525056838989258, 0.13616043329238892, 0.74542582035064697, 0.14918938279151917 },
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
				
				external_multiplier = 0.6,
				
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
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.two_handed_melee_weapon
weapon_template.display_unit = "units/weapons/weapon_display/display_2h_picks"
weapon_template.wield_anim = "to_2h_picks"  
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/2h_picks"
weapon_template.buff_type = "MELEE_2H"
weapon_template.weapon_type = "PICK_2H"
weapon_template.max_fatigue_points = 6
weapon_template.dodge_count = 2
weapon_template.block_angle = 90
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.5
weapon_template.outer_block_fatigue_point_multiplier = 2
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.0 },
	change_dodge_speed = { external_optional_multiplier = 1.0 },
}


weapon_template.attack_meta_data = {
	tap_attack = {
		arc = 2,
	},
	hold_attack = {
		arc = 0,
	}
}

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	2,
		[DamageTypes.CLEAVE] = 			6,
		[DamageTypes.SPEED] = 			2,
		[DamageTypes.STAGGER] = 		3,
		[DamageTypes.DAMAGE] = 			2,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	7,
		[DamageTypes.CLEAVE] = 			0,
		[DamageTypes.SPEED] = 			0,
		[DamageTypes.STAGGER] = 		6,
		[DamageTypes.DAMAGE] = 			7,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_wide_sweeps",
	"weapon_keyword_crowd_control",
	"weapon_keyword_heavy_charge",
}

weapon_template.tooltip_compare = {
	light = {
		action_name = "action_one",
		sub_action_name = "light_attack_left",
	},
	heavy = {
		action_name = "action_one",
		sub_action_name = "heavy_attack_left",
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


weapon_template.wwise_dep_right_hand = { "wwise/two_handed_axes" }





return { ["two_handed_picks_template_1"] = table.clone(weapon_template) }
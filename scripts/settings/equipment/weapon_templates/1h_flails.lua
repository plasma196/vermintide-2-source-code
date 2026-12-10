


local push_radius = 2
local time_mod = 1.0

local weapon_template = {}
weapon_template.actions = {
	action_one = {
		default = {
			anim_event = "attack_swing_charge",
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
				
				external_multiplier = 0.75,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ auto_chain=true, start_time = 0.5, action="action_one", sub_action = "default_charge", send_buffer = true},
			},
			stop_action_on_leave_for_bot = true, 
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_charge = {
			uninterruptible = true,
			anim_event = "attack_swing_charge",
			looping_anim = true,
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "melee_start",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.8,
				end_time = 0.2,
				},
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.2,
				
				external_multiplier = 1.05,
				end_time = 0.3,
				},
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.75,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.3, end_time = 0.5, action="action_one", sub_action = "heavy_attack"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, action="action_one", sub_action = "default_charge", send_buffer = true},
				{ auto_chain=true, start_time = 0.5, action="action_one", sub_action = "heavy_attack"},
			},
			stop_action_on_leave_for_bot = true, 
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_charge_2 = {
			uninterruptible = true,
			anim_event = "attack_swing_charge",
			looping_anim = true,
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "melee_start",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.8,
				end_time = 0.2,
				},
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.2,
				
				external_multiplier = 1.05,
				end_time = 0.3,
				},
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.75,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0, end_time = 0.5, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, action="action_one", sub_action = "default_charge_2", send_buffer = true},
				{ auto_chain=true, start_time = 0.5, action="action_one", sub_action = "heavy_attack_left"},
			},
			stop_action_on_leave_for_bot = true, 
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_right = {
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
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_last"},
				
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				
				{ auto_chain=true, start_time = 0.5, action="action_one", sub_action = "default_charge", send_buffer = true},
			},
			stop_action_on_leave_for_bot = true, 
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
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
				
				external_multiplier = 0.75,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right"},
				
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				
				{ auto_chain=true, start_time = 0.8, action="action_one", sub_action = "default_charge_2", send_buffer = true},
			},
			stop_action_on_leave_for_bot = true, 
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_last = {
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
				
				external_multiplier = 0.75,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_down"},
				
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				
				{ auto_chain=true, start_time = 0.5, action="action_one", sub_action = "default_charge", send_buffer = true},
			},
			stop_action_on_leave_for_bot = true, 
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		
		heavy_attack = {
			uninterruptible = true,
			anim_event = "attack_swing_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.20,
			anim_time_scale = time_mod * 1.2,
			range_mod = 1.4,
			width_mod = 25,
			sweep_z_offset = 0.35,
			weapon_up_offset_mod = 0.15,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.3,
				end_time = 0.3,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.65,
				end_time = 0.4,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, action="action_one", sub_action = "default_left", release_required = "action_one" },
				{ input="action_one_hold", start_time = 0.6, action="action_one", sub_action = "default_left" },
				
				{ input="action_two_hold", start_time = 0.6, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.6, action="action_wield", sub_action = "default"},
				
				

			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			additional_critical_strike_chance = 0.0,
			critical_strike = {
			},
			damage_window_start = 0.37,
			damage_window_end = 0.53,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "flail_hit",
			

			no_damage_impact_sound_event = "flail_hit_armour",
			
			
			hit_mass_count = TANK_HIT_MASS_COUNT,
			
			hit_effect = "melee_hit_hammers_1h",

			use_precision_sweep = false,
			ignore_armour_hit = true,
			
			damage_profile = "medium_blunt_tank_spiked",
			
			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.6, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			baked_sweep = {
				{ 0.33666666666666667, 0.54488253593444824, 0.33803558349609375, -0.032949328422546387, -0.69389617443084717, -0.36114352941513062, 0.31722119450569153, -0.53614771366119385 },
				{ 0.37444444444444447, 0.46663925051689148, 0.49092435836791992, -0.047926068305969238, -0.52733302116394043, -0.60788381099700928, 0.30507704615592957, -0.50924003124237061 },
				{ 0.41222222222222221, 0.29302343726158142, 0.66880702972412109, -0.057829141616821289, -0.056591976433992386, -0.71575522422790527, 0.023839918896555901, -0.69564610719680786 },
				{ 0.45000000000000001, -0.028750915080308914, 0.68144321441650391, -0.13091665506362915, 0.51971340179443359, -0.34741279482841492, -0.45098155736923218, -0.6370384693145752 },
				{ 0.48777777777777775, -0.33697196841239929, 0.5117487907409668, -0.24428683519363403, -0.63354671001434326, 0.15941084921360016, 0.64630323648452759, 0.39433357119560242 },
				{ 0.52555555555555555, -0.43147817254066467, 0.33822774887084961, -0.32509434223175049, -0.6527140736579895, 0.093746542930603027, 0.70865935087203979, 0.25095397233963013 },
				{ 0.56333333333333335, -0.4219605028629303, 0.26160430908203125, -0.37170153856277466, -0.52717101573944092, -0.035333052277565002, 0.7927289605140686, 0.30401164293289185 },
			 },			
		},
		
		heavy_attack_left = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.20,
			anim_time_scale = time_mod * 1.2,
			range_mod = 1.4,
			width_mod = 25,
			sweep_z_offset = 0.35,
			weapon_up_offset_mod = 0.15,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.3,
				end_time = 0.3,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.65,
				end_time = 0.4,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, action="action_one", sub_action = "default", release_required = "action_one" },
				{ input="action_one_hold", start_time = 0.6, action="action_one", sub_action = "default" },
				
				{ input="action_two_hold", start_time = 0.6, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.6, action="action_wield", sub_action = "default"},
				
				

			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			additional_critical_strike_chance = 0.0,
			critical_strike = {
			},
			damage_window_start = 0.37,
			damage_window_end = 0.53,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "flail_hit",
			

			no_damage_impact_sound_event = "flail_hit_armour",
			
			
			hit_mass_count = TANK_HIT_MASS_COUNT,
			
			hit_effect = "melee_hit_hammers_1h",

			use_precision_sweep = false,
			ignore_armour_hit = true,
			
			damage_profile = "medium_blunt_tank_spiked",
			
			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.6, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			baked_sweep = {
				{ 0.33666666666666667, 0.59627389907836914, 0.34659910202026367, -0.19936192035675049, 0.49185627698898315, 0.68047565221786499, -0.29082667827606201, 0.458748459815979 },
				{ 0.37444444444444447, 0.48569950461387634, 0.50625896453857422, -0.19914186000823975, 0.35842359066009521, 0.79964494705200195, -0.24375183880329132, 0.41555455327033997 },
				{ 0.41222222222222221, 0.30381366610527039, 0.65074729919433594, -0.14437943696975708, -0.059911888092756271, -0.79810875654220581, -0.061860475689172745, -0.59632730484008789 },
				{ 0.45000000000000001, -0.015449302271008492, 0.67371225357055664, -0.085947871208190918, 0.43798390030860901, -0.48175019025802612, -0.54543101787567139, -0.52781808376312256 },
				{ 0.48777777777777775, -0.30898454785346985, 0.52476739883422852, -0.075674772262573242, -0.56378114223480225, 0.30327564477920532, 0.70260590314865112, 0.31067627668380737 },
				{ 0.52555555555555555, -0.41523638367652893, 0.34629535675048828, -0.16112017631530762, -0.58124655485153198, 0.21792793273925781, 0.76200377941131592, 0.1844182014465332 },
				{ 0.56333333333333335, -0.4054780900478363, 0.25869417190551758, -0.26827126741409302, -0.46276885271072388, 0.018689902499318123, 0.84814876317977905, 0.2571757435798645 },
			 },
			
		},
		
		light_attack_left = {
			uninterruptible = true,
			anim_event = "attack_swing_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod * 1.0,
			range_mod = 1.25,
			width_mod = 25,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.75,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, end_time = 1.25, action="action_one", sub_action = "default_left" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.25, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.65, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},

			},
			damage_window_start = 0.4,
			damage_window_end = 0.48,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "flail_hit",
			no_damage_impact_sound_event = "flail_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			
			use_precision_sweep = false,
			ignore_armour_hit = false,

			hit_mass_count = TANK_HIT_MASS_COUNT,
			
			damage_profile = "light_blunt_tank_spiked",

			baked_sweep = {
				{ 0.3666666666666667, 0.39287847280502319, 0.46308088302612305, 0.047563940286636353, -0.33984002470970154, -0.28101769089698792, 0.33917152881622314, -0.8309636116027832 },
				{ 0.39111111111111113, 0.27743130922317505, 0.64139795303344727, 0.012445837259292603, -0.18290624022483826, -0.34830662608146667, 0.18298211693763733, -0.90096914768218994 },
				{ 0.41555555555555557, 0.17802059650421143, 0.68968868255615234, -0.034230798482894897, 0.060467027127742767, -0.41609665751457214, -0.080679796636104584, -0.90371352434158325 },
				{ 0.44, 0.044152379035949707, 0.70711803436279297, -0.11056491732597351, 0.40981593728065491, -0.37478041648864746, -0.28878572583198547, -0.77986752986907959 },
				{ 0.46444444444444444, -0.17591607570648193, 0.65773296356201172, -0.20119044184684753, 0.58478498458862305, -0.25191769003868103, -0.37023568153381348, -0.6763797402381897 },
				{ 0.48888888888888887, -0.35374361276626587, 0.5287785530090332, -0.32438179850578308, 0.72722929716110229, -0.15409086644649506, -0.38117769360542297, -0.54963356256484985 },
				{ 0.51333333333333331, -0.4336274266242981, 0.38819265365600586, -0.38132926821708679, 0.78251099586486816, -0.10096237063407898, -0.44182896614074707, -0.42693129181861877 },
			 },			
		},
		
		light_attack_right = {
			uninterruptible = true,
			anim_event = "attack_swing_right_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod * 1.0,
			range_mod = 1.25,
			width_mod = 25,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.75,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, end_time = 1.25, action="action_one", sub_action = "default_right" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.25, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.65, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},

			},
			damage_window_start = 0.44,
			damage_window_end = 0.54,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "flail_hit",
			no_damage_impact_sound_event = "flail_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			
			use_precision_sweep = false,
			ignore_armour_hit = false,
			
			hit_mass_count = TANK_HIT_MASS_COUNT,
			
			damage_profile = "light_blunt_tank_spiked",

			baked_sweep = {
				{ 0.40666666666666668, -0.10550636053085327, 0.52172040939331055, -0.00014659762382507324, -0.49015700817108154, 0.3300308883190155, -0.088105402886867523, -0.80191218852996826 },
				{ 0.43444444444444447, 0.015249192714691162, 0.59316062927246094, -0.079312771558761597, -0.18551912903785706, 0.41045013070106506, 0.13024945557117462, -0.88326013088226318 },
				{ 0.46222222222222226, 0.18831795454025269, 0.63896894454956055, -0.17458233237266541, 0.21699000895023346, 0.44533303380012512, 0.3258323073387146, -0.80524975061416626 },
				{ 0.48999999999999999, 0.39208239316940308, 0.67927932739257813, -0.29330465197563171, 0.48187297582626343, 0.45016497373580933, 0.42281082272529602, -0.62159562110900879 },
				{ 0.51777777777777778, 0.71482270956039429, 0.48328971862792969, -0.4573117196559906, 0.60127800703048706, 0.44437325000762939, 0.52137100696563721, -0.41130220890045166 },
				{ 0.54555555555555557, 0.80972689390182495, 0.29564189910888672, -0.55623161792755127, 0.61463582515716553, 0.41056397557258606, 0.54587709903717041, -0.39456087350845337 },
				{ 0.57333333333333336, 0.78500193357467651, 0.18585634231567383, -0.55550587177276611, 0.62885737419128418, 0.42963728308677673, 0.57134455442428589, -0.30580312013626099 },
			 },
			
		},
		
		light_attack_last = {
			uninterruptible = true,
			anim_event = "attack_swing_down",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod * 1.0,
			range_mod = 1.3,
			width_mod = 25,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.1,
				
				external_multiplier = 1.3,
				end_time = 0.4,
				},
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.45,
				
				external_multiplier = 0.75,
				end_time = 0.6,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.58, end_time = 1.25, action="action_one", sub_action = "default_last" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.25, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.6, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},

			},
			damage_window_start = 0.38,
			damage_window_end = 0.52,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			impact_sound_event = "flail_hit",
			no_damage_impact_sound_event = "flail_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",

			use_precision_sweep = false,
			ignore_armour_hit = true,
			
			damage_profile = "light_blunt_smiter",

			baked_sweep = {
				{ 0.34666666666666668, 0.2652556300163269, 0.13836097717285156, 0.34187725186347961, -0.70266056060791016, -0.15270426869392395, 0.10903272032737732, -0.68633919954299927 },
				{ 0.38111111111111112, 0.18868070840835571, 0.32364797592163086, 0.29041138291358948, -0.45937091112136841, -0.091202512383460999, 0.11382622271776199, -0.87618726491928101 },
				{ 0.41555555555555557, 0.035965323448181152, 0.57554435729980469, -0.0078493058681488037, 0.43585145473480225, -0.024259332567453384, 0.07451755553483963, -0.89660030603408813 },
				{ 0.45000000000000001, -0.047868013381958008, 0.71586990356445313, -0.092406362295150757, 0.71059507131576538, -0.065902672708034515, -0.08168715238571167, -0.69572889804840088 },
				{ 0.48444444444444446, -0.088406980037689209, 0.73606443405151367, -0.27305027842521667, 0.80242401361465454, -0.059713277965784073, -0.032397046685218811, -0.59287470579147339 },
				{ 0.51888888888888896, -0.12215852737426758, 0.54490995407104492, -0.48725470900535583, 0.86005771160125732, 0.077734053134918213, 0.051989275962114334, -0.50155282020568848 },
				{ 0.55333333333333334, -0.18167310953140259, 0.38541126251220703, -0.55050516128540039, 0.82134717702865601, 0.36016952991485596, 0.0095225786790251732, -0.44223982095718384 },
			 },			
		},
		
		light_attack_down = {
			uninterruptible = true,
			anim_event = "attack_swing_down_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod * 1.05,
			range_mod = 1.3,
			width_mod = 25,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.75,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, end_time = 1.25, action="action_one", sub_action = "default" },
				
				{ input="action_two_hold", start_time = 0.0, end_time = 0.25, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.6, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},

			},
			damage_window_start = 0.31,
			damage_window_end = 0.40,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "flail_hit",
			no_damage_impact_sound_event = "flail_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",

			use_precision_sweep = false,
			ignore_armour_hit = true,
			
			damage_profile = "light_blunt_smiter",
			
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 

			baked_sweep = {
				{ 0.27666666666666667, -0.14478766918182373, 0.28865146636962891, 0.15654042363166809, -0.61012327671051025, 0.26823893189430237, -0.34292858839035034, -0.66196483373641968 },
				{ 0.30277777777777781, -0.11906421184539795, 0.32311344146728516, 0.18520370125770569, -0.55761158466339111, 0.34254929423332214, -0.22401641309261322, -0.72218143939971924 },
				{ 0.3288888888888889, -0.05370330810546875, 0.37367391586303711, 0.16758111119270325, -0.33880198001861572, 0.25231754779815674, 0.048150170594453812, -0.90511363744735718 },
				{ 0.35499999999999998, 0.060981214046478271, 0.54555940628051758, 0.025183349847793579, 0.30793607234954834, 0.0602840855717659, 0.056740138679742813, -0.94779837131500244 },
				{ 0.38111111111111112, 0.075548350811004639, 0.59227705001831055, -0.18179604411125183, 0.65593242645263672, 0.029389526695013046, -0.023831170052289963, -0.75387060642242432 },
				{ 0.40722222222222226, 0.11447155475616455, 0.58241844177246094, -0.34990033507347107, 0.77729701995849609, 0.072416231036186218, -0.015118161216378212, -0.62476933002471924 },
				{ 0.43333333333333335, 0.16474562883377075, 0.5201873779296875, -0.46661338210105896, 0.83213365077972412, 0.10317696630954742, -0.0022134610917419195, -0.5448881983757019 },
			 },
			
		},
		
		light_attack_bopp = {
			uninterruptible = true,
			anim_event = "attack_swing_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod * 1.1,
			range_mod = 1.25,
			width_mod = 25,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.75,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, end_time = 1.25, action="action_one", sub_action = "default_right", release_required = "action_two_hold" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.55, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},

			},
			
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			damage_window_start = 0.30,
			damage_window_end = 0.45,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_mass_count = TANK_HIT_MASS_COUNT,
			
			
			impact_sound_event = "flail_hit",
			no_damage_impact_sound_event = "flail_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",

			use_precision_sweep = false,
			ignore_armour_hit = false,
			
			damage_profile = "light_blunt_tank_spiked",

			baked_sweep = {
				{ 0.26666666666666666, -0.44253751635551453, 0.45574760437011719, -0.080795407295227051, -0.64690262079238892, 0.5165259838104248, -0.23446284234523773, -0.50965207815170288 },
				{ 0.30277777777777776, -0.31390038132667542, 0.56397151947021484, -0.063310980796813965, -0.46075576543807983, 0.45757359266281128, -0.25034031271934509, -0.71809488534927368 },
				{ 0.33888888888888891, -0.12135221809148788, 0.63315486907958984, -0.089140176773071289, -0.026124129071831703, 0.49476143717765808, -0.036959409713745117, -0.86784946918487549 },
				{ 0.375, 0.098240360617637634, 0.65795421600341797, -0.1262592077255249, 0.45182779431343079, 0.41276872158050537, 0.26834240555763245, -0.74395298957824707 },
				{ 0.41111111111111109, 0.41241356730461121, 0.66069507598876953, -0.19796597957611084, 0.64214229583740234, 0.31945988535881042, 0.50206655263900757, -0.48324733972549438 },
				{ 0.44722222222222224, 0.74513328075408936, 0.54749059677124023, -0.30687040090560913, 0.79648411273956299, 0.25579437613487244, 0.54084855318069458, -0.087551437318325043 },
				{ 0.48333333333333334, 0.9191279411315918, 0.26969575881958008, -0.35030496120452881, 0.78724879026412964, -0.10977628082036972, 0.4281429648399353, 0.42997929453849792 },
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
			fatigue_cost = "action_stun_push",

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
				
				external_multiplier = 0.8,
				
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
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.flail
weapon_template.display_unit = "units/weapons/weapon_display/display_1h_flail"
weapon_template.wield_anim = "to_1h_flail"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/1h_flail"
weapon_template.buff_type = "MELEE_1H"
weapon_template.weapon_type = "FLAIL_1H"
weapon_template.max_fatigue_points = 6
weapon_template.dodge_count = 4
weapon_template.block_angle = 90
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.5
weapon_template.outer_block_fatigue_point_multiplier = 2
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.15 },
	change_dodge_speed = { external_optional_multiplier = 1.15 },
}

weapon_template.attack_meta_data = {
	tap_attack = {
		arc = 1,
	},
	hold_attack = {
		arc = 2,
		attack_chain = {
			start_action_name = "action_one", start_sub_action_name = "default",
			transitions = {
				action_one = {
					default = 				{ wanted_action_name = "action_one", wanted_sub_action_name = "default_charge", bot_wait_input = "hold_attack", bot_wanted_input = "hold_attack" },
					default_charge = 		{ wanted_action_name = "action_one", wanted_sub_action_name = "heavy_attack",  bot_wait_input = "hold_attack", bot_wanted_input = nil },
					default_charge_2 = 		{ wanted_action_name = "action_one", wanted_sub_action_name = "heavy_attack_left", bot_wait_input = "hold_attack", bot_wanted_input = nil },
					default_right = 		{ wanted_action_name = "action_one", wanted_sub_action_name = "default_charge", bot_wait_input = "hold_attack", bot_wanted_input = "hold_attack" },
					default_left = 			{ wanted_action_name = "action_one", wanted_sub_action_name = "default_charge_2", bot_wait_input = "hold_attack", bot_wanted_input = "hold_attack" },
					default_last = 			{ wanted_action_name = "action_one", wanted_sub_action_name = "default_charge",  bot_wait_input = "hold_attack", bot_wanted_input = "hold_attack" },
					heavy_attack = 			{ wanted_action_name = "action_one", wanted_sub_action_name = "default_left", bot_wait_input = nil, bot_wanted_input = "hold_attack" },
					heavy_attack_left = 	{ wanted_action_name = "action_one", wanted_sub_action_name = "default", bot_wait_input = nil, bot_wanted_input = "hold_attack" },
					light_attack_left = 	{ wanted_action_name = "action_one", wanted_sub_action_name = "default_left", bot_wait_input = nil, bot_wanted_input = "tap_attack" },
					light_attack_right = 	{ wanted_action_name = "action_one", wanted_sub_action_name = "default_right", bot_wait_input = nil, bot_wanted_input = "tap_attack" },
					light_attack_last = 	{ wanted_action_name = "action_one", wanted_sub_action_name = "default_last", bot_wait_input = nil, bot_wanted_input = "tap_attack" },
					light_attack_down = 	{ wanted_action_name = "action_one", wanted_sub_action_name = "default", bot_wait_input = nil, bot_wanted_input = "tap_attack" },
					light_attack_bopp = 	nil, 
					push = 					nil, 
				},
				action_two = {
					default = 				nil, 
				},
			},
		},
	},
}
WeaponUtils.add_bot_meta_data_chain_actions(weapon_template.actions, weapon_template.attack_meta_data.hold_attack.attack_chain.transitions)

weapon_template.aim_assist_settings = {
	base_multiplier = 0,
	no_aim_input_multiplier = 0,
	max_range = 5,
	effective_max_range = 4,
	vertical_only = true,
	breed_scalars = {
		skaven_storm_vermin = 1,
		skaven_slave = 1,  
		skaven_clan_rat = 1,
	},
}

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	3,
		[DamageTypes.CLEAVE] = 			3,
		[DamageTypes.SPEED] = 			3,
		[DamageTypes.STAGGER] = 		2,
		[DamageTypes.DAMAGE] = 			3,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	4,
		[DamageTypes.CLEAVE] = 			5,
		[DamageTypes.SPEED] = 			1,
		[DamageTypes.STAGGER] = 		5,
		[DamageTypes.DAMAGE] = 			4,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_ignore_shields",
	"weapon_keyword_wide_sweeps",
	"weapon_keyword_crowd_control",
}

weapon_template.tooltip_compare = {
	light = {
		action_name = "action_one",
		sub_action_name = "light_attack_left",
	},
	heavy = {
		action_name = "action_one",
		sub_action_name = "heavy_attack",
	},
}






















weapon_template.wwise_dep_right_hand = { "wwise/flail" }





return { ["one_handed_flail_template_1"] = weapon_template }
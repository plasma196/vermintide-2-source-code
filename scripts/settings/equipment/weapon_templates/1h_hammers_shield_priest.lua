


local push_radius = 2.5
local time_mod = 0.9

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
			uninterruptible = true,
			anim_time_scale = time_mod *1.1,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.5,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_combo = {
			anim_event = "attack_swing_charge_left_pose",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "melee_start",
			uninterruptible = true,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.5,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_left"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		default_left_heavy = {
			anim_event = "attack_swing_charge_pose",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "melee_start",
			uninterruptible = true,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.3,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right"},
				{ input="action_one_release", start_time = 0.45, action="action_one", sub_action = "heavy_attack"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_right = {
			anim_event = "attack_swing_charge_left_pose",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "melee_start",
			uninterruptible = true,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.5,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_last"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_left"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_right_bopp = {
			anim_event = "attack_swing_charge_pose",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "melee_start",
			uninterruptible = true,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.5,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_last"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_left"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_left = {
			anim_event = "attack_swing_charge_pose",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "melee_start",
			uninterruptible = true,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.3,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		
		heavy_attack = {
			anim_event = "attack_swing_heavy",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1,
			anim_time_scale = time_mod *1.1,
			kind = "shield_slam",
			uninterruptible = true,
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
				{ input="action_one", start_time = 0.45, action="action_one", sub_action = "default_combo", release_required = "action_one_hold"},
				{ input="action_one_hold", start_time = 0.45, action="action_one", sub_action = "default_combo", release_required = "action_one_hold"},
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.45, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			push_radius = 2.5,
			dedicated_target_range = 3.5,
			forward_offset = 0.75,
			damage_window_start = 0.2,
			damage_window_end = 0.25,
			hit_effect = "melee_hit_hammers_2h",
			
			
			impact_sound_event = "shield_hit",
			no_damage_impact_sound_event = "shield_hit_armour",
			armor_impact_sound_event = "shield_hit_armour",

			additional_critical_strike_chance = 0.0,
			
			damage_profile = "shield_slam",
			damage_profile_aoe =  "shield_slam_aoe",
			damage_profile_target = "shield_slam_target",
			charge_value = "heavy_attack",
			
			hit_time = 0.2,
			weapon_action_hand = "left",
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.2, 
		},
		
		heavy_attack_left = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.25,
			anim_time_scale = time_mod *1.10,
			kind = "sweep",
			width_mod = 25,
			range_mod = 1.4,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.5,
				end_time = 0.3,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.75,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, action="action_one", sub_action = "default_left_heavy", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.65, action="action_one", sub_action = "default_left_heavy", release_required = "action_one_hold" },
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.27,
			damage_window_end = 0.39,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			
			hit_mass_count = TANK_HIT_MASS_COUNT,

			headshot_multiplier = 2,
			charge_value = "heavy_attack",

			additional_critical_strike_chance = 0.0,
			
			use_precision_sweep = false,
			
			damage_profile = "medium_blunt_tank_1h",

			baked_sweep = {
				{ 0.23666666666666669, 0.76962089538574219, 0.051363945007324219, -0.14295101165771484, -0.62196809053421021, -0.44734081625938416, 0.37007501721382141, -0.52543944120407104 },
				{ 0.26777777777777778, 0.74534416198730469, 0.12378311157226563, -0.12864208221435547, -0.56305724382400513, -0.45949685573577881, 0.33617779612541199, -0.59901070594787598 },
				{ 0.29888888888888893, 0.68290567398071289, 0.29301548004150391, -0.091508865356445313, -0.42358142137527466, -0.52744805812835693, 0.23237380385398865, -0.69884169101715088 },
				{ 0.33000000000000002, 0.36175394058227539, 0.66003227233886719, -0.14999866485595703, 0.00053869304247200489, -0.64665573835372925, -0.089449591934680939, -0.75751888751983643 },
				{ 0.3611111111111111, -0.19362640380859375, 0.64206027984619141, -0.10601091384887695, -0.53763049840927124, 0.40991383790969849, 0.60954874753952026, 0.41397401690483093 },
				{ 0.39222222222222225, -0.43502950668334961, 0.41568374633789063, -0.16892433166503906, 0.67543172836303711, -0.19150002300739288, -0.67227786779403687, -0.23486635088920593 },
				{ 0.42333333333333334, -0.52149391174316406, 0.27021217346191406, -0.21492576599121094, 0.72766941785812378, -0.052987188100814819, -0.67014271020889282, -0.13637594878673553 },
			},
		},
		
		light_attack_left = {
			anim_event = "attack_swing_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod *1.15,
			kind = "sweep",
			range_mod = 1.3,
			width_mod = 25,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.6,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.75, end_time = 1.25, action="action_one", sub_action = "default_left" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			critical_strike =
			{
			},
			damage_window_start = 0.38,
			damage_window_end = 0.52,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_2h",
			
			hit_mass_count = TANK_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "light_blunt_tank",

			baked_sweep = {
				{ 0.34666666666666668, 0.46534013748168945, 0.52765274047851563, 0.020780563354492188, -0.35943794250488281, -0.54708802700042725, 0.32680937647819519, -0.68168526887893677 },
				{ 0.38111111111111112, 0.33703899383544922, 0.61175537109375, 0.0039958953857421875, -0.23433925211429596, -0.60206037759780884, 0.21953690052032471, -0.73103487491607666 },
				{ 0.41555555555555557, 0.12779092788696289, 0.69773483276367188, -0.026298046112060547, 0.034216057509183884, -0.62671691179275513, -0.019965050742030144, -0.77823942899703979 },
				{ 0.45000000000000001, -0.25737285614013672, 0.61332225799560547, -0.13264608383178711, 0.49367997050285339, -0.40398788452148438, -0.50463038682937622, -0.58174067735671997 },
				{ 0.48444444444444446, -0.40278244018554688, 0.42338371276855469, -0.23737812042236328, -0.6608651876449585, 0.16715027391910553, 0.66522872447967529, 0.30461257696151733 },
				{ 0.51888888888888896, -0.43578481674194336, 0.29570579528808594, -0.34203100204467773, -0.61324375867843628, 0.039767321199178696, 0.74438297748565674, 0.26123690605163574 },
				{ 0.55333333333333334, -0.41671848297119141, 0.21934223175048828, -0.4129633903503418, -0.61683988571166992, -0.068444147706031799, 0.7417108416557312, 0.25434026122093201 },
			},
		},
		
		light_attack_right = {
			anim_event = "attack_swing_right_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod *1.15,
			kind = "sweep",
			range_mod = 1.3,
			width_mod = 25,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.6,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.75, end_time = 1.25, action="action_one", sub_action = "default_right" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			critical_strike =
			{
				critical_damage_attack_template = "light_blunt_tank",
			},
			damage_window_start = 0.38,
			damage_window_end = 0.52,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_2h",
			
			hit_mass_count = TANK_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.0,
			
			use_precision_sweep = false,
			
			damage_profile = "light_blunt_tank_diag",

			baked_sweep = {
				{ 0.34666666666666668, -0.28098297119140625, 0.26538562774658203, 0.0701904296875, 0.80981135368347168, -0.15074391663074493, 0.27359533309936523, 0.49661603569984436 },
				{ 0.38111111111111112, -0.17922735214233398, 0.49684524536132813, 0.049176216125488281, -0.60732370615005493, 0.32324701547622681, -0.12228761613368988, -0.71534264087677002 },
				{ 0.41555555555555557, 0.0081920623779296875, 0.68397998809814453, -0.072668075561523438, -0.10650215297937393, 0.43255466222763062, 0.056417223066091537, -0.89351600408554077 },
				{ 0.45000000000000001, 0.55832433700561523, 0.58929634094238281, -0.40744829177856445, 0.69440704584121704, 0.23172742128372192, 0.40233159065246582, -0.54975497722625732 },
				{ 0.48444444444444446, 0.83755159378051758, 0.28176975250244141, -0.56148004531860352, 0.6084209680557251, 0.41282173991203308, 0.54135417938232422, -0.40784537792205811 },
				{ 0.51888888888888896, 0.82448720932006836, 0.053526878356933594, -0.6407318115234375, 0.72053337097167969, 0.42062157392501831, 0.48246884346008301, -0.26670768857002258 },
				{ 0.55333333333333334, 0.68802356719970703, -0.12014007568359375, -0.65398716926574707, 0.89739316701889038, 0.28561034798622131, 0.32360160350799561, -0.091619923710823059 },
			},
		},
		
		light_attack_last = {
			anim_event = "attack_swing_up_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod *1.15,
			kind = "sweep",
			range_mod = 1.3,
			width_mod = 25,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.6,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, end_time = 1.25, action="action_one", sub_action = "default_combo" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			critical_strike =
			{
				critical_damage_attack_template = "light_blunt_tank",
			},
			damage_window_start = 0.23,
			damage_window_end = 0.34,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			
			
			
			impact_sound_event = "blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_2h",
			
			hit_mass_count = TANK_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.1,

			use_precision_sweep = false,
			
			damage_profile = "light_blunt_smiter",

			baked_sweep = {
				{ 0.19666666666666668, 0.55247783660888672, 0.55958652496337891, -0.23603343963623047, 0.1017959788441658, 0.85277080535888672, -0.15122266113758087, 0.48943975567817688 },
				{ 0.22611111111111112, 0.37642002105712891, 0.65623283386230469, -0.16377735137939453, 0.0031375978142023087, -0.85388600826263428, -0.12379410117864609, -0.50551354885101318 },
				{ 0.25555555555555559, 0.12826633453369141, 0.70720672607421875, -0.10202598571777344, -0.18611344695091248, 0.75466984510421753, 0.4379371702671051, 0.45171484351158142 },
				{ 0.28500000000000003, -0.090617656707763672, 0.63166618347167969, 0.00052928924560546875, -0.30223864316940308, 0.58732235431671143, 0.66174447536468506, 0.3546808660030365 },
				{ 0.31444444444444447, -0.25701618194580078, 0.41651344299316406, 0.1203007698059082, -0.38241305947303772, 0.38141715526580811, 0.81076067686080933, 0.2257174551486969 },
				{ 0.34388888888888891, -0.32430219650268555, 0.19407463073730469, 0.11774301528930664, -0.43725600838661194, 0.17775650322437286, 0.86278438568115234, 0.18114356696605682 },
				{ 0.37333333333333335, -0.31475734710693359, 0.0016107559204101563, 0.047509670257568359, -0.47365742921829224, 0.022744432091712952, 0.85749250650405884, 0.19959461688995361 },
			},
		},
		
		light_attack_bopp = {
			anim_event = "attack_swing_down",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.45,
			total_time = 1.5,
			kind = "sweep",
			range_mod = 1.3,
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
				
				external_multiplier = 0.75,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.55, action="action_one", sub_action = "default_right_bopp", release_required = "action_two_hold" },
				
				{ input="action_two_hold", start_time = 0.55, action="action_two", sub_action = "default", release_required = "action_two_hold"} ,
				{ input="action_two_hold", start_time = 0.75, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.55, action="action_wield", sub_action = "default"},
			},
			
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			damage_window_start = 0.4,
			damage_window_end = 0.48,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_2h",

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			
			damage_profile = "light_blunt_smiter",

			baked_sweep = {
				{ 0.3666666666666667, 0.19110822677612305, 0.37586402893066406, 0.28996658325195313, -0.54290992021560669, -0.10907860845327377, -0.0048480154946446419, -0.83266270160675049 },
				{ 0.39111111111111113, 0.15519571304321289, 0.49806022644042969, 0.2287440299987793, -0.39014479517936707, -0.11047640442848206, -0.03562738373875618, -0.91340720653533936 },
				{ 0.41555555555555557, 0.092665195465087891, 0.66750526428222656, 0.049121379852294922, 0.017621658742427826, -0.087271131575107574, -0.039158999919891357, -0.995258629322052 },
				{ 0.44, 0.01287078857421875, 0.74769973754882813, -0.24332904815673828, 0.55269080400466919, -0.039069123566150665, -0.039600923657417297, -0.83152765035629272 },
				{ 0.46444444444444444, -0.077823162078857422, 0.61957836151123047, -0.57692933082580566, 0.86580854654312134, -0.011047958396375179, -0.11990495026111603, -0.48567095398902893 },
				{ 0.48888888888888887, -0.096230506896972656, 0.29934978485107422, -0.73787307739257813, 0.97847390174865723, -0.026454128324985504, -0.18445858359336853, -0.088679656386375427 },
				{ 0.51333333333333331, -0.082668781280517578, 0.079769134521484375, -0.73148584365844727, 0.96479308605194092, -0.034964412450790405, -0.21216471493244171, 0.15145294368267059 },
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
				{ input="action_one", start_time = 0.4, action="action_one", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_one_hold", start_time = 0.4, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window= 0.0},
				{ input="action_one_hold", start_time = 0.25, end_time = 0.8, action = "action_one", sub_action = "light_attack_bopp", doubleclick_window= 0.0, hold_required = {"action_two_hold","action_one_hold"} },
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default", send_buffer = true},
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
			
			damage_profile_inner = "shield_push",
			damage_profile_outer = "medium_push",
			
			fatigue_regen_delay = 0.75,
			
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
			weapon_action_hand = "left",
		},
	},
	
    action_inspect = ActionTemplates.action_inspect,
    action_wield = ActionTemplates.wield,
}

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	2,
		[DamageTypes.CLEAVE] = 			3,
		[DamageTypes.SPEED] = 			3,
		[DamageTypes.STAGGER] = 		4,
		[DamageTypes.DAMAGE] = 			2,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	2,
		[DamageTypes.CLEAVE] = 			5,
		[DamageTypes.SPEED] = 			1,
		[DamageTypes.STAGGER] = 		5,
		[DamageTypes.DAMAGE] = 			1,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_wide_sweeps",
	"weapon_keyword_crowd_control",
	"weapon_keyword_powerful_blocks",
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

weapon_template.attack_meta_data = {
	tap_attack = {
		arc = 1,
	},
	hold_attack = {
		arc = 2,
	}
}

weapon_template.defense_meta_data = {
	push = "heavy"
}


weapon_template.aim_assist_settings = {
	base_multiplier = 0,
	no_aim_input_multiplier = 0,
	max_range = 5,
	effective_max_range = 4,
	
	breed_scalars = {
		skaven_storm_vermin = 1,
		skaven_slave = 1,  
		skaven_clan_rat = 1,
	},
}
weapon_template.right_hand_unit = "units/weapons/player/wpn_empire_short_sword/wpn_empire_short_sword"
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.one_handed_melee_weapon.right
weapon_template.left_hand_unit = "units/weapons/player/wpn_empire_shield_01_t1/wpn_emp_shield_01_t1"
weapon_template.left_hand_attachment_node_linking = AttachmentNodeLinking.shield
weapon_template.display_unit = "units/weapons/weapon_display/display_shield_hammer"
weapon_template.wield_anim = "to_1h_hammer_shield_priest" 
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/1h_hammer_shield_priest"
weapon_template.buff_type = "MELEE_1H"
weapon_template.weapon_type = "MACE_1H_SHIELD"
weapon_template.shield_block = true
weapon_template.max_fatigue_points = 10
weapon_template.dodge_count = 2
weapon_template.can_block_ranged_attacks = true
weapon_template.block_angle = 180
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.2
weapon_template.outer_block_fatigue_point_multiplier = 2
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.00 },
	change_dodge_speed = { external_optional_multiplier = 1.00 },
}



weapon_template.wwise_dep_right_hand = { "wwise/one_handed_hammers" }
weapon_template.wwise_dep_left_hand = { "wwise/two_handed_hammers" }





return { ["one_handed_hammer_shield_priest_template"] = weapon_template }
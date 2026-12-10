


local push_radius = 2.0
local time_mod = 1.0

local weapon_template = {}
weapon_template.actions = {
	action_one = {
		default = {
			anim_event = "attack_swing_charge_diagonal",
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
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right_first"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_right = {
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
				
				external_multiplier = 0.65,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right_second"},
				{ input="action_one_release", start_time = 0.4, action="action_one", sub_action = "heavy_attack"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_right_2 = {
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
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right_second"},
				{ input="action_one_release", start_time = 0.4, action="action_one", sub_action = "heavy_attack_2"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_2"},
			},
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
				
				external_multiplier = 0.65,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_stab_left"},
				{ input="action_one_release", start_time = 0.4, action="action_one", sub_action = "heavy_attack"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_left_last = {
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
				
				external_multiplier = 0.65,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_last"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		
		heavy_attack = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			kind = "sweep",
			anim_time_scale = time_mod * 1.15,
			range_mod = 1.15,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.25,
				end_time = 0.1,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.5, end_time = 0.75, action="action_one", sub_action = "default_right_2", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.5, end_time = 0.75, action="action_one", sub_action = "default_right_2", release_required = "action_one_hold" },
				{ input="action_one", start_time = 0.75, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.15,
			damage_window_end = 0.4,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			
			
			dual_hit_stop_anims = {
				left = "shake_hit",
				right = "shake_hit",
			},
			
			
			impact_sound_event = "slashing_dagger_hit",
			no_damage_impact_sound_event = "slashing_dagger_hit_armour",
			
			hit_effect = "melee_hit_dagger",
			weapon_action_hand = "both",
			
			
			
			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile_left = "light_slashing_linesman_dual_medium",
			damage_profile_right = "light_slashing_linesman_dual_medium",

			baked_sweep_right = {
				{ 0.11666666666666667, -0.32567918300628662, 0.23079872131347656, 0.025080561637878418, -0.59791815280914307, 0.27123644948005676, -0.042021717876195908, -0.75309950113296509 },
				{ 0.16944444444444445, -0.29994714260101318, 0.3388514518737793, 0.0028996467590332031, -0.40154531598091125, 0.37917843461036682, -0.13268075883388519, -0.82303154468536377 },
				{ 0.22222222222222221, -0.24021899700164795, 0.45525789260864258, 0.0097379684448242188, -0.18552634119987488, 0.45384043455123901, -0.084189854562282562, -0.86747962236404419 },
				{ 0.27500000000000002, 0.032650113105773926, 0.64439630508422852, -0.10744071006774902, 0.22980181872844696, 0.50648826360702515, 0.16745643317699432, -0.8140142560005188 },
				{ 0.32777777777777778, 0.42631387710571289, 0.58846807479858398, -0.26705622673034668, 0.5878671407699585, 0.39176881313323975, 0.41587051749229431, -0.57269644737243652 },
				{ 0.38055555555555554, 0.56886637210845947, 0.40119218826293945, -0.31978303194046021, 0.67956423759460449, 0.27327302098274231, 0.50612419843673706, -0.4553598165512085 },
				{ 0.43333333333333335, 0.62803900241851807, 0.20671415328979492, -0.33127474784851074, 0.70661437511444092, 0.16736921668052673, 0.54857850074768066, -0.4144216775894165 },
			 },
			baked_sweep_left = {
				{ 0.11666666666666667, 0.27178084850311279, 0.24435758590698242, 0.028969168663024902, 0.22054670751094818, -0.58337950706481934, 0.67087292671203613, 0.40119457244873047 },
				{ 0.16944444444444445, 0.26034963130950928, 0.27108669281005859, 0.03248286247253418, 0.23082944750785828, -0.57233572006225586, 0.6674075722694397, 0.41679337620735168 },
				{ 0.22222222222222221, 0.26002323627471924, 0.40962362289428711, 0.026545166969299316, 0.30175110697746277, -0.4608345627784729, 0.68810015916824341, 0.47233033180236816 },
				{ 0.27500000000000002, -0.00014042854309082031, 0.70070648193359375, -0.11366653442382813, 0.44076898694038391, 0.093708567321300507, 0.88803857564926147, 0.091262221336364746 },
				{ 0.32777777777777778, -0.32270431518554688, 0.66143703460693359, -0.2974388599395752, 0.29065465927124023, 0.52067101001739502, 0.78912150859832764, -0.14733901619911194 },
				{ 0.38055555555555554, -0.48015439510345459, 0.20882654190063477, -0.43370044231414795, 0.23300142586231232, 0.75484746694564819, 0.48824676871299744, -0.37085145711898804 },
				{ 0.43333333333333335, -0.52899563312530518, -0.066972732543945313, -0.4556153416633606, 0.22743204236030579, 0.78773540258407593, 0.29969587922096252, -0.48778071999549866 },
			 },
			
		},
		
		heavy_attack_2= {
			uninterruptible = true,
			anim_event = "attack_swing_heavy",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			kind = "sweep",
			range_mod = 1.0,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.25,
				end_time = 0.25,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.25,
				
				external_multiplier = 0.75,
				end_time = 0.4,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.5, end_time = 0.75, action="action_one", sub_action = "default", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.5, end_time = 0.75, action="action_one", sub_action = "default", release_required = "action_one_hold" },
				{ input="action_one", start_time = 0.75, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.25, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.13,
			damage_window_end = 0.25,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			dual_hit_stop_anims = {
				left = "attack_hit",
				right = "attack_hit",
			},
			
			
			impact_sound_event = "slashing_dagger_hit",
			no_damage_impact_sound_event = "slashing_dagger_hit_armour",
			
			hit_effect = "melee_hit_dagger",
			weapon_action_hand = "both",
			
			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile_left = "light_slashing_smiter_stab_dual",
			damage_profile_right = "light_slashing_smiter_stab_dual",
			
			attack_direction = "up",

			baked_sweep_right = {
				{ 0.096666666666666679, 0.32794332504272461, 0.11156177520751953, 0.37462282180786133, 0.84503829479217529, 0.072013214230537415, -0.08995925635099411, -0.52214145660400391 },
				{ 0.1277777777777778, 0.27820944786071777, 0.252532958984375, 0.3468773365020752, 0.80683648586273193, 0.13985589146614075, -0.02091011218726635, -0.57360094785690308 },
				{ 0.15888888888888889, 0.2414708137512207, 0.41097402572631836, 0.29390168190002441, 0.78098344802856445, 0.17182694375514984, 0.031960833817720413, -0.59959894418716431 },
				{ 0.19, 0.18033027648925781, 0.59319877624511719, 0.17012977600097656, 0.84550058841705322, 0.2155127078294754, -0.0027582417242228985, -0.48854419589042664 },
				{ 0.22111111111111109, 0.091227054595947266, 0.72464323043823242, -0.080662250518798828, 0.95987200736999512, 0.18801960349082947, -0.14631021022796631, -0.14794501662254333 },
				{ 0.25222222222222224, 0.031317234039306641, 0.72481250762939453, -0.320473313331604, 0.97547733783721924, 0.067432008683681488, -0.17695233225822449, 0.11218161135911942 },
				{ 0.28333333333333333, 0.037143230438232422, 0.6629328727722168, -0.44745540618896484, 0.96195888519287109, 0.041895017027854919, -0.10624106228351593, 0.24817883968353271 },
			},
			baked_sweep_left = {
				{ 0.096666666666666679, -0.2278066873550415, 0.055071353912353516, 0.37886309623718262, 0.86476373672485352, 0.047777082771062851, 0.11803654581308365, -0.48576581478118896 },
				{ 0.1277777777777778, -0.20270907878875732, 0.20779848098754883, 0.36670088768005371, 0.83890146017074585, -0.012860880233347416, 0.078110627830028534, -0.53849583864212036 },
				{ 0.15888888888888889, -0.21168708801269531, 0.37456083297729492, 0.32573437690734863, 0.82632732391357422, -0.027311746031045914, 0.062077339738607407, -0.55909192562103271 },
				{ 0.19, -0.18058109283447266, 0.58405923843383789, 0.20660710334777832, 0.88852405548095703, -0.021261213347315788, 0.083542920649051666, -0.45065906643867493 },
				{ 0.22111111111111109, -0.11402511596679688, 0.73667049407958984, -0.057155609130859375, 0.97757059335708618, -0.026730075478553772, 0.13375465571880341, -0.16047115623950958 },
				{ 0.25222222222222224, -0.1017603874206543, 0.73421382904052734, -0.29757785797119141, 0.98449414968490601, -0.097409345209598541, 0.14004695415496826, 0.040860466659069061 },
				{ 0.28333333333333333, -0.12096738815307617, 0.6764678955078125, -0.4295804500579834, 0.98411411046981812, -0.079826295375823975, 0.060635849833488464, 0.14652851223945618 },
			},
		},





		
		light_attack_right_second = {
			anim_event = "attack_swing_right_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod * 1.15,
			kind = "sweep",
			range_mod = 1.15,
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
				start_time = 0.2,
				
				external_multiplier = 0.7,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.43, end_time = 1.0, action="action_one", sub_action = "default_left" },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.3,
			damage_window_end = 0.45,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			
			
			
			impact_sound_event = "slashing_dagger_hit",
			no_damage_impact_sound_event = "stab_hit_armour",
			
			hit_effect = "melee_hit_dagger",
			charge_value = "light_attack",
			weapon_action_hand = "right",
			impact_axis = Vector3Box(0,0,1),
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,
			
			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "light_slashing_linesman_dual",
			
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.6, 
			aim_assist_ramp_decay_delay = 0.1, 

			baked_sweep = {
				{ 0.26666666666666666, -0.23546016216278076, 0.27011775970458984, 0.05386604368686676, -0.6470598578453064, 0.26414048671722412, -0.42614895105361938, -0.57440447807312012 },
				{ 0.30277777777777776, -0.12363409996032715, 0.54781293869018555, 0.016968384385108948, -0.35526111721992493, 0.40234997868537903, -0.19295546412467957, -0.82138437032699585 },
				{ 0.33888888888888891, 0.21794307231903076, 0.67746257781982422, -0.13129733502864838, 0.42228236794471741, 0.41970700025558472, 0.32835543155670166, -0.73328465223312378 },
				{ 0.375, 0.52381360530853271, 0.57648229598999023, -0.25783586502075195, 0.62303298711776733, 0.34434798359870911, 0.46442079544067383, -0.52684718370437622 },
				{ 0.41111111111111109, 0.67779195308685303, 0.44492149353027344, -0.31659364700317383, 0.66142982244491577, 0.31468960642814636, 0.46388441324234009, -0.49828934669494629 },
				{ 0.44722222222222224, 0.69400334358215332, 0.30116987228393555, -0.36083316802978516, 0.73747438192367554, 0.2130928635597229, 0.53157830238342285, -0.3579770028591156 },
				{ 0.48333333333333334, 0.34147655963897705, 0.16527271270751953, -0.44001245498657227, 0.78726780414581299, -0.03324025496840477, 0.60010063648223877, 0.13778144121170044 },
			 },			
		},
		
		light_attack_right_first = {
			anim_event = "attack_swing_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod * 1.05,
			kind = "sweep",
			range_mod = 1.15,
			sweep_z_offset = 0.05,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.3,
				end_time = 0.2,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.2,
				
				external_multiplier = 0.7,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.33, end_time = 1.0, action="action_one", sub_action = "default_right" },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.18,
			damage_window_end = 0.35,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "stab_hit_armour",
			
			hit_effect = "melee_hit_sword_1h",
			charge_value = "light_attack",
			weapon_action_hand = "right",
			impact_axis = Vector3Box(0,0,1),
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,
			
			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "light_slashing_linesman_dual",
			
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.6, 
			aim_assist_ramp_decay_delay = 0.1, 

			baked_sweep = {
				{ 0.14666666666666667, 0.36193168163299561, 0.52687406539916992, -0.30338025093078613, 0.31475487351417542, 0.83765453100204468, 0.22424030303955078, 0.38598001003265381 },
				{ 0.18611111111111112, 0.33389461040496826, 0.5908818244934082, -0.26071316003799438, 0.10500767081975937, 0.84942722320556641, 0.14595620334148407, 0.49612852931022644 },
				{ 0.22555555555555556, 0.11820471286773682, 0.63442802429199219, -0.15836602449417114, -0.019604882225394249, 0.74751412868499756, 0.50601136684417725, 0.42987290024757385 },
				{ 0.26500000000000001, -0.17460715770721436, 0.5880584716796875, 0.0060902833938598633, -0.058677300810813904, 0.71507048606872559, 0.61381834745407104, 0.32932981848716736 },
				{ 0.30444444444444441, -0.37930309772491455, 0.38748264312744141, 0.10672211647033691, -0.25740581750869751, 0.60219240188598633, 0.71681815385818481, 0.23932912945747375 },
				{ 0.34388888888888891, -0.43772339820861816, 0.20284080505371094, 0.086149513721466064, -0.47802925109863281, 0.4117177426815033, 0.77059662342071533, 0.090318672358989716 },
				{ 0.3833333333333333, -0.40806376934051514, 0.014173030853271484, 0.017623066902160645, -0.64639246463775635, 0.21337009966373444, 0.73083829879760742, -0.050253745168447495 },
			 },			
		},
		
		light_attack_stab_left = {
			anim_event = "attack_swing_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod * 1.4,
			kind = "sweep",
			range_mod = 0.85,
			sweep_z_offset = 0.05,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.3,
				end_time = 0.2,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.2,
				
				external_multiplier = 0.7,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.43, end_time = 1.0, action="action_one", sub_action = "default_left_last" },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.27,
			damage_window_end = 0.45,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_dagger_hit",
			no_damage_impact_sound_event = "stab_hit_armour",
			
			hit_effect = "melee_hit_dagger",
			charge_value = "light_attack",
			weapon_action_hand = "left",
			impact_axis = Vector3Box(0,0,1),
			
			additional_critical_strike_chance = 0.1,

			use_precision_sweep = true,
			ignore_armour_hit = true,
			
			damage_profile = "light_fencer_stab_diag",
			
			invert_attack_direction = true,
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 

			baked_sweep = {
				{ 0.23666666666666669, -0.44710123538970947, 0.35223150253295898, -0.19664061069488525, 0.82822239398956299, 0.24968509376049042, -0.4498332142829895, -0.22216013073921204 },
				{ 0.27777777777777779, -0.31097257137298584, 0.49235773086547852, -0.12771987915039063, 0.81612813472747803, 0.11511119455099106, -0.51395654678344727, -0.23776666820049286 },
				{ 0.31888888888888889, 0.013799786567687988, 0.68076515197753906, -0.023511052131652832, 0.80954897403717041, -0.13272365927696228, -0.46029782295227051, -0.33932402729988098 },
				{ 0.35999999999999999, 0.29565966129302979, 0.60059070587158203, 0.069093227386474609, 0.70569634437561035, -0.32546654343605042, -0.41933947801589966, -0.4692746102809906 },
				{ 0.40111111111111108, 0.45577800273895264, 0.321563720703125, 0.12680292129516602, 0.58390146493911743, -0.49906480312347412, -0.31365755200386047, -0.55822253227233887 },
				{ 0.44222222222222218, 0.50847184658050537, 0.20429849624633789, 0.10547757148742676, 0.49288401007652283, -0.55027395486831665, -0.24590614438056946, -0.62753015756607056 },
				{ 0.48333333333333334, 0.58401930332183838, 0.19588184356689453, 0.11566042900085449, 0.43320244550704956, -0.58346939086914063, -0.19951200485229492, -0.65733861923217773 },
			 },			
		},
		
		light_attack_last = {
			anim_event = "attack_swing_stab",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod * 1.6,
			kind = "sweep",
			range_mod = 1.15,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.3,
				end_time = 0.2,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.2,
				
				external_multiplier = 0.6,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.75, end_time = 1.0, action="action_one", sub_action = "default" },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.20,
			damage_window_end = 0.35,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_dagger_hit",
			no_damage_impact_sound_event = "stab_hit_armour",
			
			hit_effect = "melee_hit_dagger",
			charge_value = "light_attack",
			weapon_action_hand = "right",
			impact_axis = Vector3Box(0,0,1),
			
			additional_critical_strike_chance = 0.1,

			use_precision_sweep = true,
			ignore_armour_hit = true,
			
			damage_profile = "light_slashing_smiter_stab",
			
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			baked_sweep = {
				{ 0.16666666666666669, 0.40977954864501953, -0.49143457412719727, -0.061560392379760742, 0.22943556308746338, 0.65744030475616455, 0.63856989145278931, -0.32765862345695496 },
				{ 0.20277777777777778, 0.39598584175109863, -0.2108759880065918, -0.0018177032470703125, 0.25171306729316711, 0.6613507866859436, 0.6177823543548584, -0.34292960166931152 },
				{ 0.23888888888888887, 0.26327824592590332, 0.23083925247192383, -0.0017459392547607422, 0.2688276469707489, 0.64498084783554077, 0.63471204042434692, -0.32995793223381042 },
				{ 0.27500000000000002, 0.1493382453918457, 0.56178998947143555, -0.019859790802001953, 0.26750978827476501, 0.65260589122772217, 0.62141299247741699, -0.34115979075431824 },
				{ 0.31111111111111112, 0.14366602897644043, 0.58691549301147461, -0.022437334060668945, 0.26861932873725891, 0.6464952826499939, 0.62025260925292969, -0.35379970073699951 },
				{ 0.34722222222222221, 0.14047980308532715, 0.59013032913208008, -0.020305395126342773, 0.26969140768051147, 0.64219719171524048, 0.61657005548477173, -0.3670024573802948 },
				{ 0.3833333333333333, 0.131378173828125, 0.59818029403686523, -0.020437240600585938, 0.26693442463874817, 0.6416582465171814, 0.6148076057434082, -0.37287050485610962 },
			 },
			
		},
		
		push_stab = {
			anim_event = "push_stab",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			kind = "sweep",
			anim_time_scale = time_mod * 1.6,
			range_mod = 1.25,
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
				{ input="action_one", start_time = 0.65, action="action_one", sub_action = "default_right_2", release_required = "action_two_hold" },
				{ input="action_one_hold", start_time = 0.65, action="action_one", sub_action = "default_right_2", release_required = "action_two_hold" },
				{ input="action_two_hold", start_time = 0.65, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 1.0, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			damage_window_start = 0.26,
			damage_window_end = 0.35,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "stab_hit",
			no_damage_impact_sound_event = "stab_hit_armour",
			
			hit_effect = "melee_hit_sword_1h",
			
			additional_critical_strike_chance = 0.1,

			use_precision_sweep = true,
			ignore_armour_hit = true,
			
			damage_profile = "light_slashing_smiter_stab",
			
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			baked_sweep = {
				{ 0.22666666666666668, 0.31493127346038818, 0.0818023681640625, 0.00088256597518920898, 0.26663553714752197, 0.64767205715179443, 0.63456356525421143, -0.32673469185829163 },
				{ 0.25277777777777777, 0.20708715915679932, 0.39281129837036133, -0.0086842775344848633, 0.26977548003196716, 0.64893430471420288, 0.62672442197799683, -0.3366335928440094 },
				{ 0.27888888888888891, 0.14748251438140869, 0.56874227523803711, -0.020508468151092529, 0.2676539421081543, 0.65219062566757202, 0.62174832820892334, -0.34123009443283081 },
				{ 0.30499999999999999, 0.14358794689178467, 0.58805751800537109, -0.023717701435089111, 0.26880109310150146, 0.64764201641082764, 0.62077468633651733, -0.35063478350639343 },
				{ 0.33111111111111108, 0.14236354827880859, 0.5854649543762207, -0.020507216453552246, 0.26979222893714905, 0.64360535144805908, 0.61759704351425171, -0.36270979046821594 },
				{ 0.35722222222222222, 0.13707447052001953, 0.59283256530761719, -0.019857347011566162, 0.26867908239364624, 0.64199674129486084, 0.61555731296539307, -0.36978524923324585 },
				{ 0.3833333333333333, 0.1316455602645874, 0.59790277481079102, -0.020357131958007813, 0.2670561671257019, 0.64169031381607056, 0.61482679843902588, -0.37269666790962219 },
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
				end_time = 0.3,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.25, action="action_one", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_one_hold", start_time = 0.25, action="action_one", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_one_hold", start_time = 0.3, end_time = 0.8, action = "action_one", sub_action = "push_stab", doubleclick_window= 0.0, hold_required = {"action_two_hold","action_one_hold"} },
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default"},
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
weapon_template.display_unit = "units/weapons/weapon_display/display_dual_weapons"
weapon_template.buff_type = "MELEE_1H"
weapon_template.weapon_type = "DUAL_SWORD_DAGGER_1H"
weapon_template.max_fatigue_points = 6
weapon_template.dodge_count = 6
weapon_template.block_angle = 90
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.75
weapon_template.outer_block_fatigue_point_multiplier = 1.5
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.25 },
	change_dodge_speed = { external_optional_multiplier = 1.25 },
}


weapon_template.wield_anim = "to_dual_sword_dagger"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/dual_sword_dagger"

weapon_template.attack_meta_data = {
	tap_attack = {
		arc = 0,
	},
	hold_attack = {
		arc = 1,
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
		[DamageTypes.CLEAVE] = 			4,
		[DamageTypes.SPEED] = 			5,
		[DamageTypes.STAGGER] = 		0,
		[DamageTypes.DAMAGE] = 			3,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	3,
		[DamageTypes.CLEAVE] = 			3,
		[DamageTypes.SPEED] = 			3,
		[DamageTypes.STAGGER] = 		0,
		[DamageTypes.DAMAGE] = 			4,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_fast_attacks",
	"weapon_keyword_wide_sweeps",
	"weapon_keyword_versatile",
}

weapon_template.tooltip_compare = {
	light = {
		action_name = "action_one",
		sub_action_name = "light_attack_right_first",
	},
	heavy = {
		action_name = "action_one",
		sub_action_name = "heavy_attack",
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
weapon_template.wwise_dep_left_hand = { "wwise/one_handed_daggers" }





return { ["dual_wield_sword_dagger_template_1"] = table.clone(weapon_template) }
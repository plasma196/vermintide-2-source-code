


local push_radius = 2.0
local time_mod = 0.95

local weapon_template = {}
weapon_template.actions = {
	action_one = {
		default = {
			uninterruptible = true,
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
				
				external_multiplier = 0.5,
				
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
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_right = {
			uninterruptible = true,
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
				
				external_multiplier = 0.5,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 1.0, action="action_one", sub_action = "heavy_attack"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_left = {
			uninterruptible = true,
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
				
				external_multiplier = 0.5,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_quick_left"},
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
		default_left_last = {
			uninterruptible = true,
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
				
				external_multiplier = 0.5,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_last"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack"},
				{ input="action_two_hold", start_time = 0.15, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_stab = {
			uninterruptible = true,
			anim_event = "attack_swing_charge_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = math.huge,
			kind = "melee_start",
			anim_time_scale = time_mod * 1.25,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.95,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.3, action="action_one", sub_action = "heavy_attack_stab"},
				{ input="action_two_hold", start_time = 0.15, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_stab"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		
		heavy_attack = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.25,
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
				{ input="action_one", start_time = 0.3, end_time = 0.75, action="action_one", sub_action = "default_stab", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.3, end_time = 0.75, action="action_one", sub_action = "default_stab", release_required = "action_one_hold" },
				{ input="action_one", start_time = 0.75, action="action_one", sub_action = "default_stab" },
				{ input="action_two_hold", start_time = 0.25, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.15,
			damage_window_end = 0.27,
			
			dedicated_target_range = 2.75,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_dagger_hit",
			no_damage_impact_sound_event = "slashing_dagger_hit_armour",
			
			hit_effect = "melee_hit_dagger",
			weapon_action_hand = "both",
			
			additional_critical_strike_chance = 0.1,

			use_precision_sweep = true,
			
			damage_profile_left = "light_slashing_smiter_stab_dual_dagger",
			damage_profile_right = "light_slashing_smiter_stab_dual_dagger",

			
			attack_direction = "up",
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.6, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			baked_sweep_right = {
				{ 0.11666666666666667, 0.32155895233154297, 0.12115478515625, 0.37328243255615234, 0.84369760751724243, 0.081070482730865479, -0.08464321494102478, -0.52386796474456787 },
				{ 0.14777777777777779, 0.27027511596679688, 0.28311538696289063, 0.33886432647705078, 0.79966771602630615, 0.14802348613739014, -0.0088291438296437263, -0.5818442702293396 },
				{ 0.1788888888888889, 0.23566818237304688, 0.43190765380859375, 0.28401565551757813, 0.78320354223251343, 0.17541652917861938, 0.03427538275718689, -0.59552198648452759 },
				{ 0.21000000000000002, 0.15882301330566406, 0.6466827392578125, 0.10751771926879883, 0.88381385803222656, 0.21382682025432587, -0.038481112569570541, -0.41433122754096985 },
				{ 0.24111111111111111, 0.076574325561523438, 0.73244285583496094, -0.13471841812133789, 0.96830666065216064, 0.1695292741060257, -0.1652202308177948, -0.079651497304439545 },
				{ 0.27222222222222225, 0.025765419006347656, 0.72056388854980469, -0.33257865905761719, 0.97441130876541138, 0.065524287521839142, -0.17408363521099091, 0.12619049847126007 },
				{ 0.30333333333333334, 0.059912681579589844, 0.63058662414550781, -0.48674440383911133, 0.95553261041641235, 0.033309876918792725, -0.066009014844894409, 0.28546574711799622 },
			 },
			baked_sweep_left = {
				{ 0.11666666666666667, -0.22156715393066406, 0.065685272216796875, 0.3786168098449707, 0.86369389295578003, 0.039496328681707382, 0.11371776461601257, -0.48942950367927551 },
				{ 0.14777777777777779, -0.20298480987548828, 0.24057769775390625, 0.36153697967529297, 0.83450084924697876, -0.018648387864232063, 0.075031690299510956, -0.54555559158325195 },
				{ 0.1788888888888889, -0.21120452880859375, 0.397705078125, 0.31674957275390625, 0.82918739318847656, -0.027610758319497108, 0.062116395682096481, -0.55482208728790283 },
				{ 0.21000000000000002, -0.16527271270751953, 0.64375495910644531, 0.1402130126953125, 0.91918665170669556, -0.018770575523376465, 0.093478597700595856, -0.3821064829826355 },
				{ 0.24111111111111111, -0.10477161407470703, 0.74638748168945313, -0.11371278762817383, 0.9846041202545166, -0.033010844141244888, 0.13804912567138672, -0.1020173653960228 },
				{ 0.27222222222222225, -0.10125827789306641, 0.73022079467773438, -0.31075334548950195, 0.9839361310005188, -0.10153231769800186, 0.13828510046005249, 0.049377523362636566 },
				{ 0.30333333333333334, -0.13913631439208984, 0.64909172058105469, -0.46762895584106445, 0.98222219944000244, -0.055674418807029724, 0.012975743971765041, 0.17880599200725555 },
			 },

		},
		
		heavy_attack_stab = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_down",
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
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.15,
			damage_window_end = 0.27,
			
			dedicated_target_range = 2.75,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_dagger_hit",
			no_damage_impact_sound_event = "slashing_dagger_hit_armour",
			
			hit_effect = "melee_hit_dagger",
			weapon_action_hand = "both",
			
			additional_critical_strike_chance = 0.1,

			use_precision_sweep = true,
			
			damage_profile_left = "light_slashing_smiter_stab_dual_dagger",
			damage_profile_right = "light_slashing_smiter_stab_dual_dagger",
			
			attack_direction = "up",
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.6, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			baked_sweep_right = {
				{ 0.11666666666666667, 0.12366580963134766, -0.45798110961914063, -0.23540019989013672, 0.77941334247589111, -0.0056123719550669193, 0.032725352793931961, -0.62562960386276245 },
				{ 0.14777777777777779, 0.1247711181640625, -0.4903564453125, -0.23229646682739258, 0.79754108190536499, -0.02296786941587925, 0.0044314125552773476, -0.60281097888946533 },
				{ 0.1788888888888889, 0.14099693298339844, -0.39780044555664063, -0.22342061996459961, 0.77843207120895386, 0.00073772750329226255, 0.033998988568782806, -0.62680709362030029 },
				{ 0.21000000000000002, 0.26203346252441406, -0.074680328369140625, -0.17682313919067383, 0.70824187994003296, 0.14597196877002716, 0.14115515351295471, -0.67613673210144043 },
				{ 0.24111111111111111, 0.18138027191162109, 0.46966743469238281, -0.12708950042724609, 0.59164512157440186, 0.23065857589244843, 0.13956752419471741, -0.7597852349281311 },
				{ 0.27222222222222225, 0.1568603515625, 0.63535308837890625, -0.13117456436157227, 0.62681132555007935, 0.15687085688114166, 0.0019519494380801916, -0.76321381330490112 },
				{ 0.30333333333333334, 0.15671920776367188, 0.62671470642089844, -0.11997365951538086, 0.62458091974258423, 0.15625020861625671, 0.0015999213792383671, -0.76516801118850708 },
			 },
			baked_sweep_left = {
				{ 0.11666666666666667, -0.11956787109375, -0.3799896240234375, -0.27187776565551758, 0.66356754302978516, -0.10039208084344864, -0.071068800985813141, -0.73793548345565796 },
				{ 0.14777777777777779, -0.11657047271728516, -0.46592330932617188, -0.26602315902709961, 0.66286081075668335, -0.090714402496814728, -0.051893923431634903, -0.7414131760597229 },
				{ 0.1788888888888889, -0.11586475372314453, -0.50199127197265625, -0.26612281799316406, 0.66315793991088867, -0.08262740820646286, -0.037607159465551376, -0.7429535984992981 },
				{ 0.21000000000000002, -0.14737987518310547, -0.352874755859375, -0.29389762878417969, 0.68956285715103149, -0.045564319938421249, -0.012300392612814903, -0.72268640995025635 },
				{ 0.24111111111111111, -0.17304897308349609, 0.00420379638671875, -0.25743532180786133, 0.72394108772277832, -0.037658397108316422, 0.016766367480158806, -0.688629150390625 },
				{ 0.27222222222222225, -0.14651107788085938, 0.49611663818359375, -0.10723447799682617, 0.5981757640838623, -0.17554986476898193, -0.12112105637788773, -0.77246212959289551 },
				{ 0.30333333333333334, -0.11355113983154297, 0.62826156616210938, -0.090528011322021484, 0.61440891027450562, -0.23548826575279236, -0.16102513670921326, -0.73560714721679688 },
			 },

		},





		
		light_attack_left = {
			uninterruptible = true,
			anim_event = "attack_swing_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod * 1.5,
			kind = "sweep",
			range_mod = 0.85,
			sweep_z_offset = 0.0,
			forced_interpolation = 1/2,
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
				
				external_multiplier = 0.85,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.42, end_time = 1.0, action="action_one", sub_action = "default_right" },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.20,
			damage_window_end = 0.32,
			
			dedicated_target_range = 2.75,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_dagger_hit",
			no_damage_impact_sound_event = "stab_hit_armour",
			
			hit_effect = "melee_hit_dagger",
			weapon_action_hand = "right",
			impact_axis = Vector3Box(0,0,1),
			
			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			
			damage_profile = "light_fencer_stab_diag",
			
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.6, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			baked_sweep = {
				{ 0.16666666666666669, 0.36620235443115234, 0.5456695556640625, -0.29470157623291016, 0.27887332439422607, 0.84618228673934937, 0.18058499693870544, 0.41664645075798035 },
				{ 0.1977777777777778, 0.33596706390380859, 0.58809089660644531, -0.26438999176025391, 0.1157195121049881, 0.85321778059005737, 0.14240013062953949, 0.48821166157722473 },
				{ 0.22888888888888889, 0.21007823944091797, 0.62795257568359375, -0.20166635513305664, 0.0075486176647245884, 0.78640228509902954, 0.37247636914253235, 0.49272295832633972 },
				{ 0.26000000000000001, -0.0916290283203125, 0.61439895629882813, -0.040571212768554688, -0.040013883262872696, 0.72254025936126709, 0.61349195241928101, 0.31616789102554321 },
				{ 0.2911111111111111, -0.26351737976074219, 0.53351402282714844, 0.056158065795898438, -0.1055915504693985, 0.69214367866516113, 0.63637274503707886, 0.32375490665435791 },
				{ 0.32222222222222219, -0.38027858734130859, 0.38243865966796875, 0.10630130767822266, -0.26463618874549866, 0.59780406951904297, 0.71985054016113281, 0.23326647281646729 },
				{ 0.35333333333333333, -0.43152427673339844, 0.19414901733398438, 0.080341339111328125, -0.48386815190315247, 0.4048992395401001, 0.77120518684387207, 0.084680765867233276 },
			 },

		},
		
		light_attack_right = {
			anim_event = "attack_swing_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod * 1.4,
			kind = "sweep",
			range_mod = 0.85,
			sweep_z_offset = 0.0,
			forced_interpolation = 1/2,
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
				
				external_multiplier = 0.85,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.45, end_time = 1.0, action="action_one", sub_action = "default_left" },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.27,
			damage_window_end = 0.37,
			
			dedicated_target_range = 2.75,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_dagger_hit",
			no_damage_impact_sound_event = "stab_hit_armour",
			
			hit_effect = "melee_hit_dagger",
			weapon_action_hand = "left",
			impact_axis = Vector3Box(0,0,1),
			
			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			
			damage_profile = "light_fencer_stab_diag",
			
			invert_attack_direction = true,
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.6, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			baked_sweep = {
				{ 0.23666666666666669, -0.56256198883056641, 0.30398941040039063, -0.26064252853393555, 0.70835143327713013, 0.4181801974773407, -0.54602819681167603, 0.15879800915718079 },
				{ 0.26444444444444448, -0.53102970123291016, 0.36661911010742188, -0.22564840316772461, 0.59745234251022339, 0.44980692863464355, -0.58790469169616699, 0.30837073922157288 },
				{ 0.29222222222222222, -0.45894145965576172, 0.47771644592285156, -0.18834304809570313, 0.66040313243865967, 0.40003740787506104, -0.53467172384262085, 0.34345874190330505 },
				{ 0.32000000000000001, -0.18208789825439453, 0.66907691955566406, -0.098172664642333984, 0.85385638475418091, 0.094875946640968323, -0.51124334335327148, -0.023624183610081673 },
				{ 0.3477777777777778, 0.20493888854980469, 0.64342498779296875, 0.043390750885009766, 0.75151205062866211, -0.24892260134220123, -0.42622649669647217, -0.43771934509277344 },
				{ 0.37555555555555553, 0.45666885375976563, 0.3166046142578125, 0.13054800033569336, 0.43497070670127869, -0.5087287425994873, -0.29060268402099609, -0.68377310037612915 },
				{ 0.40333333333333332, 0.50262832641601563, 0.079685211181640625, 0.18315839767456055, 0.27921313047409058, -0.64275842905044556, -0.1202886626124382, -0.70315879583358765 },
			 },

		},
		
		light_attack_quick_left = {
			uninterruptible = true,
			anim_event = "attack_swing_down_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod * 1.5,
			kind = "sweep",
			range_mod = 0.85,
			sweep_z_offset = 0.0,
			forced_interpolation = 1/2,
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
				
				external_multiplier = 0.85,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.37, end_time = 1.0, action="action_one", sub_action = "default_left_last" },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.22,
			damage_window_end = 0.33,
			
			dedicated_target_range = 2.75,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_dagger_hit",
			no_damage_impact_sound_event = "stab_hit_armour",
			
			hit_effect = "melee_hit_dagger",
			weapon_action_hand = "left",
			impact_axis = Vector3Box(0,0,1),
			
			additional_critical_strike_chance = 0.1,

			use_precision_sweep = true,
			
			damage_profile = "light_fencer_stab_diag",
			
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.6, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			baked_sweep = {
				{ 0.18666666666666668, 0.3327484130859375, 0.31133270263671875, -0.25787210464477539, 0.66944891214370728, -0.45869693160057068, 0.39027923345565796, 0.43487635254859924 },
				{ 0.21611111111111111, 0.34698390960693359, 0.41798019409179688, -0.205841064453125, 0.69086170196533203, -0.38759928941726685, 0.52066642045974731, 0.31840774416923523 },
				{ 0.24555555555555555, 0.23810195922851563, 0.62063407897949219, -0.13796091079711914, 0.71780580282211304, -0.32750618457794189, 0.60204088687896729, 0.12264310568571091 },
				{ 0.27500000000000002, -0.046785354614257813, 0.70924758911132813, -0.034186363220214844, 0.75980383157730103, -0.070567026734352112, 0.60845017433166504, -0.21796080470085144 },
				{ 0.30444444444444446, -0.37763404846191406, 0.58562660217285156, 0.012703895568847656, 0.56578665971755981, 0.32157495617866516, 0.42217683792114258, -0.63106399774551392 },
				{ 0.3338888888888889, -0.58111000061035156, 0.22365570068359375, 0.013045310974121094, 0.41206976771354675, 0.39841228723526001, 0.080618903040885925, -0.81545495986938477 },
				{ 0.36333333333333334, -0.5511932373046875, 0.19031906127929688, 0.012472629547119141, 0.33772736787796021, 0.3924928605556488, 0.021995687857270241, -0.85522270202636719 },
			 },

		},
		
		light_attack_last = {
			anim_event = "attack_swing_down_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod * 1.55,
			kind = "sweep",
			range_mod = 0.85,
			sweep_z_offset = 0.0,
			forced_interpolation = 1/2,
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
				
				external_multiplier = 0.85,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.67, end_time = 1.0, action="action_one", sub_action = "default" },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.27,
			damage_window_end = 0.42,
			
			dedicated_target_range = 2.75,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_dagger_hit",
			no_damage_impact_sound_event = "stab_hit_armour",
			
			hit_effect = "melee_hit_dagger",
			weapon_action_hand = "right",
			impact_axis = Vector3Box(0,0,1),
			
			additional_critical_strike_chance = 0.1,

			use_precision_sweep = true,
			
			damage_profile = "light_fencer_stab_diag",
			
			invert_attack_direction = true,
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.6, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			baked_sweep = {
				{ 0.23666666666666669, -0.40548324584960938, 0.17862319946289063, -0.27553606033325195, 0.7778472900390625, -0.26793250441551208, 0.53507345914840698, 0.19199517369270325 },
				{ 0.27277777777777779, -0.39126300811767578, 0.32956695556640625, -0.26798391342163086, 0.76877182722091675, -0.39641925692558289, 0.44503515958786011, 0.23191693425178528 },
				{ 0.30888888888888888, -0.32100868225097656, 0.48930931091308594, -0.19521617889404297, 0.6063728928565979, -0.59089827537536621, 0.32493585348129272, 0.42138805985450745 },
				{ 0.34499999999999997, 0.18614292144775391, 0.71857643127441406, 0.028214931488037109, 0.26135212182998657, 0.63397341966629028, 0.58443313837051392, -0.43383264541625977 },
				{ 0.38111111111111107, 0.47573757171630859, 0.28493881225585938, 0.032546520233154297, 0.57498860359191895, 0.15836785733699799, 0.76021885871887207, -0.25763344764709473 },
				{ 0.41722222222222216, 0.52586650848388672, -0.10405349731445313, 0.0097832679748535156, 0.76951408386230469, -0.092290028929710388, 0.62560594081878662, -0.089150518178939819 },
				{ 0.45333333333333331, 0.50604248046875, -0.31912612915039063, 0.042766094207763672, 0.7780601978302002, -0.10612844675779343, 0.61766409873962402, -0.043014220893383026 },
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
				
				external_multiplier = 1.15,
				end_time = 0.3,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.2, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window= 0.0},
				{ input="action_one_hold", start_time = 0.2, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window= 0.0},
				{ input="action_one_hold", start_time = 0.2, end_time = 0.8, action = "action_one", sub_action = "push_stab", doubleclick_window= 0.0, hold_required = {"action_two_hold","action_one_hold"} },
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
			
			
			impact_sound_event = "slashing_dagger_hit",
			no_damage_impact_sound_event = "slashing_dagger_hit_armour",
			
			chain_condition_func = function( attacker_unit, input_extension )
				local status_extension = ScriptUnit.extension( attacker_unit, "status_system" )

				return not status_extension:fatigued()
			end,
			
			damage_profile_inner = "light_push",
			damage_profile_outer = "light_push",
			fatigue_cost = "action_stun_push",
			
			charge_value = "action_push",
			weapon_action_hand = "right",
		},
		
		push_stab = {
			anim_event = "push_stab",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			kind = "sweep",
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
				{ input="action_one_hold", start_time = 0.4, action="action_one", sub_action = "default", release_required = "action_two_hold", doubleclick_window= 0.0},
				{ input="action_one", start_time = 0.5, action="action_one", sub_action = "light_attack_quick_left", release_required = "action_two_hold", doubleclick_window= 0.0 },
				{ input="action_two_hold", start_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.26,
			damage_window_end = 0.35,
			
			dedicated_target_range = 2.75,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "stab_hit",
			no_damage_impact_sound_event = "stab_hit_armour",
			
			hit_effect = "melee_hit_dagger",
			
			additional_critical_strike_chance = 0.1,

			use_precision_sweep = true,
			
			damage_profile = "light_fencer_stab",
			
			attack_direction ="up",
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			baked_sweep = {
				{ 0.22666666666666668, 0.38049983978271484, -0.1367950439453125, 0.0019741058349609375, 0.25994804501533508, 0.65466970205307007, 0.62579983472824097, -0.33497637510299683 },
				{ 0.25277777777777777, 0.27661323547363281, 0.19283676147460938, 0.0018553733825683594, 0.26811489462852478, 0.64415836334228516, 0.63623464107513428, -0.32921090722084045 },
				{ 0.27888888888888891, 0.17310810089111328, 0.49978256225585938, -0.014312744140625, 0.26977509260177612, 0.64978033304214478, 0.62243354320526123, -0.34290438890457153 },
				{ 0.30499999999999999, 0.14228725433349609, 0.58517646789550781, -0.024164676666259766, 0.26694467663764954, 0.65156030654907227, 0.62107330560684204, -0.34420597553253174 },
				{ 0.33111111111111108, 0.14343929290771484, 0.58582687377929688, -0.021355152130126953, 0.26800063252449036, 0.64540272951126099, 0.61884844303131104, -0.35868868231773376 },
				{ 0.35722222222222222, 0.14167881011962891, 0.58714866638183594, -0.021067619323730469, 0.27047649025917053, 0.64235973358154297, 0.61636418104171753, -0.36648565530776978 },
				{ 0.3833333333333333, 0.13605213165283203, 0.59202194213867188, -0.022211551666259766, 0.26867514848709106, 0.64167451858520508, 0.6140177845954895, -0.37289360165596008 },
			 },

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
				
				external_multiplier = 0.9,
				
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
weapon_template.display_unit = "units/weapons/weapon_display/display_dual_daggers"
weapon_template.buff_type = "MELEE_1H"
weapon_template.weapon_type = "DUAL_DAGGER_1H"
weapon_template.max_fatigue_points = 4
weapon_template.dodge_count = 6
weapon_template.block_angle = 40
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.5
weapon_template.outer_block_fatigue_point_multiplier = 2
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.35 },
	change_dodge_speed = { external_optional_multiplier = 1.35 },
}


weapon_template.wield_anim = "to_dual_daggers"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/dual_daggers"

weapon_template.attack_meta_data = {
	tap_attack = {
		arc = 0,
	},
	hold_attack = {
		arc = 0,
	}
}

weapon_template.defense_meta_data = {
	push = "light"
}

weapon_template.aim_assist_settings = {
	base_multiplier = 0,
	no_aim_input_multiplier = 0,
	max_range = 5,
	effective_max_range = 4,
	target_node = "j_neck",
	breed_scalars = {
		skaven_storm_vermin = 1,
		skaven_slave = 1.0,  
		skaven_clan_rat = 1.0,
	},
}

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	0,
		[DamageTypes.CLEAVE] = 			0,
		[DamageTypes.SPEED] = 			7,
		[DamageTypes.STAGGER] = 		0,
		[DamageTypes.DAMAGE] = 			4,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	5,
		[DamageTypes.CLEAVE] = 			1,
		[DamageTypes.SPEED] = 			5,
		[DamageTypes.STAGGER] = 		0,
		[DamageTypes.DAMAGE] = 			5,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_fast_attacks",
	"weapon_keyword_headshotting",
	"weapon_keyword_damage_over_time",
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


weapon_template.wwise_dep_right_hand = { "wwise/one_handed_daggers" }
weapon_template.wwise_dep_left_hand = { "wwise/one_handed_daggers" }





return { ["dual_wield_daggers_template_1"] = table.clone(weapon_template) }



local push_radius = 2.4
local time_mod = 0.85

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
				
				external_multiplier = 0.85,
				end_time = 0.4,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.4,
				
				external_multiplier = 1.1,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.45, action="action_one", sub_action = "heavy_attack_left", force_release_input = "action_one_hold"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.5, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.6, action="action_one", sub_action = "heavy_attack_left"},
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
				
				external_multiplier = 0.85,
				end_time = 0.4,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.4,
				
				external_multiplier = 1.1,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_stab", force_release_input = "action_one_hold"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.5, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.6, action="action_one", sub_action = "heavy_attack_stab"},
			},
		},
		default_last_1 = {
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
				
				external_multiplier = 0.85,
				end_time = 0.4,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.4,
				
				external_multiplier = 1.1,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_stab_1"},
				{ input="action_one_release", start_time = 0.45, action="action_one", sub_action = "heavy_attack_stab", force_release_input = "action_one_hold"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.5, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.6, action="action_one", sub_action = "heavy_attack_stab"},
			},
		},
		default_last_2 = {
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
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_stab_2"},
				{ input="action_one_release", start_time = 0.45, action="action_one", sub_action = "heavy_attack_stab", force_release_input = "action_one_hold"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.5, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.6, action="action_one", sub_action = "heavy_attack_stab"},
			},
		},
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		heavy_attack_stab = {
			anim_event = "attack_swing_heavy",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod * 1.1,
			kind = "sweep",
			range_mod = 1.35,
			range_mod_add = 0.25,







			
			width_mod = 15,
			height_mod = 3,
			sweep_z_offset = 0,
			

			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.75,
				end_time = 0.3,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.5,
				end_time = 0.75,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.5, action="action_one", sub_action = "default", release_required = "action_one_hold", doubleclick_window = 0.0 },
				{ input="action_one_hold", start_time = 0.5, action="action_one", sub_action = "default", release_required = "action_one_hold", doubleclick_window = 0.0 },
				{ input="action_two_hold", start_time = 0.6, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.15, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,

			headshot_multiplier = 3,
			
			critical_strike =
			{
				critical_damage_attack_template = "heavy_stab_fencer",
			},
			
			damage_window_start = 0.24,
			damage_window_end = 0.33,
			push_radius = 3.0,
			hit_effect = "melee_hit_sword_1h",
			first_person_hit_anim = "hit_right_shake",
			
			
			hit_shield_stop_anim = "attack_hit",
			
			dedicated_target_range = 2.8,
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			
			damage_profile = "heavy_slashing_smiter_stab_polearm",
			
			impact_sound_event = "stab_hit",
			no_damage_impact_sound_event = "stab_hit_armour",

			baked_sweep = {
				{ 0.20666666666666667, 0.66401576995849609, -0.61396026611328125, -0.12921333312988281, 0.38591229915618896, 0.57272398471832275, 0.52398145198822021, -0.49850010871887207 },
				{ 0.23277777777777778, 0.59694862365722656, -0.39213943481445313, -0.067030906677246094, 0.32414761185646057, 0.59684985876083374, 0.5862688422203064, -0.44157379865646362 },
				{ 0.25888888888888889, 0.42762279510498047, 0.20093154907226563, -0.037354469299316406, 0.25319302082061768, 0.65015906095504761, 0.61472862958908081, -0.36782500147819519 },
				{ 0.28500000000000003, 0.26378345489501953, 0.79138755798339844, -0.029598236083984375, 0.18234676122665405, 0.6773831844329834, 0.64483720064163208, -0.3034578263759613 },
				{ 0.31111111111111112, 0.21618270874023438, 0.93564605712890625, -0.03191375732421875, 0.15353392064571381, 0.68715900182723999, 0.65320903062820435, -0.27849209308624268 },
				{ 0.3372222222222222, 0.21421337127685547, 0.94182395935058594, -0.03301239013671875, 0.15073946118354797, 0.68840533494949341, 0.65364921092987061, -0.27589577436447144 },
				{ 0.36333333333333334, 0.21832084655761719, 0.93436622619628906, -0.032556533813476563, 0.15242703258991241, 0.68750953674316406, 0.65384846925735474, -0.27672880887985229 },
			 },

		},
		
		heavy_attack_left = {
			anim_event = "attack_swing_heavy_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod * 1.15,
			kind = "sweep",
			range_mod = 1.35,
			width_mod = 25,
			sweep_z_offset = 0.05,
			weapon_up_offset_mod = 0.25,

			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.85,
				end_time = 0.3,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.5,
				end_time = 0.75,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, action="action_one", sub_action = "default_last_1", release_required = "action_one_hold", doubleclick_window = 0.0 },
				{ input="action_one_hold", start_time = 0.65, action="action_one", sub_action = "default_last_1", release_required = "action_one_hold", doubleclick_window = 0.0 },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default", doubleclick_window = 0.0 },
				{ input="action_two_hold", start_time = 0.6, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.15, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			
			damage_window_start = 0.3,
			damage_window_end = 0.41,
			hit_effect = "melee_hit_sword_1h",
			first_person_hit_anim = "hit_left_shake",
			hit_stop_anim = "attack_hit",
			hit_armor_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit",
			
			dedicated_target_range = 2.8,
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "heavy_slashing_linesman_polearm",
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			charge_value = "heavy_attack",

			baked_sweep = {
				{ 0.26666666666666666, -0.38995552062988281, 0.24355888366699219, 0.025786399841308594, -0.31145113706588745, 0.54301989078521729, -0.080203145742416382, -0.77569007873535156 },
				{ 0.2961111111111111, -0.36485767364501953, 0.29404449462890625, 0.013394355773925781, -0.23834790289402008, 0.55756038427352905, -0.048646911978721619, -0.79369401931762695 },
				{ 0.32555555555555554, -0.32089424133300781, 0.3782806396484375, 0.010013580322265625, -0.12837426364421844, 0.56191998720169067, 0.0045351553708314896, -0.81715691089630127 },
				{ 0.35499999999999998, -0.0036525726318359375, 0.72707748413085938, -0.029292106628417969, 0.32776227593421936, 0.46352848410606384, 0.2344159334897995, -0.78915297985076904 },
				{ 0.38444444444444442, 0.50705099105834961, 0.71427345275878906, -0.23909473419189453, 0.70758140087127686, 0.21253202855587006, 0.40954795479774475, -0.5351908802986145 },
				{ 0.41388888888888886, 0.6212005615234375, 0.62517356872558594, -0.30814266204833984, 0.76509946584701538, 0.14792923629283905, 0.43076932430267334, -0.45516759157180786 },
				{ 0.4433333333333333, 0.61468315124511719, 0.61643600463867188, -0.31725883483886719, 0.75264155864715576, 0.16598930954933167, 0.42473822832107544, -0.47494801878929138 },
			 },

		},
		
		
		
		light_attack_left = {
			uninterruptible = true,
			anim_event = "attack_swing_down_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.05,
			total_time = 2.5,
			kind = "sweep",
			range_mod = 1.35,
			range_mod_add = 0.25,







			
			width_mod = 20,
			height_mod = 3,
			sweep_z_offset = 0,
			

			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.3,
				end_time = 0.25,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.25,
				
				external_multiplier = 0.7,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.45, end_time = 1, action="action_one", sub_action = "default_last_1", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.45, end_time = 1, action="action_one", sub_action = "default_last_1", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},






			
			damage_window_start = 0.35,
			damage_window_end = 0.37,
			

			
			dedicated_target_range = 2.8,
			
			hit_effect = "melee_hit_sword_1h",
			
			
			hit_armor_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit",
			
			
			impact_sound_event = "stab_hit",
			no_damage_impact_sound_event = "stab_hit_armour",
			
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			
			damage_profile = "medium_slashing_smiter_stab_elf",
			
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 

			baked_sweep = {
				{ 0.27666666666666667, 0.44409847259521484, -1.1655235290527344, -0.012271881103515625, 0.40781682729721069, 0.61224859952926636, 0.52081543207168579, -0.43311485648155212 },
				{ 0.29444444444444445, 0.44540166854858398, -1.0569114685058594, -0.011190414428710938, 0.40806323289871216, 0.6135261058807373, 0.51738089323043823, -0.43518638610839844 },
				{ 0.31222222222222223, 0.43065547943115234, -0.54865646362304688, 0.055171966552734375, 0.29946959018707275, 0.6782490611076355, 0.57172089815139771, -0.35132813453674316 },
				{ 0.32999999999999996, 0.38078880310058594, 0.14623260498046875, -0.0040311813354492188, 0.26424843072891235, 0.69343209266662598, 0.60764306783676147, -0.28300997614860535 },
				{ 0.34777777777777774, 0.17403793334960938, 0.72034072875976563, -0.018896102905273438, 0.11460612714290619, 0.68604373931884766, 0.67328894138336182, -0.25078180432319641 },
				{ 0.36555555555555552, 0.14225482940673828, 0.85436248779296875, -0.051205635070800781, 0.14402459561824799, 0.67831188440322876, 0.68336892127990723, -0.22837866842746735 },
				{ 0.3833333333333333, 0.15811920166015625, 0.71027755737304688, -0.0487518310546875, 0.13962219655513763, 0.6800352931022644, 0.68200159072875977, -0.23006828129291534 },
			 },

		},
		
		
		light_attack_right = {
			uninterruptible = true,
			anim_event = "attack_swing_down_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.2,
			total_time = 2.5,
			kind = "sweep",
			range_mod = 1.35,
			weapon_up_offset_mod = 0.25,
			width_mod = 20,
			height_mod = 4,
			sweep_z_offset = 0.05,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.3,
				end_time = 0.25,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.25,
				
				external_multiplier = 0.7,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.55, end_time = 1.8, action="action_one", sub_action = "default_last_2", release_required = "action_one_hold"  },
				{ input="action_one_hold", start_time = 0.55, end_time = 1.8, action="action_one", sub_action = "default_last_2", release_required = "action_one_hold"  },
				{ input="action_one", start_time = 1.8, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.25,
			damage_window_end = 0.35,
			
			dedicated_target_range = 2.8,
			
			
			hit_stop_anim = "attack_hit",
			hit_armor_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_effect = "melee_hit_sword_1h",
			
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			damage_profile = "medium_slashing_linesman_spear",
			
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 

			baked_sweep = {
				{ 0.21666666666666667, -0.24227142333984375, 0.24955177307128906, -0.32523250579833984, -0.3265780508518219, 0.7591557502746582, -0.27207085490226746, -0.49295723438262939 },
				{ 0.24444444444444444, -0.25088310241699219, 0.32937431335449219, -0.31992721557617188, -0.22955787181854248, 0.80077940225601196, -0.17664530873298645, -0.52426326274871826 },
				{ 0.2722222222222222, -0.013574600219726563, 0.66122245788574219, -0.19697952270507813, 0.061055727303028107, 0.81182163953781128, 0.26823198795318604, -0.51504319906234741 },
				{ 0.29999999999999999, 0.26749467849731445, 0.75210952758789063, -0.044962882995605469, 0.2204701155424118, 0.68301337957382202, 0.52577108144760132, -0.45656377077102661 },
				{ 0.32777777777777778, 0.54975795745849609, 0.7025299072265625, 0.07909393310546875, 0.3454209566116333, 0.51429879665374756, 0.70440572500228882, -0.34640112519264221 },
				{ 0.35555555555555551, 0.78127717971801758, 0.31260871887207031, 0.13938331604003906, 0.47424247860908508, 0.2292875200510025, 0.82826077938079834, -0.19106379151344299 },
				{ 0.3833333333333333, 0.81801080703735352, 0.20461463928222656, 0.025803565979003906, 0.5458720326423645, 0.17919017374515533, 0.8019561767578125, -0.16364891827106476 },
			 },

		},
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
			
		
		
		
			
		
		
		
			
		
			
			
		

		

		
			
		
		
		
		
		
		
		
		light_attack_stab_1 = {
			uninterruptible = true,
			anim_event = "attack_swing_down_left_axe",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.05,
			total_time = 2.5,
			kind = "sweep",

			range_mod = 1.4, 
			range_mod_add = 0.25,
			





			
			width_mod = 20,
			height_mod = 3,
			


			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.3,
				end_time = 0.25,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.25,
				
				external_multiplier = 0.7,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.425, end_time = 1.0, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.425, end_time = 1.0, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.35, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.35, action="action_wield", sub_action = "default"},
			},






			
			damage_window_start = 0.25,
			damage_window_end = 0.30,
			

			
			dedicated_target_range = 2.8,
			
			
			
			hit_armor_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit",
			
			
			impact_sound_event = "stab_hit",
			no_damage_impact_sound_event = "stab_hit_armour",
			
			hit_effect = "melee_hit_sword_1h",
			
			
			

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			
			damage_profile = "medium_slashing_smiter_stab_elf",
			
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 

			baked_sweep = {
				{ 0.16666666666666669, 0.23742055892944336, 0.21167564392089844, -0.23655796051025391, 0.39209416508674622, 0.58069002628326416, 0.49087116122245789, -0.51779031753540039 },
				{ 0.19444444444444445, 0.13166522979736328, 0.73309326171875, -0.22345638275146484, 0.39762982726097107, 0.59860712289810181, 0.50095856189727783, -0.48228678107261658 },
				{ 0.22222222222222224, 0.077830314636230469, 0.82443428039550781, -0.10752010345458984, 0.39718762040138245, 0.53123599290847778, 0.55134272575378418, -0.50601524114608765 },
				{ 0.25, 0.080598831176757813, 0.81856536865234375, -0.10806751251220703, 0.39869230985641479, 0.53015607595443726, 0.55241930484771729, -0.50478893518447876 },
				{ 0.27777777777777779, 0.08130645751953125, 0.81792259216308594, -0.10836696624755859, 0.404417484998703, 0.52587467432022095, 0.54749345779418945, -0.5100521445274353 },
				{ 0.30555555555555558, 0.081795692443847656, 0.817169189453125, -0.10863399505615234, 0.42370089888572693, 0.51053941249847412, 0.5285259485244751, -0.52961069345474243 },
				{ 0.33333333333333331, 0.082912445068359375, 0.81523895263671875, -0.10933399200439453, 0.43068936467170715, 0.50481253862380981, 0.52195775508880615, -0.53593945503234863 },
			 },

		},
		
		
		light_attack_stab_2 = {
			uninterruptible = true,
			anim_event = "attack_swing_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.15,
			total_time = 2.5,
			kind = "sweep",
			range_mod = 1.35,
			range_mod_add = 0.25,






			
			width_mod = 20,
			height_mod = 3,
			sweep_z_offset = 0,
			

			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.3,
				end_time = 0.25,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.25,
				
				external_multiplier = 0.7,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.34, end_time = 1.0, action="action_one", sub_action = "default", release_required = "action_one_hold"  },
				{ input="action_one_hold", start_time = 0.34, end_time = 1.0, action="action_one", sub_action = "default", release_required = "action_one_hold"  },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.35, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.35, action="action_wield", sub_action = "default"},
			},






			
			damage_window_start = 0.2,
			damage_window_end = 0.3,
			

			
			dedicated_target_range = 2.8,
			
			
			
			hit_armor_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit",
			
			
			impact_sound_event = "stab_hit",
			no_damage_impact_sound_event = "stab_hit_armour",
			
			hit_effect = "melee_hit_sword_1h",
			
			
			

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			
			damage_profile = "medium_slashing_smiter_stab_elf",
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 

			baked_sweep = {
				{ 0.11666666666666667, 0.21761322021484375, -0.50214385986328125, -0.36545848846435547, 0.46234118938446045, 0.6123386025428772, 0.48508653044700623, -0.41949152946472168 },
				{ 0.15277777777777779, 0.11975479125976563, 0.30142784118652344, -0.24977016448974609, 0.38197857141494751, 0.54240155220031738, 0.5822683572769165, -0.46995380520820618 },
				{ 0.18888888888888888, 0.015842437744140625, 0.83324050903320313, -0.17376422882080078, 0.50909745693206787, 0.37253773212432861, 0.45317810773849487, -0.62981349229812622 },
				{ 0.22499999999999998, 0.0014591217041015625, 0.86175155639648438, -0.17170619964599609, 0.5215185284614563, 0.36783134937286377, 0.43378683924674988, -0.63604056835174561 },
				{ 0.26111111111111107, -0.0037527084350585938, 0.86393356323242188, -0.17154216766357422, 0.52320826053619385, 0.36752218008041382, 0.43426662683486938, -0.63450229167938232 },
				{ 0.29722222222222217, -0.0031423568725585938, 0.86984443664550781, -0.17011547088623047, 0.52377849817276001, 0.36664539575576782, 0.43229737877845764, -0.63588225841522217 },
				{ 0.33333333333333331, 0.0002994537353515625, 0.87255668640136719, -0.16924858093261719, 0.52363330125808716, 0.3650965690612793, 0.4298117458820343, -0.63857227563858032 },
			 },

		},
		
		light_attack_bopp = {
			uninterruptible = true,
			anim_event = "push_stab",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.2,
			total_time = 2.5,
			kind = "sweep",
			range_mod = 1.35,
			weapon_up_offset_mod = 0.25,
			width_mod = 20,
			height_mod = 4,
			sweep_z_offset = 0.20,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.3,
				end_time = 0.25,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.25,
				
				external_multiplier = 0.7,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.5, end_time = 1.8, action="action_one", sub_action = "default_last_1", release_required = "action_two_hold"  },
				{ input="action_one_hold", start_time = 0.5, end_time = 1.8, action="action_one", sub_action = "default_last_1", release_required = "action_two_hold"  },
				{ input="action_one", start_time = 1.8, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.23,
			damage_window_end = 0.35,
			
			dedicated_target_range = 2.8,
			
			
			hit_stop_anim = "attack_hit",
			hit_armor_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit",
			
			
			impact_sound_event = "slashing_hit",
			no_damage_impact_sound_event = "slashing_hit_armour",
			
			hit_effect = "melee_hit_sword_1h",
			
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			additional_critical_strike_chance = 0.0,

			
			
			damage_profile = "medium_slashing_linesman_spear",
			
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 

			baked_sweep = {
				{ 0.19666666666666668, -0.23923015594482422, 0.225982666015625, -0.30866813659667969, -0.26112234592437744, 0.77444881200790405, -0.35174429416656494, -0.45642104744911194 },
				{ 0.2277777777777778, -0.23633861541748047, 0.23248863220214844, -0.26551246643066406, -0.20681276917457581, 0.75303435325622559, -0.35681658983230591, -0.51268881559371948 },
				{ 0.25888888888888889, -0.279815673828125, 0.52386474609375, -0.19603061676025391, 0.049609698355197906, 0.76330280303955078, -0.057575415819883347, -0.64155501127243042 },
				{ 0.28999999999999998, 0.16223526000976563, 0.76241874694824219, -0.037133216857910156, 0.2692733108997345, 0.65012764930725098, 0.42858394980430603, -0.56669372320175171 },
				{ 0.32111111111111112, 0.41591119766235352, 0.77073478698730469, 0.027372360229492188, 0.34894436597824097, 0.56779241561889648, 0.5766633152961731, -0.47255599498748779 },
				{ 0.35222222222222221, 0.7910466194152832, 0.356536865234375, 0.0094690322875976563, 0.57312393188476563, 0.23903325200080872, 0.73995894193649292, -0.25855916738510132 },
				{ 0.3833333333333333, 0.82289409637451172, 0.2178192138671875, -0.061937332153320313, 0.60253965854644775, 0.1422412246465683, 0.74800437688827515, -0.23917120695114136 },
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
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.75,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.25, action="action_one", sub_action = "default", release_required = "action_two_hold" },
				{ input="action_one_hold", start_time = 0.25, action="action_one", sub_action = "default", release_required = "action_two_hold" },
				{ input="action_one_hold", start_time = 0.25, end_time = 0.8, action = "action_one", sub_action = "light_attack_bopp", doubleclick_window= 0.0, hold_required = {"action_two_hold","action_one_hold"} },
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
			},
			push_radius = push_radius,
			push_angle = 100,
			outer_push_angle = 180,
			dedicated_target_range = 2.8,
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
				
				external_multiplier = 0.8,
				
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
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.polearm
weapon_template.display_unit = "units/weapons/weapon_display/display_2h_spears_wood_elf"
weapon_template.wield_anim = "to_spear"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/spear"
weapon_template.buff_type = "MELEE_2H"
weapon_template.weapon_type = "POLEARM"
weapon_template.max_fatigue_points = 6
weapon_template.dodge_count = 3
weapon_template.block_angle = 180
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.5
weapon_template.outer_block_fatigue_point_multiplier = 2
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.15 },
	change_dodge_speed = { external_optional_multiplier = 1.15 },
}


weapon_template.attack_meta_data = {
	tap_attack = {
		arc = 0,
	},
	hold_attack = {
		arc = 2,
	}
}
weapon_template.aim_assist_settings = {
	base_multiplier = 0,
	no_aim_input_multiplier = 0,
	max_range = 5,
	effective_max_range = 4,
	breed_scalars = {
		skaven_storm_vermin = 1,
		skaven_slave = 0.5,  
		skaven_clan_rat = 0.5,
	},
}

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	1,
		[DamageTypes.CLEAVE] = 			3,
		[DamageTypes.SPEED] = 			4,
		[DamageTypes.STAGGER] = 		1,
		[DamageTypes.DAMAGE] = 			3,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	3,
		[DamageTypes.CLEAVE] = 			4,
		[DamageTypes.SPEED] = 			2,
		[DamageTypes.STAGGER] = 		2,
		[DamageTypes.DAMAGE] = 			4,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_fast_attacks",
	"weapon_keyword_versatile",
	"weapon_keyword_high_agility",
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





return { ["two_handed_spears_elf_template_1"] = table.clone(weapon_template) }
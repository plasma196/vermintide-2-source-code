


local push_radius = 2.5
local extra_range_add = 1.1
local time_mod = 0.9


local weapon_mode_normal = nil
local weapon_mode_charged = 1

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
				
				external_multiplier = 0.7,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.6, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ auto_chain=true, start_time = 0.6, action="action_one", sub_action = "heavy_attack_left"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},

		default_normal_pose = {
			anim_event = "attack_swing_charge_pose",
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
				
				external_multiplier = 0.7,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left_pose"},
				{ input="action_one_release", start_time = 0.6, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ auto_chain=true, start_time = 0.6, action="action_one", sub_action = "heavy_attack_left"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},

		default_left = {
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
				
				external_multiplier = 0.6,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right"},
				{ input="action_one_release", start_time = 0.6, action="action_one", sub_action = "heavy_attack_right"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_right"},
			},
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
				
				external_multiplier = 0.6,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_last"},
				{ input="action_one_release", start_time = 0.6, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_left"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		default_last = {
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
				
				external_multiplier = 0.6,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_up_right_last"},
				{ input="action_one_release", start_time = 0.6, action="action_one", sub_action = "heavy_attack_right"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_right"},
			},
			aim_assist_ramp_multiplier = 0.2, 
			aim_assist_max_ramp_multiplier = 0.4, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		
		heavy_attack_right = {
			uninterruptible = true,
			anim_event = "attack_swing_down_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			anim_time_scale = time_mod * 1.1,
			width_mod = 30,
			kind = "sweep",
			range_mod = extra_range_add * 1.4,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.0,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, action="action_one", sub_action = "default_right", release_required = "action_one_hold"},
				{ input="action_one_hold", start_time = 2.2, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.75, action="action_two", sub_action = "default"},
				
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.3,
			damage_window_end = 0.5,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			
			impact_sound_event = "cog_axe_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			charge_value = "heavy_attack",
				
			hit_effect = "melee_hit_axes_2h",
			
			

			use_precision_sweep = false,
			
			damage_profile = "heavy_slashing_smiter_executioner",

			baked_sweep = {
				{ 0.26666666666666666, -0.2115662693977356, 0.40229129791259766, 0.11554169654846191, -0.71052366495132446, -0.056465636938810349, 0.086728744208812714, -0.6960214376449585 },
				{ 0.31111111111111112, -0.17420077323913574, 0.42179584503173828, 0.11385989189147949, -0.65010535717010498, -0.040776833891868591, 0.07961060106754303, -0.75456112623214722 },
				{ 0.35555555555555557, -0.095880508422851563, 0.51424980163574219, 0.05380558967590332, -0.57709252834320068, 0.14896130561828613, -0.023577805608510971, -0.80263239145278931 },
				{ 0.40000000000000002, 0.02708590030670166, 0.59600543975830078, -0.068068981170654297, -0.39922022819519043, 0.31835919618606567, -0.092798024415969849, -0.85478603839874268 },
				{ 0.44444444444444442, 0.13259279727935791, 0.46024322509765625, -0.29836940765380859, 0.039847247302532196, 0.27095627784729004, 0.063259631395339966, -0.95968389511108398 },
				{ 0.48888888888888893, 0.082254290580749512, 0.077959060668945313, -0.25863480567932129, 0.84911739826202393, 0.086292184889316559, 0.24388031661510468, -0.46051675081253052 },
				{ 0.53333333333333333, 0.18428468704223633, -0.12858009338378906, -0.43176913261413574, 0.89763492345809937, 0.03377867117524147, 0.20743080973625183, -0.38740560412406921 },
			 },			
		},
		
		heavy_attack_left = {
			uninterruptible = true,
			anim_event = "attack_swing_down_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			anim_time_scale = time_mod * 1.1,
			width_mod = 30,
			kind = "sweep",
			range_mod = extra_range_add *  1.4,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.0,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 2, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.75, action="action_two", sub_action = "default"},
				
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
			
			
			
			impact_sound_event = "cog_axe_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_axes_2h",
			
			

			use_precision_sweep = false,
			charge_value = "heavy_attack",
			
			damage_profile = "heavy_slashing_smiter_executioner",

			baked_sweep = {
				{ 0.26666666666666666, 0.20002281665802002, 0.56011962890625, 0.11138796806335449, -0.68064838647842407, -0.15076157450675964, 0.17208169400691986, -0.6959717869758606 },
				{ 0.31111111111111112, 0.17410898208618164, 0.62283515930175781, 0.036095380783081055, -0.6208077073097229, -0.11256221681833267, 0.15769657492637634, -0.7596442699432373 },
				{ 0.35555555555555557, 0.087461471557617188, 0.73503494262695313, -0.16718792915344238, -0.42610085010528564, -0.091471470892429352, 0.12421617656946182, -0.89142662286758423 },
				{ 0.40000000000000002, -0.047141671180725098, 0.40078449249267578, -0.44517731666564941, 0.30826458334922791, -0.10261204093694687, -0.026605440303683281, -0.94537603855133057 },
				{ 0.44444444444444442, -0.057505488395690918, 0.23860645294189453, -0.30161261558532715, 0.77958095073699951, -0.089230157434940338, -0.13032348453998566, -0.60605877637863159 },
				{ 0.48888888888888893, -0.16644203662872314, 0.0554046630859375, -0.28522133827209473, 0.95015841722488403, -0.06215202808380127, -0.18474514782428741, -0.24332159757614136 },
				{ 0.53333333333333333, -0.18291616439819336, 0.022999763488769531, -0.27282023429870605, 0.97999882698059082, -0.046204548329114914, -0.18585151433944702, -0.054098233580589294 },
			 },			
		},

		
		light_attack_left = {
			anim_event = "attack_swing_up",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.8,
			
			kind = "sweep",
			range_mod = extra_range_add *  1.3,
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
				{ input="action_one", start_time = 0.65, action="action_one", sub_action = "default_left"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.6, action="action_two", sub_action = "default"},
				
				{ input="action_wield", start_time = 0.6, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.35,
			damage_window_end = 0.5,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			
			
			
			
			
			

			
			impact_sound_event = "cog_blunt_hit_special",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_2h",
			additional_hit_effects =  {
				"fx/coghammer_impact",
			},
			use_precision_sweep = false,

			damage_profile = "medium_blunt_tank_impact",
			
			hit_mass_count = TANK_HIT_MASS_COUNT,

			invert_attack_direction = true,

			baked_sweep = {
				{ 0.31666666666666665, 0.37423861026763916, 0.58127498626708984, -0.20066529512405396, 0.7442251443862915, -0.37621578574180603, 0.46924009919166565, 0.29052433371543884 },
				{ 0.35277777777777775, 0.22149372100830078, 0.62988471984863281, -0.15874451398849487, 0.82691514492034912, -0.15851706266403198, 0.51008409261703491, 0.1757780909538269 },
				{ 0.3888888888888889, 0.07932281494140625, 0.60094928741455078, -0.055633008480072021, 0.85020560026168823, -0.00059692759532481432, 0.49555149674415588, -0.17770417034626007 },
				{ 0.42499999999999999, -0.10826826095581055, 0.45558738708496094, -0.0092018246650695801, 0.66756141185760498, 0.2176109105348587, 0.40440067648887634, -0.58606082201004028 },
				{ 0.46111111111111114, -0.23037469387054443, 0.24475574493408203, -0.055428206920623779, 0.35670378804206848, 0.39477965235710144, 0.23739518225193024, -0.81274533271789551 },
				{ 0.49722222222222223, -0.17906928062438965, 0.17382431030273438, -0.17646974325180054, 0.14127856492996216, 0.47201848030090332, -0.024167919531464577, -0.86985909938812256 },
				{ 0.53333333333333333, -0.14319682121276855, 0.17606163024902344, -0.25607281923294067, 0.054749492555856705, 0.5002443790435791, -0.24972726404666901, -0.82728129625320435 },
			 },
			
		},

		
		light_attack_left_pose = {
			anim_event = "attack_swing_up_pose",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.8,
			
			kind = "sweep",
			range_mod = extra_range_add *  1.3,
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
				{ input="action_one", start_time = 0.65, action="action_one", sub_action = "default_left"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.6, action="action_two", sub_action = "default"},
				
				{ input="action_wield", start_time = 0.6, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.35,
			damage_window_end = 0.5,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			
			
			
			
			
			

			
			impact_sound_event = "cog_blunt_hit_special",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_2h",
			additional_hit_effects =  {
				"fx/coghammer_impact",
			},
			use_precision_sweep = false,

			damage_profile = "medium_blunt_tank_impact",
			
			hit_mass_count = TANK_HIT_MASS_COUNT,

			invert_attack_direction = true,

			baked_sweep = {
				{ 0.31666666666666665, 0.31037223339080811, 0.59045696258544922, -0.26579689979553223, 0.72239375114440918, -0.29107052087783813, 0.54948550462722778, 0.30247470736503601 },
				{ 0.35277777777777775, 0.1775137186050415, 0.63668155670166016, -0.19225668907165527, 0.7879757285118103, -0.14280153810977936, 0.57837766408920288, 0.15550331771373749 },
				{ 0.3888888888888889, 0.051915526390075684, 0.60415363311767578, -0.085484504699707031, 0.82738900184631348, -0.023444401100277901, 0.53068602085113525, -0.18234620988368988 },
				{ 0.42499999999999999, -0.12680041790008545, 0.45668125152587891, -0.040896415710449219, 0.69636386632919312, 0.19201868772506714, 0.41889646649360657, -0.55021107196807861 },
				{ 0.46111111111111114, -0.26615601778030396, 0.21436119079589844, -0.12140655517578125, 0.37910813093185425, 0.44307112693786621, 0.2820264995098114, -0.76185703277587891 },
				{ 0.49722222222222223, -0.19627839326858521, 0.14023017883300781, -0.22664093971252441, 0.17541848123073578, 0.53803908824920654, 0.081406749784946442, -0.82043600082397461 },
				{ 0.53333333333333333, -0.13591063022613525, 0.14649868011474609, -0.29386401176452637, 0.060552932322025299, 0.57939797639846802, -0.13043791055679321, -0.80225759744644165 },
			 },			
		},

		
		light_attack_right = {
			anim_event = "attack_swing_right_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.5,
			
			kind = "sweep",
			range_mod = extra_range_add *  1.3,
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
				{ input="action_one", start_time = 0.6, end_time = 1.8, action="action_one", sub_action = "default_right" },
				{ input="action_one", start_time = 1.5, action="action_one", sub_action = "default_right"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.6, action="action_two", sub_action = "default"},
				
				{ input="action_wield", start_time = 0.60, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.35,
			damage_window_end = 0.53,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",
			
			
			

			
			
			
			

			
			impact_sound_event = "cog_blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_2h",

			use_precision_sweep = false,
			
			damage_profile = "medium_blunt_tank",
			
			hit_mass_count = TANK_HIT_MASS_COUNT,

			invert_attack_direction = true,

			baked_sweep = {
				{ 0.31666666666666665, -0.16512191295623779, 0.41902637481689453, -0.12357282638549805, -0.35473594069480896, -0.43480953574180603, 0.77889364957809448, -0.28004962205886841 },
				{ 0.35777777777777775, 0.014032959938049316, 0.48970413208007813, -0.14508891105651855, -0.46682223677635193, -0.26358669996261597, 0.83257704973220825, -0.13933588564395905 },
				{ 0.3988888888888889, 0.16783201694488525, 0.48591232299804688, -0.1843559741973877, -0.51558274030685425, -0.020326634868979454, 0.85657739639282227, 0.0060419845394790173 },
				{ 0.44, 0.23536741733551025, 0.37369251251220703, -0.22095942497253418, -0.48317080736160278, 0.27520683407783508, 0.81442123651504517, 0.16590768098831177 },
				{ 0.48111111111111116, 0.33757781982421875, 0.095300674438476563, -0.31476402282714844, -0.23466949164867401, 0.69747859239578247, 0.51674365997314453, 0.43752685189247131 },
				{ 0.52222222222222225, 0.38459634780883789, -0.076630592346191406, -0.39172816276550293, 0.11856687068939209, -0.79323965311050415, -0.29416516423225403, -0.51978820562362671 },
				{ 0.56333333333333335, 0.34121823310852051, -0.19030284881591797, -0.36787962913513184, 0.13064886629581451, -0.8158949613571167, -0.11737420409917831, -0.55088084936141968 },
			 },			
		},
		
		light_attack_last = {
			anim_event = "attack_swing_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.8,
			
			kind = "sweep",
			range_mod = extra_range_add *  1.3,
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
				{ input="action_one", start_time = 0.65, action="action_one", sub_action = "default_last"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.6, action="action_two", sub_action = "default"},
				
				{ input="action_wield", start_time = 0.6, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.30,
			damage_window_end = 0.45,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",
		
			
			
			
			
			
			

			
			impact_sound_event = "cog_blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_2h",

			use_precision_sweep = false,
			
			damage_profile = "medium_blunt_tank",
			
			hit_mass_count = TANK_HIT_MASS_COUNT,

			invert_attack_direction = true,

			baked_sweep = {
				{ 0.26666666666666666, 0.35154640674591064, 0.61056137084960938, -0.013287782669067383, 0.34145396947860718, -0.57222485542297363, 0.68155723810195923, 0.30240345001220703 },
				{ 0.30277777777777776, 0.21344292163848877, 0.68653488159179688, -0.082805871963500977, 0.38672888278961182, -0.47263258695602417, 0.75396817922592163, 0.24205638468265533 },
				{ 0.33888888888888891, 0.0088877677917480469, 0.68772315979003906, -0.2301170825958252, 0.42069894075393677, -0.23887230455875397, 0.86610984802246094, 0.12572276592254639 },
				{ 0.375, -0.13148605823516846, 0.33794784545898438, -0.33221173286437988, 0.34915131330490112, 0.38807761669158936, 0.82304948568344116, -0.22378252446651459 },
				{ 0.41111111111111109, -0.037958502769470215, 0.21931171417236328, -0.22301840782165527, 0.10102070868015289, 0.768790602684021, 0.35491928458213806, -0.52229112386703491 },
				{ 0.44722222222222224, -0.099868893623352051, 0.15837764739990234, -0.24700427055358887, 0.064240626990795135, 0.78974443674087524, 0.27032071352005005, -0.54690355062484741 },
				{ 0.48333333333333334, -0.1390310525894165, 0.049882888793945313, -0.26990199089050293, 0.074733927845954895, 0.79073673486709595, 0.28017276525497437, -0.53912270069122314 },
			 },			
		},

		light_attack_up_right_last = {
			anim_event = "attack_swing_up_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.8,
			
			kind = "sweep",
			range_mod = extra_range_add *  1.3,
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
				{ input="action_one", start_time = 0.65, action="action_one", sub_action = "default_normal_pose" },
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.6, action="action_two", sub_action = "default"},
				
				{ input="action_wield", start_time = 0.6, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.30,
			damage_window_end = 0.45,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_shield_stop_anim = "attack_hit_shield",
		
			
				
			
			
			
			

			
			impact_sound_event = "cog_blunt_hit_special",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_2h",
			additional_hit_effects =  {
				"fx/coghammer_impact",
			},

			use_precision_sweep = false,
			
			damage_profile = "medium_blunt_tank_impact",
			
			hit_mass_count = TANK_HIT_MASS_COUNT,

			invert_attack_direction = true,

			baked_sweep = {
				{ 0.26666666666666666, -0.018985867500305176, 0.42251396179199219, -0.039867639541625977, 0.85626524686813354, 0.16141398251056671, -0.49023109674453735, -0.02070920355618 },
				{ 0.30277777777777776, 0.07023012638092041, 0.4202117919921875, -0.0021531581878662109, 0.82219529151916504, 0.011076490394771099, -0.539947509765625, -0.17980246245861053 },
				{ 0.33888888888888891, 0.2331087589263916, 0.2840118408203125, -0.024387359619140625, 0.64033043384552002, -0.2317727655172348, -0.43825125694274902, -0.58668047189712524 },
				{ 0.375, 0.33568012714385986, 0.099059104919433594, -0.059496879577636719, 0.40570268034934998, -0.28825408220291138, -0.16608624160289764, -0.85131090879440308 },
				{ 0.41111111111111109, 0.40175437927246094, -0.0743865966796875, -0.080709934234619141, 0.25576424598693848, -0.33797702193260193, 0.0094579197466373444, -0.90568578243255615 },
				{ 0.44722222222222224, 0.46564960479736328, -0.13145160675048828, -0.12792420387268066, 0.22943119704723358, -0.38507130742073059, -0.0062398002482950687, -0.89389175176620483 },
				{ 0.48333333333333334, 0.46444451808929443, -0.16685962677001953, -0.21241021156311035, 0.10743074864149094, -0.41462868452072144, -0.032831214368343353, -0.90303033590316772 },
			 },			
		},
		
		light_attack_bopp = {
			anim_event = "attack_swing_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 1.5,
			anim_time_scale = time_mod * 1.1,
			kind = "sweep",
			range_mod = extra_range_add *  1.4,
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
				{ input="action_one", start_time = 0.75, action="action_one", sub_action = "default_left", release_required = "action_two_hold"  },
				{ input="action_one_hold", start_time = 0.75, action="action_one", sub_action = "default_left", release_required = "action_two_hold"  },
				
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
			
			
			impact_sound_event = "cog_blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_2h",

			use_precision_sweep = false,
			
			damage_profile = "medium_blunt_tank",
			invert_attack_direction = true,

			baked_sweep = {
				{ 0.29666666666666669, 0.20107793807983398, 0.62213802337646484, -0.18470454216003418, 0.63656377792358398, -0.33073863387107849, 0.64663803577423096, 0.25934132933616638 },
				{ 0.33611111111111114, -0.019190192222595215, 0.56874370574951172, -0.18055987358093262, 0.68456292152404785, -0.14283502101898193, 0.71119946241378784, 0.071883104741573334 },
				{ 0.37555555555555559, -0.12409496307373047, 0.27196121215820313, -0.16562724113464355, 0.61773228645324707, 0.25825837254524231, 0.63455253839492798, -0.38607323169708252 },
				{ 0.41500000000000004, -0.035253405570983887, 0.13697528839111328, -0.15887546539306641, 0.27740272879600525, 0.58634042739868164, 0.27610501646995544, -0.70923811197280884 },
				{ 0.45444444444444443, -0.075845837593078613, 0.10315513610839844, -0.16436862945556641, 0.19519448280334473, 0.60834974050521851, 0.24793025851249695, -0.72824466228485107 },
				{ 0.49388888888888893, -0.11358177661895752, 0.059683799743652344, -0.17803096771240234, 0.16719637811183929, 0.61940401792526245, 0.24888458847999573, -0.72556221485137939 },
				{ 0.53333333333333333, -0.099410414695739746, 0.079718589782714844, -0.21016907691955566, 0.13351668417453766, 0.63587844371795654, 0.14564372599124908, -0.74606961011886597 },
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
				{ input="action_one_hold", start_time = 0.4, end_time = 0.8, action = "action_one", sub_action = "light_attack_bopp", doubleclick_window= 0.0, hold_required = {"action_two_hold","action_one_hold"} },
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
		
		
		
		default_charged = {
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
				
				external_multiplier = 0.2,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.35, action="action_one", sub_action = "light_attack_left_charged"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_left_charged"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.5, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_left_charged"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
		},
		default_left_charged = {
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
				
				external_multiplier = 0.2,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.35, action="action_one", sub_action = "light_attack_right_charged"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_right_charged"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.5, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_right_charged"},
			},
		},
		
		heavy_attack_right_charged = {
			uninterruptible = true,
			anim_event = "attack_swing_down_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			
			kind = "charged_sweep",
			range_mod = 1.30,
			width_mod = 30,
			sweep_z_offset = 0.10,
			weapon_up_offset_mod = 0.25,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.4,
				end_time = 0.2,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, action="action_one", sub_action = "default", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.7, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			critical_strike = {
			},
			
			
			damage_window_start = 0.35,
			damage_window_end = 0.5,
			push_radius = 3.0,
			hit_effect = "melee_hit_hammers_2h",
			first_person_hit_anim = "hit_right_shake",
			hit_stop_anim = "attack_hit",
			
			dedicated_target_range = 3.0,

			additional_critical_strike_chance = 0.0,
			
			use_precision_sweep = false,
			
			
			damage_profile = "heavy_blunt_smiter_burn_charge",
			overcharge_type = "cog_hammer_charge_light",
			
			

			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			impact_sound_event = "cog_blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			charge_value = "heavy_attack",
		},
		
		heavy_attack_left_charged = {
			uninterruptible = true,
			anim_event = "attack_swing_down_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			
			kind = "charged_sweep",
			range_mod = 1.30,
			width_mod = 30,
			sweep_z_offset = 0.05,
			weapon_up_offset_mod = 0.25,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.4,
				end_time = 0.2,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, action="action_one", sub_action = "default_left_charged", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.7, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			
			damage_window_start = 0.3,
			damage_window_end = 0.5,
			push_radius = 3.0,
			hit_effect = "melee_hit_hammers_2h",
			first_person_hit_anim = "hit_left_shake",
			hit_stop_anim = "attack_hit",
			
			dedicated_target_range = 3.0,

			additional_critical_strike_chance = 0.0,
			
			use_precision_sweep = true,
			
			
			damage_profile = "heavy_blunt_smiter_burn_charge",
			overcharge_type = "cog_hammer_charge_light",
			
			
			
			

			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			

			
			impact_sound_event = "cog_blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			charge_value = "heavy_attack",
		},
		
		light_attack_left_charged = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.0,
			total_time = 2.5,
			kind = "charged_sweep",
			range_mod = 1.3,
			width_mod = 30,
			weapon_up_offset_mod = 0.25,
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
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.5,
				
				external_multiplier = 0.4,
				end_time = 0.8,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.7, end_time = 1.8, action="action_one", sub_action = "default_left_charged" },
				{ input="action_one", start_time = 1.8, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.7, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, end_time = 0.3, action="action_wield", sub_action = "default"},
				
				{ input="action_wield", start_time = 0.75, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.30,
			damage_window_end = 0.45,
			
			dedicated_target_range = 2.85,
			hit_stop_anim = "attack_hit",
			hit_effect = "melee_hit_hammers_2h",
			
			
			impact_sound_event = "cog_blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			charge_value = "light_attack",

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			
			hit_mass_count = HEAVY_LINESMAN_HIT_MASS_COUNT,
			slide_armour_hit = true,
			
			
			damage_profile = "heavy_slashing_linesman_burn",
			overcharge_type = "cog_hammer_charge_light",

			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 
		},
		
		light_attack_right_charged = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.0,
			total_time = 2.5,
			kind = "charged_sweep",
			range_mod = 1.3,
			width_mod = 30,
			weapon_up_offset_mod = 0.25,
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
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.5,
				
				external_multiplier = 0.4,
				end_time = 0.8,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.7, end_time = 1.8, action="action_one", sub_action = "default_charged" },
				{ input="action_one", start_time = 1.8, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.7, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.3, action="action_two", sub_action = "default"},
				
				{ input="action_wield", start_time = 0.0, end_time = 0.3, action="action_wield", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.35,
			damage_window_end = 0.53,
			
			dedicated_target_range = 2.85,
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "cog_blunt_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_2h",
			charge_value = "light_attack",

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			
			
			hit_mass_count = HEAVY_LINESMAN_HIT_MASS_COUNT,
			slide_armour_hit = true,
			
			
			damage_profile = "heavy_slashing_linesman_burn",
			overcharge_type = "cog_hammer_charge_light",

			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 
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
				
				external_multiplier = 0.5,
				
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
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.coghammer
weapon_template.display_unit = "units/weapons/weapon_display/display_2h_axes"
weapon_template.wield_anim = "to_cog_hammer"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/cog_hammer"
weapon_template.buff_type = "MELEE_2H"
weapon_template.weapon_type = "AXE_2H"  
weapon_template.max_fatigue_points = 6
weapon_template.dodge_count = 2
weapon_template.block_angle = 90
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.5
weapon_template.outer_block_fatigue_point_multiplier = 2
weapon_template.sound_event_block_within_arc = "weapon_foley_blunt_2h_block_wood"
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.00 },
	change_dodge_speed = { external_optional_multiplier = 1.00 },
}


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
	breed_scalars = {
		skaven_storm_vermin = 1,
		skaven_slave = 0.5,  
		skaven_clan_rat = 0.5,
	},
}

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	3,
		[DamageTypes.CLEAVE] = 			4,
		[DamageTypes.SPEED] = 			4,
		[DamageTypes.STAGGER] = 		5,
		[DamageTypes.DAMAGE] = 			2,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	7,
		[DamageTypes.CLEAVE] = 			0,
		[DamageTypes.SPEED] = 			2,
		[DamageTypes.STAGGER] = 		6,
		[DamageTypes.DAMAGE] = 			6,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_high_damage",
	"weapon_keyword_shield_breaking",
	"weapon_keyword_armour_piercing",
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


weapon_template.wwise_dep_right_hand = { "wwise/coghammer" }
weapon_template.wwise_dep_left_hand = { "wwise/coghammer" }





return { ["two_handed_cog_hammers_template_1"] = table.clone(weapon_template) }
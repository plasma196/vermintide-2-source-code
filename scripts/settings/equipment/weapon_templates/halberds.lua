


local push_radius = 2.5
local time_mod = 0.8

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
				
				external_multiplier = 0.2,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_stab", force_release_input = "action_one_hold"  },
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.5, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_stab"},
			},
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
				
				external_multiplier = 0.2,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_stab"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_left", force_release_input = "action_one_hold" },
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.5, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_left"},
			},
		},
		default_last = {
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
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_last"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_stab", force_release_input = "action_one_hold" },
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.5, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_stab"},
			},
		},
		
		heavy_attack_stab = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			anim_time_scale = time_mod * 1.3,
			kind = "sweep",
			range_mod = 1.4,
			height_mod = 5,
			width_mod = 20,
			
			sweep_z_offset = 0.15,
			range_mod_add = 0.45,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.8,
				end_time = 0.2,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.2,
				
				external_multiplier = 1.4,
				end_time = 0.45,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.45,
				
				external_multiplier = 0.7,
				end_time = 0.7,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.5, action="action_one", sub_action = "default_right", release_required = "action_one_hold", doubleclick_window = 0.0 },
				{ input="action_one_hold", start_time = 0.5, action="action_one", sub_action = "default_right", release_required = "action_one_hold", doubleclick_window = 0.0 },
				{ input="action_two_hold", start_time = 0.45, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.15, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.45, action="action_wield", sub_action = "default"},

			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			critical_strike = {
			},
			
			damage_window_start = 0.12,
			damage_window_end = 0.27,
			push_radius = 3.0,
			hit_effect = "melee_hit_axes_2h",
			
			
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			dedicated_target_range = 3.0,
			
			

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			
			damage_profile = "heavy_slashing_smiter_stab_polearm",

			baked_sweep = {
				{ 0.08666666666666667, -0.16248130798339844, -0.55474662780761719, -0.42128002643585205, 0.5912480354309082, -0.14686381816864014, -0.030139734968543053, -0.79243195056915283 },
				{ 0.12277777777777779, -0.07331085205078125, -0.65816688537597656, -0.37710607051849365, 0.64485722780227661, -0.060670550912618637, -0.02842157706618309, -0.76136094331741333 },
				{ 0.15888888888888891, -0.017017364501953125, 0.12424850463867188, -0.28965115547180176, 0.63363230228424072, -0.030197039246559143, -0.022979667410254478, -0.77270317077636719 },
				{ 0.19500000000000001, -0.0019807815551757813, 0.64945602416992188, -0.22795599699020386, 0.63058757781982422, -0.008614501915872097, -0.012665213085711002, -0.77596694231033325 },
				{ 0.23111111111111113, -0.0092363357543945313, 1.1268281936645508, -0.15154623985290527, 0.63662600517272949, -0.0074226846918463707, -0.0088150156661868095, -0.77108663320541382 },
				{ 0.26722222222222225, -0.0039243698120117188, 1.3740525245666504, -0.13990414142608643, 0.65306681394577026, -0.0066504538990557194, -0.0062202811241149902, -0.75724554061889648 },
				{ 0.30333333333333334, -8.869171142578125e-05, 1.3459067344665527, -0.19730734825134277, 0.68029320240020752, -0.0064688632264733315, -0.0049495752900838852, -0.73289483785629272 },
			 },			
		},
		
		heavy_attack_left = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			anim_time_scale = time_mod * 1.1,
			kind = "sweep",
			range_mod = 1.4,
			width_mod = 35,
			height_mod = 5,
			sweep_z_offset = 0.5,
			weapon_up_offset_mod = 0.45,

			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.4,
				end_time = 0.3,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.7,
				end_time = 0.7,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, action="action_one", sub_action = "default", release_required = "action_one_hold", doubleclick_window = 0.0  },
				{ input="action_one_hold", start_time = 0.6, action="action_one", sub_action = "default", release_required = "action_one_hold", doubleclick_window = 0.0  },
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.15, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},

			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			
			damage_window_start = 0.18,
			damage_window_end = 0.35,
			push_radius = 3.0,
			hit_effect = "melee_hit_axes_2h",
			first_person_hit_anim = "hit_left_shake",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			dedicated_target_range = 3.0,
			
			

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = false,
			slide_armour_hit = true,
			damage_profile = "heavy_slashing_linesman_polearm",
			hit_mass_count = HEAVY_LINESMAN_HIT_MASS_COUNT,

			baked_sweep = {
				{ 0.14666666666666667, 0.48798274993896484, 0.35255241394042969, 0.042327165603637695, -0.1426415741443634, -0.35758486390113831, 0.0012036509579047561, -0.92292201519012451 },
				{ 0.18611111111111112, 0.33660793304443359, 0.65628480911254883, -0.043010115623474121, 0.15207144618034363, -0.43298101425170898, -0.13774792850017548, -0.87773984670639038 },
				{ 0.22555555555555556, -0.12134456634521484, 0.7726740837097168, -0.23418211936950684, 0.55353093147277832, -0.28703311085700989, -0.40417605638504028, -0.66922134160995483 },
				{ 0.26500000000000001, -0.34078788757324219, 0.23702430725097656, -0.43340986967086792, 0.73533493280410767, 0.084470152854919434, -0.45501112937927246, -0.49508810043334961 },
				{ 0.30444444444444441, -0.34797477722167969, 0.026262760162353516, -0.56433773040771484, 0.76785951852798462, 0.33325868844985962, -0.35020136833190918, -0.42034444212913513 },
				{ 0.34388888888888891, -0.32043266296386719, 0.0034298896789550781, -0.60617738962173462, 0.77837574481964111, 0.36261710524559021, -0.28632506728172302, -0.42503878474235535 },
				{ 0.3833333333333333, -0.29115390777587891, 0.021488666534423828, -0.62710142135620117, 0.79301851987838745, 0.31779402494430542, -0.22387579083442688, -0.46905037760734558 },
			 },			
		},
		
		light_attack_left = {
			uninterruptible = true,
			anim_event = "attack_swing_down_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.0,
			total_time = 2.5,
			kind = "sweep",
			range_mod = 1.2,
			weapon_up_offset_mod = 0.45,
			sweep_z_offset = 0.4,
			width_mod = 25,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.1,
				end_time = 0.3,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.5,
				end_time = 0.7,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, end_time = 1.4, action="action_one", sub_action = "default_right", release_required = "action_one_hold"  },
				{ input="action_one_hold", start_time = 0.65, end_time = 1.4, action="action_one", sub_action = "default_right", release_required = "action_one_hold"  },
				{ input="action_one", start_time = 1.4, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.0, end_time = 0.2, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},

			},
			damage_window_start = 0.30,
			damage_window_end = 0.45,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "attack_hit",
			hit_effect = "melee_hit_axes_2h",
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",

			additional_critical_strike_chance = 0.0,
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,

			use_precision_sweep = false,
			
			damage_profile = "medium_slashing_axe_linesman",
			
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 

			baked_sweep = {
				{ 0.26666666666666666, 0.51179027557373047, 0.21556615829467773, 0.20503437519073486, -0.18552605807781219, -0.30733361840248108, 0.074899598956108093, -0.93033123016357422 },
				{ 0.30277777777777776, 0.56913280487060547, 0.21643257141113281, 0.19821512699127197, -0.16076113283634186, -0.35259395837783813, 0.082942500710487366, -0.9181252121925354 },
				{ 0.33888888888888891, 0.59787654876708984, 0.28181052207946777, 0.19923543930053711, -0.16316238045692444, -0.38318002223968506, 0.089346669614315033, -0.90474766492843628 },
				{ 0.375, 0.073678970336914063, 0.84039926528930664, -0.16334593296051025, 0.47442945837974548, -0.3245948851108551, -0.31626299023628235, -0.75467383861541748 },
				{ 0.41111111111111109, -0.40804576873779297, 0.40513074398040771, -0.40495139360427856, 0.7458152174949646, -0.1932816356420517, -0.56487917900085449, -0.29548853635787964 },
				{ 0.44722222222222224, -0.52231502532958984, 0.26934337615966797, -0.4793010950088501, 0.74628287553787231, -0.036651298403739929, -0.58438563346862793, -0.31656283140182495 },
				{ 0.48333333333333334, -0.60358333587646484, 0.23621463775634766, -0.52122151851654053, 0.72129172086715698, 0.04449014738202095, -0.59006959199905396, -0.35996782779693604 },
			 },			
		},
		
		light_attack_down = {
			uninterruptible = true,
			anim_event = "attack_swing_down_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.0,
			total_time = 2.5,
			kind = "sweep",
			range_mod = 1.15,
			weapon_up_offset_mod = 0.45,
			width_mod = 25,
			sweep_z_offset = 0.20,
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
				
				external_multiplier = 0.5,
				end_time = 0.7,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.5, end_time = 0.6, action="action_one", sub_action = "default_last", release_required = "action_two_hold"  },
				{ input="action_one_hold", start_time = 0.5, end_time = 0.6, action="action_one", sub_action = "default_last", release_required = "action_two_hold"  },
				{ input="action_one", start_time = 0.6, end_time = 1.8, action="action_one", sub_action = "default_right", release_required = "action_two_hold" },
				{ input="action_one_hold", start_time = 0.6, end_time = 1.8, action="action_one", sub_action = "default_right", release_required = "action_two_hold" },
				{ input="action_one", start_time = 1.8, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.45, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.45, action="action_wield", sub_action = "default"},

			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.33,
			damage_window_end = 0.40,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "attack_hit",
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_axes_2h",

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			
			damage_profile = "medium_slashing_smiter_2h",
			
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 

			baked_sweep = {
				{ 0.29666666666666669, 0.17417716979980469, 0.097208261489868164, 0.19095408916473389, -0.46420493721961975, -0.039973493665456772, -0.10726000368595123, -0.87830018997192383 },
				{ 0.31944444444444448, 0.1612548828125, 0.23146438598632813, 0.25491845607757568, -0.24961911141872406, -0.071681365370750427, -0.10742717981338501, -0.95969343185424805 },
				{ 0.34222222222222226, 0.13608646392822266, 0.52743947505950928, 0.21119892597198486, 0.11195724457502365, -0.11613636463880539, -0.096891142427921295, -0.98213547468185425 },
				{ 0.36499999999999999, 0.03143310546875, 0.858664870262146, -0.1374976634979248, 0.55349135398864746, -0.11489960551261902, -0.090402476489543915, -0.81992244720458984 },
				{ 0.38777777777777778, -0.038243293762207031, 0.8807605504989624, -0.50970780849456787, 0.80070698261260986, -0.099927201867103577, -0.066227160394191742, -0.58693856000900269 },
				{ 0.41055555555555556, -0.047680854797363281, 0.83636748790740967, -0.61736917495727539, 0.87128406763076782, -0.093660555779933929, -0.060778990387916565, -0.47790971398353577 },
				{ 0.43333333333333335, -0.03940582275390625, 0.84925627708435059, -0.59363406896591187, 0.85327792167663574, -0.086162552237510681, -0.070261992514133453, -0.50946635007858276 },
			 },			
		},
		
		light_attack_stab = {
			uninterruptible = true,
			anim_event = "attack_swing_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.15,
			total_time = 2.5,
			kind = "sweep",
			range_mod = 1.2,
			range_mod_add = 0.45,
			sweep_z_offset = 0.15,
			width_mod = 25,
			height_mod = 5,
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.5,
				end_time = 0.3,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 1.2,
				end_time = 0.5,
				},
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.5,
				
				external_multiplier = 0.75,
				end_time = 0.6,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.5, end_time = 1.0, action="action_one", sub_action = "default_last", release_required = "action_one_hold"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action="action_one", sub_action = "default_last", release_required = "action_one_hold"  },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.45, action="action_two", sub_action = "default"},
				
				{ input="action_wield", start_time = 0.45, action="action_wield", sub_action = "default"},

			},
			damage_window_start = 0.20,
			damage_window_end = 0.3,
			
			dedicated_target_range = 2,
			
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_axes_2h",

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			
			damage_profile = "medium_slashing_smiter_stab",
			
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 

			baked_sweep = {
				{ 0.16666666666666669, 0.017722129821777344, -0.42114758491516113, -0.43412917852401733, 0.68693685531616211, 0.021293317899107933, 0.015340419486165047, -0.72624313831329346 },
				{ 0.19444444444444445, 0.009822845458984375, 0.11080360412597656, -0.33424150943756104, 0.67986178398132324, -0.031221523880958557, -0.024228112772107124, -0.73227471113204956 },
				{ 0.22222222222222224, 0.02475738525390625, 0.63813877105712891, -0.23926210403442383, 0.67255836725234985, -0.10867324471473694, -0.080883190035820007, -0.72753924131393433 },
				{ 0.25, 0.040157318115234375, 0.96768414974212646, -0.14778947830200195, 0.63959938287734985, -0.18191412091255188, -0.15272144973278046, -0.73109239339828491 },
				{ 0.27777777777777779, 0.025653839111328125, 1.0416704416275024, -0.12779641151428223, 0.63122808933258057, -0.19906297326087952, -0.19278810918331146, -0.72440171241760254 },
				{ 0.30555555555555558, 0.027342796325683594, 1.038071870803833, -0.12190306186676025, 0.62861305475234985, -0.19450719654560089, -0.19020041823387146, -0.72858518362045288 },
				{ 0.33333333333333331, 0.031952857971191406, 0.99668717384338379, -0.11631476879119873, 0.61104720830917358, -0.2059563547372818, -0.2039644867181778, -0.73661518096923828 },
			 },			
		},
		
		light_attack_last = {
			uninterruptible = true,
			anim_event = "attack_swing_down_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			anim_time_scale = time_mod * 1.0,
			total_time = 2.5,
			kind = "sweep",
			range_mod = 1.2,
			weapon_up_offset_mod = 0.45,
			sweep_z_offset = 0.15,
			width_mod = 25,
			height_mod = 5,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.5,
				end_time = 0.3,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 1.25,
				end_time = 0.5,
				},
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.5,
				
				external_multiplier = 0.75,
				end_time = 0.7,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.5, end_time = 1.0, action="action_one", sub_action = "default" },
				{ input="action_one_hold", start_time = 0.5, end_time = 1.0, action="action_one", sub_action = "default" },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.45, action="action_two", sub_action = "default"},
				
				{ input="action_wield", start_time = 0.45, action="action_wield", sub_action = "default"},

			},
			damage_window_start = 0.33,
			damage_window_end = 0.40,
			
			dedicated_target_range = 2,
			
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_axes_2h",

			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			
			damage_profile = "medium_slashing_smiter_2h",
			
			aim_assist_ramp_multiplier = 0.5, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.1, 

			baked_sweep = {
				{ 0.29666666666666669, 0.17511844635009766, 0.086819648742675781, 0.18199431896209717, -0.48442736268043518, -0.036213580518960953, -0.10727875679731369, -0.86747336387634277 },
				{ 0.31944444444444448, 0.16299819946289063, 0.20799064636230469, 0.24880790710449219, -0.28202483057975769, -0.067071579396724701, -0.10794957727193832, -0.95095235109329224 },
				{ 0.34222222222222226, 0.13655853271484375, 0.52441692352294922, 0.2126312255859375, 0.10838768631219864, -0.11589880287647247, -0.096967637538909912, -0.98255628347396851 },
				{ 0.36499999999999999, 0.032834053039550781, 0.85635852813720703, -0.13165843486785889, 0.54876041412353516, -0.11506916582584381, -0.090616211295127869, -0.82304912805557251 },
				{ 0.38777777777777778, -0.037326812744140625, 0.88231992721557617, -0.50336760282516479, 0.79686605930328369, -0.10039235651493073, -0.066745981574058533, -0.59200590848922729 },
				{ 0.41055555555555556, -0.047733306884765625, 0.83758163452148438, -0.61551165580749512, 0.87017416954040527, -0.093699336051940918, -0.060748439282178879, -0.47992396354675293 },
				{ 0.43333333333333335, -0.038898468017578125, 0.850189208984375, -0.59156328439712524, 0.85184204578399658, -0.085843108594417572, -0.070719435811042786, -0.51185435056686401 },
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
				{ input="action_one_hold", start_time = 0.25, action="action_one", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_one_hold", start_time = 0.25, end_time = 0.8, action = "action_one", sub_action = "light_attack_down", doubleclick_window = 0.0, hold_required = {"action_two_hold","action_one_hold"} },
				{ input="action_two_hold", start_time = 0.45, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},

			},
			push_radius = push_radius,
			push_angle = 100,
			outer_push_angle = 180,
			dedicated_target_range = 2,
			damage_window_start = 0.05,
			damage_window_end = 0.2,
			hit_effect = "melee_hit_sword_1h",
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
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
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.polearm
weapon_template.display_unit = "units/weapons/weapon_display/display_2h_halberds"
weapon_template.wield_anim = "to_polearm"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/polearm"
weapon_template.buff_type = "MELEE_2H"
weapon_template.weapon_type = "POLEARM"
weapon_template.max_fatigue_points = 6
weapon_template.dodge_count = 3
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
		[DamageTypes.ARMOR_PIERCING] = 	4,
		[DamageTypes.CLEAVE] = 			2,
		[DamageTypes.SPEED] = 			2,
		[DamageTypes.STAGGER] = 		2,
		[DamageTypes.DAMAGE] = 			5,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	4,
		[DamageTypes.CLEAVE] = 			4,
		[DamageTypes.SPEED] = 			3,
		[DamageTypes.STAGGER] = 		2,
		[DamageTypes.DAMAGE] = 			4,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_wide_sweeps",
	"weapon_keyword_armour_piercing",
	"weapon_keyword_versatile",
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





return { ["two_handed_halberds_template_1"] = table.clone(weapon_template) }



local push_radius = 2.0
local time_mod = 1.0


local light_cleave_speed_up = 0.9
local light_smiter_speed_up = 1.4
local light_smiter_slow_down = 0.7

local light_bopp_speed_up = 2
local light_bopp_slow_down = 0.7

	local weapon_template = {}
	weapon_template.actions = {
		action_one = {
			default = {
				anim_event = "attack_swing_charge_left_diagonal",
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
					
					external_multiplier = 0.25,
					
					},
				},
				allowed_chain_actions = {
					{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left"},
					{ input="action_one_release", start_time = 0.6, action="action_one", sub_action = "heavy_attack_left"},
					{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
					{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
					{ input="action_one_hold", start_time = 0.5, end_time = 1.2, action = nil, sub_action = nil,  blocker = true},
					{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_left"},
				},
				aim_assist_ramp_multiplier = 0.4, 
				aim_assist_max_ramp_multiplier = 0.8, 
				aim_assist_ramp_decay_delay = 0, 
			},
			default_right = {
				anim_event = "attack_swing_charge_right_diagonal_pose",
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
					
					external_multiplier = 0.25,
					
					},
				},
				allowed_chain_actions = {
					{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right"},
					{ input="action_one_release", start_time = 0.6, action="action_one", sub_action = "heavy_attack_right"},
					{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
					{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
					{ input="action_one_hold", start_time = 0.5, end_time = 1.2, action = nil, sub_action = nil,  blocker = true},
					{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_right"},
				},
				aim_assist_ramp_multiplier = 0.4, 
				aim_assist_max_ramp_multiplier = 0.8, 
				aim_assist_ramp_decay_delay = 0, 
			},
			default_left = {
				anim_event = "attack_swing_charge_left_diagonal_pose",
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
					
					external_multiplier = 0.25,
					
					},
				},
				allowed_chain_actions = {
					{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_last"},
					{ input="action_one_release", start_time = 0.6, action="action_one", sub_action = "heavy_attack_left"},
					{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
					{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
					{ input="action_one_hold", start_time = 0.5, end_time = 1.2, action = nil, sub_action = nil,  blocker = true},
					{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_left"},
				},
				aim_assist_ramp_multiplier = 0.4, 
				aim_assist_max_ramp_multiplier = 0.8, 
				aim_assist_ramp_decay_delay = 0, 
			},
			default_last = {
				anim_event = "attack_swing_charge_right_diagonal_pose",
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
					
					external_multiplier = 0.25,
					
					},
				},
				allowed_chain_actions = {
					{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right_last"},
					{ input="action_one_release", start_time = 0.6, action="action_one", sub_action = "heavy_attack_right"},
					{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
					{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
					{ input="action_one_hold", start_time = 0.5, end_time = 1.2, action = nil, sub_action = nil,  blocker = true},
					{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_right"},
				},
				aim_assist_ramp_multiplier = 0.4, 
				aim_assist_max_ramp_multiplier = 0.8, 
				aim_assist_ramp_decay_delay = 0, 
			},
			
			heavy_attack_left = {
				uninterruptible = true,
				anim_event = "attack_swing_heavy_down",
				anim_end_event = "attack_finished",
				anim_end_event_condition_func = function(unit, end_reason)
					return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
				end,
				total_time = 1.25,
				anim_time_scale = time_mod *1.15,
				kind = "sweep",
				width_mod = 17.5,
				buff_data =
				{
					{
					buff_name = "planted_charging_decrease_movement",
					start_time = 0.0,
					
					external_multiplier = 1.0,
					end_time = 0.2,
					},
					
					
					
					
					
					
					
					
					
				},
				allowed_chain_actions = {
					{ input="action_one", start_time = 0.55, action="action_one", sub_action = "default_right", release_required = "action_one_hold" },
					{ input="action_one_hold", start_time = 0.55, action="action_one", sub_action = "default_right", release_required = "action_one_hold" },
					{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default"},
					{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
				},
				enter_function = function(attacker_unit, input_extension)
					return input_extension:reset_release_input()
				end,
				damage_window_start = 0.22,
				damage_window_end = 0.32,
				
				first_person_hit_anim = "attack_hit",
				hit_effect = "melee_hit_axes_1h",
				
				
				impact_sound_event = "axe_1h_hit",
				no_damage_impact_sound_event = "blunt_hit_armour",
	
				dedicated_target_range = 2.75,
				use_precision_sweep = true,
				

				damage_profile = "elven_axe_heavy_smiter_vertical", 
				
				aim_assist_ramp_multiplier = 0.4, 
				aim_assist_max_ramp_multiplier = 0.6, 
				aim_assist_ramp_decay_delay = 0.1, 
				reset_aim_on_attack = true,

				baked_sweep = {
					{ 0.18666666666666668, 0.18429040908813477, 0.3869699239730835, 0.20804309844970703, -0.56826835870742798, -0.12277889996767044, 0.012264389544725418, -0.81353920698165894 },
					{ 0.21444444444444444, 0.13206148147583008, 0.57359826564788818, 0.15012168884277344, -0.23147808015346527, -0.11319378763437271, -0.027677362784743309, -0.96583592891693115 },
					{ 0.24222222222222223, 0.051553726196289063, 0.74078214168548584, -0.12662029266357422, 0.35367357730865479, -0.065593674778938293, -0.037379592657089233, -0.93231713771820068 },
					{ 0.27000000000000002, -0.069069385528564453, 0.66808509826660156, -0.50492775440216064, 0.81445425748825073, -0.0040215053595602512, -0.10152580589056015, -0.57126230001449585 },
					{ 0.29777777777777781, -0.11176204681396484, 0.36308145523071289, -0.73264527320861816, 0.96959507465362549, -0.019296159967780113, -0.18077296018600464, -0.16381137073040009 },
					{ 0.3255555555555556, -0.075031280517578125, 0.075557470321655273, -0.73191756010055542, 0.96504271030426025, -0.039794091135263443, -0.20504871010780334, 0.15831626951694489 },
					{ 0.35333333333333333, -0.071845531463623047, -0.019307136535644531, -0.69607055187225342, 0.93839800357818604, -0.049283396452665329, -0.22311373054981232, 0.25923067331314087 },
				},
	
			},
			heavy_attack_right = {
				uninterruptible = true,
				anim_event = "attack_swing_heavy_down_right",
				anim_end_event = "attack_finished",
				anim_end_event_condition_func = function(unit, end_reason)
					return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
				end,
				total_time = 1.25,
				anim_time_scale = time_mod *1.15,
				kind = "sweep",
				width_mod = 17.5,
				buff_data =
				{
					{
					buff_name = "planted_charging_decrease_movement",
					start_time = 0.0,
					
					external_multiplier = 1.0,
					end_time = 0.2,
					},
				},
				allowed_chain_actions = {
					{ input="action_one", start_time = 0.55, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
					{ input="action_one_hold", start_time = 0.55, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
					{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default"},
					{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
				},
				enter_function = function(attacker_unit, input_extension)
					return input_extension:reset_release_input()
				end,
				damage_window_start = 0.20,
				damage_window_end = 0.28,
				
				first_person_hit_anim = "attack_hit",
				hit_effect = "melee_hit_axes_1h",
				
				
				impact_sound_event = "axe_1h_hit",
				no_damage_impact_sound_event = "blunt_hit_armour",
	
				dedicated_target_range = 2.75,
				use_precision_sweep = true,
				

				damage_profile = "elven_axe_heavy_smiter_vertical", 
				
				aim_assist_ramp_multiplier = 0.4, 
				aim_assist_max_ramp_multiplier = 0.6, 
				aim_assist_ramp_decay_delay = 0.1, 
				reset_aim_on_attack = true,

				baked_sweep = {
					{ 0.16666666666666669, -0.2077782154083252, 0.33241665363311768, 0.1787184476852417, -0.71011614799499512, 0.22725149989128113, -0.18539269268512726, -0.6400948166847229 },
					{ 0.19111111111111112, -0.14099359512329102, 0.49841558933258057, 0.15428698062896729, -0.5081787109375, 0.25994986295700073, -0.10019189864397049, -0.8149491548538208 },
					{ 0.21555555555555558, -0.067125082015991211, 0.61388814449310303, 0.067155718803405762, -0.072987526655197144, 0.21523004770278931, -0.057541359215974808, -0.97213059663772583 },
					{ 0.24000000000000002, 0.042424201965332031, 0.74504292011260986, -0.23922860622406006, 0.47204017639160156, 0.16335073113441467, 0.051942609250545502, -0.86475235223770142 },
					{ 0.26444444444444448, 0.35266494750976563, 0.54783064126968384, -0.6788211464881897, 0.7839735746383667, 0.15724311769008636, 0.16603410243988037, -0.57714194059371948 },
					{ 0.28888888888888892, 0.70287942886352539, 0.20923006534576416, -0.75000143051147461, 0.73866873979568481, 0.37054392695426941, 0.38857841491699219, -0.40751993656158447 },
					{ 0.31333333333333335, 0.8798832893371582, 0.19931626319885254, -0.56085366010665894, 0.60819178819656372, 0.43854641914367676, 0.56084120273590088, -0.35105112195014954 },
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
				anim_time_scale = time_mod *1.05,
				range_mod = 1.2,
				
				kind = "sweep",
				buff_data =
				{
					{
					buff_name = "planted_decrease_movement",
					start_time = 0.0,
					

					external_multiplier = light_cleave_speed_up, 
					end_time = 0.5,
					},
				},
				allowed_chain_actions = {
					{ input="action_one", start_time = 0.55, end_time = 1.25, action="action_one", sub_action = "default_right" },
					{ input="action_one_hold", start_time = 0.55, end_time = 1.25, action="action_one", sub_action = "default_right" },
					{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
					{ input="action_two_hold", start_time = 0.0, action="action_two", sub_action = "default"},
					{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
				},
				damage_window_start = 0.38,
				damage_window_end = 0.49,
				
				dedicated_target_range = 2,
				first_person_hit_anim = "shake_hit",
				hit_stop_anim = "attack_hit",
				hit_effect = "melee_hit_axes_1h",
				
				
				impact_sound_event = "axe_1h_hit",
				no_damage_impact_sound_event = "blunt_hit_armour",
	
				use_precision_sweep = false,
				

				damage_profile = "elven_axe_light_smiter_horizontal", 
				

				baked_sweep = {
					{ 0.34666666666666668, 0.45042800903320313, 0.53957927227020264, 0.02011871337890625, -0.34676378965377808, -0.55461955070495605, 0.31515532732009888, -0.6876257061958313 },
					{ 0.37611111111111112, 0.34246134757995605, 0.60882174968719482, 0.0046718120574951172, -0.2402578741312027, -0.60038405656814575, 0.22501835227012634, -0.72882235050201416 },
					{ 0.40555555555555556, 0.16670489311218262, 0.68680936098098755, -0.019176721572875977, -0.018294595181941986, -0.62907230854034424, 0.026166284456849098, -0.77669090032577515 },
					{ 0.435, -0.11676621437072754, 0.69017612934112549, -0.084817171096801758, 0.3330237865447998, -0.53093618154525757, -0.3230273425579071, -0.70912289619445801 },
					{ 0.46444444444444444, -0.36328411102294922, 0.50083065032958984, -0.19114828109741211, -0.6146014928817749, 0.25353270769119263, 0.62653785943984985, 0.40673893690109253 },
					{ 0.49388888888888888, -0.42614912986755371, 0.36109104752540588, -0.28445053100585938, -0.65499025583267212, 0.10145145654678345, 0.70174235105514526, 0.26125279068946838 },
					{ 0.52333333333333332, -0.43340563774108887, 0.27179184556007385, -0.36394858360290527, -0.60766273736953735, 0.012728398665785789, 0.75074595212936401, 0.25877505540847778 },
				},
			},
			
			light_attack_right = {
				uninterruptible = true,
				anim_event = "attack_swing_right",
				anim_end_event = "attack_finished",
				anim_end_event_condition_func = function(unit, end_reason)
					return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
				end,
				total_time = 2.1,
				anim_time_scale = time_mod *1.05,
				range_mod = 1.2,
				
				kind = "sweep",
				buff_data =
				{
					{
					buff_name = "planted_decrease_movement",
					start_time = 0.0,
					

					external_multiplier = light_cleave_speed_up, 
					end_time = 0.5,
					},
				},
				allowed_chain_actions = {
					{ input="action_one", start_time = 0.50, end_time = 1.25, action="action_one", sub_action = "default_left" },
					{ input="action_one_hold", start_time = 0.50, end_time = 1.25, action="action_one", sub_action = "default_left" },
					{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
					{ input="action_two_hold", start_time = 0.0, action="action_two", sub_action = "default"},
					{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
				},
				damage_window_start = 0.33,
				damage_window_end = 0.46,
				
				dedicated_target_range = 3,
				first_person_hit_anim = "shake_hit",
				hit_stop_anim = "attack_hit",
				hit_effect = "melee_hit_axes_1h",
				
				
				impact_sound_event = "axe_1h_hit",
				no_damage_impact_sound_event = "blunt_hit_armour",
	
				use_precision_sweep = false,
				

				damage_profile = "elven_axe_light_smiter_horizontal", 


				baked_sweep = {
					{ 0.29666666666666669, -0.38773059844970703, 0.51404118537902832, -0.096813797950744629, -0.48819541931152344, 0.56349688768386841, -0.19010379910469055, -0.63874644041061401 },
					{ 0.32944444444444448, -0.27630376815795898, 0.62727642059326172, -0.097540497779846191, -0.34988182783126831, 0.64094406366348267, -0.1196410059928894, -0.67265105247497559 },
					{ 0.36222222222222222, -0.078211784362792969, 0.699138343334198, -0.11354100704193115, -0.1049969419836998, 0.69460505247116089, 0.092287056148052216, -0.70567888021469116 },
					{ 0.39500000000000002, 0.19220876693725586, 0.66851514577865601, -0.1335369348526001, 0.27052712440490723, 0.59851610660552979, 0.45588821172714233, -0.60063260793685913 },
					{ 0.42777777777777781, 0.46295261383056641, 0.54672694206237793, -0.14078009128570557, 0.49484780430793762, 0.39123249053955078, 0.65136659145355225, -0.42164477705955505 },
					{ 0.46055555555555555, 0.61978244781494141, 0.38458150625228882, -0.15529489517211914, 0.59138959646224976, 0.30625054240226746, 0.71544390916824341, -0.21120832860469818 },
					{ 0.49333333333333335, 0.7121882438659668, 0.21395707130432129, -0.18266749382019043, 0.62959325313568115, 0.28080049157142639, 0.72352790832519531, -0.035648979246616364 },
				},
		
			},
			
			light_attack_right_last = {
				uninterruptible = true,
				anim_event = "attack_swing_down_right",
				anim_end_event = "attack_finished",
				anim_end_event_condition_func = function(unit, end_reason)
					return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
				end,
				total_time = 2.1,
				anim_time_scale = time_mod *1.05,
				range_mod = 1.2,
				
				kind = "sweep",
				buff_data =
				{
					{
					buff_name = "planted_decrease_movement",
					start_time = 0.0,
					

					external_multiplier = light_smiter_speed_up, 

					end_time = 0.3, 
					},
					
					{
					buff_name = "planted_decrease_movement",
					start_time = 0.3,
					
					external_multiplier = light_smiter_slow_down,
					end_time = 0.5,
					},
					
				},
				allowed_chain_actions = {
					{ input="action_one", start_time = 0.65, end_time = 1.25, action="action_one", sub_action = "default" },
					{ input="action_one_hold", start_time = 0.65, end_time = 1.25, action="action_one", sub_action = "default" },
					{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
					{ input="action_two_hold", start_time = 0.0, action="action_two", sub_action = "default"},
					{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
				},
				damage_window_start = 0.38,
				damage_window_end = 0.44,
				
				dedicated_target_range = 3,
				first_person_hit_anim = "shake_hit",
				hit_stop_anim = "attack_hit",
				hit_effect = "melee_hit_axes_1h",
				
				
				impact_sound_event = "axe_1h_hit",
				no_damage_impact_sound_event = "blunt_hit_armour",
	
				use_precision_sweep = false,
				

				damage_profile = "elven_axe_light_smiter_vertical", 


				baked_sweep = {
					{ 0.34666666666666668, -0.20868158340454102, 0.31882244348526001, 0.17837965488433838, -0.69314658641815186, 0.21367864310741425, -0.22222334146499634, -0.65154135227203369 },
					{ 0.36777777777777776, -0.17809677124023438, 0.45705384016036987, 0.18202567100524902, -0.57968580722808838, 0.21741843223571777, -0.1595923900604248, -0.76891082525253296 },
					{ 0.3888888888888889, -0.10939550399780273, 0.61963844299316406, 0.1442950963973999, -0.31629914045333862, 0.21195663511753082, -0.10830925405025482, -0.91831272840499878 },
					{ 0.41000000000000003, -0.035643577575683594, 0.73617428541183472, 0.0018665790557861328, 0.15179182589054108, 0.16299735009670258, -0.012649533338844776, -0.97479802370071411 },
					{ 0.43111111111111111, 0.10013008117675781, 0.77055394649505615, -0.30066800117492676, 0.61509948968887329, 0.10965521633625031, 0.08239176869392395, -0.7764277458190918 },
					{ 0.45222222222222219, 0.39877414703369141, 0.32473030686378479, -0.81905508041381836, 0.84154891967773438, 0.19675734639167786, 0.13511745631694794, -0.48458766937255859 },
					{ 0.47333333333333333, 0.72453451156616211, 0.2450278103351593, -0.71927368640899658, 0.70661169290542603, 0.37749198079109192, 0.41641312837600708, -0.42988348007202148 },
				},
		
			},
			
			light_attack_last = {
				anim_event = "attack_swing_down",
				anim_end_event = "attack_finished",
				anim_end_event_condition_func = function(unit, end_reason)
					return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
				end,
				total_time = 2.1,
				anim_time_scale = time_mod *1.05,
				
				range_mod = 1.2,
				kind = "sweep",
				buff_data =
				{
					{
					buff_name = "planted_decrease_movement",
					start_time = 0.0,
					

					external_multiplier = light_smiter_speed_up, 

					end_time = 0.3, 
					},
					
					{
					buff_name = "planted_decrease_movement",
					start_time = 0.3,
					
					external_multiplier = light_smiter_slow_down,
					end_time = 0.5,
					}
					
				},
				allowed_chain_actions = {
					{ input="action_one", start_time = 0.50, end_time = 1.25, action="action_one", sub_action = "default_last" },
					{ input="action_one_hold", start_time = 0.50, end_time = 1.25, action="action_one", sub_action = "default_last" },
					{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
					{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
					{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
				},
				damage_window_start = 0.37,
				damage_window_end = 0.48,
				
				dedicated_target_range = 3,
				first_person_hit_anim = "shake_hit",
				hit_stop_anim = "attack_hit",
				hit_effect = "melee_hit_axes_1h",
				
				
				impact_sound_event = "axe_1h_hit",
				no_damage_impact_sound_event = "blunt_hit_armour",
	
				use_precision_sweep = false,
				

				damage_profile = "elven_axe_light_smiter_vertical", 


				baked_sweep = {
					{ 0.33666666666666667, 0.21807241439819336, 0.24418723583221436, 0.31789612770080566, -0.65549266338348389, -0.094980046153068542, 0.030208375304937363, -0.74859577417373657 },
					{ 0.36611111111111111, 0.18726634979248047, 0.39180749654769897, 0.28484725952148438, -0.52639287710189819, -0.10967162251472473, -0.0085982652381062508, -0.84309476613998413 },
					{ 0.39555555555555555, 0.13473129272460938, 0.55841004848480225, 0.17972898483276367, -0.2827797532081604, -0.10936576128005981, -0.045017320662736893, -0.95186567306518555 },
					{ 0.42499999999999999, 0.050395011901855469, 0.73458945751190186, -0.11292994022369385, 0.35396215319633484, -0.055008422583341599, -0.030280109494924545, -0.93314951658248901 },
					{ 0.45444444444444443, -0.064964771270751953, 0.66195327043533325, -0.51204568147659302, 0.81798893213272095, -0.011468405835330486, -0.10198752582073212, -0.56600451469421387 },
					{ 0.48388888888888887, -0.095057487487792969, 0.31425827741622925, -0.73549425601959229, 0.97755390405654907, -0.025778487324714661, -0.1800408661365509, -0.10634423792362213 },
				},
		
			},
			
			light_attack_bopp = {
				anim_event = "attack_swing_up",
				anim_event_3p = "attack_swing_up_left",
				anim_end_event = "attack_finished",
				anim_end_event_condition_func = function(unit, end_reason)
					return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
				end,
				total_time = 1.5,
				anim_time_scale = time_mod *1.35,
				
				range_mod = 1.25,
				sweep_z_offset = 0.2,
				kind = "sweep",
				buff_data =
				{









					
					{
					buff_name = "planted_decrease_movement",
					start_time = 0.0,
					
					external_multiplier = light_bopp_speed_up,
					end_time = 0.15,
					},
					{
					buff_name = "planted_decrease_movement",
					start_time = 0.15,
					
					external_multiplier = 1.2,
					end_time = 0.25,
					},
					{
					buff_name = "planted_decrease_movement",
					start_time = 0.25,
					
					external_multiplier = light_bopp_slow_down,
					end_time = 0.4,
					},
					
				},
				allowed_chain_actions = {
					{ input="action_one", start_time = 0.5, action="action_one", sub_action = "default" },
					{ input="action_two_hold", start_time = 0.0, action="action_two", sub_action = "default", release_required = "action_two_hold"},
					{ input="action_two_hold", start_time = 0.55, action="action_two", sub_action = "default"},
					{ input="action_wield", start_time = 0.55, action="action_wield", sub_action = "default"},
				},
				
				enter_function = function(attacker_unit, input_extension)
					return input_extension:reset_release_input()
				end,
				
				damage_window_start = 0.32,
				damage_window_end = 0.47,
				
				first_person_hit_anim = "shake_hit",
				hit_stop_anim = "attack_hit",
				hit_effect = "melee_hit_axes_1h",
				
				
				impact_sound_event = "axe_1h_hit",
				no_damage_impact_sound_event = "blunt_hit_armour",
	
				dedicated_target_range = 2.75,
				use_precision_sweep = true,
				

				damage_profile = "elven_axe_light_tank_diag", 
	

				
				aim_assist_ramp_multiplier = 0.4, 
				aim_assist_max_ramp_multiplier = 0.8, 
				aim_assist_ramp_decay_delay = 0, 

				baked_sweep = {
					{ 0.28666666666666668, -0.38815164566040039, 0.51643157005310059, -0.23452311754226685, -0.30146560072898865, 0.76211369037628174, -0.045866638422012329, -0.57113707065582275 },
					{ 0.32277777777777777, -0.20792627334594727, 0.65198695659637451, -0.13356465101242065, -0.038995124399662018, 0.8208688497543335, 0.13525351881980896, -0.55349814891815186 },
					{ 0.35888888888888887, 0.040635108947753906, 0.74165678024291992, -0.045890927314758301, 0.20983096957206726, 0.66715502738952637, 0.52429747581481934, -0.48578512668609619 },
					{ 0.39500000000000002, 0.27410078048706055, 0.73542976379394531, 0.040785312652587891, 0.36447566747665405, 0.47608986496925354, 0.71134400367736816, -0.36672294139862061 },
					{ 0.43111111111111111, 0.50507688522338867, 0.60383224487304688, 0.1363072395324707, 0.38580363988876343, 0.41994383931159973, 0.80093938112258911, -0.18247978389263153 },
					{ 0.46722222222222221, 0.79819679260253906, 0.42285466194152832, 0.049626708030700684, 0.54287999868392944, 0.21791186928749084, 0.81087058782577515, 0.016868941485881805 },
					{ 0.5033333333333333, 0.90084648132324219, 0.12993168830871582, -0.07772219181060791, 0.59944814443588257, 0.030389849096536636, 0.79983556270599365, -0.001235230709426105 },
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
					{ input="action_one_hold", start_time = 0.2, end_time = 0.8, action = "action_one", sub_action = "light_attack_bopp", doubleclick_window= 0.0, hold_required = {"action_two_hold","action_one_hold"} },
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
				
				chain_condition_func = function(attacker_unit, input_extension)
					local status_extension = ScriptUnit.extension(attacker_unit, "status_system")
	
					return not status_extension:fatigued()
				end,
				
				damage_profile_inner = "medium_push",
				damage_profile_outer = "light_push",
	
				fatigue_cost = "action_stun_push",
				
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
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.one_handed_melee_weapon.right
weapon_template.display_unit = "units/weapons/weapon_display/display_1h_axes"
weapon_template.wield_anim = "to_1h_axe"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/1h_axe"
weapon_template.buff_type = "MELEE_1H"
weapon_template.weapon_type = "AXE_1H"
weapon_template.max_fatigue_points = 6
weapon_template.dodge_count = 100
weapon_template.block_angle = 90
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.5
weapon_template.outer_block_fatigue_point_multiplier = 2
weapon_template.sound_event_block_within_arc = "weapon_foley_blunt_1h_block_wood"
weapon_template.buffs = {


	change_dodge_distance = { external_optional_multiplier = 1.3 }, 
	change_dodge_speed = { external_optional_multiplier = 1.3 }, 
}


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
	vertical_only = true,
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
		[DamageTypes.ARMOR_PIERCING] = 	4,
		[DamageTypes.CLEAVE] = 			0,
		[DamageTypes.SPEED] = 			2,
		[DamageTypes.STAGGER] = 		2,
		[DamageTypes.DAMAGE] = 			4,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_high_damage",
	"weapon_keyword_armour_piercing",
	"weapon_keyword_shield_breaking",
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






weapon_template.wwise_dep_right_hand = { "wwise/one_handed_axes" }





return { ["we_one_hand_axe_template"] = weapon_template }
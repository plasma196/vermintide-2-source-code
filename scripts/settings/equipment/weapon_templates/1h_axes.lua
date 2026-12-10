


local push_radius = 2.0
local time_mod = 0.9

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
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_left"},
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
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_right"},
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
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_left"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.5, end_time = 1.2, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_left"},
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
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.22,
			damage_window_end = 0.32,
			
			first_person_hit_anim = "attack_hit",
			hit_effect = "melee_hit_axes_1h",
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			charge_value = "heavy_attack",

			dedicated_target_range = 2.75,
			use_precision_sweep = true,
			

			damage_profile = "axe_1h_heavy_smiter_vertical", 
			
			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.6, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			baked_sweep = {
				{ 0.18666666666666668, 0.19519710540771484, 0.32386159896850586, 0.19439482688903809, -0.64578390121459961, -0.12403582036495209, 0.037416465580463409, -0.75244820117950439 },
				{ 0.21444444444444444, 0.15177154541015625, 0.50012397766113281, 0.19181489944458008, -0.38783565163612366, -0.11892493069171906, -0.024683630093932152, -0.91369092464447021 },
				{ 0.24222222222222223, 0.078319549560546875, 0.69492983818054199, 0.0066355466842651367, 0.11383352428674698, -0.079176269471645355, -0.043639842420816422, -0.98937791585922241 },
				{ 0.27000000000000002, -0.035138130187988281, 0.72093391418457031, -0.38570642471313477, 0.71095651388168335, -0.017617790028452873, -0.069226816296577454, -0.69959849119186401 },
				{ 0.29777777777777781, -0.091490745544433594, 0.50752568244934082, -0.67592549324035645, 0.93367242813110352, -0.019165057688951492, -0.13821953535079956, -0.3298240602016449 },
				{ 0.3255555555555556, -0.090564727783203125, 0.14016842842102051, -0.74421072006225586, 0.97394657135009766, -0.030859058722853661, -0.20881064236164093, 0.082908913493156433 },
				{ 0.35333333333333333, -0.076975822448730469, 0.012116670608520508, -0.70794951915740967, 0.94721525907516479, -0.044005539268255234, -0.22165404260158539, 0.22741226851940155 },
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
			enter_function = function( attacker_unit, input_extension )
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
			charge_value = "heavy_attack",
			

			damage_profile = "axe_1h_heavy_smiter_vertical", 
			
			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.6, 
			aim_assist_ramp_decay_delay = 0.1, 
			reset_aim_on_attack = true,

			baked_sweep = {
				{ 0.16666666666666669, -0.21466827392578125, 0.31459784507751465, 0.17573642730712891, -0.7071804404258728, 0.23868580162525177, -0.22556330263614655, -0.62613582611083984 },
				{ 0.19111111111111112, -0.17747879028320313, 0.40781283378601074, 0.17505025863647461, -0.63549554347991943, 0.24432846903800964, -0.13004831969738007, -0.72078877687454224 },
				{ 0.21555555555555558, -0.101806640625, 0.58753585815429688, 0.10869216918945313, -0.29899349808692932, 0.25444319844245911, -0.083397425711154938, -0.91591835021972656 },
				{ 0.24000000000000002, -0.016587257385253906, 0.66616368293762207, -0.038543939590454102, 0.23792180418968201, 0.16047054529190063, 0.01347525417804718, -0.95784175395965576 },
				{ 0.26444444444444448, 0.18739509582519531, 0.67684841156005859, -0.56632602214813232, 0.72907644510269165, 0.14877261221408844, 0.086633957922458649, -0.6624264121055603 },
				{ 0.28888888888888892, 0.58646869659423828, 0.33339762687683105, -0.75313854217529297, 0.76809406280517578, 0.27759039402008057, 0.31274998188018799, -0.48493552207946777 },
				{ 0.31333333333333335, 0.83422946929931641, 0.20261812210083008, -0.63611483573913574, 0.64714562892913818, 0.42881307005882263, 0.51012390851974487, -0.37026381492614746 },
			 },
		},
		
		light_attack_left = {
			uninterruptible = true,
			anim_event = "attack_swing_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod *1.15,
			range_mod = 1.2,
			
			kind = "sweep",
			buff_data =
			{










				
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.1,
				end_time = 0.2,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.8,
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
			damage_window_end = 0.47,
			
			dedicated_target_range = 2,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_effect = "melee_hit_axes_1h",
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",

			additional_critical_strike_chance = 0.1,
			
			use_precision_sweep = false,
			

			damage_profile = "axe_1h_light_smiter_diag", 


			baked_sweep = {
				{ 0.34666666666666668, 0.49120998382568359, 0.46401739120483398, 0.064712285995483398, -0.67878389358520508, -0.26207259297370911, 0.13706803321838379, -0.67214798927307129 },
				{ 0.37277777777777776, 0.42833709716796875, 0.54659199714660645, 0.063998699188232422, -0.56149458885192871, -0.32172036170959473, 0.14301034808158875, -0.74884438514709473 },
				{ 0.3988888888888889, 0.32873058319091797, 0.63359951972961426, 0.037765145301818848, -0.39328616857528687, -0.37400892376899719, 0.11875617504119873, -0.83146876096725464 },
				{ 0.42499999999999999, 0.11908245086669922, 0.73962521553039551, -0.068832159042358398, -0.035399053245782852, -0.4022248387336731, -0.019967157393693924, -0.91463840007781982 },
				{ 0.45111111111111107, -0.13766384124755859, 0.72707676887512207, -0.20009851455688477, 0.41100835800170898, -0.3294028639793396, -0.22193413972854614, -0.82055538892745972 },
				{ 0.47722222222222221, -0.36305427551269531, 0.49279093742370605, -0.35030221939086914, 0.83932828903198242, -0.12425148487091064, -0.36643022298812866, -0.38186201453208923 },
				{ 0.5033333333333333, -0.39784049987792969, 0.23054361343383789, -0.49371564388275146, 0.93382555246353149, -0.069048255681991577, -0.35062235593795776, -0.016313601285219193 },
			 },
		},
		
		light_attack_right = {
			uninterruptible = true,
			anim_event = "attack_swing_right_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod *1.15,
			range_mod = 1.2,
			
			kind = "sweep",
			buff_data =
			{










				
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.1,
				end_time = 0.2,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.8,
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
			damage_window_start = 0.38,
			damage_window_end = 0.47,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_effect = "melee_hit_axes_1h",
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",

			additional_critical_strike_chance = 0.1,

			use_precision_sweep = false,
			

			damage_profile = "axe_1h_light_smiter_diag", 


			baked_sweep = {
				{ 0.34666666666666668, -0.29305076599121094, 0.2312781810760498, 0.067512273788452148, 0.81676143407821655, -0.12719699740409851, 0.31941321492195129, 0.46335408091545105 },
				{ 0.37277777777777776, -0.22612857818603516, 0.39294648170471191, 0.063156485557556152, -0.72434771060943604, 0.24896834790706635, -0.17608284950256348, -0.6183282732963562 },
				{ 0.3988888888888889, -0.12537956237792969, 0.5772550106048584, 0.016393065452575684, -0.43658822774887085, 0.38689807057380676, -0.076065480709075928, -0.80864989757537842 },
				{ 0.42499999999999999, 0.073429107666015625, 0.71015596389770508, -0.12036490440368652, 0.02502855658531189, 0.41926714777946472, 0.11455048620700836, -0.90025931596755981 },
				{ 0.45111111111111107, 0.47008991241455078, 0.64565134048461914, -0.36156082153320313, 0.62693297863006592, 0.28655752539634705, 0.36890935897827148, -0.62349498271942139 },
				{ 0.47722222222222221, 0.75920867919921875, 0.40489649772644043, -0.51279473304748535, 0.6822783350944519, 0.29477056860923767, 0.4996146559715271, -0.44496262073516846 },
				{ 0.5033333333333333, 0.85662460327148438, 0.18720483779907227, -0.60297703742980957, 0.62058526277542114, 0.44585433602333069, 0.53461003303527832, -0.3609430193901062 },
			 },
		},
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
			
		
		
		

		

		
			
		
			
		
		
		
		
		
		light_attack_last = {
			anim_event = "attack_swing_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod *1.15,
			
			range_mod = 1.2,
			kind = "sweep",
			buff_data =
			{










				
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.1,
				end_time = 0.2,
				},
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.3,
				
				external_multiplier = 0.8,
				end_time = 0.5,
				},
				
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.75, end_time = 1.25, action="action_one", sub_action = "default" },
				{ input="action_one_hold", start_time = 0.75, end_time = 1.25, action="action_one", sub_action = "default" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.38,
			damage_window_end = 0.5,
			
			dedicated_target_range = 3,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_effect = "melee_hit_axes_1h",
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",

			additional_critical_strike_chance = 0.1,

			use_precision_sweep = false,
			

			damage_profile = "axe_1h_light_smiter_horizontal", 
			

			baked_sweep = {
				{ 0.34666666666666668, 0.47432899475097656, 0.5204765796661377, 0.020365118980407715, -0.36649927496910095, -0.54294168949127197, 0.33395573496818542, -0.6777656078338623 },
				{ 0.37777777777777777, 0.37289333343505859, 0.59197139739990234, 0.0089493989944458008, -0.27246329188346863, -0.59002822637557983, 0.25327923893928528, -0.7165752649307251 },
				{ 0.40888888888888891, 0.19095802307128906, 0.67827987670898438, -0.014937877655029297, -0.052065644413232803, -0.62857073545455933, 0.054816890507936478, -0.77406919002532959 },
				{ 0.44, -0.059831619262695313, 0.70592570304870605, -0.069399714469909668, 0.26877719163894653, -0.56584161520004272, -0.25017818808555603, -0.73823636770248413 },
				{ 0.47111111111111109, -0.36070919036865234, 0.50464963912963867, -0.18911206722259521, -0.6117178201675415, 0.25824806094169617, 0.62376689910888672, 0.41233965754508972 },
				{ 0.50222222222222224, -0.42654991149902344, 0.35971307754516602, -0.28558981418609619, -0.65438532829284668, 0.10004584491252899, 0.70266032218933105, 0.26084309816360474 },
				{ 0.53333333333333333, -0.43460178375244141, 0.28005504608154297, -0.35654473304748535, -0.60821396112442017, 0.022655019536614418, 0.74953436851501465, 0.26030901074409485 },
			 },
		},
		
		light_attack_bopp = {
			anim_event = "attack_swing_down_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod *1.15,
			
			range_mod = 1.25,
			sweep_z_offset = 0.2,
			kind = "sweep",
			buff_data =
			{
				{
				buff_name = "planted_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.8,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.65, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.0, action="action_two", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_two_hold", start_time = 0.48, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.48, action="action_wield", sub_action = "default"},
			},
			
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			
			damage_window_start = 0.38,
			damage_window_end = 0.47,
			
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			hit_effect = "melee_hit_axes_1h",
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",

			additional_critical_strike_chance = 0.1,

			dedicated_target_range = 2.75,
			use_precision_sweep = true,
			

			damage_profile = "axe_1h_light_smiter_vertical", 
			
			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0, 

			baked_sweep = {
				{ 0.34666666666666668, -0.21553421020507813, 0.29797983169555664, 0.17697310447692871, -0.69969648122787476, 0.22838298976421356, -0.2506023645401001, -0.62885963916778564 },
				{ 0.37277777777777776, -0.18415069580078125, 0.43117880821228027, 0.18166542053222656, -0.59812414646148682, 0.21634072065353394, -0.16675807535648346, -0.75341612100601196 },
				{ 0.3988888888888889, -0.11294078826904297, 0.61368489265441895, 0.14792633056640625, -0.3335396945476532, 0.21329230070114136, -0.11101269721984863, -0.91155576705932617 },
				{ 0.42499999999999999, -0.012603759765625, 0.75656771659851074, -0.048038721084594727, 0.26352915167808533, 0.14898934960365295, 0.017715118825435638, -0.95291173458099365 },
				{ 0.45111111111111107, 0.25534152984619141, 0.56726193428039551, -0.69126081466674805, 0.79140907526016235, 0.1549285501241684, 0.096340954303741455, -0.58342725038528442 },
				{ 0.47722222222222221, 0.65212440490722656, 0.23155403137207031, -0.77294564247131348, 0.75917565822601318, 0.34098702669143677, 0.34479352831840515, -0.43416309356689453 },
				{ 0.5033333333333333, 0.88208484649658203, 0.20294594764709473, -0.5523982048034668, 0.6020779013633728, 0.44056573510169983, 0.56510704755783081, -0.35221871733665466 },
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
			
			chain_condition_func = function( attacker_unit, input_extension )
				local status_extension = ScriptUnit.extension( attacker_unit, "status_system" )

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
weapon_template.dodge_count = 6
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
		[DamageTypes.ARMOR_PIERCING] = 	4,
		[DamageTypes.CLEAVE] = 			1,
		[DamageTypes.SPEED] = 			3,
		[DamageTypes.STAGGER] = 		2,
		[DamageTypes.DAMAGE] = 			5,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	5,
		[DamageTypes.CLEAVE] = 			0,
		[DamageTypes.SPEED] = 			3,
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





return {
	["one_hand_axe_template_1"] = weapon_template,
	["one_hand_axe_template_2"] = weapon_template,
}
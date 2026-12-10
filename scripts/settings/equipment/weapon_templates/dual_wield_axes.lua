


local push_radius = 2.0

local default_L_sub_action = "light_attack_left"
local light_attack_left_chain_action = "default_last"




local default_right_L_sub_action = "light_attack_back_left"
local light_attack_back_left_chain_action = "default_left"

local default_last_L_sub_action = "light_attack_right"
local light_attack_right_chain_action = "default_right"

local default_left_L_sub_action = "light_attack_back_right"
local light_attack_back_right_chain_action = "default"





local time_mod = 0.9

local weapon_template = {}
weapon_template.actions = {
	action_one = {
		default = {
			anim_event = "attack_swing_charge_left",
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
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = default_L_sub_action},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_2"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_2"},
			},
		},
		default_right = {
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
				
				external_multiplier = 0.35,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = default_right_L_sub_action},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 1.0, action="action_one", sub_action = "heavy_attack"},
			},
		},
		default_heavy = {
			anim_event = "attack_swing_charge_diagonal",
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
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = default_L_sub_action},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_3"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack_3"},
			},
		},
		default_right_heavy = {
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
				
				external_multiplier = 0.35,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = default_right_L_sub_action},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 1.0, action="action_one", sub_action = "heavy_attack"},
			},
		},
		default_left = {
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
				
				external_multiplier = 0.35,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = default_left_L_sub_action},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack"},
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
				
				external_multiplier = 0.35,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = default_last_L_sub_action},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 1.0, action="action_one", sub_action = "heavy_attack"},
			},
		},
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		heavy_attack = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			kind = "sweep",
			anim_time_scale = time_mod *1.15,
			range_mod = 1.0,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 1.1,
				end_time = 0.15,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.6, end_time = 1.5, action="action_one", sub_action = "default_heavy", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.6, end_time = 1.5, action="action_one", sub_action = "default_heavy", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.5, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.30,
			damage_window_end = 0.44,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			dual_hit_stop_anims = {
				left = "attack_hit",
				right = "shake_hit",
			},
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_dagger",
			
			weapon_action_hand = "both",
			charge_value = "heavy_attack",
			
			use_precision_sweep = false,

			additional_critical_strike_chance = 0.0,
			
			damage_profile_left = "light_slashing_smiter_dual",
			damage_profile_right = "light_slashing_smiter_dual",

			baked_sweep_right = {
				{ 0.26666666666666666, -0.26616954803466797, 0.24126344919204712, 0.02114105224609375, -0.67973208427429199, 0.23539961874485016, -0.37058630585670471, -0.58755183219909668 },
				{ 0.30111111111111111, -0.16599273681640625, 0.51355361938476563, -0.0008392333984375, -0.43202251195907593, 0.32302930951118469, -0.23812827467918396, -0.80765318870544434 },
				{ 0.33555555555555555, 0.15581703186035156, 0.68888199329376221, -0.15437090396881104, 0.27911636233329773, 0.48440474271774292, 0.20854176580905914, -0.80246901512145996 },
				{ 0.37, 0.48659038543701172, 0.60784018039703369, -0.26525044441223145, 0.58646249771118164, 0.4011482298374176, 0.42007789015769958, -0.56451433897018433 },
				{ 0.40444444444444444, 0.64985466003417969, 0.4641394317150116, -0.30808079242706299, 0.66009563207626343, 0.31503450870513916, 0.48309853672981262, -0.4812929630279541 },
				{ 0.43888888888888888, 0.72129917144775391, 0.34359702467918396, -0.32693886756896973, 0.69874387979507446, 0.24097761511802673, 0.52657526731491089, -0.42000645399093628 },
				{ 0.47333333333333333, 0.74257469177246094, 0.22173961997032166, -0.33155429363250732, 0.72033935785293579, 0.17560218274593353, 0.55241024494171143, -0.38094374537467957 },
			 },
			baked_sweep_left = {
				{ 0.26666666666666666, -0.51601219177246094, 0.35509279370307922, -0.074076294898986816, -0.3481108546257019, 0.23031437397003174, -0.17486225068569183, -0.89173835515975952 },
				{ 0.30111111111111111, -0.44755458831787109, 0.41780534386634827, -0.020788192749023438, -0.40759703516960144, 0.25795155763626099, -0.17739430069923401, -0.85782104730606079 },
				{ 0.33555555555555555, -0.35224819183349609, 0.50452065467834473, 0.02547907829284668, -0.40526792407035828, 0.29088538885116577, -0.14002612233161926, -0.85529893636703491 },
				{ 0.37, -0.23545742034912109, 0.59353363513946533, 0.018953800201416016, -0.22819732129573822, 0.33197256922721863, -0.016443287953734398, -0.9151228666305542 },
				{ 0.40444444444444444, -0.065464973449707031, 0.64198529720306396, -0.079944491386413574, 0.22657988965511322, 0.32802250981330872, 0.22992010414600372, -0.88780605792999268 },
				{ 0.43888888888888888, 0.26060390472412109, 0.55966508388519287, -0.24559867382049561, 0.61803609132766724, 0.31897011399269104, 0.46400022506713867, -0.54862856864929199 },
				{ 0.47333333333333333, 0.52261066436767578, 0.2864212691783905, -0.35461324453353882, 0.76338803768157959, 0.30305349826812744, 0.54999911785125732, -0.15132158994674683 },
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
			anim_time_scale = time_mod *1.15,
			range_mod = 1.0,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.85,
				end_time = 0.15,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.75, end_time = 1.5, action="action_one", sub_action = "default_right_heavy", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.7, end_time = 1.5, action="action_one", sub_action = "default_right_heavy", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.5, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.30,
			damage_window_end = 0.42,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			dual_hit_stop_anims = {
				left = "shake_hit",
				right = "attack_hit",
			},
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_sword_1h",
			weapon_action_hand = "both",
			charge_value = "heavy_attack",
			
			use_precision_sweep = false,

			additional_critical_strike_chance = 0.0,

			damage_profile_left = "light_slashing_smiter_dual",
			damage_profile_right = "light_slashing_smiter_dual",

			baked_sweep_right = {
				{ 0.26666666666666666, 0.52094745635986328, 0.32412520051002502, 0.13695275783538818, -0.609455406665802, -0.21437878906726837, 0.1671033501625061, -0.74476999044418335 },
				{ 0.29777777777777775, 0.48455905914306641, 0.4353499710559845, 0.10720312595367432, -0.49217721819877625, -0.27489158511161804, 0.077471017837524414, -0.82231044769287109 },
				{ 0.3288888888888889, 0.42959117889404297, 0.54655849933624268, 0.058118462562561035, -0.34326231479644775, -0.33175742626190186, -0.0053928638808429241, -0.87868022918701172 },
				{ 0.35999999999999999, 0.36138534545898438, 0.63232231140136719, 0.01974189281463623, -0.18393976986408234, -0.38365739583969116, -0.093809880316257477, -0.90009599924087524 },
				{ 0.39111111111111108, 0.24297332763671875, 0.66817319393157959, -0.081046819686889648, 0.074070900678634644, -0.41778373718261719, -0.16391007602214813, -0.8905637264251709 },
				{ 0.42222222222222217, 0.061310768127441406, 0.64841771125793457, -0.17079949378967285, 0.38643816113471985, -0.4022306501865387, -0.27520009875297546, -0.78303319215774536 },
				{ 0.45333333333333331, -0.13422679901123047, 0.5790780782699585, -0.25595223903656006, 0.64874297380447388, -0.32329392433166504, -0.36227619647979736, -0.58597749471664429 },
			 },
			baked_sweep_left = {
				{ 0.26666666666666666, 0.26843357086181641, 0.40338954329490662, 0.029604911804199219, -0.70976394414901733, -0.27644070982933044, 0.33258306980133057, -0.55606138706207275 },
				{ 0.29777777777777775, 0.18019008636474609, 0.54275608062744141, 0.0054001808166503906, -0.52175569534301758, -0.39438188076019287, 0.24045644700527191, -0.71722704172134399 },
				{ 0.3288888888888889, -0.085415840148925781, 0.73669183254241943, -0.14487254619598389, 0.15130896866321564, -0.48267215490341187, -0.040756050497293472, -0.86166822910308838 },
				{ 0.35999999999999999, -0.33755779266357422, 0.68102359771728516, -0.29477310180664063, 0.54444217681884766, -0.35482177138328552, -0.25721406936645508, -0.7152099609375 },
				{ 0.39111111111111108, -0.50392341613769531, 0.42589452862739563, -0.42878103256225586, 0.65038704872131348, -0.28959965705871582, -0.35798904299736023, -0.60412967205047607 },
				{ 0.42222222222222217, -0.58312606811523438, 0.067782402038574219, -0.49045658111572266, 0.75057101249694824, -0.2437613308429718, -0.39177680015563965, -0.47300589084625244 },
				{ 0.45333333333333331, -0.58430862426757813, -0.030417859554290771, -0.52033019065856934, 0.80000972747802734, -0.20705921947956085, -0.37205275893211365, -0.42271482944488525 },
			 },
 			
		},
		
		heavy_attack_3= {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			kind = "sweep",
			anim_time_scale = time_mod *1.15,
			range_mod = 1.0,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.85,
				end_time = 0.15,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.75, end_time = 0.75, action="action_one", sub_action = "default", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.7, end_time = 0.75, action="action_one", sub_action = "default", release_required = "action_one_hold" },
				{ input="action_one", start_time = 0.75, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.25,
			damage_window_end = 0.37,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			dual_hit_stop_anims = {
				left = "shake_hit",
				right = "shake_hit",
			},
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_sword_1h",
			weapon_action_hand = "both",
			charge_value = "heavy_attack",
			
			use_precision_sweep = false,

			additional_critical_strike_chance = 0.0,

			damage_profile_left = "light_slashing_smiter_dual",
			damage_profile_right = "light_slashing_smiter_dual",

			baked_sweep_right = {
				{ 0.21666666666666667, -0.25127696990966797, 0.43866142630577087, 0.013619661331176758, -0.21367570757865906, 0.44313040375709534, -0.097362332046031952, -0.86515825986862183 },
				{ 0.24777777777777779, -0.15956211090087891, 0.53461933135986328, -0.030654191970825195, -0.021914327517151833, 0.48999941349029541, 0.00079814449418336153, -0.87144690752029419 },
				{ 0.27888888888888891, 0.10425281524658203, 0.67376518249511719, -0.13260269165039063, 0.30725586414337158, 0.50000149011611938, 0.22657166421413422, -0.77734005451202393 },
				{ 0.31, 0.35235214233398438, 0.64322102069854736, -0.23611545562744141, 0.53165531158447266, 0.42959645390510559, 0.37146848440170288, -0.62833172082901001 },
				{ 0.34111111111111109, 0.49355506896972656, 0.51912224292755127, -0.29625213146209717, 0.63339018821716309, 0.34727835655212402, 0.45401901006698608, -0.52161425352096558 },
				{ 0.37222222222222223, 0.56274986267089844, 0.41099658608436584, -0.3172229528427124, 0.67995035648345947, 0.27720415592193604, 0.50354045629501343, -0.45527181029319763 },
				{ 0.40333333333333332, 0.60188674926757813, 0.3030528724193573, -0.3296085000038147, 0.70784807205200195, 0.21481189131736755, 0.53288471698760986, -0.4109024703502655 },
			 },
			baked_sweep_left = {
				{ 0.21666666666666667, 0.27828788757324219, 0.46438774466514587, 0.00032365322113037109, -0.46452265977859497, -0.33451354503631592, 0.64484763145446777, -0.50644946098327637 },
				{ 0.24777777777777779, 0.15956401824951172, 0.59780526161193848, -0.06281578540802002, -0.27187168598175049, -0.38177049160003662, 0.59387069940567017, -0.65395313501358032 },
				{ 0.27888888888888891, -0.13571453094482422, 0.72121727466583252, -0.19516777992248535, 0.23242937028408051, -0.3622114360332489, 0.19987136125564575, -0.88024479150772095 },
				{ 0.31, -0.31035709381103516, 0.64104974269866943, -0.29266512393951416, 0.46684032678604126, -0.23090004920959473, 0.029314346611499786, -0.85316234827041626 },
				{ 0.34111111111111109, -0.39137744903564453, 0.48433104157447815, -0.36587095260620117, 0.53127086162567139, -0.11715822666883469, 0.053161542862653732, -0.83737635612487793 },
				{ 0.37222222222222223, -0.45900630950927734, 0.1556556224822998, -0.42099875211715698, 0.72137278318405151, -0.091191485524177551, -0.2177053838968277, -0.65108352899551392 },
				{ 0.40333333333333332, -0.47267436981201172, -0.010397046804428101, -0.43327194452285767, 0.77219676971435547, -0.082265816628932953, -0.34728178381919861, -0.52568036317825317 },
			 },
			
		},
		
		light_attack_back_right = {
			anim_event = "attack_swing_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod *0.9,
			kind = "sweep",
			range_mod = 1.0,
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
				start_time = 0.3,
				
				external_multiplier = 0.75,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.45, end_time = 1.0, action="action_one", sub_action = light_attack_back_right_chain_action },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.30,
			damage_window_end = 0.42,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_sword_1h",
			weapon_action_hand = "left",
			impact_axis = Vector3Box(0,0,1),
			
			use_precision_sweep = true,
			
			additional_critical_strike_chance = 0.0,
			
			damage_profile = "light_slashing_smiter_diag_dual_L",

			baked_sweep = {
				{ 0.26666666666666666, 0.26217555999755859, 0.40735772252082825, 0.033028721809387207, -0.71243613958358765, -0.28285181522369385, 0.33185687661170959, -0.54981881380081177 },
				{ 0.29777777777777775, 0.17428874969482422, 0.54904413223266602, 0.0048196315765380859, -0.51200109720230103, -0.39052560925483704, 0.23122146725654602, -0.72930192947387695 },
				{ 0.3288888888888889, -0.075472831726074219, 0.73709273338317871, -0.13305103778839111, 0.11658374965190887, -0.45371228456497192, -0.052148256450891495, -0.88194894790649414 },
				{ 0.35999999999999999, -0.35306167602539063, 0.65678262710571289, -0.30880224704742432, 0.59833729267120361, -0.38472789525985718, -0.24812062084674835, -0.65758126974105835 },
				{ 0.39111111111111108, -0.51263046264648438, 0.40151169896125793, -0.42729306221008301, 0.7423480749130249, -0.36305803060531616, -0.27572312951087952, -0.49100407958030701 },
				{ 0.42222222222222217, -0.57625198364257813, 0.066777318716049194, -0.48681938648223877, 0.77014607191085815, -0.25637081265449524, -0.36773672699928284, -0.45378270745277405 },
				{ 0.45333333333333331, -0.55466365814208984, -0.014841824769973755, -0.50605422258377075, 0.76031589508056641, -0.17488016188144684, -0.4119926393032074, -0.47074282169342041 },
			 },
			
		},
		
		light_attack_back_left = {
			anim_event = "attack_swing_right_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod *1.15,
			kind = "sweep",
			range_mod = 1.0,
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
				start_time = 0.3,
				
				external_multiplier = 0.75,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.45, end_time = 1.0, action="action_one", sub_action = light_attack_back_left_chain_action },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.30,
			damage_window_end = 0.48,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_sword_1h",
			impact_axis = Vector3Box(0,0,1),
			
			use_precision_sweep = true,
			
			additional_critical_strike_chance = 0.0,
			
			damage_profile = "light_slashing_smiter_diag_dual_L",

			baked_sweep = {
				{ 0.26666666666666666, -0.28184223175048828, 0.13193914294242859, -0.00027954578399658203, -0.60164958238601685, 0.40056455135345459, -0.41636419296264648, -0.55154937505722046 },
				{ 0.30777777777777776, -0.25883769989013672, 0.48694732785224915, 0.026498079299926758, -0.25044387578964233, 0.49212741851806641, -0.19237875938415527, -0.81122064590454102 },
				{ 0.34888888888888886, 0.24597930908203125, 0.82961499691009521, -0.20887815952301025, 0.49558728933334351, 0.38455665111541748, 0.24318031966686249, -0.73984646797180176 },
				{ 0.39000000000000001, 0.60026454925537109, 0.67794811725616455, -0.41149801015853882, 0.68482738733291626, 0.28822153806686401, 0.33592066168785095, -0.57887572050094604 },
				{ 0.43111111111111111, 0.78310012817382813, 0.51092672348022461, -0.47933149337768555, 0.74849593639373779, 0.2232125848531723, 0.40727880597114563, -0.47334340214729309 },
				{ 0.47222222222222221, 0.87266159057617188, 0.34873190522193909, -0.47723889350891113, 0.76393425464630127, 0.18257509171962738, 0.47021034359931946, -0.40245881676673889 },
				{ 0.51333333333333331, 0.90906429290771484, 0.18557536602020264, -0.43493521213531494, 0.75308436155319214, 0.15206903219223022, 0.53216385841369629, -0.35572546720504761 },
			 },
			
		},
		
		light_attack_left = {
			anim_event = "attack_swing_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod *1.1,
			kind = "sweep",
			range_mod = 1.05,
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
				
				external_multiplier = 0.9,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.4, end_time = 1.0, action="action_one", sub_action = light_attack_left_chain_action },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.26,
			damage_window_end = 0.40,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_sword_1h",
			weapon_action_hand = "right",
			impact_axis = Vector3Box(0,0,1),
			
			use_precision_sweep = true,
			
			additional_critical_strike_chance = 0.0,
			
			damage_profile = "light_slashing_smiter_diag_dual_L",

			baked_sweep = {
				{ 0.22666666666666668, 0.45981693267822266, 0.55925905704498291, 0.063313007354736328, -0.20594325661659241, -0.33904421329498291, 0.12526990473270416, -0.90936452150344849 },
				{ 0.26111111111111113, 0.35778522491455078, 0.6240154504776001, -0.0091060400009155273, -0.094294793903827667, -0.36951139569282532, 0.054980829358100891, -0.92279303073883057 },
				{ 0.29555555555555557, 0.0967559814453125, 0.7200695276260376, -0.16147351264953613, 0.33487731218338013, -0.40308377146720886, -0.16304107010364532, -0.83594155311584473 },
				{ 0.33000000000000002, -0.24341201782226563, 0.59924685955047607, -0.29907572269439697, 0.75389975309371948, -0.23207297921180725, -0.41705965995788574, -0.45148488879203796 },
				{ 0.36444444444444446, -0.38533496856689453, 0.29864963889122009, -0.30641031265258789, 0.85245299339294434, -0.014746997505426407, -0.49950405955314636, -0.15362998843193054 },
				{ 0.3988888888888889, -0.43073272705078125, 0.12271857261657715, -0.31149876117706299, 0.85383850336074829, 0.074221119284629822, -0.51462250947952271, -0.024795457720756531 },
				{ 0.43333333333333335, -0.42133331298828125, 0.057805269956588745, -0.33198899030685425, 0.84811276197433472, 0.073376446962356567, -0.52468699216842651, -0.0049250880256295204 },
			 },
			
		},
		
		light_attack_right = {
			anim_event = "attack_swing_right",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod *1.05,
			kind = "sweep",
			range_mod = 1.05,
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
				start_time = 0.3,
				
				external_multiplier = 0.75,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.45, end_time = 1.0, action="action_one", sub_action = light_attack_right_chain_action },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.24,
			damage_window_end = 0.42,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_sword_1h",
			weapon_action_hand = "left",
			impact_axis = Vector3Box(0,0,1),
			
			use_precision_sweep = true,
			
			additional_critical_strike_chance = 0.0,
			
			damage_profile = "light_slashing_smiter_diag_dual_L",

			baked_sweep = {
				{ 0.20666666666666667, -0.36781215667724609, 0.41054573655128479, 0.10070717334747314, -0.4323253333568573, 0.37994712591171265, -0.14187231659889221, -0.80536156892776489 },
				{ 0.24777777777777776, -0.34998130798339844, 0.47290632128715515, 0.078094720840454102, -0.38181468844413757, 0.41319927573204041, -0.16472119092941284, -0.81015485525131226 },
				{ 0.28888888888888886, -0.1515960693359375, 0.62249791622161865, 0.015857458114624023, 0.098595201969146729, 0.33367118239402771, 0.15029644966125488, -0.92539370059967041 },
				{ 0.32999999999999996, 0.33796787261962891, 0.51890945434570313, -0.23441171646118164, 0.69168126583099365, 0.19135531783103943, 0.47767564654350281, -0.5067407488822937 },
				{ 0.37111111111111106, 0.53494548797607422, 0.27487453818321228, -0.3725314736366272, 0.81442582607269287, 0.085001200437545776, 0.55801236629486084, -0.13456475734710693 },
				{ 0.41222222222222216, 0.49561977386474609, 0.25986626744270325, -0.40084409713745117, 0.8158562183380127, 0.034466560930013657, 0.57595610618591309, 0.038279205560684204 },
				{ 0.45333333333333331, 0.43577289581298828, 0.25340166687965393, -0.42545592784881592, 0.79761141538619995, 0.03974628821015358, 0.57137715816497803, 0.18911483883857727 },
			 },
			
		},
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
			
		
		
		
			
		
		
		
			
		
			
		
			
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
			
		
		
		
			
		
		
		
			
		
			
		
			
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
			
		
		
		
			
		
		
		
			
		
			
		
			
		
		
		
		light_attack_bopp= {
			anim_event = "attack_swing_down",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod *0.8,
			kind = "sweep",
			range_mod = 1.05,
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
				
				external_multiplier = 0.9,
				end_time = 0.5,
				},
			},
			allowed_chain_actions = {
				{ input="action_one", start_time = 0.45, end_time = 1.0, action="action_one", sub_action = "default" },
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.45, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
			},
			
			enter_function = function( attacker_unit, input_extension )
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.15,
			damage_window_end = 0.25,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "axe_1h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_sword_1h",
			weapon_action_hand = "both",
			dual_hit_stop_anims = {
				left = "shake_hit",
				right = "shake_hit",
			},
			impact_axis = Vector3Box(0,0,1),
			
			use_precision_sweep = true,
			
			additional_critical_strike_chance = 0.0,
			
			damage_profile_left = "light_slashing_smiter_dual_bopp",
			damage_profile_right = "light_slashing_smiter_dual_bopp",

			baked_sweep_right = {
				{ 0.11666666666666667, 0.069488525390625, 0.39308211207389832, 0.18207705020904541, -0.42134964466094971, 0.0655088871717453, 0.084260843694210052, -0.900596022605896 },
				{ 0.14444444444444443, 0.087185859680175781, 0.46456459164619446, 0.15961635112762451, -0.13596732914447784, -0.024861132726073265, 0.15513899922370911, -0.97817522287368774 },
				{ 0.17222222222222222, 0.090036392211914063, 0.58411562442779541, -0.020306110382080078, 0.41208335757255554, -0.07677217572927475, 0.0051657292060554028, -0.90789133310317993 },
				{ 0.20000000000000001, 0.071970939636230469, 0.67958807945251465, -0.16673636436462402, 0.66559958457946777, -0.043662391602993011, -0.033580146729946136, -0.7442736029624939 },
				{ 0.22777777777777777, 0.067525863647460938, 0.6778186559677124, -0.32458537817001343, 0.75574725866317749, -0.052850216627120972, -0.05853281170129776, -0.6500975489616394 },
				{ 0.25555555555555554, 0.072185516357421875, 0.58298850059509277, -0.55141764879226685, 0.83573949337005615, -0.018138976767659187, -0.058612558990716934, -0.54568773508071899 },
				{ 0.28333333333333333, 0.13320541381835938, 0.37284198403358459, -0.74720382690429688, 0.87937432527542114, 0.015139274299144745, 0.047539141029119492, -0.47350993752479553 },
			 },
			baked_sweep_left = {
				{ 0.11666666666666667, -0.25020408630371094, 0.19977220892906189, 0.23025262355804443, -0.45507407188415527, 0.10765039175748825, -0.045053690671920776, -0.88277357816696167 },
				{ 0.14444444444444443, -0.26864337921142578, 0.24974289536476135, 0.17119729518890381, -0.45435026288032532, 0.22385706007480621, -0.10981801152229309, -0.85521566867828369 },
				{ 0.17222222222222222, -0.17581367492675781, 0.46291175484657288, 0.071206092834472656, -0.31413358449935913, 0.13823837041854858, 0.0047982842661440372, -0.93924826383590698 },
				{ 0.20000000000000001, -0.14138031005859375, 0.68838930130004883, -0.23610615730285645, 0.46127608418464661, 0.070010125637054443, 0.078979544341564178, -0.88095700740814209 },
				{ 0.22777777777777777, -0.16327571868896484, 0.58020579814910889, -0.50773841142654419, 0.85607492923736572, -0.015441500581800938, 0.07410864531993866, -0.51127815246582031 },
				{ 0.25555555555555554, -0.193756103515625, 0.36037567257881165, -0.6669842004776001, 0.88062357902526855, -0.11680147051811218, 0.069948665797710419, -0.45383557677268982 },
				{ 0.28333333333333333, -0.19864082336425781, 0.30605277419090271, -0.68579018115997314, 0.88903522491455078, -0.17120574414730072, 0.086281046271324158, -0.41576510667800903 },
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
weapon_template.left_hand_unit = "units/weapons/player/wpn_empire_short_sword/wpn_empire_short_sword"
weapon_template.left_hand_attachment_node_linking = AttachmentNodeLinking.one_handed_melee_weapon.left
weapon_template.display_unit = "units/weapons/weapon_display/display_dual_axes"
weapon_template.buff_type = "MELEE_1H"
weapon_template.weapon_type = "AXE_1H"
weapon_template.max_fatigue_points = 4
weapon_template.dodge_count = 6
weapon_template.block_angle = 90
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.5
weapon_template.outer_block_fatigue_point_multiplier = 2
weapon_template.sound_event_block_within_arc = "weapon_foley_blunt_1h_block_wood"
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.25 },
	change_dodge_speed = { external_optional_multiplier = 1.25 },
}


weapon_template.wield_anim = "to_dual_axes"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/dual_axes"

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
	target_node = "j_neck",
	breed_scalars = {
		skaven_storm_vermin = 1,
		skaven_slave = 0.5,  
		skaven_clan_rat = 0.5,
	},
}

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	4,
		[DamageTypes.CLEAVE] = 			0,
		[DamageTypes.SPEED] = 			6,
		[DamageTypes.STAGGER] = 		0,
		[DamageTypes.DAMAGE] = 			4,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	3,
		[DamageTypes.CLEAVE] = 			7,
		[DamageTypes.SPEED] = 			1,
		[DamageTypes.STAGGER] = 		7,
		[DamageTypes.DAMAGE] = 			2,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_high_damage",
	"weapon_keyword_fast_attacks",
	"weapon_keyword_armour_piercing",
}

weapon_template.tooltip_compare = {
	light = {
		action_name = "action_one",
		sub_action_name = "light_attack_left",
	},
	heavy = {
		action_name = "action_one",
		sub_action_name = "heavy_attack_2",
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


weapon_template.wwise_dep_left_hand = { "wwise/one_handed_axes" }
weapon_template.wwise_dep_right_hand = { "wwise/one_handed_axes" }





return { ["dual_wield_axes_template_1"] = table.clone(weapon_template) }
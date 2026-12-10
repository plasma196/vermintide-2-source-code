


local push_radius = 2.0
local time_mod = 0.9

local weapon_template = {}
weapon_template.actions = {
	action_one = {
		default = {
			anim_event = "attack_swing_charge_down",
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
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack"},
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
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_right_uppercut"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_2"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 1.0, action="action_one", sub_action = "heavy_attack_2"},
			},
		},
		default_down = {
			anim_event = "attack_swing_charge_down",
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
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_down"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 0.7, action="action_one", sub_action = "heavy_attack"},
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
				
				external_multiplier = 0.35,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_one_release", start_time = 0.0, end_time = 0.3, action="action_one", sub_action = "light_attack_left_diagonal"},
				{ input="action_one_release", start_time = 0.5, action="action_one", sub_action = "heavy_attack_3"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, end_time = 1.0, action = nil, sub_action = nil,  blocker = true},
				{ auto_chain=true, start_time = 1.0, action="action_one", sub_action = "heavy_attack_3"},
			},
		},
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		heavy_attack = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_down",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			kind = "sweep",
			anim_time_scale = time_mod *1.15,
			range_mod = 1.2,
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
				{ input="action_one", start_time = 0.6, end_time = 1.1, action="action_one", sub_action = "default_right", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.6, end_time = 1.1, action="action_one", sub_action = "default_right", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.1, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
			},
			enter_function = function(attacker_unit, input_extension)
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.20,
			damage_window_end = 0.30,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			dual_hit_stop_anims = {
				left = "shake_hit",
				right = "attack_hit",
			},
			
			
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			
			weapon_action_hand = "both",
			charge_value = "heavy_attack",
			
			use_precision_sweep = false,

			additional_critical_strike_chance = 0.0,
			
			damage_profile_left = "light_blunt_smiter_dual",
			damage_profile_right = "light_blunt_smiter_dual",

			baked_sweep_right = {
				{ 0.16666666666666669, 0.15654802322387695, 0.02315521240234375, 0.31202363967895508, -0.66536527872085571, 0.14939355850219727, 0.038051553070545197, -0.7304263710975647 },
				{ 0.19444444444444445, 0.26523017883300781, 0.058591842651367188, 0.29294252395629883, -0.57340657711029053, 0.025871774181723595, 0.08348160982131958, -0.81459587812423706 },
				{ 0.22222222222222224, 0.26085853576660156, 0.24542093276977539, 0.22440195083618164, -0.46537840366363525, -0.028607992455363274, 0.13780656456947327, -0.87385004758834839 },
				{ 0.25, 0.18212652206420898, 0.50949239730834961, 0.082479953765869141, -0.24796766042709351, -0.032106917351484299, 0.16404382884502411, -0.95423835515975952 },
				{ 0.27777777777777779, 0.086231708526611328, 0.69361639022827148, -0.14311075210571289, 0.40370336174964905, 0.040704634040594101, 0.026160754263401031, -0.91360950469970703 },
				{ 0.30555555555555558, 0.061958789825439453, 0.6823115348815918, -0.3191981315612793, 0.77704960107803345, -0.058292869478464127, -0.058302983641624451, -0.62401658296585083 },
				{ 0.33333333333333331, 0.057240009307861328, 0.59873247146606445, -0.53088188171386719, 0.82624739408493042, -0.027081726118922234, -0.036122798919677734, -0.56149530410766602 },
			},
			baked_sweep_left = {
				{ 0.16666666666666669, -0.25240468978881836, -0.0064558982849121094, 0.33380937576293945, -0.66484397649765015, 0.034318756312131882, -0.10115358978509903, -0.73930555582046509 },
				{ 0.19444444444444445, -0.24598598480224609, 0.13266897201538086, 0.27230119705200195, -0.53673243522644043, 0.16887496411800385, -0.11425033211708069, -0.81874692440032959 },
				{ 0.22222222222222224, -0.23972988128662109, 0.26127004623413086, 0.19046354293823242, -0.45998647809028625, 0.20520147681236267, -0.11478967219591141, -0.85622906684875488 },
				{ 0.25, -0.18147897720336914, 0.46466207504272461, 0.075927257537841797, -0.31013175845146179, 0.14674428105354309, -0.016294112429022789, -0.93915861845016479 },
				{ 0.27777777777777779, -0.16168928146362305, 0.68154382705688477, -0.2415766716003418, 0.4526563286781311, 0.098662488162517548, 0.049113836139440536, -0.88484793901443481 },
				{ 0.30555555555555558, -0.16396808624267578, 0.58810853958129883, -0.53591394424438477, 0.82379579544067383, 0.034393973648548126, 0.0020743603818118572, -0.56583863496780396 },
				{ 0.33333333333333331, -0.19097709655761719, 0.35809564590454102, -0.68300008773803711, 0.81966656446456909, -0.023543579503893852, -0.017516443505883217, -0.57208871841430664 },
			},
		},
		
		heavy_attack_2 = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_right_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			kind = "sweep",
			anim_time_scale = time_mod *1.15,
			range_mod = 1.3,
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
				{ input="action_one", start_time = 0.75, end_time = 1.1, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.7, end_time = 1.1, action="action_one", sub_action = "default_left", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.1, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
			},
			enter_function = function(attacker_unit, input_extension)
				return input_extension:reset_release_input()
			end,
			damage_window_start = 0.30,
			damage_window_end = 0.42,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			dual_hit_stop_anims = {
				left = "attack_hit",
				right = "shake_hit",
			},
			
			
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			weapon_action_hand = "both",
			
			use_precision_sweep = false,
			charge_value = "heavy_attack",

			hit_mass_count = TANK_HIT_MASS_COUNT,
			additional_critical_strike_chance = 0.0,

			damage_profile_left = "medium_blunt_tank_dual",
			damage_profile_right = "medium_blunt_tank_dual",


			baked_sweep_right = {
				{ 0.26666666666666666, -0.26318788528442383, 0.27470922470092773, 0.025964736938476563, -0.66616654396057129, 0.23009195923805237, -0.3880881667137146, -0.59385806322097778 },
				{ 0.29777777777777775, -0.15594387054443359, 0.52481222152709961, -0.0073428153991699219, -0.40219804644584656, 0.33440381288528442, -0.21738645434379578, -0.82410800457000732 },
				{ 0.3288888888888889, 0.11891031265258789, 0.68586969375610352, -0.14557600021362305, 0.22747042775154114, 0.48220467567443848, 0.16831997036933899, -0.82909846305847168 },
				{ 0.35999999999999999, 0.43017911911010742, 0.63583612442016602, -0.24984884262084961, 0.56339722871780396, 0.42056098580360413, 0.4013458788394928, -0.58705496788024902 },
				{ 0.39111111111111108, 0.61203289031982422, 0.49678945541381836, -0.29785013198852539, 0.64253753423690796, 0.33682706952095032, 0.46690395474433899, -0.5056617259979248 },
				{ 0.42222222222222217, 0.70090436935424805, 0.38785409927368164, -0.32062292098999023, 0.68463677167892456, 0.26790827512741089, 0.51388680934906006, -0.44206109642982483 },
				{ 0.45333333333333331, 0.73689746856689453, 0.27492570877075195, -0.3332056999206543, 0.71185696125030518, 0.20371909439563751, 0.54166847467422485, -0.39793649315834045 },
			},
			baked_sweep_left = {
				{ 0.26666666666666666, -0.52018356323242188, 0.31885862350463867, -0.024402141571044922, -0.360756516456604, 0.22929035127162933, -0.17485840618610382, -0.88696402311325073 },
				{ 0.29777777777777775, -0.45817899703979492, 0.37151098251342773, 0.012908935546875, -0.40885049104690552, 0.25605461001396179, -0.17667275667190552, -0.85794174671173096 },
				{ 0.3288888888888889, -0.37996530532836914, 0.44731283187866211, 0.051965236663818359, -0.40751668810844421, 0.2835070788860321, -0.14511293172836304, -0.85585987567901611 },
				{ 0.35999999999999999, -0.28898382186889648, 0.54232168197631836, 0.063904285430908203, -0.28268477320671082, 0.32311215996742249, -0.047712616622447968, -0.9018932580947876 },
				{ 0.39111111111111108, -0.1580352783203125, 0.64584112167358398, 0.0049853324890136719, 0.065853498876094818, 0.33773806691169739, 0.1491515040397644, -0.92701143026351929 },
				{ 0.42222222222222217, 0.10879087448120117, 0.66397333145141602, -0.15134096145629883, 0.48692038655281067, 0.32818648219108582, 0.38555356860160828, -0.71172374486923218 },
				{ 0.45333333333333331, 0.45244836807250977, 0.46763944625854492, -0.34103250503540039, 0.72741687297821045, 0.31556370854377747, 0.52175265550613403, -0.31473550200462341 },
			},
		},
		
		heavy_attack_3 = {
			uninterruptible = true,
			anim_event = "attack_swing_heavy_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.25,
			kind = "sweep",
			anim_time_scale = time_mod *1.15,
			range_mod = 1.3,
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
				{ input="action_one", start_time = 0.75, end_time = 1.1, action="action_one", sub_action = "default", release_required = "action_one_hold" },
				{ input="action_one_hold", start_time = 0.7, end_time = 1.1, action="action_one", sub_action = "default", release_required = "action_one_hold" },
				{ input="action_one", start_time = 1.1, action="action_one", sub_action = "default" },
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
			},
			enter_function = function(attacker_unit, input_extension)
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
			
			
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			weapon_action_hand = "both",
			
			use_precision_sweep = false,
			charge_value = "heavy_attack",

			additional_critical_strike_chance = 0.0,
			hit_mass_count = TANK_HIT_MASS_COUNT,

			damage_profile_left = "medium_blunt_tank_dual",
			damage_profile_right = "medium_blunt_tank_dual",


			baked_sweep_right = {
				{ 0.26666666666666666, 0.51720714569091797, 0.33188390731811523, 0.13567876815795898, -0.60250687599182129, -0.2198968231678009, 0.16066606342792511, -0.75021153688430786 },
				{ 0.29777777777777775, 0.48079729080200195, 0.44488859176635742, 0.10469961166381836, -0.47925662994384766, -0.27925527095794678, 0.069079458713531494, -0.82919090986251831 },
				{ 0.3288888888888889, 0.42427778244018555, 0.55969953536987305, 0.049698829650878906, -0.32189357280731201, -0.33510875701904297, -0.014428812079131603, -0.88536912202835083 },
				{ 0.35999999999999999, 0.33911037445068359, 0.64459848403930664, 0.015920162200927734, -0.15636785328388214, -0.38296931982040405, -0.11669409275054932, -0.90292090177536011 },
				{ 0.39111111111111108, 0.23105764389038086, 0.66039133071899414, -0.096662521362304688, 0.11084084212779999, -0.41555067896842957, -0.17401489615440369, -0.88586157560348511 },
				{ 0.42222222222222217, 0.052115440368652344, 0.65095853805541992, -0.17923069000244141, 0.41235971450805664, -0.39962756633758545, -0.27962490916252136, -0.769459068775177 },
				{ 0.45333333333333331, -0.15971469879150391, 0.55776739120483398, -0.2646026611328125, 0.67263871431350708, -0.31994858384132385, -0.37291565537452698, -0.55328476428985596 },
			},
			baked_sweep_left = {
				{ 0.26666666666666666, 0.29075956344604492, 0.34199285507202148, 0.022760868072509766, -0.71230024099349976, -0.27946892380714417, 0.33006259799003601, -0.55279660224914551 },
				{ 0.29777777777777775, 0.22411632537841797, 0.51390504837036133, 0.010796070098876953, -0.45424968004226685, -0.41834166646003723, 0.21015983819961548, -0.75794482231140137 },
				{ 0.3288888888888889, -0.0094141960144042969, 0.76656579971313477, -0.11818122863769531, 0.20586077868938446, -0.47188347578048706, -0.066834807395935059, -0.85468149185180664 },
				{ 0.35999999999999999, -0.30890655517578125, 0.70536565780639648, -0.30074930191040039, 0.56675165891647339, -0.32905298471450806, -0.28595229983329773, -0.69910514354705811 },
				{ 0.39111111111111108, -0.46486425399780273, 0.42110013961791992, -0.43574047088623047, 0.66979449987411499, -0.28075703978538513, -0.35321530699729919, -0.58973711729049683 },
				{ 0.42222222222222217, -0.53499603271484375, 0.11862707138061523, -0.48098039627075195, 0.75595605373382568, -0.23343098163604736, -0.38955026865005493, -0.47147741913795471 },
				{ 0.45333333333333331, -0.55456447601318359, 0.015152454376220703, -0.5187067985534668, 0.8021622896194458, -0.20503877103328705, -0.3781055212020874, -0.4141630232334137 },
			},
		},
		
		light_attack_left = {
			anim_event = "attack_swing_left",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod *1.15,
			kind = "sweep",
			range_mod = 1.2,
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
				{ input="action_one", start_time = 0.5, end_time = 1.2, action="action_one", sub_action = "default_right"},
				{ input="action_one", start_time = 1.2, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.37,
			damage_window_end = 0.48,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			weapon_action_hand = "right",
			
			hit_mass_count = TANK_HIT_MASS_COUNT,
			
			additional_critical_strike_chance = 0.0,
			
			damage_profile = "light_blunt_tank_dual",


			baked_sweep = {
				{ 0.33666666666666667, 0.49183225631713867, 0.50593376159667969, 0.019550323486328125, -0.3808225691318512, -0.53441160917282104, 0.34781834483146667, -0.66962742805480957 },
				{ 0.36611111111111111, 0.39947080612182617, 0.57478713989257813, 0.013221263885498047, -0.30052489042282104, -0.5786430835723877, 0.27627599239349365, -0.70606553554534912 },
				{ 0.39555555555555555, 0.26274394989013672, 0.64769935607910156, -0.0047903060913085938, -0.14614726603031158, -0.62025129795074463, 0.13875746726989746, -0.75807368755340576 },
				{ 0.42499999999999999, 0.048614025115966797, 0.71072578430175781, -0.043988466262817383, 0.13614138960838318, -0.61026275157928467, -0.11792556941509247, -0.77145218849182129 },
				{ 0.45444444444444443, -0.28415155410766602, 0.59227561950683594, -0.14520740509033203, 0.52442717552185059, -0.37351858615875244, -0.53367704153060913, -0.54831463098526001 },
				{ 0.48388888888888887, -0.4031982421875, 0.42185020446777344, -0.23850893974304199, -0.66146939992904663, 0.16568289697170258, 0.66575825214385986, 0.30294120311737061 },
				{ 0.51333333333333331, -0.4350428581237793, 0.31566810607910156, -0.32268810272216797, -0.62789338827133179, 0.057560447603464127, 0.73226559162139893, 0.25734010338783264 },
			 },			
		},
		
		light_attack_down = {
			anim_event = "attack_swing_down",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod *1.15,
			kind = "sweep",
			range_mod = 1.2,
			width_mod = 30,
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
				{ input="action_one", start_time = 0.6, end_time = 1.0, action="action_one", sub_action = "default"},
				{ input="action_one", start_time = 1.0, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.35,
			damage_window_end = 0.45,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			weapon_action_hand = "right",
			
			use_precision_sweep = true,
			
			additional_critical_strike_chance = 0.0,
			
			damage_profile = "light_blunt_smiter",

			baked_sweep = {
				{ 0.31666666666666665, -0.23234844207763672, 0.28469038009643555, 0.16241025924682617, -0.66516953706741333, 0.28322961926460266, -0.31820845603942871, -0.61324858665466309 },
				{ 0.34444444444444444, -0.21570587158203125, 0.29766035079956055, 0.17670106887817383, -0.70233666896820068, 0.22553013265132904, -0.24594566226005554, -0.62878471612930298 },
				{ 0.37222222222222223, -0.17762470245361328, 0.4572291374206543, 0.1819462776184082, -0.58079367876052856, 0.21810875833034515, -0.15742442011833191, -0.7683260440826416 },
				{ 0.40000000000000002, -0.083863735198974609, 0.6690363883972168, 0.10540771484375, -0.16500169038772583, 0.19859050214290619, -0.085917092859745026, -0.96226531267166138 },
				{ 0.42777777777777776, 0.026959896087646484, 0.76338720321655273, -0.14059734344482422, 0.44877895712852478, 0.11303641647100449, 0.044165816158056259, -0.8853641152381897 },
				{ 0.45555555555555555, 0.37031793594360352, 0.35306215286254883, -0.803802490234375, 0.84156161546707153, 0.18528074026107788, 0.1180766224861145, -0.49346020817756653 },
				{ 0.48333333333333334, 0.78569793701171875, 0.25836420059204102, -0.65177297592163086, 0.65172237157821655, 0.40785971283912659, 0.47821739315986633, -0.42451930046081543 },
			},
		},
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
			
		
		
		
			
		
		
			
		
			
		
			
		
		
		
		light_attack_left_diagonal = {
			anim_event = "attack_swing_left_diagonal",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod *1.1,
			kind = "sweep",
			range_mod = 1.2,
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
				{ input="action_one", start_time = 0.6, end_time = 1.1, action="action_one", sub_action = "default"},
				{ input="action_one", start_time = 1.1, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.30,
			damage_window_end = 0.40,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			weapon_action_hand = "left",
			
			hit_mass_count = TANK_HIT_MASS_COUNT,
			
			additional_critical_strike_chance = 0.0,
			
			damage_profile = "light_blunt_tank_dual_diag",

			baked_sweep = {
				{ 0.26666666666666666, 0.25837326049804688, 0.40912866592407227, 0.031438827514648438, -0.71231412887573242, -0.28721433877944946, 0.33012375235557556, -0.54875743389129639 },
				{ 0.29444444444444445, 0.18236112594604492, 0.53594541549682617, 0.0078310966491699219, -0.53711318969726563, -0.38426825404167175, 0.24242715537548065, -0.71068733930587769 },
				{ 0.32222222222222224, -0.064805984497070313, 0.73485898971557617, -0.12880802154541016, 0.099270470440387726, -0.45450901985168457, -0.042228695005178452, -0.8841853141784668 },
				{ 0.34999999999999998, -0.30153799057006836, 0.69825887680053711, -0.27622461318969727, 0.53841006755828857, -0.38740125298500061, -0.22373087704181671, -0.71412843465805054 },
				{ 0.37777777777777777, -0.45730257034301758, 0.49935388565063477, -0.40211868286132813, 0.71301102638244629, -0.39036983251571655, -0.25646013021469116, -0.52292895317077637 },
				{ 0.40555555555555556, -0.57762575149536133, 0.18833208084106445, -0.46432638168334961, 0.76150351762771606, -0.30244490504264832, -0.33439150452613831, -0.46564128994941711 },
				{ 0.43333333333333335, -0.57018899917602539, 0.010045528411865234, -0.50387287139892578, 0.76435196399688721, -0.20920555293560028, -0.38973075151443481, -0.46915778517723083 },
			},
		},
		
		light_attack_right_uppercut = {
			anim_event = "attack_swing_up",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod *1.1,
			kind = "sweep",
			range_mod = 1.2,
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
				{ input="action_one", start_time = 0.5, end_time = 1.1, action="action_one", sub_action = "default_left"},
				{ input="action_one", start_time = 1.1, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.30,
			damage_window_end = 0.43,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			weapon_action_hand = "left",
			
			hit_mass_count = TANK_HIT_MASS_COUNT,
			
			additional_critical_strike_chance = 0.0,
			
			damage_profile = "light_blunt_tank_dual_upper",

			baked_sweep = {
				{ 0.26666666666666666, -0.33102512359619141, 0.57733726501464844, -0.28188037872314453, -0.14339423179626465, 0.82462680339813232, -0.0042457124218344688, -0.54718446731567383 },
				{ 0.29944444444444446, -0.30607223510742188, 0.63228988647460938, -0.26452898979187012, -0.12836158275604248, 0.84918147325515747, 0.11172829568386078, -0.49993094801902771 },
				{ 0.3322222222222222, -0.24136161804199219, 0.69025421142578125, -0.21393918991088867, -0.056737985461950302, 0.82864320278167725, 0.22202266752719879, -0.51072233915328979 },
				{ 0.36499999999999999, -0.031880378723144531, 0.71071624755859375, -0.095174551010131836, 0.16577325761318207, 0.6806984543800354, 0.5193406343460083, -0.48934060335159302 },
				{ 0.39777777777777779, 0.30824851989746094, 0.51721858978271484, 0.080727338790893555, 0.34268149733543396, 0.44162094593048096, 0.78857117891311646, -0.25631207227706909 },
				{ 0.43055555555555552, 0.50027561187744141, 0.12437343597412109, -0.028619527816772461, 0.61693722009658813, -0.27324673533439636, 0.64803993701934814, -0.35322651267051697 },
				{ 0.46333333333333332, 0.49694108963012695, -0.10272598266601563, -0.20318341255187988, 0.10790154337882996, -0.72488862276077271, 0.29954928159713745, -0.61087155342102051 },
			 },			
		},
		
		light_attack_bopp = {
			anim_event = "attack_swing_stab",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action" and end_reason ~= "action_complete"
			end,
			total_time = 2.1,
			anim_time_scale = time_mod *1.4,
			kind = "sweep",
			range_mod = 1.05,
			width_mod = 30,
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
				{ input="action_one", start_time = 0.45, end_time = 1.35, action="action_one", sub_action = "default_down" },
				{ input="action_one_hold", start_time = 0.45, end_time = 1.35, action="action_one", sub_action = "default_down" },
				{ input="action_one", start_time = 1.25, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.5, action="action_wield", sub_action = "default"},
			},
			damage_window_start = 0.15,
			damage_window_end = 0.25,
			
			dedicated_target_range = 2.5,
			first_person_hit_anim = "shake_hit",
			hit_stop_anim = "attack_hit",
			
			
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			hit_effect = "melee_hit_hammers_1h",
			weapon_action_hand = "right",			
			
			additional_critical_strike_chance = 0.0,

			use_precision_sweep = true,
			
			damage_profile = "light_blunt_smiter_stab",

			baked_sweep = {
				{ 0.11666666666666667, 0.48706626892089844, -0.45084142684936523, -0.045525074005126953, 0.20474320650100708, 0.68952548503875732, 0.63944196701049805, -0.27156734466552734 },
				{ 0.14444444444444443, 0.52556371688842773, -0.42364072799682617, -0.061376094818115234, 0.24789050221443176, 0.67722439765930176, 0.60956239700317383, -0.32916736602783203 },
				{ 0.17222222222222222, 0.5165705680847168, -0.34519767761230469, -0.0278472900390625, 0.24140867590904236, 0.67354261875152588, 0.61297404766082764, -0.3351493775844574 },
				{ 0.20000000000000001, 0.48292684555053711, -0.210662841796875, -0.014826297760009766, 0.28566789627075195, 0.66611766815185547, 0.60754305124282837, -0.32491949200630188 },
				{ 0.22777777777777777, 0.40902423858642578, 0.064178466796875, -0.036381721496582031, 0.29399764537811279, 0.70025050640106201, 0.5953528881072998, -0.26223969459533691 },
				{ 0.25555555555555554, 0.24717283248901367, 0.43937110900878906, -0.043089866638183594, 0.27030524611473083, 0.66430091857910156, 0.55363082885742188, -0.4232403039932251 },
				{ 0.28333333333333333, 0.17776918411254883, 0.58146762847900391, -0.044111728668212891, 0.22985932230949402, 0.64524298906326294, 0.52688491344451904, -0.50320816040039063 },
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
			anim_time_scale = time_mod *1.2,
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
				{ input="action_wield", start_time = 0.3, action="action_wield", sub_action = "default"},
			},
			push_radius = push_radius,
			push_angle = 100,
			outer_push_angle = 180,
			dedicated_target_range = 2,
			damage_window_start = 0.05,
			damage_window_end = 0.2,
			hit_effect = "melee_hit_hammers_1h",
			
			
			impact_sound_event = "hammer_2h_hit",
			no_damage_impact_sound_event = "blunt_hit_armour",
			
			chain_condition_func = function(attacker_unit, input_extension)
				local status_extension = ScriptUnit.extension(attacker_unit, "status_system")

				return not status_extension:fatigued()
			end,
			
			damage_profile_inner = "medium_push",
			damage_profile_outer = "light_push",
			
			charge_value = "action_push",
			weapon_action_hand = "left",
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
weapon_template.display_unit = "units/weapons/weapon_display/display_dual_hammers"
weapon_template.buff_type = "MELEE_1H"
weapon_template.weapon_type = "MACE_1H"
weapon_template.max_fatigue_points = 8
weapon_template.dodge_count = 3
weapon_template.block_angle = 90
weapon_template.outer_block_angle = 360
weapon_template.block_fatigue_point_multiplier = 0.5
weapon_template.outer_block_fatigue_point_multiplier = 2
weapon_template.sound_event_block_within_arc = "weapon_foley_blunt_1h_block_wood"
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.15 },
	change_dodge_speed = { external_optional_multiplier = 1.15 },
}
weapon_template.wield_anim = "to_dual_hammers_priest"
weapon_template.wield_anim_career = {
 	wh_bountyhunter = "to_dual_hammers",
 	wh_zealot = "to_dual_hammers",
 	wh_captain = "to_dual_hammers",
 	wh_priest = "to_dual_hammers_priest",
}
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/melee/dual_hammers_priest"
weapon_template.state_machine_career = {
	wh_bountyhunter = "units/beings/player/first_person_base/state_machines/melee/dual_hammers",
	wh_zealot = "units/beings/player/first_person_base/state_machines/melee/dual_hammers",
	wh_captain = "units/beings/player/first_person_base/state_machines/melee/dual_hammers",
	wh_priest = "units/beings/player/first_person_base/state_machines/melee/dual_hammers_priest",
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
		[DamageTypes.CLEAVE] = 			5,
		[DamageTypes.SPEED] = 			5,
		[DamageTypes.STAGGER] = 		3,
		[DamageTypes.DAMAGE] = 			2,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	3,
		[DamageTypes.CLEAVE] = 			4,
		[DamageTypes.SPEED] = 			3,
		[DamageTypes.STAGGER] = 		3,
		[DamageTypes.DAMAGE] = 			5,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_crowd_control",
	"weapon_keyword_fast_attacks",
	"weapon_keyword_wide_sweeps",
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


weapon_template.wwise_dep_left_hand = { "wwise/one_handed_hammers" }
weapon_template.wwise_dep_right_hand = { "wwise/one_handed_hammers" }





return { ["dual_wield_hammers_priest_template"] = weapon_template }
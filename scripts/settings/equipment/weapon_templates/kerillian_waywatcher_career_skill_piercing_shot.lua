


local NUM_PROJECTILES = 1
local ALERT_SOUND_RANGE_FIRE = 4
local ALERT_SOUND_RANGE_HIT = 2


local wield_with_cancel = table.clone(ActionTemplates.wield)
local wield_default = wield_with_cancel.default
local anims = type(wield_default.pre_action_anim_event) == "table" and table.clone(wield_default.pre_action_anim_event) or {wield_default.pre_action_anim_event}
table.insert(anims, 1, "waywatcher_trueflight_ability_cancel")
table.insert(anims, 2, "ability_finished")
wield_default.pre_action_anim_event = anims

local weapon_template = {}
weapon_template.actions = {
	action_career_hold = {
		default = {
			uninterruptible = true,
			anim_event = "waywatcher_trueflight_ability_charge",
			anim_end_event = "ability_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			
			aim_time = 0.0,
			total_time = math.huge,
			kind = "career_aim",
			num_projectiles = NUM_PROJECTILES,
			
			default_zoom = "zoom_in_trueflight",
			buffed_zoom_thresholds = { "zoom_in_trueflight", "zoom_in" },
			zoom_condition_function = function()
				return true
			end,
			unzoom_condition_function = function( end_reason )
				return end_reason ~= "new_interupting_action"
			end,
			
			allowed_chain_actions = {
				{ input = "action_two", start_time = 0, action = "action_two", sub_action = "default" },
				{ input = "weapon_reload", start_time = 0, action = "action_two", sub_action = "default" },
				{ input = "action_career_release", start_time = 0.25, action = "action_career_release", sub_action = "default" },
				{ input = "action_career_not_hold", start_time = 0.25, action = "action_career_release", sub_action = "default" },
				{ input = "action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ auto_chain = true, start_time = 0.83, action = "action_career_hold", sub_action = "hold" },
			},
			weapon_action_hand = "left",
		},
		hold = {
			uninterruptible = true,
			anim_event = "waywatcher_trueflight_ability_hold",
			anim_end_event = "ability_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			
			aim_time = 0.0,
			total_time = math.huge,
			kind = "career_aim",
			num_projectiles = NUM_PROJECTILES,
			
			default_zoom = "zoom_in_trueflight",
			buffed_zoom_thresholds = { "zoom_in_trueflight", "zoom_in" },
			zoom_condition_function = function()
				return true
			end,
			unzoom_condition_function = function( end_reason )
				return end_reason ~= "new_interupting_action"
			end,
			
			allowed_chain_actions = {
				{ input = "action_two", start_time = 0, action = "action_two", sub_action = "default" },
				{ input = "weapon_reload", start_time = 0, action = "action_two", sub_action = "default" },
				{ input = "action_career_release", start_time = 0.0, action = "action_career_release", sub_action = "default" },
				{ input = "action_career_not_hold", start_time = 0.0, action = "action_career_release", sub_action = "default" },
				{ input = "action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
			},
			weapon_action_hand = "left",
		},
	},
	action_career_release = {
		default = {
			uninterruptible = true,
			anim_event = "waywatcher_trueflight_ability_shoot",
			anim_end_event = "ability_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			unzoom_condition_function = function( end_reason )
				return end_reason ~= "new_interupting_action"
			end,
			total_time = 0.28,
			kind = "career_we_three_piercing",
			allowed_chain_actions = { },
			fire_time = 0,
			hit_effect = "kerillian_ability_trueflight_arrow_impact",
			charge_value = "light_attack",
			career_skill = true,
			
			speed = 12000,
			
			num_projectiles = NUM_PROJECTILES,
			single_target = true,
			multi_projectile_spread = 0.1,
			ammo_usage = 0,
			no_extra_shots = false,
			
			
			ignore_shield_hit = true,
			projectile_info = Projectiles.kerillian_ability_true_flight_piercing,
			impact_data = {
				targets = 1,
				link = true,
				wall_nail = true,
				depth = 0.1,
				depth_offset = -0.6,
				bounce_on_level_units = true,
				max_bounces = 2,
				
				damage_profile = "arrow_sniper_ability_piercing",
			},
			alert_sound_range_fire = ALERT_SOUND_RANGE_FIRE,
			alert_sound_range_hit = ALERT_SOUND_RANGE_HIT,
			
			weapon_action_hand = "left",
			
			sphere_sweep_radius = 2,
			sphere_sweep_length = 50,
			sphere_sweep_max_nr_of_results = 100,
			sphere_sweep_dot_threshold = 0.75,
			
			fire_sound_event = "player_combat_weapon_bow_fire_light_homing",
			extra_fire_sound_event = "Play_career_ability_waywatcher_shot",
			
			apply_recoil = true,
			recoil_settings = {
				vertical_climb = -1.5,
				horizontal_climb = -0.5,
				climb_duration = 0.1,
				restore_duration = 0.2,
				climb_function = math.easeInCubic,
				restore_function = math.ease_out_quad,
			},
			
			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.3, 
		},
	},
	action_two = {
		default = {
			anim_event = "waywatcher_trueflight_ability_cancel",
			anim_end_event = "ability_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			unzoom_condition_function = function( end_reason )
				return end_reason ~= "new_interupting_action"
			end,
			total_time = 0.35,
			kind = "career_dummy",
			allowed_chain_actions = { },
			weapon_action_hand = "left",
		},
	},
    action_inspect = ActionTemplates.action_inspect,
    action_wield = wield_with_cancel,
}
weapon_template.ammo_data = {
	reload_time = 0.4,
	ammo_immediately_available = true,
	ammo_per_reload = 1,
	ammo_per_clip = 1,
	max_ammo = math.huge,
	ammo_unit = "units/weapons/player/wpn_we_quiver_t1/wpn_we_arrow_t1",
	ammo_unit_3p = "units/weapons/player/wpn_we_quiver_t1/wpn_we_arrow_t1_3p",
	ammo_unit_attachment_node_linking = AttachmentNodeLinking.arrow,
	ammo_hand = "left",
}

weapon_template.attack_meta_data = {
	minimum_charge_time = 0.84, 
	always_charge_before_firing = true,
	charge_shot_delay = 0.1,
	can_charge_shot = true,
	aim_at_node = "j_head",
	aim_at_node_charged = "j_head",
	base_action_name = "action_career_release",
	charged_attack_action_name = "default",
	charge_when_obstructed = true,
	ignore_enemies_for_obstruction = false,
	ignore_enemies_for_obstruction_charged = false,
	ignore_allies_for_obstruction = true,
	ignore_allies_for_obstruction_charged = true,
}

weapon_template.default_spread_template = "longbow"
weapon_template.slot_to_use = "slot_ranged"
weapon_template.left_hand_unit = "units/weapons/player/wpn_we_bow_01_t1/wpn_we_bow_01_t1"
weapon_template.display_unit = "units/weapons/weapon_display/display_bow"
weapon_template.left_hand_attachment_node_linking = AttachmentNodeLinking.bow
weapon_template.wield_anim = "to_longbow"
weapon_template.wield_anim_no_ammo = "to_longbow_noammo"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/career/skill_waywatcher"
weapon_template.load_state_machine = false
weapon_template.crosshair_style = "projectile"
weapon_template.no_ammo_reload_event = "reload"
weapon_template.buff_type = "RANGED_ABILITY"
weapon_template.weapon_type = "LONGBOW_TRUEFLIGHT"

weapon_template.dodge_count = 3
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.0 },
	change_dodge_speed = { external_optional_multiplier = 1.0 },
}

weapon_template.aim_assist_settings = {
	base_multiplier = 0.0,
	no_aim_input_multiplier = 0.0,
	max_range = 50,
	effective_max_range = 30,
	always_auto_aim = true,
	target_node = "j_neck",
	breed_scalars = {
		skaven_storm_vermin = 1.0,
		skaven_slave = 1,  
		skaven_clan_rat = 1,
	},
}


weapon_template.wwise_dep_left_hand = { "wwise/bow" }

weapon_template.compare_statistics = {
	attacks = {
		light_attack = {
			damage 				= (4)/8,
			speed 				= 0.6,
			targets 			= 0.2,
			stagger 			= 0.4,
			range	 			= 0.6,
		},
		heavy_attack = {
			damage 				= (6)/8,
			speed 				= 0.4,
			targets 			= 0.4,
			stagger 			= 0.6,
			range	 			= 0.8,
		}
	},
	perks = {
		light_attack = {
			"head_shot",
			"armor_penetration",
		},
		heavy_attack = {
			"head_shot",
			"armor_penetration",
		},
	},
}




return { ["kerillian_waywatcher_career_skill_weapon_piercing_shot"] = table.clone(weapon_template) }
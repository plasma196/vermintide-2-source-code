



local weapon_template = {}
weapon_template.actions = {
	action_career_hold = {
		default = {
			uninterruptible = true,
			anim_event = "bounty_hunter_ability_draw",
			anim_end_event = "ability_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			
			total_time = math.huge,
			kind = "career_dummy",
			
			allowed_chain_actions = {
				{ input = "action_two", start_time = 0, action = "action_two", sub_action = "default" },
				{ input = "weapon_reload", start_time = 0, action = "action_two", sub_action = "default" },
				{ input = "action_career_release", start_time = 0.35, action = "action_career_release", sub_action = "default" },
				{ input = "action_career_not_hold", start_time = 0.35, action = "action_career_release", sub_action = "default" },
				{ auto_chain = true, start_time = 0.42, action = "action_career_hold", sub_action = "hold" },
			},
			weapon_action_hand = "left",
		},
		hold = {
			uninterruptible = true,
			anim_event = "bounty_hunter_ability_hold",
			anim_end_event = "ability_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			
			total_time = math.huge,
			kind = "career_dummy",
			
			allowed_chain_actions = {
				{ input = "action_two", start_time = 0, action = "action_two", sub_action = "default" },
				{ input = "weapon_reload", start_time = 0, action = "action_two", sub_action = "default" },
				{ input = "action_career_release", start_time = 0.0, action = "action_career_release", sub_action = "default" },
				{ input = "action_career_not_hold", start_time = 0.0, action = "action_career_release", sub_action = "default" },
			},
			weapon_action_hand = "left",
		},
	},
	action_career_release = {
		default = {
			uninterruptible = true,
			anim_event = "bounty_hunter_ability_shoot",
			anim_end_event = "ability_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,

			total_time = 0.66,
			anim_time_scale = 1.0,
			aoe_time = 0.175,
			aoe_radius = 2.5,
			
			fire_time_upper = 0.00,
			fire_time_lower = 0.00,
			
			speed = 16000,
			range = 100,
			weapon_action_hand = "left",
			kind = "career_wh_two",
			ray_against_large_hitbox = true,
			allowed_chain_actions = { },
			damage_window_start = 0.1,
			damage_window_end = 0,
			
			hit_mass_count = LINESMAN_HIT_MASS_COUNT,
			ignore_shield_hit = true,
			projectile_info = Projectiles.victor_bounty_hunter,	
			impact_data = {	
				damage_profile = "shot_sniper_ability",
			},
			damage_profile = "shot_shotgun_ability", 
			damage_profile_aoe = "shield_slam_aoe",	
			
			shotgun_spread_template = "bounty_hunter_shotgun", 
			railgun_spread_template = "bounty_hunter_handgun", 
			

			shot_count = 15, 
			
			hit_effect = "shotgun_bullet_impact", 
			charge_value = "projectile",
			alert_sound_range_fire = 12,
			alert_sound_range_hit = 2,
			
			headshot_multiplier = 2,
			
			aim_assist_ramp_multiplier = 0.1, 
			aim_assist_max_ramp_multiplier = 0.3, 
			aim_assist_auto_hit_chance = 0.5,
			aim_assist_ramp_decay_delay = 0.2, 
		},
	},
	action_two = {
		default = {
			anim_event = "bounty_hunter_ability_cancel",
			anim_end_event = "ability_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			total_time = 0.47,
			kind = "career_dummy",
			allowed_chain_actions = { },
			weapon_action_hand = "left",
		},
	},
    action_inspect = ActionTemplates.action_inspect,
    action_wield = ActionTemplates.wield,
}

weapon_template.attack_meta_data = {
	minimum_charge_time = 0.38, 
	always_charge_before_firing = true,
	charge_shot_delay = 0.1,
	can_charge_shot = true,
	aim_at_node = "j_head",
	aim_at_node_charged = "j_head",
	base_action_name = "action_career_release",
	charged_attack_action_name = "default",
	charge_when_obstructed = true,
	ignore_enemies_for_obstruction = true,
	ignore_enemies_for_obstruction_charged = true,
	ignore_allies_for_obstruction = true,
	ignore_allies_for_obstruction_charged = true,
}
weapon_template.default_spread_template = "bounty_hunter_handgun"
weapon_template.left_hand_unit = "units/weapons/player/wpn_emp_shotgun/pn_emp_shotgunw"
weapon_template.left_hand_attachment_node_linking = AttachmentNodeLinking.bounty_hunter_handgun
weapon_template.display_unit = "units/weapons/weapon_display/display_pistols"
weapon_template.wield_anim = "bounty_hunter_ability_draw"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/career/skill_bountyhunter"
weapon_template.load_state_machine = false
weapon_template.crosshair_style = "default"
weapon_template.gui_texture = "hud_weapon_icon_repeating_handgun"
weapon_template.buff_type = "RANGED_ABILITY"
weapon_template.weapon_type = "HANDGUN"
weapon_template.dodge_count = 3
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.1 },
	change_dodge_speed = { external_optional_multiplier = 1.1 },
}

weapon_template.aim_assist_settings = {
	base_multiplier = 0.15,
	no_aim_input_multiplier = 0.0,
	aim_at_node = "j_spine",
	max_range = 22,
	effective_max_range = 10,
	always_auto_aim = true,
	breed_scalars = {
		skaven_storm_vermin = 0.25,
		skaven_slave = 1,  
		skaven_clan_rat = 1,
	},
}


weapon_template.wwise_dep_left_hand = { "wwise/rakegun" }


local career_skill_vs = table.clone(weapon_template)
career_skill_vs.actions.action_career_release.default.impact_data.damage_profile = "shot_sniper_ability_vs"
career_skill_vs.actions.action_career_release.default.damage_profile = "shot_shotgun_ability"

return {
	["victor_bountyhunter_career_skill_weapon"] = table.clone(weapon_template),
	["victor_bountyhunter_career_skill_weapon_vs"] = table.clone(career_skill_vs),
}




local weapon_template = {}
weapon_template.actions = {
	action_one = {
		
		default = {
			
			anim_event = "attack_charge",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,

			hold_input = "action_one_hold",
			minimum_hold_time = 0.2,
			charge_time = 0.7,
			charge_anim_variable = nil,
			kind = "charge", 
			can_abort_reload = false,   

			total_time = 1,
			anim_event_secondary = "reload",
			total_time_secondary = 2,
			


			
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.0, action="action_one", sub_action = "default"},
				{ input="action_one_softbutton_gamepad", softbutton_threshold = 0.1, start_time = 0.7, action="action_one", sub_action = "shoot", softbutton_required = { { input = "action_one_softbutton_gamepad", softbutton_threshold = 0.1} } },
				{ input="action_one_hold", start_time = 0.7, action="action_one", sub_action = "shoot", hold_required = {"action_one_hold"}},
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default"},
				{ input="weapon_reload", start_time = 0.75, action="weapon_reload", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				input_extension:clear_input_buffer()
				return input_extension:reset_release_input()
			end,
			ammo_usage = 1,
			reload_time = 0.1,
			fire_time = 0.0,
			reload_when_out_of_ammo = true,
			
			
			speed = 16000,
			range = 100,
			projectile_info = Projectiles.pistol_shot,
			impact_data = {
				damage_profile = "shot_sniper_pistol",
			},
			

			headshot_multiplier = 2,
			
			aim_assist_ramp_multiplier = 0.1, 
			aim_assist_max_ramp_multiplier = 0.3, 
			aim_assist_auto_hit_chance = 0.5,
			aim_assist_ramp_decay_delay = 0.2, 
		},
		shoot = {
			
			anim_event = "attack_shoot",
			anim_event_last_ammo = "attack_shoot_last",
			total_time = 0.5,
			anim_event_secondary = "reload",
			total_time_secondary = 2,
			kind = "handgun",
			ranged_attack = true,
			
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
				{ input="action_one_hold", start_time = 0.3, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.55, action="action_two", sub_action = "default"},
				{ input="weapon_reload", start_time = 0.75, action="weapon_reload", sub_action = "default"},

			},
			enter_function = function( attacker_unit, input_extension )
				input_extension:clear_input_buffer()
				return input_extension:reset_release_input()
			end,
			ammo_usage = 1,
			reload_time = 0.1,
			fire_time = 0.0,
			reload_when_out_of_ammo = true,
			
			
			speed = 16000,
			range = 100,
			projectile_info = Projectiles.pistol_shot,
			impact_data = {
				damage_profile = "shot_sniper_pistol",
			},
			
			hit_effect = "bullet_impact",
			charge_value = "bullet_hit",
			alert_sound_range_fire = 12,
			alert_sound_range_hit = 2,
			apply_recoil = true,
			recoil_settings = {
				vertical_climb = 2,
				horizontal_climb = 0,
				climb_duration = 0.1,
				restore_duration = 0.25,
				climb_function = math.easeInCubic,
				restore_function = math.ease_out_quad,
			},

			headshot_multiplier = 2,
			
			aim_assist_ramp_multiplier = 0.1, 
			aim_assist_max_ramp_multiplier = 0.3, 
			aim_assist_auto_hit_chance = 0.5,
			aim_assist_ramp_decay_delay = 0.2, 
		},
		
		fast_shot = {
			anim_event = "attack_shoot_fast",  
			anim_event_last_ammo = "attack_shoot_fast_last",
			total_time = 1,
			
			
			
			
			
			hold_input = "action_two_hold",
			minimum_hold_time = 0.2,
			kind = "handgun",
			ranged_attack = true,
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.85,
				
				},
			},
			on_chain_keep_audio_loops = {"aim"},
			
			allowed_chain_actions = {
				{ input="action_one_hold", start_time = 0.3, action="action_one", sub_action = "fast_shot", hold_required = {"action_two_hold"}},
				{ input="action_one", start_time = 0.3, action="action_one", sub_action = "fast_shot", hold_required = {"action_two_hold"}},  
				{ input="action_two_hold", start_time = 0.3, action="action_two", sub_action = "default"},
				{ input="action_wield", start_time = 0.2, action="action_wield", sub_action = "default"},
				{ input="weapon_reload", start_time = 0.2, action="weapon_reload", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.4, action="action_two", sub_action = "default"}, 
			},
			enter_function = function( attacker_unit, input_extension )
				input_extension:clear_input_buffer()
				Managers.state.achievement:trigger_event("steam_alt_fire", attacker_unit)
				return input_extension:reset_release_input()
			end,
			ammo_usage = 1,
			reload_time = 0.1,
			fire_time = 0.0,
			reload_when_out_of_ammo = true,
			
			
			speed = 16000,
			range = 100,
			projectile_info = Projectiles.pistol_shot,
			impact_data = {
				damage_profile = "shot_sniper_pistol",
			},
			crosshair_style = "shotgun",
			
			hit_effect = "bullet_impact",
			charge_value = "bullet_hit",
			alert_sound_range_fire = 12,
			alert_sound_range_hit = 2,
			spread_template_override = "heavy_steam_pistol_special",
			apply_recoil = true,
			recoil_settings = {
				vertical_climb = 2,
				horizontal_climb = 0,
				climb_duration = 0.1,
				restore_duration = 0.25,
				climb_function = math.easeInCubic,
				restore_function = math.ease_out_quad,
			},

			headshot_multiplier = 2,
			
			aim_assist_ramp_multiplier = 0.05, 
			aim_assist_max_ramp_multiplier = 0.3, 
			aim_assist_auto_hit_chance = 0.75,
			aim_assist_ramp_decay_delay = 0.1, 
		},












































































































	},
	action_two = {
		default = {
			anim_event = "lock_target",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			total_time = math.huge,
			hold_input = "action_two_hold",
			allow_hold_toggle = true,
			can_abort_reload = false,   
			ammo_requirement = 1,
			minimum_hold_time = 0.1,
			kind = "aim",
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.85,
				
				},
			},
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.0, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.5, action="action_one", sub_action = "fast_shot"},
				{ input="action_one_hold", start_time = 0.5, action="action_one", sub_action = "fast_shot"},
				{ input="weapon_reload", start_time = 0.0, action="weapon_reload", sub_action = "default"},
			},
			spread_template_override = "heavy_steam_pistol_special",
			crosshair_style = "shotgun",

			looping_aim_sound = true,
			aim_sound_event = "Play_wpn_engineer_pistol_spinning_loop",
			unaim_sound_event = "Stop_wpn_engineer_pistol_spinning_loop",
			aim_sound_delay = 0.4,

			condition_func = function(unit, input_extension, ammo_extension)
				if ammo_extension and (ammo_extension:total_remaining_ammo() <= 0) then
					return false
				end

				return true
			end,
			zoom_condition_function = function()
				return false
			end,
		},
	},


























































	weapon_reload = ActionTemplates.reload,
    action_inspect = ActionTemplates.action_inspect,
    action_wield = ActionTemplates.wield,
}



	
	
	
	
	


weapon_template.ammo_data = {
	reload_time = 1.55,		
	ammo_per_reload = 6,
	ammo_per_clip = 6,
	max_ammo = 24,
	reload_on_ammo_pickup = false,
	play_reload_anim_on_wield_reload = true,
	ammo_hand = "right",
	should_update_anim_ammo = true,
}
weapon_template.attack_meta_data = {
	can_charge_shot = false,
	aim_at_node = "j_head",
}

weapon_template.jump_anim_enabled_1p = true
weapon_template.spread_lerp_speed = 5.0
weapon_template.default_spread_template = "pistol_special"
weapon_template.right_hand_unit = ""
weapon_template.right_hand_attachment_node_linking = AttachmentNodeLinking.steam_pistol  
weapon_template.display_unit = "units/weapons/weapon_display/display_1h_grudge_raker"  
weapon_template.wield_anim = "to_steam_pistol"

weapon_template.wield_anim_career = {
 	dr_ironbreaker = "to_steam_pistol_ib",
 	dr_engineer = "to_steam_pistol_engi",
}
weapon_template.wield_anim_no_ammo = "to_steam_pistol_noammo"
weapon_template.wield_anim_no_ammo_career = {
 	dr_ironbreaker = "to_steam_pistol_noammo_ib",
 	dr_engineer = "to_steam_pistol_noammo_engi",
}
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/ranged/steam_pistol"

weapon_template.no_ammo_reload_event = "reload"
weapon_template.reload_event = "reload"
weapon_template.crosshair_style = "default"

weapon_template.gui_texture = "hud_weapon_icon_repeating_handgun"
weapon_template.buff_type = "RANGED"
weapon_template.weapon_type = "BRACE_OF_PISTOLS"
weapon_template.dodge_count = 100

weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.25 },
	change_dodge_speed = { external_optional_multiplier = 1.25 },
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

weapon_template.attack_meta_data = {
	aim_data = {min_radius = math.pi/72, min_radius_pseudo_random_c = 0.30210, max_radius = math.pi/16, max_radius_pseudo_random_c = 0.05570},
	aim_data_charged = {min_radius = math.pi/72, min_radius_pseudo_random_c = 0.05570, max_radius = math.pi/16, max_radius_pseudo_random_c = 0.01475},
	aim_at_node = "j_spine1",
	fire_input = "fire_hold",
	ignore_enemies_for_obstruction = true,
	hold_fire_condition = function(t, blackboard)
		if blackboard then
			local inventory_extension = blackboard.inventory_extension
			local _, right_hand_weapon_extension, left_hand_weapon_extension = CharacterStateHelper.get_item_data_and_weapon_extensions(inventory_extension)
			local current_action_settings = CharacterStateHelper.get_current_action_data(left_hand_weapon_extension, right_hand_weapon_extension)
			if current_action_settings then
				local action_lookup = current_action_settings.lookup_data
				return action_lookup and action_lookup.action_name == "action_one" and action_lookup.sub_action_name == "default"
			end
		end
		return false
	end,
	effective_against = bit.bor(BreedCategory.Berserker, BreedCategory.Special, BreedCategory.Armored),
}


weapon_template.wwise_dep_right_hand = { "wwise/steampistol" }
weapon_template.wwise_dep_left_hand = { "wwise/steampistol" }

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	6,
		[DamageTypes.CLEAVE] = 			2,
		[DamageTypes.SPEED] = 			0,
		[DamageTypes.STAGGER] = 		4,
		[DamageTypes.DAMAGE] = 			7,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	6,
		[DamageTypes.CLEAVE] = 			3,
		[DamageTypes.SPEED] = 			6,
		[DamageTypes.STAGGER] = 		4,
		[DamageTypes.DAMAGE] = 			7,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_high_damage",
	"weapon_keyword_rapid_fire",
	"weapon_keyword_versatile",
}

weapon_template.tooltip_compare = {
	light = {
		action_name = "action_one",
		sub_action_name = "default",
	},
	heavy = {
		action_name = "action_one",
		sub_action_name = "fast_shot",
	},
}

weapon_template.tooltip_detail = {
	light = {
		action_name = "action_one",
		sub_action_name = "default",
	},
	heavy = {
		action_name = "action_one",
		sub_action_name = "fast_shot",
	},
}






local heavy_steam_pistol_template_vs = table.clone(weapon_template)
heavy_steam_pistol_template_vs.actions.action_one.default.impact_data.damage_profile = "shot_sniper_pistol_vs"
heavy_steam_pistol_template_vs.actions.action_one.shoot.impact_data.damage_profile = "shot_sniper_pistol_vs"
heavy_steam_pistol_template_vs.actions.action_one.fast_shot.impact_data.damage_profile = "shot_sniper_pistol_vs"





return {
	["heavy_steam_pistol_template_1"] = table.clone(weapon_template),
	["heavy_steam_pistol_template_1_vs"] = table.clone(heavy_steam_pistol_template_vs), 
}
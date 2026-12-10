



local ALERT_SOUND_RANGE_FIRE = 4
local ALERT_SOUND_RANGE_HIT = 2














local function check_energy_condition_func(unit, input_extension, ammo_extension)
	local energy_extension = ScriptUnit.has_extension(unit, "energy_system")
	return energy_extension and energy_extension:is_drainable()
end

local weapon_template = {}

weapon_template.actions = {
	action_one = {
		
		default = {
			anim_event = "attack_shoot_fast",
			anim_event_last_ammo = "attack_shoot_fast",

			total_time = 0.83, 
			kind = "bow_energy",
			buff_data =
			{
				{
					buff_name = "planted_decrease_movement",
					start_time = 0.0,
					
					external_multiplier = 0.5, 

					end_time = 0.3,
				},
			},
			
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.6, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.65, end_time = math.huge, action="action_one", sub_action = "default", release_required = "action_one_hold"},
				{ input="action_one_softbutton_gamepad", softbutton_threshold = 0.75, start_time = 0.65, end_time = math.huge, action="action_one", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.6, end_time = math.huge, action="action_two", sub_action = "default"},
				{ input="weapon_reload", start_time = 0.65, action="weapon_reload", sub_action = "default"},
			},
			












			enter_function = function( attacker_unit, input_extension )
				input_extension:clear_input_buffer()
				return input_extension:reset_release_input()
			end,

			condition_func = check_energy_condition_func,
			chain_condition_func = check_energy_condition_func,

			
			speed = 9000,
			ammo_usage = 0,

			drain_amount = 5, 


			projectile_info = Projectiles.we_deus_01,
			impact_data = {
				damage_profile = "we_deus_01_fast", 

			},

			alert_sound_range_fire = ALERT_SOUND_RANGE_FIRE,
			alert_sound_range_hit = ALERT_SOUND_RANGE_HIT,
			charge_value = "arrow_hit",
			weapon_action_hand = "left",
			fire_sound_event = "player_combat_weapon_we_deus_01_fire_light",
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
		shoot_special_charged = {
			anim_event = "attack_shoot",
			anim_event_last_ammo = "attack_shoot",
			anim_end_event = "to_unzoom",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			hold_input = "action_two_hold",
			minimum_hold_time = 0.40,
			scale_total_time_on_mastercrafted = true,
			anim_time_scale = 1.25,
			total_time = 0.6,

			kind = "bow_energy",
			
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.5,  action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.25, action="action_one", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_two_hold", start_time = 0.55, end_time = math.huge, action="action_two", sub_action = "default"},
				{ input="weapon_reload", start_time = 0.55, action="weapon_reload", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
                input_extension:clear_input_buffer()
                return input_extension:reset_release_input()
            end,

			
			speed = 16000,

			ammo_usage = 0,

			drain_amount = 6, 


			projectile_info = Projectiles.we_deus_01,

			impact_data = {
				
				damage_profile = "we_deus_01_special_charged", 

				
			},
			
			alert_sound_range_fire = ALERT_SOUND_RANGE_FIRE,
			alert_sound_range_hit = ALERT_SOUND_RANGE_HIT,
			charge_value = "zoomed_arrow_hit",
			weapon_action_hand = "left",
			fire_sound_event = "player_combat_weapon_we_deus_01_fire_heavy",
			
			reset_aim_on_attack = true,

			chain_condition_func = check_energy_condition_func,
			apply_recoil = true,
			recoil_settings = {
				vertical_climb = -1.5,
				horizontal_climb = -0.5,
				climb_duration = 0.1,
				restore_duration = 0.2,
				climb_function = math.easeInCubic,
				restore_function = math.ease_out_quad,
			},
		},
		
		shoot_charged = {
			anim_event = "attack_shoot",
			anim_event_last_ammo = "attack_shoot",
			anim_end_event = "to_unzoom",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			hold_input = "action_two_hold",
			minimum_hold_time = 0.40,
			scale_total_time_on_mastercrafted = true,
			anim_time_scale = 1.25,
			total_time = 0.6,
			kind = "bow_energy",
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.5,  action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.25, action="action_one", sub_action = "default", release_required = "action_two_hold"},
				{ input="action_two_hold", start_time = 0.55, end_time = math.huge, action="action_two", sub_action = "default"},
				{ input="weapon_reload", start_time = 0.55, action="weapon_reload", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				input_extension:clear_input_buffer()
				return input_extension:reset_release_input()
			end,

			chain_condition_func = check_energy_condition_func,

			attack_template = "arrow_carbine",
			

			speed = 16000,
			ammo_usage = 0,

			drain_amount = 7, 


			projectile_info = Projectiles.we_deus_01,
			impact_data = {

				damage_profile = "we_deus_01_charged", 

			},
			
			alert_sound_range_fire = ALERT_SOUND_RANGE_FIRE,
			alert_sound_range_hit = ALERT_SOUND_RANGE_HIT,
			charge_value = "zoomed_arrow_hit",
			weapon_action_hand = "left",
			fire_sound_event = "player_combat_weapon_we_deus_01_fire_heavy",
			
			reset_aim_on_attack = true,
			apply_recoil = true,
			recoil_settings = {
				vertical_climb = -1.5,
				horizontal_climb = -0.5,
				climb_duration = 0.1,
				restore_duration = 0.2,
				climb_function = math.easeInCubic,
				restore_function = math.ease_out_quad,
			},
		},












































































































































































	},
	action_two = {
		default = {
			anim_event = "draw_bow",
			anim_end_event = "draw_cancel",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			hold_input = "action_two_hold",
			allow_hold_toggle = true,
			minimum_hold_time = 0.2,
			anim_time_scale = 1,

			

			total_time = math.huge,

			kind = "aim_energy",
			
			buff_data =
			{
				{
					buff_name = "planted_charging_decrease_movement",
					start_time = 0.0,
					
					external_multiplier = 0.25,
					
				},
			},
			


































			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.3, end_time = math.huge, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.3, end_time = 0.65, action="action_one", sub_action = "shoot_special_charged"}, 
				{ input="action_one", start_time = 0.65, end_time = math.huge, action="action_one", sub_action = "shoot_charged"}, 







				{ input="action_one_softbutton_gamepad", softbutton_threshold = 0.75, start_time = 0.5, end_time = math.huge, action="action_one", sub_action = "shoot_charged"},
				{ input="weapon_reload", start_time = 0.65, action="weapon_reload", sub_action = "default"},
			},
			reload_when_out_of_ammo = true,
			charge_time = 0.5,

			condition_func = check_energy_condition_func,

			drain_rate = 0, 


			
			
			action_on_energy_drained = {
				action_name = "action_one",
				sub_action_name = "shoot_charged",
			},
			








































			ammo_usage = 0,
			weapon_action_hand = "left",
			aim_sound_event = "player_combat_weapon_we_deus_01_tighten_grip_loop", 
			unaim_sound_event = "stop_player_combat_weapon_we_deus_01_tighten_grip_loop",
			aim_sound_delay = 0.5, 
			aim_zoom_delay = 0.01,

			default_zoom = "zoom_in_trueflight",
			buffed_zoom_thresholds = { "zoom_in_trueflight", "zoom_in" },
						
			
			aim_at_gaze_setting = "tobii_aim_at_gaze_longbow",
			zoom_condition_function = function()
				return true
			end,

			unzoom_condition_function = function( end_reason )
				return end_reason ~= "new_interupting_action"
			end,
			aim_assist_ramp_multiplier = 0.6, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.2, 
		},























	},




























































































































































	weapon_reload = ActionTemplates.reload,
	action_inspect = ActionTemplates.action_inspect_left,
	action_wield = ActionTemplates.wield_left,
    action_instant_grenade_throw = ActionTemplates.instant_equip_grenade,
    action_instant_heal_self = ActionTemplates.instant_equip_and_heal_self,
    action_instant_heal_other = ActionTemplates.instant_equip_and_heal_other,
    action_instant_drink_potion = ActionTemplates.instant_equip_and_drink_potion,
    action_instant_equip_tome = ActionTemplates.instant_equip_tome,
    action_instant_equip_grimoire = ActionTemplates.instant_equip_grimoire,
    action_instant_equip_grenade = ActionTemplates.instant_equip_grenade_only,
    action_instant_equip_healing_draught = ActionTemplates.instant_equip_and_drink_healing_draught,
}
weapon_template.ammo_data = {
	infinite_ammo = true,
	hide_ammo_ui = true,
	reload_time = 0.0,
	ammo_per_reload = 1,
	ammo_per_clip = 1,
	max_ammo = 1,
	reload_on_ammo_pickup = true,
	ammo_unit_attachment_node_linking = AttachmentNodeLinking.arrow,
	ammo_hand = "left",
}

weapon_template.attack_meta_data = {
	can_charge_shot = true,
	minimum_charge_time = 0.55,
	aim_at_node = "j_head",
	aim_at_node_charged = "j_spine1",
	charged_attack_action_name = "shoot_special_charged",
	charge_when_obstructed = false,
	ignore_enemies_for_obstruction = false,
	ignore_enemies_for_obstruction_charged = true,

	max_range = 30,
	max_range_charged = 50,
	charge_above_range = 30,

	effective_against = bit.bor(BreedCategory.Berserker, BreedCategory.Armored, BreedCategory.Special, BreedCategory.SuperArmor, BreedCategory.Boss),
	effective_against_charged = bit.bor( BreedCategory.Infantry, BreedCategory.Berserker, BreedCategory.Armored, BreedCategory.Special, BreedCategory.Shielded, BreedCategory.SuperArmor, BreedCategory.Boss),
}

local action = weapon_template.actions.action_one.default
weapon_template.default_loaded_projectile_settings = {
	speed = action.speed,
	gravity = ProjectileGravitySettings[ action.projectile_info.gravity_settings ],
	drop_multiplier = 3/100,
}

weapon_template.default_spread_template = "longbow"
weapon_template.left_hand_unit = "units/weapons/player/wpn_we_bow_01_t1/wpn_we_bow_01_t1"
weapon_template.display_unit = "units/weapons/weapon_display/display_bow"
weapon_template.left_hand_attachment_node_linking = AttachmentNodeLinking.bow
weapon_template.wield_anim = "to_longbow"
weapon_template.wield_anim_no_ammo = "to_longbow_noammo"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/ranged/longbow"
weapon_template.crosshair_style = "projectile"
weapon_template.no_ammo_reload_event = "reload"
weapon_template.buff_type = "RANGED"
weapon_template.weapon_type = "LONGBOW"
weapon_template.default_projectile_action = weapon_template.actions.action_one.default
weapon_template.dodge_count = 3
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.0 },
	change_dodge_speed = { external_optional_multiplier = 1.0 },
}
weapon_template.server_buffs = {
	we_deus_01_kerillian_critical_bleed_dot_disable = {},
}


weapon_template.wwise_dep_left_hand = { "wwise/we_deus_01" }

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

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	3,
		[DamageTypes.CLEAVE] = 			2,
		[DamageTypes.SPEED] = 			4,
		[DamageTypes.STAGGER] = 		3,
		[DamageTypes.DAMAGE] = 			4,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	5,
		[DamageTypes.CLEAVE] = 			2,
		[DamageTypes.SPEED] = 			2,
		[DamageTypes.STAGGER] = 		4,
		[DamageTypes.DAMAGE] = 			7,
	}
}

weapon_template.tooltip_keywords = {
	
	"weapon_keyword_damage_over_time",
	"weapon_keyword_sniper",
	"weapon_keyword_versatile",
	





}

weapon_template.tooltip_compare = {
	light = {
		action_name = "action_one",
		sub_action_name = "default",
	},
	heavy = {
		action_name = "action_one",
		sub_action_name = "shoot_charged",
	},
}

weapon_template.tooltip_detail = {
	light = {
		action_name = "action_one",
		sub_action_name = "default",
	},
	heavy = {
		custom_chain = true,
		{ action_name = "action_one", sub_action_name = "shoot_charged", chain_start_time = 0.65 },
		{ action_name = "action_one", sub_action_name = "shoot_special_charged", chain_start_time = 0.8 },
	},
}







return { we_deus_01_template_1 = table.clone(weapon_template) }
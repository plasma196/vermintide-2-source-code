local buff_perks = require("scripts/unit_extensions/default_player_unit/buffs/settings/buff_perk_names")




local weapon_template = {}

local anim_scale = 0.9


weapon_template.actions = {
	action_one = {
		default = {
			weapon_action_hand = "left",
			anim_event = "attack_shoot",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			total_time = 1.4,  
			anim_time_scale = anim_scale,
			enter_function = function( attacker_unit, input_extension )
				input_extension:reset_release_input()
				input_extension:clear_input_buffer()
				return
			end,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.02,
				
				external_multiplier = 0.25,
				end_time = 0.3,
				},
			},
			kind = "rail_gun",
			allowed_chain_actions = {
				{ input = "action_one", start_time = 0.7, action="action_one", sub_action = "default_chain"},
				
				{ input="action_wield", start_time = 0.35, action="action_wield", sub_action = "default"},
				{ input="action_two", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="weapon_reload", start_time = 0.5, action="weapon_reload", sub_action = "default"},
			},

			
			is_spell = true,
			ranged_attack = true,

			
			fire_time = 0.01,
			num_shots = 4,
			num_projectiles_per_shot = 1,
			apply_shot_cost_once = true,
			roll_crit_once = true,
			burst_shot_delay = 0.08,
			extra_shot_delay = 0.08,
			num_layers_spread = 1,
			bullseye = false,
			spread_pitch = 0.8,
			ammo_usage = 0,
			reload_when_out_of_ammo = false,
			overcharge_type = "life_staff_light",
			
			
			controller_effects = { 
				start = { effect_type = "rumble", params = {rumble_effect = "light_swing"} },
				fire = { effect_type = "rumble", params = {rumble_effect = "handgun_fire"} }
			},

			
			on_shoot_particle_fx = {
				effect = "fx/lifestaff_launch_projectile",
				node_name = "j_righthandindex3",
			},

			
			speed = 9000,
			projectile_info = Projectiles.lifestaff_light,
			impact_data = {
				targets = 1,
				link = true,
				wall_nail = true,
				depth = 0.1,
				depth_offset = 0.05,
			
				damage_profile = "burst_thorn",
			},
			hit_effect = "life_impact",

			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.3, 

			condition_func = function( action_user, input_extension )
				local overcharge_extension = ScriptUnit.extension( action_user, "overcharge_system" )

				return overcharge_extension:are_you_locked_out() == false
			end,

			apply_recoil = true,
			recoil_settings = {
				vertical_climb = 0.5,
				horizontal_climb = 0,
				climb_duration = 0.10,
				restore_duration = 0.6,
				climb_function = math.easeInCubic,
				restore_function = math.ease_out_quad,
			},
		},

		default_chain = {					
			weapon_action_hand = "left",
			anim_event = "attack_shoot_last",
			anim_end_event = "attack_finished",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			total_time = 1.4,  
			anim_time_scale = anim_scale,

			enter_function = function( attacker_unit, input_extension )
				input_extension:reset_release_input()
				input_extension:clear_input_buffer()
				return
			end,
			buff_data =
			{
				{
				buff_name = "planted_charging_decrease_movement",
				start_time = 0.02,
				
				external_multiplier = 0.25,
				end_time = 0.3,
				},
			},
			kind = "rail_gun",
			allowed_chain_actions = {
				{ input = "action_one", start_time = 0.7, action="action_one", sub_action = "default"},
				
				{ input="action_wield", start_time = 0.35, action="action_wield", sub_action = "default"},
				{ input="action_two", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="action_two_hold", start_time = 0.5, action="action_two", sub_action = "default"},
				{ input="weapon_reload", start_time = 0.5, action="weapon_reload", sub_action = "default"},
			},

			
			is_spell = true,
			ranged_attack = true,

			
			fire_time = 0.01,
			num_shots = 4,
			num_projectiles_per_shot = 1,
			apply_shot_cost_once = true,
			roll_crit_once = true,
			burst_shot_delay = 0.08,
			extra_shot_delay = 0.08,
			num_layers_spread = 1,
			bullseye = false,
			spread_pitch = 0.8,
			ammo_usage = 0,
			reload_when_out_of_ammo = false,
			overcharge_type = "life_staff_light",
			
			
			controller_effects = { 
				start = { effect_type = "rumble", params = {rumble_effect = "light_swing"} },
				fire = { effect_type = "rumble", params = {rumble_effect = "handgun_fire"} }
			},

			
			on_shoot_particle_fx = {
				effect = "fx/lifestaff_launch_projectile",
				node_name = "j_righthandindex3",
			},

			
			speed = 9000,
			projectile_info = Projectiles.lifestaff_light,
			impact_data = {
				targets = 1,
				link = true,
				wall_nail = true,
				depth = 0.1,
				depth_offset = 0.05,
			
				damage_profile = "burst_thorn",
			},
			hit_effect = "life_impact",

			aim_assist_ramp_multiplier = 0.4, 
			aim_assist_max_ramp_multiplier = 0.8, 
			aim_assist_ramp_decay_delay = 0.3, 

			apply_recoil = true,
				recoil_settings = {
				vertical_climb = 0.5,
				horizontal_climb = 0,
				climb_duration = 0.10,
				restore_duration = 0.6,
				climb_function = math.easeInCubic,
				restore_function = math.ease_out_quad,
			},
		},

		
		cast_vortex = {
			weapon_action_hand = "left",
			anim_event = "attack_shoot_fireball_charged",
			anim_end_event = "attack_finished",
			total_time = 1,
			kind = "spirit_storm",
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.75,
				
				},
			},
			fire_at_gaze_setting = "tobii_fire_at_gaze_geiser",

			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.4, action="action_wield", sub_action = "default"},
				{ input="action_one", start_time = 0.6, action="action_one", sub_action = "default",release_required = "action_two_hold"},
				{ input="action_two", start_time = 0.4, action="action_two", sub_action = "default"},
				{ input="weapon_reload", start_time = 0.2, action="weapon_reload", sub_action = "default"},
			},
			enter_function = function( attacker_unit, input_extension )
				input_extension:reset_release_input()
				input_extension:clear_input_buffer()
				return
			end,

			damage_window_start = 0.1,
			damage_window_end = 0,
			fire_time = 0,
			overcharge_amount = 10,
			overcharge_type = "spirit_storm", 
			player_target_buff = "staff_life_player_target_cooldown",

	
	
			fire_sound_on_husk = true,
			alert_enemies = true,
			alert_sound_range_fire = 12,
			is_spell = true,
			damage_profile = "spirit_storm",
		},
	},
	action_two = {
		default = {
			weapon_action_hand = "left",
			anim_event = "attack_charge_fireball",
			anim_end_event = "attack_finished",
			uninterruptible = true,
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			minimum_hold_time = 0.2,
			aim_time = 0.0,
			total_time = math.huge,
			kind = "career_true_flight_aim",
			num_projectiles = 1,
			not_wield_previous = true,
			hold_input = "action_two_hold",
			allow_hold_toggle = true,

			can_target_players = function(unit)
				local buff_ext = ScriptUnit.has_extension(unit, "buff_system")
				if buff_ext:has_buff_perk(buff_perks.sister_no_player_lift) then
					return false
				end

				return true
			end,

			enter_function = function(attacker_unit, _, _, weapon_extension)
				weapon_extension:change_synced_state("targeting", true)
			end,

			finish_function = function(attacker_unit, _, weapon_extension)
				weapon_extension:change_synced_state(nil, true)
			end,

			
			
			
			
			
			
			
			
			
			

			default_zoom = "zoom_in_trueflight",
			zoom_thresholds = { "zoom_in_trueflight", "zoom_in" },
			zoom_condition_function = function()
				return true
			end,

			prioritized_breeds = {
				chaos_raider = 1,

				chaos_berzerker = 1,
				skaven_plague_monk = 1,
				
				skaven_storm_vermin_commander =1,
				skaven_storm_vermin = 1,
				skaven_storm_vermin_with_shield = 1,
				beastmen_bestigor = 1,
				
				chaos_warrior = 1,
				chaos_bulwark = 1,
				
				beastmen_standard_bearer = 1,
				
				chaos_corruptor_sorcerer = 1,
				chaos_vortex_sorcerer = 1,
				chaos_tether_sorcerer = 1, 
				skaven_gutter_runner = 1,
				skaven_pack_master = 1,
				skaven_poison_wind_globadier = 1,
				skaven_ratling_gunner = 1,
				skaven_warpfire_thrower = 1,
			},

			ignored_breeds = table.set({
				"chaos_greed_pinata",
			}),

			ignore_bosses = true,
			aim_obstructed_by_walls = true,
			aim_time = 0.0,
			aim_sticky_time = 0.0,
			aim_sticky_target_size = 1, 

			condition_func = function( action_user, input_extension )
				local overcharge_extension = ScriptUnit.extension( action_user, "overcharge_system" )
				if overcharge_extension:are_you_locked_out() ~= false then
					return false
				end

				return true
			end,

			chain_condition_func = function( action_user, input_extension )
				local overcharge_extension = ScriptUnit.extension( action_user, "overcharge_system" )
				if overcharge_extension:are_you_locked_out() ~= false then
					return false
				end

				return true
			end,

			allowed_chain_actions = {
				{ input = "action_wield", start_time = 0.2, action = "action_wield", sub_action = "default" },
				{ input = "weapon_reload", start_time = 0.2, action = "weapon_reload", sub_action = "default" },
				{ input = "action_one", start_time = 0.2, action = "action_one", sub_action = "cast_vortex" },
				
			},
		},
	},
	weapon_reload = {
		default = {

			weapon_action_hand = "left",


			anim_event = "cooldown_start",
			anim_end_event = "cooldown_end",
			anim_end_event_condition_func = function(unit, end_reason)
				return end_reason ~= "new_interupting_action"
			end,
			hold_input = "weapon_reload_hold",
			do_not_validate_with_hold = true,
			minimum_hold_time = 0.5,
			total_time = math.huge,
			kind = "charge",
			buff_data =
			{
				{
				buff_name = "planted_fast_decrease_movement",
				start_time = 0.0,
				
				external_multiplier = 0.2,
				end_time = math.huge,
				},
			},
			enter_function = function( attacker_unit, input_extension )
				input_extension:reset_release_input()
				input_extension:clear_input_buffer()
				return
			end,
			allowed_chain_actions = {
				{ input="action_wield", start_time = 0.2, action="action_wield", sub_action = "default"},
			},

			vent_overcharge = true,
			uninterruptible = true,
			charge_time = 3,
			charge_anim_variable = nil,
			charge_effect_material_name = "Fire",
			charge_effect_material_variable_name = "intensity",

			charge_sound_name = "Play_weapon_life_staff_cooldown_loop",
			charge_sound_stop_event = "Stop_weapon_life_staff_cooldown_loop",
	
	
			condition_func = function( action_user, input_extension )
				local overcharge_extension = ScriptUnit.extension( action_user, "overcharge_system" )
				if overcharge_extension:get_overcharge_value() == 0 then
					return false
				end

				if overcharge_extension:are_you_locked_out() ~= false then
					return false
				end

				local buff_extension = ScriptUnit.extension(action_user, "buff_system")
				local can_vent = buff_extension:apply_buffs_to_value( 1, "vent_speed" )
				if can_vent <= 0 then
					return false
				end

				return true
			end,

			chain_condition_func = function( action_user, input_extension )
				local overcharge_extension = ScriptUnit.extension( action_user, "overcharge_system" )
				if overcharge_extension:get_overcharge_value() == 0 then
					return false
				end

				if overcharge_extension:are_you_locked_out() ~= false then
					return false
				end

				local buff_extension = ScriptUnit.extension(action_user, "buff_system")
				local can_vent = buff_extension:apply_buffs_to_value( 1, "vent_speed" )
				if can_vent <= 0 then
					return false
				end

				return true
			end
		},
	},
    action_inspect = table.clone( ActionTemplates.action_inspect ),
    action_wield = ActionTemplates.wield,
}

weapon_template.actions.action_inspect.default.condition_func = function( action_user, input_extension )
	
	if not ActionTemplates.action_inspect.default.condition_func(action_user, input_extension) then
		return false
	end
	
	local overcharge_extension = ScriptUnit.extension( action_user, "overcharge_system" )
	return overcharge_extension:are_you_locked_out() == false
end

weapon_template.default_spread_template = "spear"

weapon_template.overcharge_data = {
	explosion_template = "overcharge_explosion_brw",
	overcharge_threshold = 10,
	overcharge_value_decrease_rate = 1.0,
	time_until_overcharge_decreases = 0.5,
	hit_overcharge_threshold_sound = "ui_special_attack_ready",
	overcharge_warning_med_sound_event = "weapon_life_staff_overcharge_warning_medium",
	overcharge_warning_high_sound_event = "weapon_life_staff_overcharge_warning_high",
	overcharge_warning_critical_sound_event = "weapon_life_staff_overcharge_warning_critical",
}

weapon_template.attack_meta_data = {
	can_charge_shot = true,
	aim_data = {min_radius = math.pi/72, min_radius_pseudo_random_c = 0.94737, max_radius = math.pi/16, max_radius_pseudo_random_c = 0.05570},
	aim_data_charged = {min_radius = math.pi/72, min_radius_pseudo_random_c = 0.05570, max_radius = math.pi/16, max_radius_pseudo_random_c = 0.01475},
	aim_at_node = "j_head",
	aim_at_node_charged = "j_spine1",
	charge_when_obstructed = true,
	charge_when_outside_max_range_charged = false, 
	ignore_enemies_for_obstruction = false,
	max_range = 30,
	max_range_charged = 50,
	obstruction_fuzzyness_range = 1, 
	obstruction_fuzzyness_range_charged = 6, 
	effective_against = bit.bor(BreedCategory.Infantry, BreedCategory.Berserker, BreedCategory.Armored),
	effective_against_charged = bit.bor( BreedCategory.Armored, BreedCategory.Special, BreedCategory.Shielded, BreedCategory.SuperArmor),
	ignore_disabled_enemies_charged = true,
	ignore_enemies_for_obstruction_charged = true,
	ignore_hitting_allies_charged = true,
}

weapon_template.aim_assist_settings = {
	base_multiplier = 0.0,
	no_aim_input_multiplier = 0.0,
	max_range = 50,
	effective_max_range = 30,
	always_auto_aim = true,
	target_node = "j_spine1",
	breed_scalars = {
		skaven_storm_vermin = 1.0,
		skaven_slave = 1,  
		skaven_clan_rat = 1,
	},
}

weapon_template.jump_anim_enabled_1p = true
left_hand_unit = "units/weapons/player/wpn_we_life_staff_01/wpn_we_life_staff_01"
weapon_template.left_hand_attachment_node_linking = AttachmentNodeLinking.one_handed_melee_weapon.left
weapon_template.display_unit = "units/weapons/weapon_display/display_staff"
weapon_template.wield_anim = "to_life_staff"
weapon_template.state_machine = "units/beings/player/first_person_base/state_machines/ranged/life_staff"
weapon_template.crosshair_style = "arrows"
weapon_template.buff_type = "RANGED"
weapon_template.weapon_type = "LIFE_STAFF"
weapon_template.buffs = {
	change_dodge_distance = { external_optional_multiplier = 1.0 },
	change_dodge_speed = { external_optional_multiplier = 1.0 },
}

weapon_template.weapon_diagram = {
	light_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	2,
		[DamageTypes.CLEAVE] = 			2,
		[DamageTypes.SPEED] = 			6,
		[DamageTypes.STAGGER] = 		0,
		[DamageTypes.DAMAGE] = 			4,
	},
	heavy_attack = {
		[DamageTypes.ARMOR_PIERCING] = 	0,
		[DamageTypes.CLEAVE] = 			0,
		[DamageTypes.SPEED] = 			5,
		[DamageTypes.STAGGER] = 		7,
		[DamageTypes.DAMAGE] = 			0,
	}
}

weapon_template.tooltip_keywords = {
	"weapon_keyword_sniper",
	"weapon_keyword_crowd_control",
	"weapon_keyword_rapid_fire",
}

weapon_template.tooltip_compare = {
	light = {
		action_name = "action_one",
		sub_action_name = "default",
	},
	heavy = {
		action_name = "action_one",
	},
}

weapon_template.tooltip_detail = {
	light = {
		action_name = "action_one",
		sub_action_name = "default",
	},
	heavy = {
		action_name = "action_one",
	},
}

weapon_template.on_wield = function(weapon_unit_extension, hand, owner_unit, is_local_player)
	if not is_local_player then
		return
	end

	weapon_unit_extension:change_synced_state("wielding", true)
end

local fingers_r_1p = {
	"ep_r_index",
	"ep_r_middle",
	"ep_r_ring",
	"ep_r_pinky",
	"ep_r_thumb",
}

local function init_state_data(state_data, tp_unit)
	if state_data.particle_ids then
		table.clear(state_data.particle_ids)
	else
		state_data.particle_ids = {}
	end

	if not state_data.nodes then
		state_data.nodes = {}

		local fp_extension = ScriptUnit.has_extension(tp_unit, "first_person_system")
		if fp_extension then
			local mesh_unit = fp_extension:get_first_person_mesh_unit()
			for i=1, #fingers_r_1p do
				local finger = fingers_r_1p[i]
				state_data.nodes[finger] = Unit.node(mesh_unit, finger)
			end
		end
	end
end

weapon_template.synced_states = {
	wielding = {
		enter = function(self, owner_unit, weapon_unit, state_data, is_local_player, world)
			if not is_local_player then
				return
			end

			init_state_data(state_data, owner_unit)
			
			local mesh_unit = ScriptUnit.extension(owner_unit, "first_person_system"):get_first_person_mesh_unit()
			for i=1, #fingers_r_1p do
				local node = state_data.nodes[fingers_r_1p[i]]
				state_data.particle_ids[node] = ScriptWorld.create_particles_linked(world, "fx/magic_thorn_sister_finger_trail", mesh_unit, node, "destroy")
			end

			state_data.timer = 0.7
		end,

		update = function(self, owner_unit, weapon_unit, state_data, is_local_player, world, dt, weapon_extension)
			if not state_data.timer then
				return
			end

			state_data.timer = state_data.timer - dt
			
			if state_data.timer < 0 then
				weapon_extension:change_synced_state(nil, true)
			end
		end,

		leave = function(self, owner_unit, weapon_unit, state_data, is_local_player, world, next_state, is_destroy)
			if not is_local_player then
				return
			end

			for node in pairs(state_data.particle_ids) do
				local particle_id = state_data.particle_ids[node]
				World.stop_spawning_particles(world, particle_id)
			end
		end,
	},
	targeting = {
		enter = function(self, owner_unit, weapon_unit, state_data, is_local_player, world)
			if not is_local_player then
				return
			end

			init_state_data(state_data, owner_unit)
			
			local mesh_unit = ScriptUnit.extension(owner_unit, "first_person_system"):get_first_person_mesh_unit()
			for i=1, #fingers_r_1p do
				local node = state_data.nodes[fingers_r_1p[i]]
				state_data.particle_ids[node] = ScriptWorld.create_particles_linked(world, "fx/magic_thorn_sister_finger_trail", mesh_unit, node, "destroy")
			end
		end,

		update = function(self, owner_unit, weapon_unit, state_data, is_local_player, world, dt)
		end,

		leave = function(self, owner_unit, weapon_unit, state_data, is_local_player, world, next_state, is_destroy)
			if not is_local_player then
				return
			end

			for node in pairs(state_data.particle_ids) do
				local particle_id = state_data.particle_ids[node]
				World.stop_spawning_particles(world, particle_id)
			end
		end,
	},
}


local staff_life_vs = table.clone(weapon_template)
staff_life_vs.actions.action_one.default.impact_data.damage_profile = "burst_thorn_vs"
staff_life_vs.actions.action_one.default_chain.impact_data.damage_profile = "burst_thorn_vs"





return {
	["staff_life"] = table.clone(weapon_template),
	["staff_life_vs"] = table.clone(staff_life_vs)
}

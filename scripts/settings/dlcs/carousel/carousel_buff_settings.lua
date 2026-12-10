local settings = DLCSettings.carousel
local buff_perks = require("scripts/unit_extensions/default_player_unit/buffs/settings/buff_perk_names")

local function is_local(unit)
	local player = Managers.player:owner(unit)
	return player and not player.remote
end

local function is_bot(unit)
	local player = Managers.player:owner(unit)
	return player and player.bot_player
end

settings.buff_templates = {
	
	
	
	
	
	
	

	vs_core_attack_speed_melee = {
		buffs = {
			{
				name = "vs_core_attack_speed_melee",
				stat_buff = "attack_speed_melee",
				multiplier = 0.1,	
			}
		}
	},
	vs_core_reduced_overcharge = {
		buffs = {
			{
				name = "vs_core_reduced_overcharge",
				stat_buff = "reduced_overcharge",
				multiplier = 0.2,	
			}
		}
	},
	vs_core_critical_strike_chance = {
		buffs = {
			{
				name = "vs_core_critical_strike_chance",
				stat_buff = "critical_strike_chance",
				bonus = 0.1,	
			}
		}
	},
	

	
	
	
	
	
	
	
	vs_gutter_runner_allow_dismount = {
		buffs = {
			{
				name = "vs_gutter_runner_allow_dismount",
			},
		},
	},
	vs_gutter_runner_smoke_bomb_invisible = {
		deactivation_effect = "fx/screenspace_ranger_skill_02",
		buffs = {
			{
				continuous_effect = "fx/screenspace_ranger_skill_01",
				priority_buff = true,
				icon = "bardin_ranger_activated_ability",
				name = "vs_gutter_runner_smoke_bomb_invisible",
				apply_buff_func = "start_vs_gutter_runner_smoke_bomb_invisibility",
				remove_buff_func = "end_vs_gutter_runner_smoke_bomb_invisibility",
				max_stacks = 1,
				refresh_durations = true,
				duration = 4,
				perks = { buff_perks.invulnerable },
			},
		}
	},
	
	vs_ratling_gunner_slow = {
		buffs = {
			{
				
				
				
				
				
                
				
				
				


				name = "vs_ratling_gunner_slow",
				apply_buff_func = "apply_action_lerp_movement_buff",
				update_func = "update_action_lerp_movement_buff",
				remove_buff_func = "remove_action_lerp_movement_buff",
				remove_buff_name = "planted_return_to_normal_movement",
				multiplier = 0.50,
				lerp_time = 0.1,
				duration = 0.8,
				path_to_movement_setting_to_modify = { "move_speed" },
				max_stacks = 1,
				refresh_durations = true,
				icon = "troll_vomit_debuff",
				debuff = true,
			},
			{
				name = "decrease_crouch_speed_vs_ratling_gunner",
				apply_buff_func = "apply_action_lerp_movement_buff",
				update_func = "update_charging_action_lerp_movement_buff",
				remove_buff_func = "remove_action_lerp_movement_buff",
				remove_buff_name = "planted_return_to_normal_crouch_movement",
				multiplier = 0.50,
				lerp_time = 0.1,
				duration = 0.8,
				path_to_movement_setting_to_modify = { "crouch_move_speed" },
				max_stacks = 1,
				refresh_durations = true,
			},
			{
				name = "decrease_walk_speed_vs_ratling_gunner",
				apply_buff_func = "apply_action_lerp_movement_buff",
				update_func = "update_charging_action_lerp_movement_buff",
				remove_buff_func = "remove_action_lerp_movement_buff",
				remove_buff_name = "planted_return_to_normal_walk_movement",
				multiplier = 0.50,
				lerp_time = 0.1,
				duration = 0.8,
				path_to_movement_setting_to_modify = { "walk_move_speed" },
				max_stacks = 1,
				refresh_durations = true,
			},
			{
				name = "decrease_jump_speed_vs_ratling_gunner",
				apply_buff_func = "apply_movement_buff",
				remove_buff_func = "remove_movement_buff",
				multiplier = 0.60,
				duration = 0.8,
				path_to_movement_setting_to_modify = { "jump", "initial_vertical_speed" },
				max_stacks = 1,
				refresh_durations = true,
			},
			{
				name = "decrease_dodge_speed_vs_ratling_gunner",
				apply_buff_func = "apply_movement_buff",
				remove_buff_func = "remove_movement_buff",
				multiplier = 0.80,
				duration = 0.8,
				path_to_movement_setting_to_modify = { "dodging", "speed_modifier" },
				max_stacks = 1,
				refresh_durations = true,
			},
			{
				name = "decrease_dodge_distance_vs_ratling_gunner",
				apply_buff_func = "apply_movement_buff",
				remove_buff_func = "remove_movement_buff",
				multiplier = 0.80,
				duration = 0.8,
				path_to_movement_setting_to_modify = { "dodging", "distance_modifier" },
				max_stacks = 1,
				refresh_durations = true,
			},
		}
	},

	
	vs_warpfire_thrower_long_distance_damage = {
		buffs = {
			{
				icon = "troll_vomit_debuff",
				name = "vs_warpfire_thrower_long_distance_damage",
				apply_buff_func = "apply_vs_warpfirethrower_long_distance_damage",
				update_func = "update_vs_warpfirethrower_long_distance_damage",
				remove_buff_func = "remove_vs_warpfirethrower_long_distance_damage",
				
				refresh_durations = true,
				time_between_dot_damages = 0.35,
				update_start_delay = 0.1,
				duration = 0.3,
				timed_status_effect_time = 2,
				perks = { buff_perks.burning_warpfire },
			},
		}
	},
	vs_warpfire_thrower_short_distance_damage = {
		buffs = {
			{
				dormant = true,
				debuff = true,
				icon = "troll_vomit_debuff",
				name = "vs_warpfire_thrower_base",
				apply_buff_func = "apply_warpfirethrower_in_face_versus",
				update_func = "update_warpfirethrower_in_face",
				remove_buff_func = "remove_warpfirethrower_in_face",
				slowdown_buff_name = "warpfire_thrower_fire_slowdown",
				damage_type = "warpfire_ground",
				fatigue_type = "warpfire_ground",
				time_between_dot_damages = 0.15,
				
				push_speed = 9, 
				duration = 0.15,
				timed_status_effect_time = 2,
				perks = { buff_perks.burning_warpfire },
			},
		},
	},
	
	
	vs_pactsworn_melee_damage_taken = {
		buffs = {
			{
				name = "defence_debuff_enemies",
				stat_buff = "damage_taken_melee",
				multiplier = 1.0, 
			},
		}
	},
	vs_boss_stagger_immune = {
		buffs = {
			{
				name = "vs_boss_stagger_immune",
				stat_buff = "impact_vulnerability",
				multiplier = -1.0,
				duration = 3,
				max_stacks = 1,
			}
		},
	},
	vs_rat_ogre_start_leap_stagger_immune = {
		buffs = {
			{
				name = "vs_rat_ogre_start_leap_stagger_immune",
				
				stat_buff = "impact_vulnerability",
				multiplier = -1.0,
				duration = 5,
				max_stacks = 1,
				
			}
		},
	},
	vs_rat_ogre_finish_leap_stagger_immune = {
		buffs = {
			{
				name = "vs_rat_ogre_finish_leap_stagger_immune",
				
				stat_buff = "impact_vulnerability",
				multiplier = -1.0,
				duration = 8,
				max_stacks = 1,
				
			}
		},
	},
	vs_damage_taken = {
		buffs = {
			{
				name = "vs_damage_taken",
				stat_buff = "damage_taken",
				multiplier = -1.0,
				duration = 10,
			}
		},
	},
	vs_stagger_immune = {
		buffs = {
			{
				name = "vs_stagger_immune",
				stat_buff = "impact_vulnerability",
				multiplier = -1.0,
				duration = 10,
			}
		},
	},
	vs_boss_health_degeneration = {
		buffs = {
			{
				name = "vs_boss_health_degeneration",
				stat_buff = "healing_received",
				multiplier = 0.1,
			}
		},
	},
	vs_boss_mood = {
		buffs = {
			{
				name = "vs_boss_mood",
				update_func = "update_vs_boss_mood",
				mood = "playable_boss",
			}
		},
	},
	rat_ogre_planted_decrease_movement = {
		buffs = {
			{
				name = "decrease_speed",
				apply_buff_func = "apply_action_lerp_movement_buff",
				update_func = "update_action_lerp_movement_buff",
				remove_buff_func = "remove_action_lerp_movement_buff",
				remove_buff_name = "planted_return_to_normal_movement",
				multiplier = 1.0,
				lerp_time = 0.5,
				path_to_movement_setting_to_modify = { "move_speed" },
			},
		}
	},
	vs_ability_buff_chaos_troll_regen = {
		buffs = {
			{
				name = "vs_stagger_immune",
				stat_buff = "impact_vulnerability",
				multiplier = -1.0,
				duration = 5,
			},
			{
				name = "vs_damage_taken",
				stat_buff = "damage_taken",
				multiplier = -0.5,
				duration = 5,
			},
			{
				name = "vs_chaos_troll_regen",
				apply_buff_func = "apply_vs_chaos_troll_regen",
				update_func = "update_vs_chaos_troll_regen",
				remove_buff_func = "remove_vs_chaos_troll_regen",
				duration = 5,
				tick_rate = 0.05, 
				heal_percentage = 0.5, 
				screen_space_effect = "fx/screenspace_chaos_troll_healing",
				particle_vfx = "fx/chr_chaos_troll_healing",
			}
		}
	},
	vs_warpfire_thrower_no_charge_explotion = {
		buffs = {
			{
				icon = "sienna_scholar_overcharge_no_slow",
				name = "vs_warpfire_thrower_no_charge_explotion",
				perks = { buff_perks.no_overcharge_explosion },
			}
		},
	},

	staff_life_player_target_cooldown ={
		buffs = {
			{
				name = "staff_life_player_target_cooldown",
				perks = { buff_perks.sister_no_player_lift },
				is_cooldown = true,
				duration = 40,
				priority_buff = true,
				icon = "icon_we_life_staff_skin_01",
			}
		}
	},

	vs_bile_troll_vomit_face_base = {
		buffs = {
			{
				debuff = true,
				icon = "troll_vomit_debuff",
				name = "vs_troll_bile_face",
				apply_buff_func = "apply_vomit_in_face",
				update_func = "update_vomit_in_face",
				remove_buff_func = "remove_vomit_in_face",
				slowdown_buff_name = "vs_bile_troll_vomit_face_slowdown",
				damage_type = "vomit_face",
				fatigue_type = "vomit_face",
				push_speed = 6,
				difficulty_damage = {
					easy = 				{1.0, 1.0, 0, 0.5, 1.0},
					normal = 			{1.0, 1.0, 0, 1.0, 1.0},
					hard = 				{1.0, 1.0, 0, 1.0, 1.0},
					harder = 			{1.0, 1.0, 0, 2.0, 1.0},
					hardest = 			{1.0, 1.0, 0, 4.0, 1.0},
					cataclysm = 		{1.0, 1.0, 0, 4.0, 1.0},
					cataclysm_2 = 		{1.0, 1.0, 0, 4.0, 1.0},
					cataclysm_3 = 		{1.0, 1.0, 0, 4.0, 1.0},
					versus_base = 		{1.0, 1.0, 0, 1.0, 1.0},
				},
				duration = 5.0,
				time_between_dot_damages = 0.65,
				max_stacks = 1,
				refresh_durations = true,
			},
			{
				name = "decrease_jump_speed",
				apply_buff_func = "apply_movement_buff",
				remove_buff_func = "remove_movement_buff",
				multiplier = 0.30,
				duration = 7.0,
				path_to_movement_setting_to_modify = { "jump", "initial_vertical_speed" },
			},
			{
				name = "decrease_dodge_speed",
				apply_buff_func = "apply_movement_buff",
				remove_buff_func = "remove_movement_buff",
				multiplier = 0.30,
				duration = 7.0,
				path_to_movement_setting_to_modify = { "dodging", "speed_modifier" },
			},
			{
				name = "decrease_dodge_distance",
				apply_buff_func = "apply_movement_buff",
				remove_buff_func = "remove_movement_buff",
				multiplier = 0.30,
				duration = 7.0,
				path_to_movement_setting_to_modify = { "dodging", "distance_modifier" },
			},
		},
	},
	
	vs_bile_troll_vomit_face_slowdown = {
		buffs = {
			{
				name = "decrease_speed",
				apply_buff_func = "apply_action_lerp_movement_buff",
				update_func = "update_action_lerp_movement_buff",
				remove_buff_func = "remove_action_lerp_movement_buff",
				remove_buff_name = "planted_return_to_normal_movement",
				multiplier = 0.30,
				lerp_time = 0.1,
				duration = 0.5,
				path_to_movement_setting_to_modify = { "move_speed" },
				max_stacks = 1,
				refresh_durations = true,
			},
			{
				name = "decrease_crouch_speed",
				apply_buff_func = "apply_action_lerp_movement_buff",
				update_func = "update_charging_action_lerp_movement_buff",
				remove_buff_func = "remove_action_lerp_movement_buff",
				remove_buff_name = "planted_return_to_normal_crouch_movement",
				multiplier = 0.30,
				lerp_time = 0.1,
				duration = 0.5,
				path_to_movement_setting_to_modify = { "crouch_move_speed" },
				max_stacks = 1,
				refresh_durations = true,
			},
			{
				name = "decrease_walk_speed",
				apply_buff_func = "apply_action_lerp_movement_buff",
				update_func = "update_charging_action_lerp_movement_buff",
				remove_buff_func = "remove_action_lerp_movement_buff",
				remove_buff_name = "planted_return_to_normal_walk_movement",
				multiplier = 0.30,
				lerp_time = 0.1,
				duration = 0.5,
				path_to_movement_setting_to_modify = { "walk_move_speed" },
				max_stacks = 1,
				refresh_durations = true,
			},
		},
	},
}

local is_grail_knight_blocking = function(unit, attacker_unit, buff, params, world)
 
	local unit_id = Managers.state.unit_storage:go_id(unit)
	local game = Managers.state.network:game()
	local unit_forward = GameSession.game_object_field(game, unit_id, "aim_direction")
	local unit_pos = POSITION_LOOKUP[unit]
	local attacker_pos = POSITION_LOOKUP[attacker_unit]
	local to_attacker = Vector3.flat(attacker_pos - unit_pos)
	local to_attacker_normalized, distance = Vector3.direction_length(to_attacker)
	
	if distance < math.epsilon then
		return true, 1
	end
	local unit_facing_attacker_dot = Vector3.dot(unit_forward, to_attacker_normalized)
	
	local max_block_angle = math.cos(math.pi*(2/3))
	local is_power_blocking = unit_facing_attacker_dot > max_block_angle
	return is_power_blocking
end


settings.buff_function_templates = {
	apply_vs_chaos_troll_regen = function(unit, buff, params, world)
		local buff_template = buff.template
		local health_extension = ScriptUnit.extension(unit, "health_system")
		local max_health = health_extension:get_max_health()
		local current_health = health_extension:current_permanent_health()
		local missing_health = max_health - current_health
		local health_to_heal = missing_health * buff_template.heal_percentage
		local health_to_heal_per_sec = health_to_heal / buff.duration
		params.health_to_heal = health_to_heal
		params.tick_rate = buff_template.tick_rate
		params.health_to_heal_per_tick = buff_template.tick_rate and health_to_heal_per_sec * buff_template.tick_rate
		params.missing_health = missing_health
		params.next_tick = params.t + buff_template.tick_rate
		local particle_vfx = buff_template.particle_vfx

		if not DEDICATED_SERVER then
			local player = Managers.player:unit_owner( unit )
			if player and player.remote then
				local skin_unit = CosmeticsUtils.get_third_person_mesh_unit(unit)
				local node = 0
				params.particle_id = ScriptWorld.create_particles_linked( world, particle_vfx, skin_unit, node, "destroy")
				World.set_particles_life_time(world, params.particle_id, buff.duration)
			elseif player and (player.local_player and not player.bot_player) then
				local screen_space_effect = buff_template.screen_space_effect
				local first_person_extension = ScriptUnit.has_extension(unit, "first_person_system")
				params.screen_space_id = first_person_extension:create_screen_particles(screen_space_effect)
				World.set_particles_life_time(world, params.screen_space_id, buff.duration)
			end
		end
	end,
	update_vs_chaos_troll_regen = function(unit, buff, params, world)
		if params.t > params.next_tick then
			params.next_tick = params.t + params.tick_rate
			local is_server = Managers.state.network.is_server
			if is_server then
				DamageUtils.heal_network(unit, unit, params.health_to_heal_per_tick, "health_regen")
			end
		end
	end,
	remove_vs_chaos_troll_regen = function(unit, buff, params, world)
	end,

	update_vs_boss_mood = function(unit, buff, params, world)
		if is_local(unit) then
			local buff_template = buff.template
			local player = Managers.player:unit_owner( unit)

			local camera_system = Managers.state.entity:system("camera_system")
			local camera_unit = camera_system and player and camera_system.camera_units and camera_system.camera_units[player]
			local camera_state
			
			if camera_unit then
				local camera_state_ext = ScriptUnit.extension( camera_unit, "camera_state_machine_system" )
				camera_state = camera_state_ext.state_machine.state_current and camera_state_ext.state_machine.state_current.name
			end
			if camera_state and camera_state ~= params.previous_camera_state then
				Managers.state.camera:set_mood(buff_template.mood, buff, camera_state == "follow")
			end
				params.previous_camera_state = camera_state
		end
	end,

	start_vs_gutter_runner_smoke_bomb_invisibility = function(unit, buff, params, world)
		if is_local(unit) then
			local status_extension = ScriptUnit.extension(unit, "status_system")
			status_extension:set_invisible(true, nil, buff)
			Managers.state.camera:set_mood("gutter_runner_f", buff, true)
		end
	end,

	
	end_vs_gutter_runner_smoke_bomb_invisibility = function(unit, buff, params, world)
		if is_local(unit) then
			local first_person_extension = ScriptUnit.extension(unit, "first_person_system")
			first_person_extension:play_unit_sound_event("Play_versus_gutterrunner_vanish_fps_end", unit, 0)
			
			local career_extension = ScriptUnit.extension(unit, "career_system")
			career_extension:set_state("default")
			career_extension:start_activated_ability_cooldown(1)

			local status_extension = ScriptUnit.extension(unit, "status_system")
			status_extension:set_invisible(false, nil, buff)

			if Managers.state.network:game() then
				local status_extension = ScriptUnit.extension(unit, "status_system")
				status_extension:set_is_dodging(false)
				local network_manager = Managers.state.network
				local network_transmit = network_manager.network_transmit
				local unit_id = network_manager:unit_game_object_id(unit)
				network_transmit:send_rpc_server("rpc_status_change_bool", NetworkLookup.statuses["dodging"], false, unit_id, 0, false)
			end

			Managers.state.camera:set_mood("gutter_runner_f", buff, false)
		end
	end,

	
	apply_vs_warpfirethrower_long_distance_damage = function( unit, buff, params, world )
		local breed = Unit.get_data(unit, "breed")
		buff.armor_type = breed.armor_category or 1

		
		local first_person_extension = ScriptUnit.has_extension(unit, "first_person_system")
		if first_person_extension then
			buff.warpfire_particle_id = first_person_extension:create_screen_particles("fx/screenspace_warpfire_hit_onfeet")
		end
		local attacker_unit_is_alive = ALIVE[params.attacker_unit]
		local attacker_unit = attacker_unit_is_alive and params.attacker_unit or unit 

		
		if Unit.alive(attacker_unit) then
			local warpfire_unit_breed = Unit.get_data(attacker_unit, "breed")
			local damage = warpfire_unit_breed.shoot_warpfire_long_attack_damage
			buff.damage = damage
			buff.damage_source = warpfire_unit_breed and warpfire_unit_breed.name or "dot_debuff" 
		end
	end,
	update_vs_warpfirethrower_long_distance_damage = function( unit, buff, params, world )
		local t = params.t
		local buff_template = buff.template

		if Managers.state.network.is_server then
			
			local attacker_unit = params.attacker_unit
			local target_buff_extension = ScriptUnit.has_extension(unit, "buff_system")
			local target_power_block_perk = target_buff_extension:has_buff_perk("power_block")
			local is_power_blocking = false
			if target_power_block_perk then 
				is_power_blocking = is_grail_knight_blocking(unit, attacker_unit, buff, params, world)
			end
			if not is_power_blocking or not DamageUtils.check_ranged_block(attacker_unit, unit, "blocked_berzerker") then
				if HEALTH_ALIVE[unit] then
					local armor_type = buff.armor_type
					local damage_type = buff_template.damage_type
					local damage = buff.damage[armor_type] 
					local damage_source = buff.damage_source
					DamageUtils.add_damage_network(unit, attacker_unit, damage, "torso", damage_type, nil, Vector3(1, 0, 0), damage_source, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, 1)
				end
			end
		end

		
		local first_person_extension = ScriptUnit.has_extension(unit, "first_person_system")
		if first_person_extension then
			first_person_extension:play_hud_sound_event("Play_player_damage_puke")
		end
		local warpfire_next_t = t + buff_template.time_between_dot_damages
		return warpfire_next_t
	end,
	remove_vs_warpfirethrower_long_distance_damage = function( unit, buff, params, world )
		local first_person_extension = ScriptUnit.has_extension(unit, "first_person_system")
		if first_person_extension then
			first_person_extension:stop_spawning_screen_particles(buff.warpfire_particle_id)
		end
	end,

	
	apply_warpfirethrower_in_face_versus = function( unit, buff, params, world )
		local buff_template = buff.template

		
		local first_person_extension = ScriptUnit.has_extension(unit, "first_person_system")
		if first_person_extension then
			buff.warpfire_particle_id = first_person_extension:create_screen_particles("fx/screenspace_warpfire_flamethrower_01")
			buff.warpfire_particle_id_2 = first_person_extension:create_screen_particles("fx/screenspace_warpfire_hit_inface")

			first_person_extension:play_hud_sound_event("Play_player_hit_warpfire_thrower")
		end

		
		local attacker_unit = params.attacker_unit
		if Unit.alive(attacker_unit) then
			local warpfire_unit_breed = Unit.get_data(attacker_unit, "breed")
			local damage = warpfire_unit_breed.shoot_warpfire_long_attack_damage
			buff.damage = damage
			buff.damage_source = warpfire_unit_breed and warpfire_unit_breed.name or "dot_debuff" 
		end

		local breed = Unit.get_data(unit, "breed")
		buff.armor_type = breed.armor_category or 1
		
		
		if breed.is_hero and first_person_extension then
			local buff_extension = ScriptUnit.has_extension(unit, "buff_system")
			local status_extension = ScriptUnit.has_extension(unit, "status_system")
			local no_ranged_knockback = buff_extension and buff_extension:has_buff_perk("no_ranged_knockback")
			local is_valid_push_target = not no_ranged_knockback and not status_extension:is_disabled() and not status_extension:has_noclip()
			if is_valid_push_target then
				local locomotion_extension = ScriptUnit.extension(unit, "locomotion_system")
				local push_speed = buff_template.push_speed

				local pushed_direction
				if ALIVE[attacker_unit] then
					local victim_position = POSITION_LOOKUP[unit]
					local attacker_position = POSITION_LOOKUP[attacker_unit]
					local to_victim = victim_position - attacker_position
					pushed_direction = Vector3.normalize(to_victim)
				else
					pushed_direction = Vector3.backward()
				end

				local pushed_velocity = pushed_direction * push_speed
				locomotion_extension:add_external_velocity(pushed_velocity)
			end
		end
	end,
}

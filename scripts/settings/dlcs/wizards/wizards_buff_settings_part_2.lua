local settings = DLCSettings.wizards_part_2
local buff_perks = require("scripts/unit_extensions/default_player_unit/buffs/settings/buff_perk_names")

settings.buff_templates	= {
	wall_slow_debuff = {
        buffs = {
            {
                name = "grudge_mark_crippling_blow_debuff_flow_event",
                apply_buff_func = "first_person_flow_event",
                flow_event = "sfx_vce_struggle",
                duration = 3,
                max_stacks = 1,
            },
            {
                name = "grudge_mark_crippling_blow_slow_run",
                apply_buff_func = "apply_action_lerp_movement_buff",
                update_func = "update_action_lerp_movement_buff",
                remove_buff_func = "remove_action_lerp_movement_buff",
                remove_buff_name = "planted_return_to_normal_movement",
                multiplier = 0.30,
                lerp_time = 0.1,
                duration = 3.0,
                icon = "buff_wall_slow_icon", 
                priority_buff = true,
                path_to_movement_setting_to_modify = { "move_speed" },
                max_stacks = 1,
                
                debuff = true,
                sfx = {
                    activation_sound = "enemy_grudge_crippling_hit",
                }
            },
            {
                name = "grudge_mark_crippling_blow_slow_crouch",
                apply_buff_func = "apply_action_lerp_movement_buff",
                update_func = "update_charging_action_lerp_movement_buff",
                remove_buff_func = "remove_action_lerp_movement_buff",
                remove_buff_name = "planted_return_to_normal_crouch_movement",
                multiplier = 0.30,
                lerp_time = 0.1,
                duration = 3.0,
                path_to_movement_setting_to_modify = { "crouch_move_speed" },
                max_stacks = 1,
               
            },
            {
                name = "grudge_mark_crippling_blow_slow_walk",
                apply_buff_func = "apply_action_lerp_movement_buff",
                update_func = "update_charging_action_lerp_movement_buff",
                remove_buff_func = "remove_action_lerp_movement_buff",
                remove_buff_name = "planted_return_to_normal_walk_movement",
                multiplier = 0.30,
                lerp_time = 0.1,
                duration = 3.0,
                path_to_movement_setting_to_modify = { "walk_move_speed" },
                max_stacks = 1,
               
            },
            {
                max_stacks = 1,
                name = "grudge_mark_crippling_blow_jump_debuff",
                apply_buff_func = "apply_movement_buff",
                remove_buff_func = "remove_movement_buff",
                multiplier = 0.30,
                duration = 3,
              
                path_to_movement_setting_to_modify = { "jump", "initial_vertical_speed" },
            },
            {
                max_stacks = 1,
                name = "grudge_mark_crippling_blow_dodge_speed_debuff",
                apply_buff_func = "apply_movement_buff",
                remove_buff_func = "remove_movement_buff",
                multiplier = 0.50,
                duration = 3,
              
                path_to_movement_setting_to_modify = { "dodging", "speed_modifier" },
            },
            {
                max_stacks = 1,
                name = "grudge_mark_crippling_blow_dodge_distance_debuff",
                apply_buff_func = "apply_movement_buff",
                remove_buff_func = "remove_movement_buff",
                multiplier = 0.50,
                duration = 3,
                path_to_movement_setting_to_modify = { "dodging", "distance_modifier" },
             
            },
        }
    },
    ethereal_skull_debuff = {
		buffs = {
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			{
				name = "ethereal_skull_debuff",
				apply_buff_func = "apply_one_from_list",
				buff_list = {
					"ethereal_skull_debuff_delayed_stun_effect",
					
				}
			},
		}
	},
	ethereal_skull_debuff_delayed_stun = {
		buffs = {
			{
				continuous_effect = "fx/screenspace_darkness_flash",
				name = "ethereal_skull_debuff_delayed_stun",
				icon = "deus_curse_slaanesh_01",
				duration = 3,
				max_stacks = 1,
				priority_buff = true,
				is_cooldown = true,
				debuff = true,
				remove_buff_func = "add_buff",
				buff_to_add = "ethereal_skull_debuff_delayed_stun_effect",
			},
		},
	},
	ethereal_skull_debuff_delayed_stun_effect = {
		
		
		buffs = {
			{
				name = "ethereal_skull_debuff_delayed_stun_effect",
				
				duration = 1,
				
				max_stacks = 1,
				
				
				
				
			},
			{
				name = "ethereal_skull_debuff_particle",
				apply_buff_func = "apply_attach_particle",
				offset_rotation_y = 90,
				remove_buff_func = "remove_attach_particle",
				particle_fx = "fx/skull_trap_ethereal",
				duration = 1,
			},
		}
	},
	ethereal_skull_debuff_delayed_banish = {
		buffs = {
			{
				continuous_effect = "fx/screenspace_inside_plague_vortex",

				name = "ethereal_skull_debuff_delayed_banish",
				icon = "twitch_icon_vanishing_act",
				duration = 3,
				max_stacks = 1,
				priority_buff = true,
				debuff = true,
				perks = { buff_perks.invulnerable },
			},
			{
				name = "ethereal_skull_debuff_delayed_banish_stun",
				duration = 3,
				max_stacks = 1,
				perks = { buff_perks.overpowered },
			}
		}
	},
}

settings.buff_function_templates = {
}

settings.explosion_templates = {
    ethereal_skull_explosion = {
        explosion = {
            radius = 1.0,
            max_damage_radius_min = 0.5,
            max_damage_radius_max = 1.0,
            power_level = 500,
            damage_profile = "homing_skull_explosion",

            attack_template = "drakegun",
    
            effect_name = "fx/ethereal_skulls_explosion",
            
    
            alert_enemies = false,
            always_stagger_ai = true,
            allow_friendly_fire_override = true,

            buff_to_apply = "ethereal_skull_debuff",
    
            immune_breeds = {chaos_zombie = true, skaven_stormfiend = true, skaven_grey_seer = true}
        },
    },
    ethereal_skull_impact = {
        server_hit_func = function( projectile_unit, damage_source, owner_unit, hit_position, recent_impacts, explosion_template )
            local explosion_position = Unit.local_position( projectile_unit, 0 )
        
            local world = Managers.world:world("level_world")

            explosion_template = ExplosionUtils.get_template("ethereal_skull_explosion")
            
            DamageUtils.create_explosion( world, projectile_unit, explosion_position, Quaternion.identity(), explosion_template, 1.0, damage_source, true, false, owner_unit, false )
            
            local network_manager = Managers.state.network
            local attacker_unit_id = network_manager:game_object_or_level_id(projectile_unit)

            local explosion_template_id = NetworkLookup.explosion_templates[ explosion_template.name ]
            local damage_source_id = NetworkLookup.damage_sources[damage_source]
            
            Managers.state.network.network_transmit:send_rpc_clients("rpc_create_explosion", attacker_unit_id, false, explosion_position, Quaternion.identity(), explosion_template_id, 1, damage_source_id, 0, false, attacker_unit_id)
            
            AiUtils.kill_unit(projectile_unit, nil, nil, "undefined", nil)
        end,
    },
}

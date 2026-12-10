local ObjectiveTypes = dofile 'scripts/settings/objective_templates_vs' 

HintTemplates = HintTemplates or {}





























 








HintTemplates["first_time_pactsworn"] = {
    data = {
        class_name = "HintUIVersusHowToPlay",
        definitions = local_require("scripts/ui/hint_ui/hint_ui_versus_how_to_play_definitions"),
        side = "dark_pact",
        mechanism_name = "versus",
        game_mode_key = "versus",
        duration = 20.0,
        title_text = "vs_hint_ghost_mode_title",
        body_text = "vs_hint_ghost_mode_body",
        foot_text = "vs_hint_ghost_mode_foot",
        input_data = {
            input_service_name = "Player",
		    input_action = "ghost_mode_exit",
        },
        icon = "objective_ghost_mode",
    },
    
    condition_function = function(data, dt, t)
        local mechanism_name = Managers.mechanism:current_mechanism_name()
        local game_mode_key = Managers.state.game_mode:game_mode_key()
        if mechanism_name == data.mechanism_name and game_mode_key == data.game_mode_key then
            local local_player = Managers.player and Managers.player:local_player()
            if local_player then
                local local_party = local_player:get_party()
                local local_side = local_party and Managers.state.side.side_by_party[local_party]
                if local_side then
                    local side_name = local_side:name()
                    local local_player_unit = local_player.player_unit
                    local ghost_mode_ext = ScriptUnit.has_extension(local_player_unit, "ghost_mode_system")
                    local is_in_ghost_mode = ghost_mode_ext and ghost_mode_ext:is_in_ghost_mode()
                    local is_dark_pact = side_name and side_name == data.side
                    if is_dark_pact and is_in_ghost_mode then
                        return true
                    end
                end
            end
        end
        return false
    end
}

HintTemplates["horde_ability"] = {
    data = {
        class_name = "HintUIVersusHowToPlay",
        definitions = local_require("scripts/ui/hint_ui/hint_ui_versus_how_to_play_definitions"),
        side = "dark_pact",
        mechanism_name = "versus",
        game_mode_key = "versus",
        duration = 20.0,
        title_text = "vs_hint_horde_ability_title",
        body_text = "vs_hint_horde_ability_body",
        foot_text = "vs_hint_horde_ability_foot",
        input_data = { 
            input_service_name = "Player",
		    input_action = "versus_horde_ability",
        },
        icon = "objective_horde",
    },
     
    condition_function = function(data, dt, t)
        local mechanism_name = Managers.mechanism:current_mechanism_name()
        local game_mode_key = Managers.state.game_mode:game_mode_key()
        if mechanism_name == data.mechanism_name and game_mode_key == data.game_mode_key then
            local local_player = Managers.player and Managers.player:local_player()
            if local_player then
                local local_party = local_player:get_party()
                local local_side = local_party and Managers.state.side.side_by_party[local_party]
                if local_side then
                    local side_name = local_side:name()
                    if side_name == data.side then
                        local player_unit = local_player.player_unit
                        if ALIVE[player_unit] then
                            local horde_ability_extension = ScriptUnit.has_extension(player_unit, "versus_horde_ability_system")
                            if horde_ability_extension then
                                local ability_charge = horde_ability_extension:get_ability_charge(t)
                                local ability_cooldown = horde_ability_extension:cooldown()
                                if ability_charge and ability_charge >= ability_cooldown then
                                    return true
                                end
                            end
                        end 
                    end
                end 
            end
        end
        return false
    end
}










HintTemplates["scoring_points"] = {
    data = {
        class_name = "HintUIVersusHowToPlay",
        definitions = local_require("scripts/ui/hint_ui/hint_ui_versus_how_to_play_definitions"),
        side = "heroes",
        mechanism_name = "versus",
        game_mode_key = "versus",
        duration = 20.0,
        title_text = "vs_hint_scoring_title",
        body_text = "vs_hint_scoring_body",
        foot_text = "vs_hint_scoring_foot",
        icon = "objective_points",
    },
     
     condition_function = function(data, dt, t)
        local mechanism_name = Managers.mechanism:current_mechanism_name()
        local game_mode_key = Managers.state.game_mode:game_mode_key()
        if mechanism_name == data.mechanism_name and game_mode_key == data.game_mode_key then
            local local_player = Managers.player and Managers.player:local_player()
            if local_player then
                local local_party = local_player:get_party()
                local local_side = local_party and Managers.state.side.side_by_party[local_party]
                if local_side then
                    local side_name = local_side:name()
                    if side_name == data.side then
                        local player_unit = local_player.player_unit
                        if ALIVE[player_unit] then
                            return true
                        end 
                    end
                end 
            end
        end
        return false
    end
}


HintTemplates["block_parry"] = {
    data = {
        class_name = "HintUIVersusHowToPlay",
        definitions = local_require("scripts/ui/hint_ui/hint_ui_versus_how_to_play_definitions"),
        side = "dark_pact",
        mechanism = "versus",
        duration = 15.0,
        title_text = "vs_hint_block_parry_title",
        body_text = "vs_hint_block_parry_body",
        foot_text = "vs_hint_block_parry_foot",
        input_data = { 
            input_service_name = "Player",
		    input_action = "action_two",
        },
        icon = "objective_block", 
    },

     
}


HintTemplates["dodge"] = {
    data = {
        class_name = "HintUIVersusHowToPlay",
        definitions = local_require("scripts/ui/hint_ui/hint_ui_versus_how_to_play_definitions"),
        side = "dark_pact",
        mechanism = "versus",
        duration = 15.0,
        title_text = "vs_hint_dodge_title",
        body_text = "vs_hint_dodge_body",
        foot_text = "vs_hint_dodge_foot",
        input_data = { 
            input_service_name = "Player",
		    input_action = "dodge_hold",
        },  
        icon = "objective_dodge",     
    },

     
}


HintTemplates["early_win"] = {
    data = {
        class_name = "HintUIVersusHowToPlay",
        definitions = local_require("scripts/ui/hint_ui/hint_ui_versus_how_to_play_definitions"),
        side = "dark_pact",
        mechanism = "versus",
        duration = 15.0,    
        title_text = "vs_hint_early_win_title",
        body_text = "vs_hint_early_win_body",
        foot_text = "vs_hint_early_win_foot", 
        input_data = { 
            input_service_name = "Player",
		    input_action = "    ",
        },
        icon = "objective_win",         
    },

     
}


HintTemplates["healing"] = {
    data = {
        class_name = "HintUIVersusHowToPlay",
        definitions = local_require("scripts/ui/hint_ui/hint_ui_versus_how_to_play_definitions"),
        side = "heroes",
        mechanism_name = "versus",
        game_mode_key = "versus",
        duration = 15.0,    
        title_text = "vs_hint_healing_title",
        body_text = "vs_hint_healing_body",
        foot_text = "vs_hint_healing_foot",
        input_data = {
            input_service_name = "Player",
		    input_action = "wield_3",
        },
        icon = "objective_heal",     
    },

     
     condition_function = function(data, dt, t)
        local mechanism_name = Managers.mechanism:current_mechanism_name()
        local game_mode_key = Managers.state.game_mode:game_mode_key()
        if mechanism_name == data.mechanism_name and game_mode_key == data.game_mode_key then
            local local_player = Managers.player and Managers.player:local_player()
            if local_player then
                local local_party = local_player:get_party()
                local local_side = local_party and Managers.state.side.side_by_party[local_party]
                if local_side then
                    local side_name = local_side:name()
                    if side_name == data.side then
                        local player_unit = local_player.player_unit
                        if ALIVE[player_unit] then
                            local status_extension = ScriptUnit.extension(player_unit, "status_system")
                            local health_extension = ScriptUnit.extension(player_unit, "health_system")
                            local inventory_extension = ScriptUnit.extension(player_unit, "inventory_system")
			                local has_healing_item = inventory_extension:get_slot_data("slot_healthkit")
                            local is_dead = status_extension and status_extension:is_dead()
	                        local total_health_percent = is_dead and 0 or health_extension:current_health_percent()
                            if total_health_percent <= 0.2 and has_healing_item then
                                return true
                            end 
                        end 
                    end
                end 
            end
        end
        return false
    end
}


HintTemplates["bombs"] = {
    data = {
        class_name = "HintUIVersusHowToPlay",
        definitions = local_require("scripts/ui/hint_ui/hint_ui_versus_how_to_play_definitions"),
        side = "heroes",
        mechanism_name = "versus",
        game_mode_key = "versus",
        duration = 15.0,    
        title_text = "vs_hint_bombs_title",
        body_text = "vs_hint_bombs_body",
        foot_text = "vs_hint_bombs_foot",
        input_data = {
            input_service_name = "Player",
		    input_action = "wield_5",
        },
        icon = "objective_bomb",     
    },

     
     condition_function = function(data, dt, t)
        local mechanism_name = Managers.mechanism:current_mechanism_name()
        local game_mode_key = Managers.state.game_mode:game_mode_key()
        if mechanism_name == data.mechanism_name and game_mode_key == data.game_mode_key then
            local local_player = Managers.player and Managers.player:local_player()
            if local_player then
                local local_party = local_player:get_party()
                local local_side = local_party and Managers.state.side.side_by_party[local_party]
                if local_side then
                    local side_name = local_side:name()
                    if side_name == data.side then
                        local player_unit = local_player.player_unit
                        if ALIVE[player_unit] then
                            local inventory_extension = ScriptUnit.extension(player_unit, "inventory_system")
			                local has_bomb_item = inventory_extension:get_slot_data("slot_grenade")
                            if has_bomb_item then
                                return true
                            end 
                        end 
                    end
                end 
            end
        end
        return false
    end
}


HintTemplates["wounds"] = {
    data = {
        class_name = "HintUIVersusHowToPlay",
        definitions = local_require("scripts/ui/hint_ui/hint_ui_versus_how_to_play_definitions"),
        side = "heroes",
        mechanism_name = "versus",
        game_mode_key = "versus",
        duration = 15.0,    
        title_text = "vs_hint_wounds_title",
        body_text = "vs_hint_wounds_body",
        foot_text = "vs_hint_wounds_foot",
        input_data = { 
            input_service_name = "Player",
		    input_action = "versus_horde_ability",
        },
        icon = "objective_wound",     
    },

     
     condition_function = function(data, dt, t)
        local mechanism_name = Managers.mechanism:current_mechanism_name()
        local game_mode_key = Managers.state.game_mode:game_mode_key()
        if mechanism_name == data.mechanism_name and game_mode_key == data.game_mode_key then
            local local_player = Managers.player and Managers.player:local_player()
            if local_player then
                local local_party = local_player:get_party()
                local local_side = local_party and Managers.state.side.side_by_party[local_party]
                if local_side then
                    local side_name = local_side:name()
                    if side_name == data.side then
                        local player_unit = local_player.player_unit
                        if ALIVE[player_unit] then
                            local status_extension = ScriptUnit.extension(player_unit, "status_system")
                            local last_wound = status_extension:wounded_and_on_last_wound()
                            if last_wound then
                                return true
                            end 
                        end 
                    end
                end 
            end
        end
        return false
    end
}


HintTemplates["loadouts_01"] = {
    data = {
        class_name = "HintUIVersusHowToPlay",
        definitions = local_require("scripts/ui/hint_ui/hint_ui_versus_how_to_play_definitions"),
        side = "dark_pact",
        mechanism = "versus",
        duration = 15.0,    
        title_text = "vs_hint_loadouts_title",
        body_text = "vs_hint_loadouts_body",
        foot_text = "vs_hint_loadouts_foot",
        input_data = { 
            input_service_name = "Player",
		    input_action = "versus_horde_ability",
        },
        icon = "objective_loadout",     
    },

     
}














HintTemplates["all_chat"] = {
    data = {
        class_name = "HintUIVersusHowToPlay",
        definitions = local_require("scripts/ui/hint_ui/hint_ui_versus_how_to_play_definitions"),
        
        mechanism_name = "versus",
        game_mode_key = "versus",
        duration = 15.0,    
        title_text = "vs_hint_chat_title",
        body_text = "vs_hint_chat_body",
        foot_text = "vs_hint_chat_foot",
        input_data = {
            input_service_name = "chat_input",
		    input_action = "activate_chat_input",
        },
        icon = "objective_chat",     
    },
     
     condition_function = function(data, dt, t)
        if Managers.input:is_device_active("gamepad") then return false end
        local mechanism_name = Managers.mechanism:current_mechanism_name()
        local game_mode_key = Managers.state.game_mode:game_mode_key()
        if mechanism_name == data.mechanism_name and game_mode_key == data.game_mode_key then
            local chat_manager = Managers.chat
            if chat_manager:chat_is_focused() then
                local view_name = Managers.chat:current_view_and_color()
                if view_name == "All" then
                    return true
                end
            end
        end
        return false
    end
}











HintTemplates["capture_objective"] = {
    data = {
        class_name = "HintUIVersusHowToPlay",
        definitions = local_require("scripts/ui/hint_ui/hint_ui_versus_how_to_play_definitions"),
        side = "heroes",
        mechanism_name = "versus",
        game_mode_key = "versus",
        duration = 15.0,
        title_text = "vs_hint_capture_objective_title",
        body_text = "vs_hint_capture_objective_body",
        foot_text = "vs_hint_capture_objective_foot",
        icon = "objective_capture_point",
    },

   
    condition_function = function(data, dt, t)
        local mechanism_name = Managers.mechanism:current_mechanism_name()
        local game_mode_key = Managers.state.game_mode:game_mode_key()
        if mechanism_name == data.mechanism_name and game_mode_key == data.game_mode_key then
            local local_player = Managers.player and Managers.player:local_player()
            if local_player then
                local local_party = local_player:get_party()
                local local_side = local_party and Managers.state.side.side_by_party[local_party]
                if local_side then
                    local side_name = local_side:name()
                    if side_name == data.side then
                        local objective_system = Managers.state.entity:system("objective_system")
                        if objective_system then
                            if objective_system:is_active() then
                                local objective_type = objective_system:current_objective_type()
                                if objective_type == "objective_capture_point" then
                                    return true
                                end
                            end
                        end
                    end
                end
            end
        end
        return false
    end
}


HintTemplates["payload_objective"] = {
    data = {
        class_name = "HintUIVersusHowToPlay",
        definitions = local_require("scripts/ui/hint_ui/hint_ui_versus_how_to_play_definitions"),
        side = "heroes",
        mechanism_name = "versus",
        game_mode_key = "versus",
        duration = 15.0,
        title_text = "vs_hint_payload_objective_title",
        body_text = "vs_hint_payload_objective_body",
        foot_text = "vs_hint_payload_objective_foot",
        icon = "objective_payload",
    },

   
    condition_function = function(data, dt, t)
        local mechanism_name = Managers.mechanism:current_mechanism_name()
        local game_mode_key = Managers.state.game_mode:game_mode_key()
        if mechanism_name == data.mechanism_name and game_mode_key == data.game_mode_key then
            local local_player = Managers.player and Managers.player:local_player()
            if local_player then
                local local_party = local_player:get_party()
                local local_side = local_party and Managers.state.side.side_by_party[local_party]
                if local_side then
                    local side_name = local_side:name()
                    if side_name == data.side then
                        local objective_system = Managers.state.entity:system("objective_system")
                        if objective_system then
                            if objective_system:is_active() then
                                local objective_type = objective_system:current_objective_type()
                                if objective_type == "objective_payload" then
                                    return true
                                end
                            end
                        end
                    end
                end
            end
        end
        return false
    end
}


HintTemplates["safe_zone"] = {
    data = {
        class_name = "HintUIVersusHowToPlay",
        definitions = local_require("scripts/ui/hint_ui/hint_ui_versus_how_to_play_definitions"),
        side = "heroes",
        mechanism_name = "versus",
        game_mode_key = "versus",
        duration = 15.0,
        title_text = "vs_hint_safe_zone_title",
        body_text = "vs_hint_safe_zone_body",
        foot_text = "vs_hint_safe_zone_foot",
        icon = "objective_safehouse",
    },

   
    condition_function = function(data, dt, t)
        local mechanism_name = Managers.mechanism:current_mechanism_name()
        local game_mode_key = Managers.state.game_mode:game_mode_key()
        if mechanism_name == data.mechanism_name and game_mode_key == data.game_mode_key then
            local local_player = Managers.player and Managers.player:local_player()
            if local_player then
                local local_party = local_player:get_party()
                local local_side = local_party and Managers.state.side.side_by_party[local_party]
                if local_side then
                    local side_name = local_side:name()
                    if side_name == data.side then
                        local objective_system = Managers.state.entity:system("objective_system")
                        if objective_system then
                            if objective_system:is_active() then
                                local objective_type = objective_system:current_objective_type()
                                if objective_type == "objective_safehouse" then
                                    return true
                                end
                            end
                        end
                    end
                end
            end
        end
        return false
    end
}


HintTemplates["socket_objective"] = {
    data = {
        class_name = "HintUIVersusHowToPlay",
        definitions = local_require("scripts/ui/hint_ui/hint_ui_versus_how_to_play_definitions"),
        side = "heroes",
        mechanism_name = "versus",
        game_mode_key = "versus",
        duration = 15.0,
        title_text = "vs_hint_socket_objective_title",
        body_text = "vs_hint_socket_objective_body",
        foot_text = "vs_hint_socket_objective_foot",
        icon = "objective_socket",
    },

   
    condition_function = function(data, dt, t)
        local mechanism_name = Managers.mechanism:current_mechanism_name()
        local game_mode_key = Managers.state.game_mode:game_mode_key()
        if mechanism_name == data.mechanism_name and game_mode_key == data.game_mode_key then
            local local_player = Managers.player and Managers.player:local_player()
            if local_player then
                local local_party = local_player:get_party()
                local local_side = local_party and Managers.state.side.side_by_party[local_party]
                if local_side then
                    local side_name = local_side:name()
                    if side_name == data.side then
                        local objective_system = Managers.state.entity:system("objective_system")
                        if objective_system then
                            if objective_system:is_active() then
                                local objective_type = objective_system:current_objective_type()
                                if objective_type == "objective_socket" then
                                    return true
                                end
                            end
                        end
                    end
                end
            end
        end
        return false
    end
}


HintTemplates["target_objective"] = {
    data = {
        class_name = "HintUIVersusHowToPlay",
        definitions = local_require("scripts/ui/hint_ui/hint_ui_versus_how_to_play_definitions"),
        side = "heroes",
        mechanism_name = "versus",
        game_mode_key = "versus",
        duration = 15.0,
        title_text = "vs_hint_target_objective_title",
        body_text = "vs_hint_target_objective_body",
        foot_text = "vs_hint_target_objective_foot",
        icon = "objective_target",
    },

   
    condition_function = function(data, dt, t)
        local mechanism_name = Managers.mechanism:current_mechanism_name()
        local game_mode_key = Managers.state.game_mode:game_mode_key()
        if mechanism_name == data.mechanism_name and game_mode_key == data.game_mode_key then
            local local_player = Managers.player and Managers.player:local_player()
            if local_player then
                local local_party = local_player:get_party()
                local local_side = local_party and Managers.state.side.side_by_party[local_party]
                if local_side then
                    local side_name = local_side:name()
                    if side_name == data.side then
                        local objective_system = Managers.state.entity:system("objective_system")
                        if objective_system then
                            if objective_system:is_active() then
                                local objective_type = objective_system:current_objective_type()
                                if objective_type == "objective_target" then
                                    return true
                                end
                            end
                        end
                    end
                end
            end
        end
        return false
    end
}


HintTemplates["survive_event"] = {
    data = {
        class_name = "HintUIVersusHowToPlay",
        definitions = local_require("scripts/ui/hint_ui/hint_ui_versus_how_to_play_definitions"),
        side = "heroes",
        mechanism_name = "versus",
        game_mode_key = "versus",
        duration = 15.0,
        title_text = "vs_hint_survive_event_title",
        body_text = "vs_hint_survive_event_body",
        foot_text = "vs_hint_survive_event_foot",
        icon = "objective_survive",
    },

   
    condition_function = function(data, dt, t)
        local mechanism_name = Managers.mechanism:current_mechanism_name()
        local game_mode_key = Managers.state.game_mode:game_mode_key()
        if mechanism_name == data.mechanism_name and game_mode_key == data.game_mode_key then
            local local_player = Managers.player and Managers.player:local_player()
            if local_player then
                local local_party = local_player:get_party()
                local local_side = local_party and Managers.state.side.side_by_party[local_party]
                if local_side then
                    local side_name = local_side:name()
                    if side_name == data.side then
                        local objective_system = Managers.state.entity:system("objective_system")
                        if objective_system then
                            if objective_system:is_active() then
                                local objective_type = objective_system:current_objective_type()
                                if objective_type == "objective_survive" then
                                    return true
                                end
                            end
                        end
                    end
                end
            end
        end
        return false
    end
}


HintTemplates["interact_objective"] = {
    data = {
        class_name = "HintUIVersusHowToPlay",
        definitions = local_require("scripts/ui/hint_ui/hint_ui_versus_how_to_play_definitions"),
        side = "heroes",
        mechanism_name = "versus",
        game_mode_key = "versus",
        duration = 15.0,
        title_text = "vs_hint_interact_objective_title",
        body_text = "vs_hint_interact_objective_body",
        foot_text = "vs_hint_interact_objective_foot",
        input_data = {
            input_service_name = "Player",
		    input_action = "interact",
        },
        icon = "objective_interact",
    },

   
    condition_function = function(data, dt, t)
        local mechanism_name = Managers.mechanism:current_mechanism_name()
        local game_mode_key = Managers.state.game_mode:game_mode_key()
        if mechanism_name == data.mechanism_name and game_mode_key == data.game_mode_key then
            local local_player = Managers.player and Managers.player:local_player()
            if local_player then
                local local_party = local_player:get_party()
                local local_side = local_party and Managers.state.side.side_by_party[local_party]
                if local_side then
                    local side_name = local_side:name()
                    if side_name == data.side then
                        local objective_system = Managers.state.entity:system("objective_system")
                        if objective_system then
                            if objective_system:is_active() then
                                local objective_type = objective_system:current_objective_type()
                                if objective_type == "objective_interact" then
                                    return true
                                end
                            end
                        end
                    end
                end
            end
        end
        return false
    end
}


HintTemplates["reach_objective"] = {
    data = {
        class_name = "HintUIVersusHowToPlay",
        definitions = local_require("scripts/ui/hint_ui/hint_ui_versus_how_to_play_definitions"),
        side = "heroes",
        mechanism_name = "versus",
        game_mode_key = "versus",
        duration = 15.0,
        title_text = "vs_hint_reach_objective_title",
        body_text = "vs_hint_reach_objective_body",
        foot_text = "vs_hint_reach_objective_foot",
        icon = "objective_reach",
    },

   
    condition_function = function(data, dt, t)
        local mechanism_name = Managers.mechanism:current_mechanism_name()
        local game_mode_key = Managers.state.game_mode:game_mode_key()
        if mechanism_name == data.mechanism_name and game_mode_key == data.game_mode_key then
            local local_player = Managers.player and Managers.player:local_player()
            if local_player then
                local local_party = local_player:get_party()
                local local_side = local_party and Managers.state.side.side_by_party[local_party]
                if local_side then
                    local side_name = local_side:name()
                    if side_name == data.side then
                        local objective_system = Managers.state.entity:system("objective_system")
                        if objective_system then
                            if objective_system:is_active() then
                                local objective_type = objective_system:current_objective_type()
                                local is_first_objective = objective_system:current_objective_index() == 1 
                                if objective_type == "objective_reach" and not is_first_objective then
                                    return true
                                end
                            end
                        end
                    end
                end
            end
        end
        return false
    end
}
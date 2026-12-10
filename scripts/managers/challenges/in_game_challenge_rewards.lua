require "scripts/managers/challenges/boon_reactivation_rules"
require "scripts/managers/challenges/pickup_spawn_type"

InGameChallengeRewards = InGameChallengeRewards or {}


















 

InGameChallengeRewards.test_buff = {
    type = "buff",
    target = "party",
    buffs = {
        "twitch_speed_boost",
    },
}

InGameChallengeRewards.test_pickup = {
    type = "pickup",
    target = "party",
    pickup_type = "damage_boost_potion",
    pickup_spawn_type = PickupSpawnType.DropIfFull,
}

InGameChallengeRewards.markus_questing_knight_passive_cooldown_reduction_buff = {
    type = "buff",
    target = "party",
    buffs = {
        "markus_questing_knight_passive_cooldown_reduction",
    },
    server_controlled = true,
}

InGameChallengeRewards.markus_questing_knight_passive_cooldown_reduction_buff_improved = {
    type = "buff",
    target = "party",
    buffs = {
        "markus_questing_knight_passive_cooldown_reduction_improved",
    },
    server_controlled = true,
}

InGameChallengeRewards.markus_questing_knight_passive_cooldown_reduction_buff_vs = {
    type = "buff",
    target = "party",
    buffs = {
        "markus_questing_knight_passive_cooldown_reduction_vs",
    },
    server_controlled = true,
}

InGameChallengeRewards.markus_questing_knight_passive_attack_speed_buff = {
    type = "buff",
    target = "party",
    buffs = {
        "markus_questing_knight_passive_attack_speed",
    },
    server_controlled = true,
}

InGameChallengeRewards.markus_questing_knight_passive_attack_speed_buff_improved = {
    type = "buff",
    target = "party",
    buffs = {
        "markus_questing_knight_passive_attack_speed_improved",
    },
    server_controlled = true,
}

InGameChallengeRewards.markus_questing_knight_passive_attack_speed_buff_vs = {
    type = "buff",
    target = "party",
    buffs = {
        "markus_questing_knight_passive_attack_speed_vs",
    },
    server_controlled = true,
}

InGameChallengeRewards.markus_questing_knight_passive_power_level_buff = {
    type = "buff",
    target = "party",
    buffs = {
        "markus_questing_knight_passive_power_level",
    },
    server_controlled = true,
}

InGameChallengeRewards.markus_questing_knight_passive_power_level_buff_improved = {
    type = "buff",
    target = "party",
    buffs = {
        "markus_questing_knight_passive_power_level_improved",
    },
    server_controlled = true,
}

InGameChallengeRewards.markus_questing_knight_passive_power_level_buff_vs = {
    type = "buff",
    target = "party",
    buffs = {
        "markus_questing_knight_passive_power_level_vs",
    },
    server_controlled = true,
}

InGameChallengeRewards.markus_questing_knight_passive_damage_taken_buff = {
    type = "buff",
    target = "party",
    buffs = {
        "markus_questing_knight_passive_damage_taken",
    },
    server_controlled = true,
}

InGameChallengeRewards.markus_questing_knight_passive_damage_taken_buff_improved = {
    type = "buff",
    target = "party",
    buffs = {
        "markus_questing_knight_passive_damage_taken_improved",
    },
    server_controlled = true,
}

InGameChallengeRewards.markus_questing_knight_passive_damage_taken_buff_vs = {
    type = "buff",
    target = "party",
    buffs = {
        "markus_questing_knight_passive_damage_taken_vs",
    },
    server_controlled = true,
}

InGameChallengeRewards.markus_questing_knight_passive_health_regen_buff = {
    type = "buff",
    target = "party",
    buffs = {
        "markus_questing_knight_passive_health_regen",
    },
    server_controlled = true,
}

InGameChallengeRewards.markus_questing_knight_passive_health_regen_buff_improved = {
    type = "buff",
    target = "party",
    buffs = {
        "markus_questing_knight_passive_health_regen_improved",
    },
    server_controlled = true,
}

InGameChallengeRewards.markus_questing_knight_passive_health_regen_buff_vs = {
    type = "buff",
    target = "party",
    buffs = {
        "markus_questing_knight_passive_health_regen_vs",
    },
    server_controlled = true,
}

InGameChallengeRewards.markus_questing_knight_passive_speed_potion = {
    type = "pickup",
    icon = "icon_objective_potion",
    sound = "Play_hud_grail_knight_stamina",
    target = "owner",
    pickup_type = "speed_boost_potion",
    pickup_spawn_type = PickupSpawnType.DropIfFull,
}

InGameChallengeRewards.markus_questing_knight_passive_strength_potion = {
    type = "pickup",
    icon = "icon_objective_potion",
    sound = "Play_hud_grail_knight_charge",
    target = "owner",
    pickup_type = "damage_boost_potion",
    pickup_spawn_type = PickupSpawnType.DropIfFull,
}

InGameChallengeRewards.markus_questing_knight_passive_concentration_potion = {
    type = "pickup",
    icon = "icon_objective_potion",
    sound = "Play_hud_grail_knight_power",
    target = "owner",
    pickup_type = "cooldown_reduction_potion",
    pickup_spawn_type = PickupSpawnType.DropIfFull,
}





InGameChallengeRewards.test_boon = {
    type = "boon",
    target = "party",
    reward_id = "test_pickup",
    consume_type = "venture",
    consume_value = 1,
    reactivation_rule = BoonReactivationRules.questing_knight,
}

InGameChallengeRewards.markus_questing_knight_passive_cooldown_reduction = {
    type = "boon",
    icon = "icon_objective_cdr",
    sound = "Play_hud_grail_knight_stamina",
    target = "party",
    reward_id = "markus_questing_knight_passive_cooldown_reduction_buff",
    consume_type = "venture",
    consume_value = 1,
    reactivation_rule = BoonReactivationRules.questing_knight,

    mechanism_overrides = {
        versus = {
            consume_type = "round",
        },
    }
}

InGameChallengeRewards.markus_questing_knight_passive_cooldown_reduction_improved = {
    type = "boon",
    icon = "icon_objective_cdr",
    sound = "Play_hud_grail_knight_stamina",
    target = "party",
    reward_id = "markus_questing_knight_passive_cooldown_reduction_buff_improved",
    consume_type = "venture",
    consume_value = 1,
    reactivation_rule = BoonReactivationRules.questing_knight,

    mechanism_overrides = {
        versus = {
            consume_type = "round",
        },
    },
}

InGameChallengeRewards.markus_questing_knight_passive_cooldown_reduction_vs = {
    type = "boon",
    icon = "icon_objective_cdr",
    sound = "Play_hud_grail_knight_stamina",
    target = "party",
    reward_id = "markus_questing_knight_passive_cooldown_reduction_buff_vs",
    consume_type = "round",
    consume_value = 1,
    reactivation_rule = BoonReactivationRules.questing_knight,
}

InGameChallengeRewards.markus_questing_knight_passive_attack_speed = {
    type = "boon",
    icon = "icon_objective_attack_speed",
    sound = "Play_hud_grail_knight_attack",
    target = "party",
    reward_id = "markus_questing_knight_passive_attack_speed_buff",
    consume_type = "venture",
    consume_value = 1,
    reactivation_rule = BoonReactivationRules.questing_knight,

    mechanism_overrides = {
        versus = {
            consume_type = "round",
        },
    },
}

InGameChallengeRewards.markus_questing_knight_passive_attack_speed_improved = {
    type = "boon",
    icon = "icon_objective_attack_speed",
    sound = "Play_hud_grail_knight_attack",
    target = "party",
    reward_id = "markus_questing_knight_passive_attack_speed_buff_improved",
    consume_type = "venture",
    consume_value = 1,
    reactivation_rule = BoonReactivationRules.questing_knight,

    mechanism_overrides = {
        versus = {
            consume_type = "round",
        },
    },
}

InGameChallengeRewards.markus_questing_knight_passive_attack_speed_vs = {
    type = "boon",
    icon = "icon_objective_attack_speed",
    sound = "Play_hud_grail_knight_attack",
    target = "party",
    reward_id = "markus_questing_knight_passive_attack_speed_buff_vs",
    consume_type = "round",
    consume_value = 1,
    reactivation_rule = BoonReactivationRules.questing_knight,
}

InGameChallengeRewards.markus_questing_knight_passive_power_level = {
    type = "boon",
    icon = "icon_objective_power_level",
    sound = "Play_hud_grail_knight_power",
    target = "party",
    reward_id = "markus_questing_knight_passive_power_level_buff",
    consume_type = "venture",
    consume_value = 1,
    reactivation_rule = BoonReactivationRules.questing_knight,

    mechanism_overrides = {
        versus = {
            consume_type = "round",
        },
    },
}

InGameChallengeRewards.markus_questing_knight_passive_power_level_improved = {
    type = "boon",
    icon = "icon_objective_power_level",
    sound = "Play_hud_grail_knight_power",
    target = "party",
    reward_id = "markus_questing_knight_passive_power_level_buff_improved",
    consume_type = "venture",
    consume_value = 1,
    reactivation_rule = BoonReactivationRules.questing_knight,

    mechanism_overrides = {
        versus = {
            consume_type = "round",
        },
    },
}

InGameChallengeRewards.markus_questing_knight_passive_power_level_vs = {
    type = "boon",
    icon = "icon_objective_power_level",
    sound = "Play_hud_grail_knight_power",
    target = "party",
    reward_id = "markus_questing_knight_passive_power_level_buff_vs",
    consume_type = "round",
    consume_value = 1,
    reactivation_rule = BoonReactivationRules.questing_knight,
}

InGameChallengeRewards.markus_questing_knight_passive_damage_taken = {
    type = "boon",
    icon = "icon_objective_damage_taken",
    sound = "Play_hud_grail_knight_tank",
    target = "party",
    reward_id = "markus_questing_knight_passive_damage_taken_buff",
    consume_type = "venture",
    consume_value = 1,
    reactivation_rule = BoonReactivationRules.questing_knight,

    mechanism_overrides = {
        versus = {
            consume_type = "round",
        },
    },
}

InGameChallengeRewards.markus_questing_knight_passive_damage_taken_improved = {
    type = "boon",
    icon = "icon_objective_damage_taken",
    sound = "Play_hud_grail_knight_tank",
    target = "party",
    reward_id = "markus_questing_knight_passive_damage_taken_buff_improved",
    consume_type = "venture",
    consume_value = 1,
    reactivation_rule = BoonReactivationRules.questing_knight,

    mechanism_overrides = {
        versus = {
            consume_type = "round",
        },
    },
}

InGameChallengeRewards.markus_questing_knight_passive_damage_taken_vs = {
    type = "boon",
    icon = "icon_objective_damage_taken",
    sound = "Play_hud_grail_knight_tank",
    target = "party",
    reward_id = "markus_questing_knight_passive_damage_taken_buff_vs",
    consume_type = "round",
    consume_value = 1,
    reactivation_rule = BoonReactivationRules.questing_knight,
}


InGameChallengeRewards.markus_questing_knight_passive_health_regen = {
    type = "boon",
    icon = "icon_objective_health_regen",
    sound = "Play_hud_grail_knight_heal",
    target = "party",
    reward_id = "markus_questing_knight_passive_health_regen_buff",
    consume_type = "venture",
    consume_value = 1,
    reactivation_rule = BoonReactivationRules.questing_knight,

    mechanism_overrides = {
        versus = {
            consume_type = "round",
        },
    },
}

InGameChallengeRewards.markus_questing_knight_passive_health_regen_improved = {
    type = "boon",
    icon = "icon_objective_health_regen",
    sound = "Play_hud_grail_knight_heal",
    target = "party",
    reward_id = "markus_questing_knight_passive_health_regen_buff_improved",
    consume_type = "venture",
    consume_value = 1,
    reactivation_rule = BoonReactivationRules.questing_knight,

    mechanism_overrides = {
        versus = {
            consume_type = "round",
        },
    },
}

InGameChallengeRewards.markus_questing_knight_passive_health_regen_vs = {
    type = "boon",
    icon = "icon_objective_health_regen",
    sound = "Play_hud_grail_knight_heal",
    target = "party",
    reward_id = "markus_questing_knight_passive_health_regen_buff_vs",
    consume_type = "round",
    consume_value = 1,
    reactivation_rule = BoonReactivationRules.questing_knight,
}

DLCUtils.merge("ingame_challenge_rewards", InGameChallengeRewards)

do
    local function copy_buff_values(reward_name, buff_name, value_type) 
        if BuffUtils.get_buff_template(buff_name, "adventure") then
            InGameChallengeRewards[reward_name].description_values = {
                { value = BuffUtils.get_buff_template(buff_name, "adventure").buffs[1].multiplier, value_type = "percent", value_fmt = "%+d%%" },
            }
        else
            InGameChallengeRewards[reward_name].description_values = {}
        end

        local reward_name_improved = reward_name.."_improved"
        local buff_name_improved = buff_name.."_improved"

        if InGameChallengeRewards[reward_name_improved] then
            if BuffUtils.get_buff_template(buff_name_improved, "adventure") then
                InGameChallengeRewards[reward_name_improved].description_values = {
                    { value = BuffUtils.get_buff_template(buff_name_improved, "adventure").buffs[1].multiplier, value_type = "percent", value_fmt = "%+d%%" },
                }
            else
                InGameChallengeRewards[reward_name_improved].description_values = {}
            end
        end
    end
    copy_buff_values("markus_questing_knight_passive_cooldown_reduction", "markus_questing_knight_passive_cooldown_reduction")
    copy_buff_values("markus_questing_knight_passive_attack_speed", "markus_questing_knight_passive_attack_speed")
    copy_buff_values("markus_questing_knight_passive_power_level", "markus_questing_knight_passive_power_level")
    copy_buff_values("markus_questing_knight_passive_damage_taken", "markus_questing_knight_passive_damage_taken")
    

    for _, dlc in pairs(DLCSettings) do
        local ingame_challenge_rewards_description = dlc.ingame_challenge_rewards_description
        if ingame_challenge_rewards_description then
            for reward_name, buff_name in pairs(ingame_challenge_rewards_description) do
                copy_buff_values(reward_name, buff_name)
            end
        end
    end
end




InGameChallengeRewardTypes = {
    buff = function(reward_data, target_units, reward_instigator)
        local buff_system = Managers.state.entity:system("buff_system")
        local buffs = reward_data.buffs
        local server_controlled = reward_data.server_controlled
        local return_data = {}
        for i=1, #target_units do
            local unit = target_units[i]
            if unit and Unit.alive(unit) then
                local server_buff_ids = {}
                for buff_id=1, #buffs do
                    server_buff_ids[buff_id] = buff_system:add_buff(unit, buffs[buff_id], unit, server_controlled)
                end
                return_data[unit] = server_buff_ids
            end
        end
        return return_data
    end,

    pickup = function(reward_data, target_units, reward_instigator)
        local pickup_type = reward_data.pickup_type
        local network_transmit = Managers.state.network.network_transmit
        local pickup_system = Managers.state.entity:system("pickup_system")
        for i=1, #target_units do
            local unit = target_units[i]
            if unit and Unit.alive(unit) then
                local inventory_extension = ScriptUnit.extension(unit, "inventory_system")

                local pickup_settings = AllPickups[pickup_type]
                local slot_name = pickup_settings.slot_name
                local item_name = pickup_settings.item_name

                local slot_data = inventory_extension:get_slot_data(slot_name)
                if reward_data.pickup_spawn_type ~= PickupSpawnType.Replace and
                   (slot_data or reward_data.pickup_spawn_type == PickupSpawnType.AlwaysDrop)
                then
                    if reward_data.pickup_spawn_type ~= PickupSpawnType.NeverDrop then
                        local position = POSITION_LOOKUP[unit]
                        pickup_system:buff_spawn_pickup(pickup_type, position, true)
                    end
                else
                    local go_id = Managers.state.unit_storage:go_id(unit)
                    local slot_id = NetworkLookup.equipment_slots[slot_name]
                    local item_id = NetworkLookup.item_names[item_name]
                    local weapon_skin_id = NetworkLookup.weapon_skins["n/a"]

                    local player = Managers.player:owner(unit)
                    local is_remote = player and player.remote

                    if is_remote then
                        network_transmit:send_rpc("rpc_add_inventory_slot_item", player.peer_id, go_id, slot_id, item_id, weapon_skin_id)
                    else
                        network_transmit:queue_local_rpc("rpc_add_inventory_slot_item", go_id, slot_id, item_id, weapon_skin_id)
                    end
                end
            end
        end
    end,

    boon = function(reward_data, target_units, reward_instigator)
        local owner = Managers.player:player_from_unique_id(reward_instigator)
        if owner then
            Managers.boon:add_boon(reward_instigator, reward_data.reward_id, reward_data.consume_type, reward_data.consume_value, reward_data.reactivation_rule)
        end
    end,
}

DLCUtils.merge("ingame_challenge_reward_types", InGameChallengeRewardTypes)




InGameChallengeRewardRevokeTypes = {
    buff = function(reward_data, target_units, reward_instigator, additional_data)
        if not reward_data.server_controlled then
            return
        end

        local buff_system = Managers.state.entity:system("buff_system")
        for i=1, #target_units do
            local unit = target_units[i]
            local server_buff_ids = additional_data[unit]
            if unit and Unit.alive(unit) and server_buff_ids then
                for buff_idx=1, #server_buff_ids do
                    buff_system:remove_server_controlled_buff( unit, server_buff_ids[buff_idx] )
                end
            end
        end
    end,
}

DLCUtils.merge("ingame_challenge_revoke_types", InGameChallengeRewardRevokeTypes)




local empty_table = {}
InGameChallengeRewardTargets = {
    owner = function(owner_unique_id)
        local owner = Managers.player:player_from_unique_id(owner_unique_id)
        if owner then
            return {owner.player_unit}
        end
        return empty_table
    end,
    party = function(owner_unique_id)
        local party_manager = Managers.party
        local status = party_manager:get_status_from_unique_id( owner_unique_id )
        local party_members = status and party_manager:get_players_in_party(status.party_id)
        if party_members then
            local targets = {}
            local target_idx = 0
            for i=1, #party_members do
                local player = party_members[i].player
                local unit = player and player.player_unit
                if unit then
                    target_idx = target_idx + 1
                    targets[target_idx] = unit
                end
            end
            return targets
        end
        return empty_table
    end,
}

DLCUtils.merge("ingame_challenge_revoke_targets", InGameChallengeRewardTargets)



































local TEMP_TABLE = {}
local max_value = function(session_scores, key)
    table.clear(TEMP_TABLE)
    for _, session_score in pairs( session_scores ) do
        TEMP_TABLE[#TEMP_TABLE+1] = session_score
    end

    local sort_func = function(a, b)
        return a.scores[key] > b.scores[key]
    end

    table.sort(TEMP_TABLE, sort_func)

    local no_winner = nil
    local winner = TEMP_TABLE[1]
    return winner and winner.scores[key] > 0 and winner.stats_id or no_winner, winner and winner.scores[key]
end

EndScreenAwardSettings = {}

EndScreenAwardSettings[#EndScreenAwardSettings+1] = {
    prio = 1,
    name = Localize("vs_award_mvp_name"),
    stat_key = "vs_award_mvp",
    sound = "Play_vs_hud_eom_parading_mvp",
    award_material = "mvp_award",
    award_mask_material = "mvp_award_mask",
    evaluate = function(session_scores)
        return false
    end,
}

EndScreenAwardSettings[#EndScreenAwardSettings+1] = {
    prio = 2,
    breeds = {
        PlayerBreeds.vs_gutter_runner,
        PlayerBreeds.vs_packmaster,
        PlayerBreeds.vs_warpfire_thrower,
        PlayerBreeds.vs_ratling_gunner,
        PlayerBreeds.vs_poison_wind_globadier,
    },
    name = Localize("vs_award_hero_killer_name"),
    stat_key = "vs_award_hero_killer",
    sound = "Play_vs_hud_eom_parading_hero_killer",
    sub_header = Localize("vs_award_hero_killer_description"),
    screen_sub_header = Localize("vs_award_hero_killer_sub_header"),
    award_material = "hero_killer_award",
    award_mask_material = "hero_killer_award_mask",
    evaluate = function(session_scores)
        return max_value(session_scores, "kills_heroes")
    end,
}

EndScreenAwardSettings[#EndScreenAwardSettings+1] = {
    prio = 2,
    name = Localize("vs_award_slayer_name"),
    stat_key = "vs_award_slayer",
    sound = "Play_vs_hud_eom_parading_slayer",
    sub_header = Localize("vs_award_slayer_description"),
    screen_sub_header = Localize("vs_award_slayer_sub_header"),
    award_material = "slayer_award",
    award_mask_material = "slayer_award_mask",
    evaluate = function(session_scores)
        return max_value(session_scores, "kills_specials")
    end,
}

EndScreenAwardSettings[#EndScreenAwardSettings+1] = {
    prio = 2,
    name = Localize("vs_award_smiter_name"),
    stat_key = "vs_award_smiter",
    sound = "Play_vs_hud_eom_parading_smiter",
    sub_header = Localize("vs_award_smiter_description"),
    screen_sub_header = Localize("vs_award_smiter_sub_header"),
    award_material = "smiter_award",
    award_mask_material = "smiter_award_mask",
    evaluate = function(session_scores)
        return max_value(session_scores, "vs_damage_dealt_to_pactsworn")
    end,
}

EndScreenAwardSettings[#EndScreenAwardSettings+1] = {
    prio = 2,
    breeds = {
        PlayerBreeds.vs_gutter_runner,
        PlayerBreeds.vs_packmaster,
        PlayerBreeds.vs_warpfire_thrower,
        PlayerBreeds.vs_ratling_gunner,
        PlayerBreeds.vs_poison_wind_globadier,
    },
    name = Localize("vs_award_damage_dealer_name"),
    stat_key = "vs_award_damage_dealer",
    sound = "Play_vs_hud_eom_parading_damage_dealer",
    sub_header = Localize("vs_award_damage_dealer_description"),
    screen_sub_header = Localize("vs_award_damage_dealer_sub_header"),
    award_material = "damage_dealer_award",
    award_mask_material = "damage_dealer_award_mask",
    evaluate = function(session_scores)
        return max_value(session_scores, "damage_dealt_heroes")
    end,
}

EndScreenAwardSettings[#EndScreenAwardSettings+1] = {
    prio = 3,
    name = Localize("vs_award_saviour_name"),
    stat_key = "vs_award_saviour",
    sound = "Play_vs_hud_eom_parading_saviour",
    sub_header = Localize("vs_award_saviour_description"),
    screen_sub_header = Localize("vs_award_saviour_sub_header"),
    award_material = "saviour_award",
    award_mask_material = "saviour_award_mask",
    evaluate = function(session_scores)
        return max_value(session_scores, "saves")
    end,
}

EndScreenAwardSettings[#EndScreenAwardSettings+1] = {
    prio = 3,
    breeds = { PlayerBreeds.vs_packmaster },
    name = Localize("vs_award_hero_napper_name"),
    stat_key = "vs_award_hero_napper",
    sound = "Play_vs_hud_eom_parading_hero_napper",
    sub_header = Localize("vs_award_hero_napper_description"),
    screen_sub_header = Localize("vs_award_hero_napper_sub_header"),
    award_material = "hero_napper_award",
    award_mask_material = "hero_napper_award_mask",
    evaluate = function(session_scores)
        return max_value(session_scores, "packmaster_disables")
    end,
}

EndScreenAwardSettings[#EndScreenAwardSettings+1] = {
    prio = 3,
    breeds = { PlayerBreeds.vs_gutter_runner },
    name = Localize("vs_award_assassin_name"),
    stat_key = "vs_award_assassin",
    sound = "Play_vs_hud_eom_parading_assassin",
    sub_header = Localize("vs_award_assassin_description"),
    screen_sub_header = Localize("vs_award_assassin_sub_header"),
    award_material = "assassin_award",
    award_mask_material = "assassin_award_mask",
    evaluate = function(session_scores)
        return max_value(session_scores, "gutter_runner_disables")
    end,
}

EndScreenAwardSettings[#EndScreenAwardSettings+1] = {
    prio = 3,
    name = Localize("vs_award_horde_killer_name"),
    stat_key = "vs_award_horde_killer",
    sound = "Play_vs_hud_eom_parading_horde_killer",
    sub_header = Localize("vs_award_horde_killer_description"),
    screen_sub_header = Localize("vs_award_horde_killer_sub_header"),
    award_material = "horde_killer_award",
    award_mask_material = "horde_killer_award_mask",
    evaluate = function(session_scores)
        return max_value(session_scores, "kills_total")
    end,
}

EndScreenAwardSettings[#EndScreenAwardSettings+1] = {
    prio = 3,
    breeds = { PlayerBreeds.vs_chaos_troll },
    name = Localize("vs_award_troll_name"),
    stat_key = "vs_award_troll",
    sound = "Play_vs_hud_eom_parading_bile",
    sub_header = Localize("vs_award_troll_description"),
    screen_sub_header = Localize("vs_award_troll_sub_header"),
    award_material = "monster_award",
    award_mask_material = "monster_award_mask",
    evaluate = function(session_scores)
        return max_value(session_scores, "troll_damage")
    end,
}

EndScreenAwardSettings[#EndScreenAwardSettings+1] = {
    prio = 3,
    breeds = { PlayerBreeds.vs_rat_ogre },
    name = Localize("vs_award_rat_ogre_name"),
    stat_key = "vs_award_rat_ogre",
    sound = "Play_vs_hud_eom_parading_bile", 
    sub_header = Localize("vs_award_rat_ogre_description"),
    screen_sub_header = Localize("vs_award_rat_ogre_sub_header"),
    award_material = "roger_award",
    award_mask_material = "roger_award_mask",
    evaluate = function(session_scores)
        return max_value(session_scores, "rat_ogre_damage")
    end,
}

EndScreenAwardSettings[#EndScreenAwardSettings+1] = {
    prio = 3,
    name = Localize("vs_award_monster_killer_name"),
    stat_key = "vs_award_monster_killer",
    sound = "Play_vs_hud_eom_parading_monster_killer",
    sub_header = Localize("vs_award_monster_killer_description"),
    screen_sub_header = Localize("vs_award_monster_killer_sub_header"),
    award_material = "monster_killer_award",
    award_mask_material = "monster_killer_award_mask",
    evaluate = function(session_scores)
        return max_value(session_scores, "damage_to_monster")
    end,
}

EndScreenAwardSettingsLookup = EndScreenAwardSettingsLookup or {}
for _, award_settings in ipairs(EndScreenAwardSettings) do
    EndScreenAwardSettingsLookup[award_settings.stat_key] = award_settings
end
local conversion_table = {
    standard = "standard_no_elites",
    marauders_elites = "marauders_and_warriors",
    beastmen = "beastmen_light",
    beastmen_elites = "beastmen",
    shield_rats = "shield_rats_no_elites"
}
return {
    
    hide_from_player_ui = true,

    display_name = "mutator_deus_less_elites_name",
    description = "mutator_deus_less_elites_desc",
    icon = "mutator_icon_deus_less_elites",

    
	tweak_pack_spawning_settings = function(conflict_director_name, pack_spawning_settings)
        MutatorUtils.tweak_pack_spawning_settings_convert_breeds(pack_spawning_settings, conversion_table)
	end
}

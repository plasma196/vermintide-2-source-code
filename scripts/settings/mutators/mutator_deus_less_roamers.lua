local density_multiplier = 0.5
return {
    
	hide_from_player_ui = true,

    display_name = "mutator_deus_less_roamers_name",
    description = "mutator_deus_less_roamers_desc",
    icon = "mutator_icon_deus_less_roamers",
	tweak_pack_spawning_settings = function(conflict_director_name, pack_spawning_settings)
		MutatorUtils.tweak_pack_spawning_settings_density_multiplier(pack_spawning_settings, density_multiplier)
	end
}

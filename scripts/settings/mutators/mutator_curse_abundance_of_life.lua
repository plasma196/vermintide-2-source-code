return {
	display_name = "curse_abundance_of_life_name",
	description = "curse_abundance_of_life_desc",
	icon = "deus_curse_slaanesh_01",

	pickup_system_multipliers = {
		deus_potions = 3.0, 
		potions = 3.0, 
		healing = 0, 
	},

	client_start_function = function(context, data, dt, t)
		data.only_affect_players = true
	end,

	client_update_function = function(context, data, dt, t)
		MutatorUtils.apply_buff_to_alive_player_units(context, data, "curse_abundance_of_life")
	end,
}
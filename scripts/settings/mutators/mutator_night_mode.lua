return {
	display_name = "display_name_mutator_night_mode",
	description = "description_mutator_night_mode",
	icon = "mutator_icon_darkness",
	disable_environment_variations = true,

	client_start_function = function(context, data)
		local world = Managers.world:world("level_world")
		LevelHelper:flow_event(world, "mutator_night")
	end,
}
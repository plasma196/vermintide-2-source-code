WeaveItemExtension = class(WeaveItemExtension, BaseObjectiveExtension)
WeaveItemExtension.NAME = "WeaveItemExtension"

function WeaveItemExtension:init(extension_init_context, unit, extension_init_data)
	WeaveItemExtension.super.init(self, extension_init_context, unit, extension_init_data)
end

function WeaveItemExtension:initial_sync_data(game_object_data_table)
	game_object_data_table["value"] = 1
end

function WeaveItemExtension:_set_objective_data(objective_data)
end

function WeaveItemExtension:_server_update()
end

function WeaveItemExtension:_client_update()
end

function WeaveItemExtension:_activate()
end

function WeaveItemExtension:_deactivate()
end

function WeaveItemExtension:get_percentage_done()
	return 1
end
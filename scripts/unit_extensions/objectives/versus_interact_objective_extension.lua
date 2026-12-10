local versus_interact_objective_extension_testify = script_data.testify and require "scripts/unit_extensions/objectives/testify/versus_interact_objective_extension_testify"

VersusInteractObjectiveExtension = class(VersusInteractObjectiveExtension, BaseObjectiveExtension)
VersusInteractObjectiveExtension.NAME = "VersusInteractObjectiveExtension"

function VersusInteractObjectiveExtension:init(...)
	VersusInteractObjectiveExtension.super.init(self, ...)

	self._wanted_interaction_result =	InteractionResult["SUCCESS"]
	self._percentage = 					0
end

function VersusInteractObjectiveExtension:extensions_ready()
	self._interactable_extension = ScriptUnit.has_extension(self._unit, "interactable_system")
end

function VersusInteractObjectiveExtension:_set_objective_data(objective_data)
	local interact_default_settings = GameModeSettings.versus.objectives.interact

	self._score_for_completion =	objective_data.score_for_completion or interact_default_settings.score_for_completion
	self._time_for_completion =		objective_data.time_for_completion or interact_default_settings.time_for_completion
end

function VersusInteractObjectiveExtension:_activate()
end

function VersusInteractObjectiveExtension:_server_update(dt, t)
	if self._percentage < 1 and self._interactable_extension.interaction_result == self._wanted_interaction_result then
		self._percentage = 1
		self:server_set_value(self._percentage)
	end
end

function VersusInteractObjectiveExtension:_client_update(dt, t)
	self._percentage = self:client_get_value()
end

function VersusInteractObjectiveExtension:update_testify(dt, t)
	Testify:poll_requests_through_handler(versus_interact_objective_extension_testify, self)
end

function VersusInteractObjectiveExtension:get_percentage_done()
	return self._percentage
end

function VersusInteractObjectiveExtension:_deactivate()
	
end















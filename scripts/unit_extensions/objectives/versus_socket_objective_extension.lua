VersusSocketObjectiveExtension = class(VersusSocketObjectiveExtension, BaseObjectiveExtension)
VersusSocketObjectiveExtension.NAME = "VersusSocketObjectiveExtension"

function VersusSocketObjectiveExtension:init(...)
	VersusSocketObjectiveExtension.super.init(self, ...)

	self._num_closed_sockets =		0
end

function VersusSocketObjectiveExtension:extensions_ready()
	local socket_extension = ScriptUnit.has_extension(self._unit, "objective_socket_system")
	if socket_extension then
		self._socket_extension = socket_extension
		self._num_sections = socket_extension.num_sockets
	end
end

function VersusSocketObjectiveExtension:_set_objective_data(objective_data)
	local socket_default_settings = GameModeSettings.versus.objectives.socket

	self._score_per_section =					objective_data.score_per_socket or socket_default_settings.score_per_socket
	self._time_per_section =					objective_data.time_per_socket or socket_default_settings.time_per_socket
	self._score_for_completion =				objective_data.score_for_completion or socket_default_settings.score_for_completion
	self._time_for_completion =					objective_data.time_for_completion or socket_default_settings.time_for_completion
	self._on_last_leaf_complete_sound_event = 	objective_data.on_last_leaf_complete_sound_event or socket_default_settings.on_last_leaf_complete_sound_event
	self._on_leaf_complete_sound_event = 		objective_data.on_leaf_complete_sound_event or socket_default_settings.on_leaf_complete_sound_event
	self._on_section_progress_sound_event = 	objective_data.on_section_progress_sound_event or socket_default_settings.on_section_progress_sound_event
end

function VersusSocketObjectiveExtension:_activate()
end

function VersusSocketObjectiveExtension:_deactivate()
end

function VersusSocketObjectiveExtension:_server_update(dt, t)
	local num_closed_sockets = self._socket_extension.num_closed_sockets
	local num_new_closed_sockets = num_closed_sockets - self._num_closed_sockets

	for i = 1, num_new_closed_sockets do
		self:on_section_completed()
	end

	self._num_closed_sockets = num_closed_sockets
end

function VersusSocketObjectiveExtension:_client_update(dt, t)
end

function VersusSocketObjectiveExtension:get_percentage_done()
	return (self._socket_extension.num_closed_sockets / self._num_sections) + math.epsilon
end


















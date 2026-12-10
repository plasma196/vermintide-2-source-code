VersusMissionObjectiveExtension = class(VersusMissionObjectiveExtension, BaseObjectiveExtension)
VersusMissionObjectiveExtension.NAME = "VersusMissionObjectiveExtension"

function VersusMissionObjectiveExtension:init(...)
	VersusMissionObjectiveExtension.super.init(self, ...)

	self._mission_system =				Managers.state.entity:system("mission_system")
	self._percentage = 					0
end

function VersusMissionObjectiveExtension:_set_objective_data(objective_data)
	local mission_default_settings = GameModeSettings.versus.objectives.mission

	self._score_for_completion =				objective_data.score_for_completion or mission_default_settings.score_for_completion
	self._time_for_completion =					objective_data.time_for_completion or mission_default_settings.time_for_completion
	self._on_last_leaf_complete_sound_event = 	objective_data.on_last_leaf_complete_sound_event or mission_default_settings.on_last_leaf_complete_sound_event
	self._on_leaf_complete_sound_event = 		objective_data.on_leaf_complete_sound_event or mission_default_settings.on_leaf_complete_sound_event
	self._on_section_progress_sound_event = 	objective_data.on_section_progress_sound_event or mission_default_settings.on_section_progress_sound_event

	self._mission_name =				objective_data.mission_name
end

function VersusMissionObjectiveExtension:_activate()
end

function VersusMissionObjectiveExtension:_deactivate()
end

function VersusMissionObjectiveExtension:_server_update(dt, t)
	local missions = self._mission_system.completed_missions
	if missions[self._mission_name] ~= nil then
		self._percentage = 1
		self:server_set_value(self._percentage)
	end
end

function VersusMissionObjectiveExtension:_client_update(dt, t)
	self._percentage = self:client_get_value()
end

function VersusMissionObjectiveExtension:get_percentage_done()
	return self._percentage
end















VersusTargetObjectiveExtension = class(VersusTargetObjectiveExtension, BaseObjectiveExtension)
VersusTargetObjectiveExtension.NAME = "VersusTargetObjectiveExtension"

function VersusTargetObjectiveExtension:_set_objective_data(objective_data)
	local target_default_settings = GameModeSettings.versus.objectives.target

	self._num_sections = 						objective_data.num_sections or target_default_settings.num_sections
	self._score_per_section =					objective_data.score_per_section or target_default_settings.score_per_section
	self._time_per_section =					objective_data.time_per_section or target_default_settings.time_per_section
	self._score_for_completion =				objective_data.score_for_completion or target_default_settings.score_for_completion
	self._time_for_completion =					objective_data.time_for_completion or target_default_settings.time_for_completion
	self._on_last_leaf_complete_sound_event = 	objective_data.on_last_leaf_complete_sound_event or target_default_settings.on_last_leaf_complete_sound_event
	self._on_leaf_complete_sound_event = 		objective_data.on_leaf_complete_sound_event or target_default_settings.on_leaf_complete_sound_event
	self._on_section_progress_sound_event = 	objective_data.on_section_progress_sound_event or target_default_settings.on_section_progress_sound_event
end

function VersusTargetObjectiveExtension:_activate()
end

function VersusTargetObjectiveExtension:extensions_ready()
	self._health_extension =		ScriptUnit.has_extension(self._unit, "health_system")
	self._max_health =				self._health_extension:current_health()
	self._health =					self._max_health
end

function VersusTargetObjectiveExtension:_deactivate()
end

function VersusTargetObjectiveExtension:_store_position()
end

function VersusTargetObjectiveExtension:_server_update(dt, t)
	self._health = self._health_extension:current_health()
	local percentage_done = self:get_percentage_done()
	if percentage_done >= (self._current_section + 1) * (1 / self._num_sections) then
		self:on_section_completed()
	end
end

function VersusTargetObjectiveExtension:_client_update(dt, t)
	self._health = self._health_extension:current_health()
end

function VersusTargetObjectiveExtension:get_percentage_done()
	if self._max_health == 0 then
		return 1
	end

	return math.clamp01((1 - (self._health / self._max_health)) + math.epsilon)
end



















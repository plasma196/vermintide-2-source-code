BaseObjectiveExtension = class(BaseObjectiveExtension)
BaseObjectiveExtension.NAME = "BaseObjectiveExtension"



function BaseObjectiveExtension:init(extension_init_context, unit, extension_init_data)
	self._is_server =						extension_init_context.is_server
	self._unit =							unit
	self._world =							extension_init_context.world
	self._objective_name = 					extension_init_data.objective_name or Unit.get_data(unit, "objective_id")
	self._objecive_system =					Managers.state.entity:system("objective_system")

	
	self._objective_name = self._objective_name or Unit.get_data(unit, "versus_objective_id") or Unit.get_data(unit, "weave_objective_id")
	assert(self._objective_name, "[BaseObjectiveExtension] Missing objective name")







	
	self._audio_system =					Managers.state.entity:system("audio_system")
	self._wwise_world =						Managers.world:wwise_world(self._world)
	self._scale =							extension_init_data.scale or Vector3(1,1,1)
	self._num_sections =					1
	self._current_section =					0


	self._percentage = 0
	self._cached_value = 0

	Unit.set_local_scale(unit, 0, self._scale)
end

function BaseObjectiveExtension:set_objective_data(objective_data)
	self._objective_type =						objective_data.objective_type
	self._objective_tag = 						objective_data.objective_tag
	self._on_complete_func = 					objective_data.on_complete_func
	
	self._description =    						objective_data.description or "unlocalized_description"
	self._display_name =						objective_data.display_name
	self._objective_icon =    					objective_data.objective_type or "icons_placeholder"
	self._score_for_completion = 				objective_data.score_for_completion or 0
	self._time_for_completion =					objective_data.time_for_completion or 0
	self._on_last_leaf_complete_sound_event = 	objective_data.on_last_leaf_complete_sound_event
	self._on_leaf_complete_sound_event = 		objective_data.on_leaf_complete_sound_event
	self._on_section_progress_sound_event = 	objective_data.on_section_progress_sound_event
	self._always_show_objective_marker =		objective_data.always_show_objective_marker
	
	self:_set_objective_data(objective_data)
end

function BaseObjectiveExtension:activate()


	self:_activate()
	self:_store_position()
	self:_store_local_player()

	self._activated = true
end

function BaseObjectiveExtension:objective_tag()
	return self._objective_tag
end

function BaseObjectiveExtension:_store_local_player()
	if not DEDICATED_SERVER then
		self:_local_side() 
	end
end

function BaseObjectiveExtension:sync_objective(game_object_id, game_session)
	self._game_object_id = game_object_id
end

function BaseObjectiveExtension:desync_objective()
	self._game_object_id = nil
end

function BaseObjectiveExtension:_local_side()
	local local_player = Managers.player:local_player()
	if local_player then
		local peer_id = local_player:network_id()
		local local_player_id = local_player:local_player_id()
		local party = Managers.party:get_party_from_player_id(peer_id, local_player_id)
		if party then
			self._local_side_cached = Managers.state.side.side_by_party[party]
		end
	end

	return self._local_side_cached
end

function BaseObjectiveExtension:complete(is_root_objective, is_leaf_objective, is_last_leaf_objective)
	if self._is_server then
		if self._on_complete_func then
			self._on_complete_func(self._unit)
		end
	end

	if not DEDICATED_SERVER then
		local leaf_complete_sound_event = self._on_leaf_complete_sound_event
		local last_leaf_complete_sound_event = self._on_last_leaf_complete_sound_event or leaf_complete_sound_event

		if is_last_leaf_objective and last_leaf_complete_sound_event then
			local side_name = self:_local_side():name()
			local complete_event = last_leaf_complete_sound_event[side_name]
			if complete_event then
				self:play_local_sound(complete_event)
			end
		elseif leaf_complete_sound_event and is_leaf_objective then
			local side_name = self:_local_side():name()
			local complete_event = leaf_complete_sound_event[side_name]
			if complete_event then
				self:play_local_sound(complete_event)
			end
		end
	end

	self:deactivate()
end

function BaseObjectiveExtension:deactivate()

	self:_deactivate()

	self._percentage = 1
	self._game_object_id = nil
	self._activated = false
end




function BaseObjectiveExtension:play_local_sound(event)

	WwiseWorld.trigger_event(self._wwise_world, event)
end

function BaseObjectiveExtension:play_local_unit_sound(event)

	WwiseUtils.trigger_unit_event(self._world, event, self._unit, 0)
end

function BaseObjectiveExtension:play_unit_sound(event)
	self._audio_system:play_audio_unit_event(event, self._unit)
end

function BaseObjectiveExtension:unit()
	return self._unit
end


function BaseObjectiveExtension:display_name()
	return self._display_name
end

function BaseObjectiveExtension:is_stacking_objective()
	return false
end



function BaseObjectiveExtension:update(dt, t)
	if script_data.testify and self.update_testify then
		self:update_testify(dt, t)
	end

	if not self._activated then
		return
	end

	if self._is_server then
		self:_server_update(dt, t)
	else
		self:_client_update(dt, t)
	end
end

function BaseObjectiveExtension:on_section_completed()
	self._current_section = self._current_section + 1
	Managers.state.event:trigger("obj_objective_section_completed", self)

	if self:is_done() then
		
		return
	end

	local sound_event = self._on_section_progress_sound_event
	if sound_event then
		local side = self:_local_side()
		if side then
			local side_name = side:name()
			local progress_event = sound_event[side_name]
			if progress_event then
				self:play_local_sound(progress_event)
			end
		end
	end
end

function BaseObjectiveExtension:server_set_value(value)


	local game_session = Network.game_session()
	if game_session then
		GameSession.set_game_object_field(game_session, self._game_object_id, "value", math.clamp01(value))
	end
end


function BaseObjectiveExtension:client_get_value()


	local game_session = Network.game_session()
	if not game_session or not self._game_object_id then
		return self._cached_value
	end

	self._cached_value = GameSession.game_object_field(game_session, self._game_object_id, "value")
	return self._cached_value
end



function BaseObjectiveExtension:_store_position()
	
	local position = Unit.local_position(self._unit, 0)
	self._position = Vector3Box(position)
end

function BaseObjectiveExtension:_activate()
	error("This function needs to be overwritten")
end

function BaseObjectiveExtension:_deactivate()
	error("This function needs to be overwritten")
end

function BaseObjectiveExtension:_server_update(dt, t)
	error("This function needs to be overwritten")
end

function BaseObjectiveExtension:_client_update(dt, t)
	error("This function needs to be overwritten")
end

function BaseObjectiveExtension:get_percentage_done()
	error("This function needs to be overwritten")
end










function BaseObjectiveExtension:objective_name()
	return self._objective_name
end

function BaseObjectiveExtension:get_current_section()
	return self._current_section
end

function BaseObjectiveExtension:get_total_sections()
	return self._num_sections
end

function BaseObjectiveExtension:get_num_sections_left()
	return self._current_section - self._num_sections
end

function BaseObjectiveExtension:get_time_per_section()
	return self._time_per_section
end

function BaseObjectiveExtension:get_score_per_section()
	return self._score_per_section
end

function BaseObjectiveExtension:get_time_for_completion()
	return self._time_for_completion
end

function BaseObjectiveExtension:get_score_for_completion()
	return self._score_for_completion
end

function BaseObjectiveExtension:get_position()
	if self._position then
		
		return self._position:unbox()
	else
		return Unit.world_position(self._unit, 0)
	end
end

function BaseObjectiveExtension:is_optional()
	return self._optional
end

function BaseObjectiveExtension:description()
	return self._description
end

function BaseObjectiveExtension:objective_icon()
	return self._objective_icon
end

function BaseObjectiveExtension:objective_type()
	return self._objective_type
end

function BaseObjectiveExtension:is_done()






	return self:get_percentage_done() >= 1
end

function BaseObjectiveExtension:is_active()
	return self._activated
end


function BaseObjectiveExtension:always_show_objective_marker()
	return self._always_show_objective_marker
end
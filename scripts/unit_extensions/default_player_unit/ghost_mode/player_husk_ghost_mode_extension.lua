PlayerHuskGhostModeExtension = class(PlayerHuskGhostModeExtension)

function PlayerHuskGhostModeExtension:init(extension_init_context, unit, extension_init_data)
	self._unit = unit
	self._world = extension_init_context.world
	self._network_transmit = extension_init_context.network_transmit
	self._is_server = self._network_transmit.is_server
	self._has_left_once = false

	self._ghost_mode_active = false

	self._is_husk = true
end

function PlayerHuskGhostModeExtension:extensions_ready()
	self._inventory_extension = ScriptUnit.extension(self._unit, "inventory_system")
	self._breed = Unit.get_data( self._unit, "breed" )
end

function PlayerHuskGhostModeExtension:destroy()
	self:_clear_world_marker()
end

function PlayerHuskGhostModeExtension:is_in_ghost_mode()
	return self._ghost_mode_active
end

function PlayerHuskGhostModeExtension:is_husk()
	return self._is_husk
end

function PlayerHuskGhostModeExtension:_in_same_side_as_local_player()
	if DEDICATED_SERVER then
		return false
	end

	local player = Managers.player:local_player()
	local peer_id = player:network_id()
	local local_player_id = player:local_player_id()

	local local_player_party = Managers.party:get_party_from_player_id(peer_id, local_player_id)
	fassert(local_player_party, "local player not in a party")
	local local_player_side = Managers.state.side.side_by_party[local_player_party]

	local unit_side = Managers.state.side.side_by_unit[self._unit]
	return unit_side == local_player_side
end

function PlayerHuskGhostModeExtension:_is_spectator()
	if DEDICATED_SERVER then
		return false
	end

	if self._is_spectator_cached ~= nil then
		return self._is_spectator_cached
	end

	local player = Managers.player:local_player()
	local peer_id = player:network_id()
	local local_player_id = player:local_player_id()

	local player_party = Managers.party:get_party_from_player_id(peer_id, local_player_id)
	fassert(player_party, "player not in a party")

	self._is_spectator_cached = player_party.name == "spectators"
	return self._is_spectator_cached
end


function PlayerHuskGhostModeExtension:husk_enter_ghost_mode()





	local player_unit = self._unit

	self._ghost_mode_active = true
	local inventory_extension = ScriptUnit.extension(self._unit, "inventory_system")
	local equipment = inventory_extension:equipment()
	local weapon_unit = equipment.right_hand_wielded_unit_3p or equipment.left_hand_wielded_unit_3p
	
	if not DEDICATED_SERVER then
		if weapon_unit then
			Unit.flow_event(weapon_unit, "lua_entered_ghost_mode")
		end
		local skin_unit = CosmeticsUtils.get_third_person_mesh_unit(player_unit)

		if self._has_left_once then
			World.create_particles(self._world, "fx/chr_gutter_foff", POSITION_LOOKUP[player_unit])
		end
		Unit.flow_event(skin_unit, "lua_entered_ghost_mode")
		Unit.flow_event(player_unit, "lua_entered_ghost_mode")
	end

	local status_extension = ScriptUnit.extension( self._unit, "status_system")
	status_extension:set_ghost_mode( true )

	if self:_in_same_side_as_local_player() then
		self:_add_world_marker()
	elseif not self:_is_spectator() then
		self._inventory_extension:show_third_person_inventory(false)
	end

	GhostModeSystem.set_sweep_actors( self._unit, self._breed, false )
	Managers.state.event:trigger("set_new_enemy_role")

	local dialogue_context_system = Managers.state.entity:system("dialogue_context_system")
	dialogue_context_system:set_context_value(self._unit, "is_in_ghost_mode", true)
end

function PlayerHuskGhostModeExtension:_add_world_marker()
	self:_clear_world_marker()

	local callback = callback(self, "cb_world_marker_spawned", self._unit)
	Managers.state.event:trigger("add_world_marker_unit", "versus_pactsworn_ghostmode", self._unit, callback)
end

function PlayerHuskGhostModeExtension:_clear_world_marker()
	if self._marker_id then
		Managers.state.event:trigger("remove_world_marker", self._marker_id)
		self._marker_id = nil
	end
end

function PlayerHuskGhostModeExtension:cb_world_marker_spawned(unit, marker_id, widget)
	local owner = Managers.player:owner(unit)
	local profile_index = owner and owner:profile_index()
	local profile = SPProfiles[profile_index]
	
	local player_name = owner and owner:name()
	player_name = (player_name and player_name ~= "") and player_name or "n/a"
	widget.content.player_name = player_name

	
	local peer_id = owner:network_id()
	local local_player_id = owner:local_player_id()
	local owner_game_mode_data = Managers.party:get_player_status(peer_id, local_player_id).game_mode_data
	local respawn_timer = owner_game_mode_data and owner_game_mode_data.spawn_timer
	if respawn_timer then
		widget.content.respawn_timer = respawn_timer
	end 

	widget.content.icon = profile and profile.ui_portrait or "unit_frame_portrait_default"
	self._marker_id = marker_id
end

function PlayerHuskGhostModeExtension:husk_leave_ghost_mode()
	self._ghost_mode_active = false
	self._has_left_once = true
	
	local player_unit = self._unit
	local inventory_extension = ScriptUnit.extension(player_unit, "inventory_system")

	local equipment = inventory_extension:equipment()
	local weapon_unit = equipment.right_hand_wielded_unit_3p or equipment.left_hand_wielded_unit_3p

	local status_extension = ScriptUnit.extension( self._unit, "status_system")
	status_extension:set_ghost_mode( false )

	if self:_in_same_side_as_local_player() then
		self:_clear_world_marker()
	elseif not self:_is_spectator() then
		if not status_extension:get_unarmed() then
			self._inventory_extension:show_third_person_inventory(true)
		end
	end

	GhostModeSystem.set_sweep_actors( player_unit,  self._breed, true )

	if not DEDICATED_SERVER then
		if weapon_unit then
			Unit.flow_event(weapon_unit, "lua_left_ghost_mode")
		end
		local skin_unit = CosmeticsUtils.get_third_person_mesh_unit(player_unit)
		Unit.flow_event(skin_unit, "lua_left_ghost_mode")
		Unit.flow_event(player_unit, "lua_left_ghost_mode")
	end

	if self._is_server then
		local dialogue_input = ScriptUnit.extension_input(player_unit, "dialogue_system")
		dialogue_input:trigger_dialogue_event("spawning")

		if not self._has_played_boss_sound and self._breed.boss then
			local dialogue_system = Managers.state.entity:system("dialogue_system")
			dialogue_system:queue_mission_giver_event("vs_mg_new_spawn_monster")
			self._has_played_boss_sound = true
		end
	end

	local dialogue_context_system = Managers.state.entity:system("dialogue_context_system")
	dialogue_context_system:set_context_value(player_unit, "is_in_ghost_mode", false)
end

function PlayerHuskGhostModeExtension:set_safe_spot(safe_spot)
	self._safe_spot = safe_spot
end
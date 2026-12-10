require "scripts/managers/game_mode/spawning_components/spawning_helper"

SimpleSpawning = class(SimpleSpawning)

local RPCS = {
	"rpc_to_server_spawn_failed"
}

function SimpleSpawning:init(profile_synchronizer, use_spawn_point_groups)
	self._profile_synchronizer = profile_synchronizer

	self._spawn_point_groups = {}
	self._peers_ongoing_game_object_sync = {}

	self._use_spawn_point_groups = use_spawn_point_groups
end

function SimpleSpawning:register_rpcs(network_event_delegate, network_transmit)
	network_event_delegate:register(self, unpack(RPCS))
	self._network_event_delegate = network_event_delegate
end

function SimpleSpawning:unregister_rpcs()
	self._network_event_delegate:unregister(self)
	self._network_event_delegate = nil
end

function SimpleSpawning:setup_data(peer_id, local_player_id)
	local status = Managers.party:get_player_status(peer_id, local_player_id)
	status.game_mode_data = {
		spawn_state = "not_spawned",

		health_state = "alive",
		position = Vector3Box(),
		rotation = QuaternionBox(),
		spawn_pos_stored = false,
		health_percentage = 1.0,
		temporary_health_percentage = 0.0,
		ammo = {
			slot_melee = 1.0,
			slot_ranged = 1.0,
		}
	}
end

function SimpleSpawning:_get_random_spawn_point()	
	local spawn_points = self._spawn_point_groups[ 1 ]
	local spawn_point = spawn_points[Math.random(1, #spawn_points)]

	local position = spawn_point.pos:unbox()
	local rotation = spawn_point.rot:unbox()

	return position, rotation
end

function SimpleSpawning:_get_free_spawn_point( party_id, index )	
	local spawn_points = self._spawn_point_groups[ party_id ] 
	local spawn_point = spawn_points[ index ]

	local position = spawn_point.pos:unbox()
	local rotation = spawn_point.rot:unbox()

	return position, rotation
end

function SimpleSpawning:update(t, dt, party)
	if Managers.state.network:game() then
		local player_manager = Managers.player

		local joining_peers, num_joining_peers = Managers.state.network.network_server:peers_ongoing_game_object_sync(self._peers_ongoing_game_object_sync)
		for i=1, num_joining_peers do
			local other_peer_id = joining_peers[i]
			if not self._profile_synchronizer:all_synced_for_peer(other_peer_id, 1) then
				return
			end
		end

		
		local parties = Managers.party:parties()
		for party_i=1, #parties do
			local other_party = parties[party_i]
			local other_occupied_slots = other_party.occupied_slots
			for i=1, #other_occupied_slots do
				local status = other_occupied_slots[i]
				local other_peer_id = status.peer_id
				local other_local_player_id = status.local_player_id
				if not self._profile_synchronizer:all_synced_for_peer(other_peer_id, other_local_player_id) then
					return
				end
			end
		end

		local occupied_slots = party.occupied_slots
		for i=1, #occupied_slots do
			local status = occupied_slots[i]
			local data = status.game_mode_data
			local spawn_state = data.spawn_state

			if spawn_state == "not_spawned" then

				local profile_synchronizer = self._profile_synchronizer

				local peer_id = status.peer_id
				local local_player_id = status.local_player_id

				local profile_index, career_index = profile_synchronizer:profile_by_peer(peer_id, local_player_id)

				local player = player_manager:player(peer_id, local_player_id)
				if player and profile_index and career_index and profile_synchronizer:all_synced() then

					local position, rotation
					if data.spawn_pos_stored then
						position = data.position:unbox()
						rotation = data.rotation:unbox()
					else
						if self._use_spawn_point_groups then
							position, rotation = self:_get_free_spawn_point( party.party_id, i )
						else
							position, rotation = self:_get_random_spawn_point()
						end
					end

					local is_initial_spawn = false
					local ammo_melee_percent_int = 100
					local ammo_ranged_percent_int = 100
					local ability_cooldown_percentage_int = 100

					local non_item_id = NetworkLookup.item_names["n/a"]
					local inventory_hash = self._profile_synchronizer:cached_inventory_hash(peer_id, local_player_id)
					Managers.state.network.network_transmit:send_rpc("rpc_to_client_spawn_player", peer_id, local_player_id, profile_index, career_index, position, rotation, is_initial_spawn, ammo_melee_percent_int, ammo_ranged_percent_int, ability_cooldown_percentage_int, non_item_id, non_item_id, non_item_id, {}, {}, inventory_hash)
					
					data.spawn_state = "spawning"
				end

			elseif spawn_state == "spawning" then

				local peer_id = status.peer_id
				local local_player_id = status.local_player_id

				local player = player_manager:player(peer_id, local_player_id)
				if player.player_unit then
					data.spawn_state = "spawned"
				end

			elseif spawn_state == "spawned" then

				local peer_id = status.peer_id
				local local_player_id = status.local_player_id

				local player = player_manager:player(peer_id, local_player_id)
				local player_unit = player.player_unit
				if not player_unit then
					data.spawn_state = "not_spawned"
				else
					local safe_position = ScriptUnit.extension(player_unit, "locomotion_system"):last_position_on_navmesh()
					data.position:store(safe_position)
					data.rotation:store(Unit.local_rotation(player_unit, 0))
					data.spawn_pos_stored = true
				end

			end
		end
	end
end

function SimpleSpawning:flow_callback_add_spawn_point(unit)

	local pos = Unit.local_position( unit, 0 )
	local rot = Unit.local_rotation( unit, 0 )
	local spawn_point = {
		pos = Vector3Box(pos),
		rot = QuaternionBox(rot),
	}

	local group_id = self._use_spawn_point_groups and tonumber( Unit.get_data(unit,"group")) or 1
	local spawn_points = self._spawn_point_groups[ group_id ]
	if not spawn_points then
		spawn_points = {}
		self._spawn_point_groups[ group_id ] = spawn_points
	end

	spawn_points[#spawn_points+1] = spawn_point

end

function SimpleSpawning:rpc_to_server_spawn_failed(channel_id, local_player_id)
	print("[SimpleSpawning] Client detected spawning mismatch. Trying again.")
	
	local peer_id = CHANNEL_TO_PEER_ID[channel_id]

	local parties = Managers.party:parties()
	for party_id=1, #parties do
		local party = parties[party_id]
		local occupied_slots = party.occupied_slots
		for i=1, #occupied_slots do
			local status = occupied_slots[i]
			local other_peer_id = status.peer_id
			local other_local_player_id = status.local_player_id
			if peer_id == other_peer_id and local_player_id == other_local_player_id then
				local data = status.game_mode_data
				if data.spawn_state == "spawning" then
					data.spawn_state = "not_spawned"
				else
					print("[SimpleSpawning] This shouldn't happen. How did we leave spawning?")

				end
				break
			end
		end
	end
end
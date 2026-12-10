require("scripts/network/shared_state")
local shared_state_spec = require("scripts/game_state/components/network_state_spec")










NetworkState = class(NetworkState)

function NetworkState:init(is_server, network_handler, server_peer_id, own_peer_id )
	self._shared_state = SharedState:new(
		"network_state_" .. server_peer_id,
		shared_state_spec,
		is_server,
		network_handler,
		server_peer_id,
		own_peer_id
	)

	self._loaded_or_loading_packages = {}
	self._loaded_or_loading_package_peers = {}
	self._is_server = is_server
	self._server_peer_id = server_peer_id
	self._own_peer_id = own_peer_id

	local key = self._shared_state:get_key("peers")
	if is_server then
		self._shared_state:set_server(key, {server_peer_id})
	else
		self._shared_state:set_server(key, {server_peer_id, own_peer_id})
	end
end

function NetworkState:register_callback(cb_type, obj, func_name, ...)
	self._shared_state:register_callback(cb_type, obj, func_name, ...)
end

function NetworkState:unregister_callback(obj, cb_type)
	self._shared_state:unregister_callback(obj, cb_type)
end

function NetworkState:full_sync()
	self._shared_state:full_sync()
end

function NetworkState:register_rpcs(network_event_delegate, network_transmit)
	self._shared_state:register_rpcs(
		network_event_delegate
	)
end

function NetworkState:unregister_network_events()
	self._shared_state:unregister_rpcs()
end

function NetworkState:destroy()
	self._shared_state:destroy()
	self._shared_state = nil
end

function NetworkState:get_revision()
	return self._shared_state:get_revision()
end

function NetworkState:is_peer_fully_synced(peer_id)
	return self._shared_state:is_peer_fully_synced(peer_id)
end

function NetworkState:is_fully_synced()
	return self:is_peer_fully_synced(self._own_peer_id)
end

function NetworkState:is_server()
	return self._is_server
end

function NetworkState:get_server_peer_id()
	return self._server_peer_id
end

function NetworkState:get_own_peer_id()
	return self._own_peer_id
end

function NetworkState:get_peers()
	local key = self._shared_state:get_key("peers")
	return self._shared_state:get_server(key)
end

function NetworkState:add_peer(peer_id)
	local key = self._shared_state:get_key("peers")
	local peers = self._shared_state:get_server(key)

	if not table.contains(peers, peer_id) then
		local skip_metatable = true
		peers = table.clone(peers, skip_metatable)

		peers[#peers + 1] = peer_id
		self._shared_state:set_server(key, peers)
	end
end

function NetworkState:remove_peer(peer_id)
	local key = self._shared_state:get_key("peers")
	local peers = self._shared_state:get_server(key)

	local index = table.index_of(peers, peer_id)
	if index ~= -1 then
		local skip_metatable = true
		peers = table.clone(peers, skip_metatable)
	
		table.swap_delete(peers, index)
		self._shared_state:set_server(key, peers)
	end
end

function NetworkState:get_peer_initialized(peer_id)
	local key = self._shared_state:get_key("peer_initialized", peer_id)
	return self._shared_state:get_server(key)
end

function NetworkState:set_peer_initialized(peer_id, value)
	local key = self._shared_state:get_key("peer_initialized", peer_id)
	return self._shared_state:set_server(key, value)
end

function NetworkState:get_level_key()
	local key = self._shared_state:get_key("level_key")
	return self._shared_state:get_server(key)
end

function NetworkState:get_level_seed()
	local key = self._shared_state:get_key("level_seed")
	return self._shared_state:get_server(key)
end

function NetworkState:get_conflict_director()
	local key = self._shared_state:get_key("conflict_director")
	return self._shared_state:get_server(key)
end

function NetworkState:get_game_mode()
	local key = self._shared_state:get_key("game_mode")
	return self._shared_state:get_server(key)
end

function NetworkState:get_environment_variation_id()
	local key = self._shared_state:get_key("environment_variation_id")
	return self._shared_state:get_server(key)
end

function NetworkState:get_locked_director_functions()
	local key = self._shared_state:get_key("locked_director_functions")
	return self._shared_state:get_server(key)
end

function NetworkState:get_difficulty()
	local key = self._shared_state:get_key("difficulty")
	return self._shared_state:get_server(key)
end

function NetworkState:get_difficulty_tweak()
	local key = self._shared_state:get_key("difficulty_tweak")
	return self._shared_state:get_server(key)
end

function NetworkState:get_extra_packages()
	local key = self._shared_state:get_key("extra_packages")
	return self._shared_state:get_server(key)
end

function NetworkState:get_mechanism()
	local key = self._shared_state:get_key("mechanism")
	return self._shared_state:get_server(key)
end

function NetworkState:get_level_session_id()
	local key = self._shared_state:get_key("level_session_id")
	return self._shared_state:get_server(key)
end

function NetworkState:get_level_transition_type()
	local key = self._shared_state:get_key("level_transition_type")
	return self._shared_state:get_server(key)
end








function NetworkState:set_level_data(
	level_key,
	environment_variation_id,
	level_seed,
	mechanism,
	game_mode,
	conflict_director,
	locked_director_functions,
	difficulty,
	difficulty_tweak,
	level_session_id,
	level_transition_type,
	extra_packages

)
	local shared_state = self._shared_state
	shared_state:start_atomic_set_server("set_level_data")
	shared_state:set_server(shared_state:get_key("level_key"), level_key)
	shared_state:set_server(shared_state:get_key("level_seed"), level_seed)
	shared_state:set_server(shared_state:get_key("conflict_director"), conflict_director)
	shared_state:set_server(shared_state:get_key("locked_director_functions"), locked_director_functions)
	shared_state:set_server(shared_state:get_key("game_mode"), game_mode)
	shared_state:set_server(shared_state:get_key("mechanism"), mechanism)
	shared_state:set_server(shared_state:get_key("environment_variation_id"), environment_variation_id)
	shared_state:set_server(shared_state:get_key("difficulty"), difficulty)
	shared_state:set_server(shared_state:get_key("difficulty_tweak"), difficulty_tweak)
	shared_state:set_server(shared_state:get_key("level_session_id"), level_session_id)
	shared_state:set_server(shared_state:get_key("level_transition_type"), level_transition_type)
	shared_state:set_server(shared_state:get_key("extra_packages"), extra_packages)

	shared_state:end_atomic_set_server("set_level_data")
end

function NetworkState:is_peer_ingame(peer_id)
	local key = self._shared_state:get_key("peer_ingame", peer_id)
	return self._shared_state:get_server(key)
end

function NetworkState:set_peer_ingame(peer_id, ingame)
	local key = self._shared_state:get_key("peer_ingame", peer_id)
	self._shared_state:set_server(key, ingame)
end

function NetworkState:is_peer_hot_join_synced(peer_id)
	local key = self._shared_state:get_key("peer_hot_join_synced", peer_id)
	return self._shared_state:get_server(key)
end

function NetworkState:set_peer_hot_join_synced(peer_id, synced)
	local key = self._shared_state:get_key("peer_hot_join_synced", peer_id)
	return self._shared_state:set_server(key, synced)
end

function NetworkState:get_loaded_or_loading_packages()
	return self._loaded_or_loading_packages
end

function NetworkState:set_loaded_or_loading_packages(loaded_or_loading_packages)
	self._loaded_or_loading_packages = loaded_or_loading_packages
end


function NetworkState:loaded_or_loading_package_peers()
	return self._loaded_or_loading_package_peers
end

function NetworkState:set_loaded_or_loading_package_peers(loaded_or_loading_peers)
	self._loaded_or_loading_package_peers = loaded_or_loading_peers
end

function NetworkState:get_profile_index_reservation(party_id, profile_index)
	local key = self._shared_state:get_key("profile_index_reservation", nil, nil, profile_index, nil, party_id)
	local value = self._shared_state:get_server(key)

	return value ~= "" and value or nil
end

function NetworkState:set_profile_index_reservation(party_id, profile_index, career_index, peer_id)
	local key = self._shared_state:get_key("profile_index_reservation", nil, nil, profile_index, nil, party_id)
	self._shared_state:set_server(key, peer_id or "")

	if peer_id and peer_id ~= "" then
		local persistent_hero_reservation_key = self._shared_state:get_key("persistent_hero_reservation", peer_id)
		local previous_data = self._shared_state:get_server(persistent_hero_reservation_key)
		local p_profile_index, p_career_index, p_party_id = previous_data.profile_index, previous_data.career_index, previous_data.party_id
		if p_profile_index ~= profile_index or p_career_index ~= career_index or p_party_id ~= party_id  then
			self._shared_state:set_server(persistent_hero_reservation_key, {profile_index = profile_index, career_index = career_index, party_id = party_id})
		end
	end
end

function NetworkState:clear_persistent_profile_index_reservation(peer_id)
	local key = self._shared_state:get_key("persistent_hero_reservation", peer_id)
	self._shared_state:set_server(key, {profile_index = 0, career_index = 0, party_id = 0})
end

function NetworkState:set_bot_profile(party_id, slot_id, profile_index, career_index)
	
	local key = self._shared_state:get_key("bot_profile", nil, slot_id, nil, nil, party_id)
	local value = self._shared_state:get_server(key)
	if value.profile_index ~= profile_index or value.career_index ~= career_index then
		self._shared_state:set_server(key, {profile_index = profile_index, career_index = career_index})
	end
end

function NetworkState:get_bot_profile(party_id, slot_id)
	
	local key = self._shared_state:get_key("bot_profile", nil, slot_id, nil, nil, party_id)
	local value = self._shared_state:get_server(key)

	return value.profile_index, value.career_index
end


function NetworkState:get_persistent_profile_index_reservation(peer_id)
	local key = self._shared_state:get_key("persistent_hero_reservation", peer_id)
	local data = self._shared_state:get_server(key)
	return data.profile_index, data.career_index, data.party_id
end

function NetworkState:get_peers_with_full_profiles()
	local key = self._shared_state:get_key("full_profile_peers")

	return self._shared_state:get_server(key)
end

function NetworkState:get_profile(peer_id, local_player_id)
	local key = self._shared_state:get_key("full_profile_peers")
	local peers_with_full_profiles = self._shared_state:get_server(key)

	for _, peer in ipairs(peers_with_full_profiles) do
		if peer.peer_id == peer_id and peer.local_player_id == local_player_id then
			return peer.profile_index, peer.career_index, peer.is_bot
		end
	end

	return nil, nil
end

function NetworkState:set_profile(peer_id, local_player_id, profile_index, career_index, is_bot)
	fassert(profile_index > 0, "use :delete_profile_data instead")

	local key = self._shared_state:get_key("full_profile_peers")
	local peers_with_full_profiles = self._shared_state:get_server(key)

	local skip_metatable = true
	local full_profile_peers = table.clone(peers_with_full_profiles, skip_metatable)

	local already_existed = false
	for _, other_peer in ipairs(full_profile_peers) do
		if other_peer.peer_id == peer_id and other_peer.local_player_id == local_player_id then
			other_peer.profile_index = profile_index
			other_peer.career_index = career_index
			other_peer.is_bot = is_bot
			already_existed = true
		end
	end

	if not already_existed then
		full_profile_peers[#full_profile_peers + 1] = {
			peer_id = peer_id,
			local_player_id = local_player_id,
			profile_index = profile_index,
			career_index = career_index,
			is_bot = is_bot,
		}
	end
	
	self._shared_state:set_server(key, full_profile_peers)
end

function NetworkState:get_inventory_data(peer_id, local_player_id)
	local key = self._shared_state:get_key("inventory_list", nil, local_player_id)
	return self._shared_state:get_peer(peer_id, key)
end

function NetworkState:set_inventory_data(peer_id, local_player_id, inventory)
	local inventory_list_key = self._shared_state:get_key("inventory_list", nil, local_player_id)
	self._shared_state:set_peer(peer_id, inventory_list_key, inventory)
end

function NetworkState:get_loaded_inventory_id(peer_id, for_peer_id, for_local_player_id)
	local loaded_inventory_key = self._shared_state:get_key("loaded_inventory_id", for_peer_id, for_local_player_id)
	local loaded_id = self._shared_state:get_peer(peer_id, loaded_inventory_key)
	return loaded_id
end

function NetworkState:set_own_loaded_inventory_id(for_peer_id, for_local_player_id, inventory_id)
	local loaded_inventory_key = self._shared_state:get_key("loaded_inventory_id", for_peer_id, for_local_player_id)
	self._shared_state:set_own(loaded_inventory_key, inventory_id)
end


function NetworkState:delete_profile_data(peer_id, local_player_id)
	local full_profile_peers = self:get_peers_with_full_profiles()
	local new_full_profile_peers = {}

	for _, other_peer in ipairs(full_profile_peers) do
		if other_peer.peer_id ~= peer_id or other_peer.local_player_id ~= local_player_id then
			new_full_profile_peers[#new_full_profile_peers + 1] = other_peer
		end
	end
	
	local key = self._shared_state:get_key("full_profile_peers")
	self._shared_state:set_server(key, new_full_profile_peers)
end

function NetworkState:get_actually_ingame(peer_id)
	local key = self._shared_state:get_key("actually_ingame", peer_id)
	return self._shared_state:get_peer(peer_id, key)
end

function NetworkState:set_own_actually_ingame(actually_ingame)
	local key = self._shared_state:get_key("actually_ingame", self._own_peer_id)
	self._shared_state:set_peer(self._own_peer_id, key, actually_ingame)
end

function NetworkState:set_side_order_state(side_order_state)
	local key = self._shared_state:get_key("side_order_state")
	self._shared_state:set_server(key, side_order_state)
end

function NetworkState:get_side_order_state()
	local key = self._shared_state:get_key("side_order_state")
	return self._shared_state:get_server(key)
end

function NetworkState:get_game_mode_event_data()
	local key = self._shared_state:get_key("game_mode_event_data")
	return self._shared_state:get_server(key)
end

function NetworkState:set_game_mode_event_data(data)
	local key = self._shared_state:get_key("game_mode_event_data")
	self._shared_state:set_server(key, data)
end

function NetworkState:has_peer_state(peer_id, local_player_id)
	return self._shared_state:has_peer_state(peer_id, local_player_id)
end

function NetworkState:set_initialized_mutator_map(mutator_map)
	local key = self._shared_state:get_key("initialized_mutator_map")
	self._shared_state:set_server(key, mutator_map)
end

function NetworkState:get_initialized_mutator_map()
	local key = self._shared_state:get_key("initialized_mutator_map")
	return self._shared_state:get_server(key)
end

function NetworkState:set_session_breed_map(breed_map)
	local key = self._shared_state:get_key("session_breed_map")
	self._shared_state:set_server(key, breed_map)
end

function NetworkState:get_session_breed_map()
	local key = self._shared_state:get_key("session_breed_map")
	return self._shared_state:get_server(key)
end

function NetworkState:get_loaded_session_breed_map(peer_id)
	local key = self._shared_state:get_key("loaded_session_breed_map")
	return self._shared_state:get_peer(peer_id, key)
end

function NetworkState:get_own_loaded_session_breed_map()
	local key = self._shared_state:get_key("loaded_session_breed_map")
	return self._shared_state:get_own(key)
end

function NetworkState:set_own_loaded_session_breeds(breed_map)
	local key = self._shared_state:get_key("loaded_session_breed_map")
	return self._shared_state:set_own(key, breed_map)
end

function NetworkState:set_startup_breeds(breed_list)
	local key = self._shared_state:get_key("startup_breed_map")
	return self._shared_state:set_server(key, breed_list)
end

function NetworkState:get_startup_breeds()
	local key = self._shared_state:get_key("startup_breed_map")
	return self._shared_state:get_server(key)
end

function NetworkState:get_session_pickup_map()
	local key = self._shared_state:get_key("session_pickup_map")
	return self._shared_state:get_server(key)
end

function NetworkState:set_session_pickup_map(pickup_map)
	local key = self._shared_state:get_key("session_pickup_map")
	self._shared_state:set_server(key, pickup_map)
end

function NetworkState:get_own_loaded_session_pickup_map()
	local key = self._shared_state:get_key("loaded_session_pickup_map")
	return self._shared_state:get_own(key)
end

function NetworkState:set_own_loaded_session_pickups(pickup_map)
	local key = self._shared_state:get_key("loaded_session_pickup_map")
	return self._shared_state:set_own(key, pickup_map)
end

function NetworkState:get_loaded_session_pickup_map(peer_id)
	local key = self._shared_state:get_key("loaded_session_pickup_map")
	return self._shared_state:get_peer(peer_id, key)
end

function NetworkState:get_unlocked_dlcs_set(peer_id)
	local key = self._shared_state:get_key("unlocked_dlcs")
	return self._shared_state:get_peer(peer_id, key)
end

function NetworkState:get_loaded_mutator_map(peer_id)
	local key = self._shared_state:get_key("loaded_mutator_map")
	return self._shared_state:get_peer(peer_id, key)
end

function NetworkState:get_own_loaded_mutator_map()
	local key = self._shared_state:get_key("loaded_mutator_map")
	return self._shared_state:get_own(key)
end

function NetworkState:set_own_loaded_mutator_map(mutator_map)
	local key = self._shared_state:get_key("loaded_mutator_map")
	self._shared_state:set_own(key, mutator_map)
end
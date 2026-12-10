require("scripts/network/shared_state")
local shared_state_spec = require("scripts/managers/game_mode/mechanisms/shared_state_versus_spec")










SharedStateVersus = class(SharedStateVersus)

function SharedStateVersus:init(is_server, network_handler, server_peer_id, own_peer_id)
	self._shared_state = SharedState:new(
		"shared_state_versus_" .. server_peer_id,
		shared_state_spec,
		is_server,
		network_handler,
		server_peer_id,
		own_peer_id
	)

	self._is_server = is_server
	self._server_peer_id = server_peer_id
	self._own_peer_id = own_peer_id
end

function SharedStateVersus:full_sync()
	self._shared_state:full_sync()
end

function SharedStateVersus:register_rpcs(network_event_delegate)
	self._shared_state:register_rpcs(
		network_event_delegate
	)
end

function SharedStateVersus:unregister_rpcs()
	self._shared_state:unregister_rpcs()
end

function SharedStateVersus:network_context_created(lobby, server_peer_id, own_peer_id, is_server, network_server)
	self._shared_state:network_context_created(lobby, server_peer_id, own_peer_id, is_server, network_server)
end

function SharedStateVersus:destroy()
	self._shared_state:destroy()
	self._shared_state = nil
end

function SharedStateVersus:get_revision()
	return self._shared_state:get_revision()
end

function SharedStateVersus:is_peer_fully_synced(peer_id)
	return self._shared_state:is_peer_fully_synced(peer_id)
end

function SharedStateVersus:get_hero_cosmetics(peer_id, local_player_id)
	local key = self._shared_state:get_key("hero_cosmetics", nil, local_player_id)
	return self._shared_state:get_peer(peer_id, key)
end

function SharedStateVersus:set_hero_cosmetics(peer_id, local_player_id, weapon_slot, weapon,
weapon_pose, weapon_pose_skin,
hero_skin, hat, frame, pactsworn_cosmetics)
	local key = self._shared_state:get_key("hero_cosmetics", nil, local_player_id)
	self._shared_state:set_peer(peer_id, key, {
		weapon_slot = weapon_slot,
		weapon = weapon,
		weapon_pose = weapon_pose, weapon_pose_skin = weapon_pose_skin, 
		hero_skin = hero_skin,
		hat = hat,
		frame = frame,
		pactsworn_cosmetics = pactsworn_cosmetics,
	})
end

function SharedStateVersus:on_match_ended()
	local key = self._shared_state:get_key("match_ended")
	self._shared_state:set_server(key, true)
end

function SharedStateVersus:get_match_ended()
	local key = self._shared_state:get_key("match_ended")
	self._shared_state:get_server(key)
end

function SharedStateVersus:on_party_won_early()
	local key = self._shared_state:get_key("party_won_early")
	self._shared_state:set_server(key, true)
end

function SharedStateVersus:get_party_won_early()
	local key = self._shared_state:get_key("party_won_early")
	return self._shared_state:get_server(key)
end

function SharedStateVersus:generate_match_id()
	local match_id = Application.guid()
	local key = self._shared_state:get_key("match_id")
	
	self._shared_state:set_server(key, match_id)
end

function SharedStateVersus:get_match_id()
	local match_id = self._shared_state:get_key("match_id")
	return self._shared_state:get_server(match_id)
end
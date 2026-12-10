NetworkMatchHandler = class(NetworkMatchHandler)

local DEFAULT_DATA = {
    player_name = "",
    leader_peer_id = "", 
    is_match_owner = false,
    versus_level = 1, 
    is_dedicated_server = false,
    is_synced = false,
}

local RPCS = {
    "rpc_network_match_sync_player_data",
    "rpc_network_match_changed",
    "rpc_network_match_request_sync",
}

local VERBOSE_LOG = true

function NetworkMatchHandler:init(network_handler, is_server, peer_id, server_peer_id, lobby)
    self._network_handler = network_handler
    self._is_server = is_server
    self._my_peer_id = peer_id
    self._server_peer_id = server_peer_id
    
    self._stored_data = {}
    self._lobby = lobby

    self._data_by_peer = {
        [peer_id] = self:_create_data({
            is_dedicated_server = DEDICATED_SERVER,
            player_name = not DEDICATED_SERVER and PlayerUtils.player_name(peer_id, lobby) or nil,
            leader_peer_id = self._server_peer_id,
            is_match_owner = is_server and true,
            versus_level = not DEDICATED_SERVER and ExperienceSettings.get_versus_level() or nil, 
            is_synced = true,
        })
    }

    if not is_server then
        self._data_by_peer[server_peer_id] = self:_create_data({
            leader_peer_id = server_peer_id,
            is_match_owner = true
        })
        self._pending_initial_sync = true
        self:_request_sync()
    end
end




function NetworkMatchHandler:server_created(peer_id)
    Managers.persistent_event:trigger("new_network_match_synced", self._is_server, peer_id)
end

function NetworkMatchHandler:register_pending_peer(peer_id, leader)
    local channel_id = PEER_ID_TO_CHANNEL[peer_id]
    self._data_by_peer[peer_id] = self:_try_unstore_data(peer_id) or self:_create_data()

    self._data_by_peer[peer_id].leader_peer_id = leader
    printf("[NetworkMatchHandler] Registering pending peer %s with leader %s", peer_id, leader)

    self:sync_data_down_to(peer_id)

    if leader == self._my_peer_id then
        RPC.rpc_network_match_request_sync(channel_id)
    elseif PEER_ID_TO_CHANNEL[leader] then
        local leader_channel = PEER_ID_TO_CHANNEL[leader]
        RPC.rpc_network_match_request_sync(leader_channel)
    else
        printf("[NetworkMatchHandler] Failed to sync client %s because of no longer holding a connection to their leader %s", peer_id, leader)
    end
end

function NetworkMatchHandler:register_rpcs(network_event_delegate, network_transmit)
    self._network_event_delegate = network_event_delegate
    self._network_transmit = network_transmit

	network_event_delegate:register(self, unpack(RPCS))
end

function NetworkMatchHandler:unregister_rpcs()
	self._network_event_delegate:unregister(self)
end


function NetworkMatchHandler:poll_propagation_peer()
    assert(self._is_server, "[NetworkMatchHandler] Only lobby hosts may propagate to another lobby host")

    local propagation_peer

    local joining_lobby = Managers.lobby:query_lobby("matchmaking_join_lobby")
    if joining_lobby then
        propagation_peer = joining_lobby:lobby_host()
    end

    local old_join_peer = self._join_lobby_peer_id

    local has_new_join_peer = propagation_peer ~= old_join_peer
    if propagation_peer == nil and PEER_ID_TO_CHANNEL[old_join_peer] then
        
        
        
        has_new_join_peer = false
    end

    if has_new_join_peer then
        printf("[NetworkMatchHandler] Join lobby peer changed. Old: %s, New: %s", old_join_peer, propagation_peer)

        self._join_lobby_peer_id = propagation_peer
        
        if old_join_peer then
            self:_clear_non_session_peers()
        end

        self:_network_match_changed(propagation_peer)

        if propagation_peer then
            self:sync_data_up()
            self:_request_sync()
        elseif old_join_peer == self._propagate_peer_id then
            self._propagate_peer_id = nil
        end
    end
end

function NetworkMatchHandler:rpc_network_match_sync_player_data(channel_id, peer_id, player_name, leader_peer_id, is_match_owner
    ,versus_level 
)
    local from_peer = CHANNEL_TO_PEER_ID[channel_id]

    local peer_data = self:_try_unstore_data(peer_id) or self:_create_data()
    self._data_by_peer[peer_id] = peer_data

    peer_data.player_name = player_name
    peer_data.leader_peer_id = leader_peer_id
    peer_data.versus_level = versus_level 
    peer_data.is_match_owner = is_match_owner
    peer_data.is_synced = true

    if peer_id == self._join_lobby_peer_id then
        if is_match_owner then
            self._propagate_peer_id = peer_id
        else
            self._data_by_peer[self._my_peer_id].leader_peer_id = peer_id
        end
    end

    if VERBOSE_LOG then
        printf("[NetworkMatchHandler] Sync data received from peer %s for peer %s (%s). has_leader=%s, is_match_owner=%s", from_peer, peer_id, player_name, leader_peer_id, is_match_owner)
    end

    local sender_peer_id = CHANNEL_TO_PEER_ID[channel_id]
    self:propagate_rpc("rpc_network_match_sync_player_data", sender_peer_id, peer_id, player_name, leader_peer_id, is_match_owner
        ,versus_level 
    )

    if self._pending_initial_sync then
        self._pending_initial_sync = false
        Managers.persistent_event:trigger("new_network_match_synced", self._is_server, self._my_peer_id)
    end
end

function NetworkMatchHandler:rpc_network_match_changed(channel_id, new_match_owner_peer_id)
    self:_clear_non_session_peers()
    self:_network_match_changed(new_match_owner_peer_id)

    self:send_rpc_down("rpc_network_match_changed", new_match_owner_peer_id)
end

function NetworkMatchHandler:_network_match_changed(new_match_owner_peer_id)
    printf("[NetworkMatchHandler] Network match changed. New match owner: %s", new_match_owner_peer_id)

    for peer_id, peer_data in pairs(self._data_by_peer) do
        peer_data.is_match_owner = false
    end

    if new_match_owner_peer_id then
        self._data_by_peer[new_match_owner_peer_id] = self:_create_data({
            leader_peer_id = new_match_owner_peer_id,
            is_match_owner = true,
        })
        self:_request_sync()
    elseif self._is_server then
        self._data_by_peer[self._my_peer_id].is_match_owner = true
    else
        self._data_by_peer[self._server_peer_id].is_match_owner = true
    end

    if self._is_server then
        self:send_rpc_down("rpc_network_match_changed", new_match_owner_peer_id or self._my_peer_id)
    end

    Managers.persistent_event:trigger("network_match_changed", new_match_owner_peer_id)
end

function NetworkMatchHandler:rpc_network_match_request_sync(channel_id)
    local requester_peer_id = CHANNEL_TO_PEER_ID[channel_id]
    printf("[NetworkMatchHandler] Peer %s requested sync", requester_peer_id)
    
    if VERBOSE_LOG then
        printf("[NetworkMatchHandler] Own data:\n%s", table.tostring(self._data_by_peer))
    end

    local requester_data = self._data_by_peer[requester_peer_id]
    if not requester_data then
        
        return
    end

    if requester_data.is_match_owner then
        self:sync_data_up()
        return
    end

    local my_peer_id = self._my_peer_id
    local my_peer_data = self._data_by_peer[my_peer_id]
    if my_peer_data.is_match_owner then
        self:sync_data_down_to(requester_peer_id)
        return
    elseif my_peer_data.leader_peer_id == requester_peer_id then
        self:sync_data_up()
        return
    elseif requester_data.leader_peer_id == my_peer_id then
        self:sync_data_down_to(requester_peer_id)
    else
        
        
        self:sync_data_to(requester_peer_id)
    end
end

function NetworkMatchHandler:_request_sync()
    printf("[NetworkMatchHandler] Requesting sync.")
    self:send_rpc_up("rpc_network_match_request_sync")
end

function NetworkMatchHandler:get_match_owner()
    for peer_id, peer_data in pairs(self._data_by_peer) do
        if peer_data.is_match_owner then
            return peer_id
        end
    end
end

function NetworkMatchHandler:is_match_owner()
    return self:get_match_owner() == self._my_peer_id
end

function NetworkMatchHandler:is_leader(optional_peer_id)
    local peer_id = optional_peer_id or self._my_peer_id
    return self:query_peer_data(peer_id, "leader_peer_id") == peer_id
end

function NetworkMatchHandler:synced_peers()
    return table.keys_if(self._data_by_peer, function(_, peer_data) return peer_data.is_synced end)
end

function NetworkMatchHandler:sync_data_up()
    local my_peer_id = self._my_peer_id
    for peer_id, peer_data in pairs(self._data_by_peer) do
        if peer_data.leader_peer_id == my_peer_id or peer_id == my_peer_id then
            local player_name, leader_peer_id, is_match_owner = peer_data.player_name, peer_data.leader_peer_id, peer_data.is_match_owner
            self:send_rpc_up("rpc_network_match_sync_player_data", peer_id, player_name, leader_peer_id, is_match_owner
                ,peer_data.versus_level 
            )
        end
    end
end

function NetworkMatchHandler:sync_data_down()
    for peer_id, peer_data in pairs(self._data_by_peer) do
        local player_name, leader_peer_id, is_match_owner = peer_data.player_name, peer_data.leader_peer_id, peer_data.is_match_owner
        self:send_rpc_down_except("rpc_network_match_sync_player_data", peer_id, peer_id, player_name, leader_peer_id, is_match_owner
            ,peer_data.versus_level 
        )
    end
end

function NetworkMatchHandler:sync_data_down_to(target_peer)
    local channel_id = PEER_ID_TO_CHANNEL[target_peer]
    if not channel_id then
        return
    end

    for peer_id, peer_data in pairs(self._data_by_peer) do
        if peer_id ~= target_peer then
            local player_name, leader_peer_id, is_match_owner = peer_data.player_name, peer_data.leader_peer_id, peer_data.is_match_owner
            RPC.rpc_network_match_sync_player_data(channel_id, peer_id, player_name, leader_peer_id, is_match_owner
                ,peer_data.versus_level 
            )
        end
    end
end

function NetworkMatchHandler:sync_data_to(target_peer)
    local channel_id = PEER_ID_TO_CHANNEL[target_peer]
    local my_data = self._data_by_peer[self._my_peer_id]
    RPC.rpc_network_match_sync_player_data(channel_id, self._my_peer_id, my_data.player_name, my_data.leader_peer_id, my_data.is_match_owner
        ,my_data.versus_level 
    )
end

function NetworkMatchHandler:send_rpc_up(rpc, ...)
    if self._server_peer_id ~= self._my_peer_id then
        local server_channel = PEER_ID_TO_CHANNEL[self._server_peer_id]
        if server_channel then
            RPC[rpc](server_channel, ...)
        end
    elseif self._propagate_peer_id then
        local propagate_channel = PEER_ID_TO_CHANNEL[self._propagate_peer_id]
        if propagate_channel then
            RPC[rpc](propagate_channel, ...)
        end
    end
end

function NetworkMatchHandler:can_propagate()
    return self._propagate_peer_id
end

function NetworkMatchHandler:send_rpc_others(rpc, ...)
    self:send_rpc_up(rpc, ...)
    self:send_rpc_down(rpc, ...)
end

function NetworkMatchHandler:send_rpc(rpc, peer_id, ...)
    local channel_id = PEER_ID_TO_CHANNEL[peer_id]
    RPC[rpc](channel_id, ...)
end

function NetworkMatchHandler:send_rpc_down(rpc, ...)
    self:send_rpc_down_except(rpc, nil, ...)
end

function NetworkMatchHandler:send_rpc_down_except(rpc, except_peer, ...)
    local my_peer_id = self._my_peer_id
    local im_match_host = self._data_by_peer[my_peer_id].is_match_owner

    for peer_id, peer_data in pairs(self._data_by_peer) do
        if peer_id ~= except_peer and peer_id ~= my_peer_id and (peer_data.leader_peer_id == my_peer_id or (peer_data.leader_peer_id == peer_id and im_match_host)) then
            local channel_id = PEER_ID_TO_CHANNEL[peer_id]
            if channel_id then
                RPC[rpc](channel_id, ...)
            end
        end
    end
end

function NetworkMatchHandler:send_rpc_down_except_if(rpc, except_peer, condition, ...)
    local my_peer_id = self._my_peer_id
    local im_match_host = self._data_by_peer[my_peer_id].is_match_owner

    for peer_id, peer_data in pairs(self._data_by_peer) do
        if peer_id ~= except_peer and condition(peer_id) and peer_id ~= my_peer_id and (peer_data.leader_peer_id == my_peer_id or (peer_data.leader_peer_id == peer_id and im_match_host)) then
            local channel_id = PEER_ID_TO_CHANNEL[peer_id]
            if channel_id then
                RPC[rpc](channel_id, ...)
            end
        end
    end
end

function NetworkMatchHandler:send_rpc_down_if(rpc, condition, ...)
    local my_peer_id = self._my_peer_id
    local im_match_host = self._data_by_peer[my_peer_id].is_match_owner

    for peer_id, peer_data in pairs(self._data_by_peer) do
        if condition(peer_id) and peer_id ~= my_peer_id and (peer_data.leader_peer_id == my_peer_id or (peer_data.leader_peer_id == peer_id and im_match_host)) then
            local channel_id = PEER_ID_TO_CHANNEL[peer_id]
            if channel_id then
                RPC[rpc](channel_id, ...)
            end
        end
    end
end

function NetworkMatchHandler:propagate_rpc(rpc, source_peer_id, ...)
    if self._propagate_peer_id then
        if self._propagate_peer_id == source_peer_id then
            self:send_rpc_down(rpc, ...)
            return
        end
        self:send_rpc_up(rpc, ...)
    end

    if self._is_server then
        self:send_rpc_down_except(rpc, source_peer_id, ...)
    end
end

function NetworkMatchHandler:propagate_rpc_if(rpc, source_peer_id, condition, ...)
    if self._propagate_peer_id then
        if self._propagate_peer_id == source_peer_id then
            self:send_rpc_down_if(rpc, condition, ...)
            return
        end
        self:send_rpc_up(rpc, ...)
    end

    if self._is_server then
        self:send_rpc_down_except_if(rpc, source_peer_id, condition, ...)
    end
end

function NetworkMatchHandler:_clear_non_session_peers()
    local lobby = self._lobby
    local members = lobby:members()
    local members_map = members:members_map()

    for peer_id in pairs(self._data_by_peer) do
        if not members_map[peer_id] then
            self._data_by_peer[peer_id] = nil
        end
    end
end

function NetworkMatchHandler:client_disconnected(peer_id)
    if self._data_by_peer[peer_id] then
        self:_store_data(peer_id)
    end
end

function NetworkMatchHandler:has_peer_data(peer_id)
    return self._data_by_peer[peer_id]
end

function NetworkMatchHandler:query_peer_data(peer_id, key, disallow_default)
    local peer_data = self._data_by_peer[peer_id]
    if peer_data then
        return peer_data[key]
    end

    return not disallow_default and self:default_data(key) or nil
end

function NetworkMatchHandler:default_data(key)
    return DEFAULT_DATA[key]
end

function NetworkMatchHandler:_try_unstore_data(peer_id)
    local stored_data = self._stored_data[peer_id]
    self._stored_data[peer_id] = nil
    return stored_data or self._data_by_peer[peer_id]
end

function NetworkMatchHandler:_store_data(peer_id)
    local data = self._data_by_peer[peer_id]
    data.is_synced = DEFAULT_DATA.is_synced
    data.is_match_owner = DEFAULT_DATA.is_match_owner
    data.leader_peer_id = DEFAULT_DATA.leader_peer_id
    self._stored_data[peer_id] = data
    self._data_by_peer[peer_id] = nil
end

function NetworkMatchHandler:_create_data(init_data)
    local data = table.shallow_copy(DEFAULT_DATA)
    if init_data then
        table.merge(data, init_data)
    end
    return data
end

function NetworkMatchHandler:destroy()
    Managers.persistent_event:trigger("network_match_terminated")
end
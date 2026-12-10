local rpcs = {
	"rpc_set_has_pending_quick_game",
}

QuickplayManager = class(QuickplayManager)

function QuickplayManager:init(loading_context, is_server)
    self._is_server = is_server
    self._has_pending_quick_game = false

    self._is_quick_game = not not loading_context.quickplay_bonus
    loading_context.quickplay_bonus = nil 

    if not is_server then
        
        self._joined_via_quickplay = self._is_quick_game

        
        local level_settings = LevelSettings[Managers.level_transition_handler:get_current_level_key()]
        if level_settings.hub_level then
            self:set_has_pending_quick_game(self._is_quick_game)
        end
    end
end


function QuickplayManager:is_quick_game()
    return self._is_quick_game
end
function QuickplayManager:set_is_weave_quick_game()
    
    
    
    self._is_quick_game = true
end


function QuickplayManager:set_has_pending_quick_game(value)
    
    if self._has_pending_quick_game ~= value and self._is_server and self._network_transmit then
        self._network_transmit:send_rpc_clients("rpc_set_has_pending_quick_game", value)
    end

    self._has_pending_quick_game = value
end
function QuickplayManager:has_pending_quick_game()
    return self._has_pending_quick_game
end


function QuickplayManager:on_round_start(network_event_delegate, event_manager, network_transmit)
	self:_register_rpcs(network_event_delegate, network_transmit)
end
function QuickplayManager:on_round_end()
	self:_unregister_rpcs()
end

function QuickplayManager:_register_rpcs(network_event_delegate, network_transmit)
	if not self._network_event_delegate then
		self._network_event_delegate = network_event_delegate
		network_event_delegate:register(self, unpack(rpcs))
        self._network_transmit = network_transmit
	end
end

function QuickplayManager:_unregister_rpcs()
	if self._network_event_delegate then
		self._network_event_delegate:unregister(self)
		self._network_event_delegate = nil
        self._network_transmit = nil
	end
end

function QuickplayManager:hot_join_sync(peer_id)
    if self._has_pending_quick_game then
        self._network_transmit:send_rpc("rpc_set_has_pending_quick_game", peer_id, true)
    end
end

function QuickplayManager:rpc_set_has_pending_quick_game(channel_id, value)
    if not self._joined_via_quickplay then
        self:set_has_pending_quick_game(value)
    end
end
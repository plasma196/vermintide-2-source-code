MatchmakingStateFriendClient = class(MatchmakingStateFriendClient)
MatchmakingStateFriendClient.NAME = "MatchmakingStateFriendClient"


local MatchmakingState = {
	Default = "Default",
	RequestingRegions = "RequestingRegions",
	CheckingLatency = "CheckingLatency",
	RequestingTicket = "RequestingTicket",
	CollectingTicket = "CollectingTicket",
}

local TimeoutWaitingForPing = 2
local PingCount = 3
local TimeOutCheckingLatency = 10



function MatchmakingStateFriendClient:init(params)
	self.wwise_world = params.wwise_world
	self.lobby = params.lobby
	self.network_transmit = params.network_transmit
	self._network_options = params.network_options
	self.params = params

	self._request_timer = 0
	self._lobby = params.lobby
end

function MatchmakingStateFriendClient:destroy()
end

function MatchmakingStateFriendClient:on_enter(state_context)
	self._game_server_data = nil
	self._state_context = state_context
	
	self._estimated_wait_time = -1
	self._state = MatchmakingState.Init
	self._region_latency = {}
	self._timeout = math.huge
	

	self._is_versus = state_context.mechanism == "versus"
	
end

function MatchmakingStateFriendClient:on_exit()
	local mechanism = Managers.mechanism:game_mechanism()
	local server_id = mechanism and mechanism.get_server_id and mechanism:get_server_id()

	if server_id then
		print("JOINING MATCH. SERVER NAME: " .. server_id)
	end

	
	if Managers.mechanism:game_mechanism().using_dedicated_servers then
		local _, aws_servers = Managers.mechanism:game_mechanism():using_dedicated_servers()
		if aws_servers then
			local network_client = Managers.mechanism:network_handler()
			if self._session_id and network_client.fail_reason then
				Managers.backend:get_interface("versus"):cancel_matchmaking(callback(self, "_cancel_matchmaking_cb"))
			end

			self._session_id = nil
			self._base_url = nil
		end
	end
	

	
end

function MatchmakingStateFriendClient:update(dt, t)
	if not Managers.state.game_mode then
		return
	end
	
	local level_key = Managers.state.game_mode:level_key()
	local level_settings = LevelSettings[ level_key ]

	if not level_settings.hub_level then
		return
	end

	
	local search_config = self._state_context.search_config
	if self._is_versus and Managers.venture.quickplay:has_pending_quick_game() then
		if self._state == MatchmakingState.Init then
			self._state = MatchmakingState.RequestingRegions
		elseif self._state  == MatchmakingState.RequestingRegions then
			self:_update_requesting_regions(dt, t)
		elseif self._state  == MatchmakingState.CheckingLatency then
			self:_update_checking_latency(dt, t)
		elseif self._state == MatchmakingState.RequestingTicket then
			self:_update_requesting_ticket(dt, t)
		end
	end
	







	local gamepad_active_last_frame = self._gamepad_active_last_frame
	local gamepad_active = Managers.input:is_device_active("gamepad")
		
	self._gamepad_active_last_frame = gamepad_active
end




















function MatchmakingStateFriendClient:_update_requesting_regions(dt, t)
	if self._requesting_regions then
		return
	end
	local interface = Managers.backend:get_interface("versus")
	if not interface then
		return
	end
	
	self._requesting_regions = true
	self._timeout = t + TimeOutCheckingLatency
	local cb = callback(self, "_request_regions_cb")
	interface:request_regions(cb)
end

function MatchmakingStateFriendClient:_request_regions_cb(result)
	if self._ignore_results then 
		return
	end

	if not result.success then
		return
	end
	self._regions = result.regions
	self._base_url = result.url

	self._state = MatchmakingState.CheckingLatency
end

function MatchmakingStateFriendClient:_update_checking_latency(dt, t)
	if self._timeout <= t then
		return
	end

	if self._requesting_latency then
		return
	end

	local interface = Managers.backend:get_interface("versus")
	if not interface then
		return
	end
	
	Managers.ping:ping_multiple_times(TimeoutWaitingForPing, self._regions, PingCount, callback(self, "_ping_cb"))
	self._requesting_latency = true
end

function MatchmakingStateFriendClient:_ping_cb(result, data)
	if self._ignore_results then 
		return
	end

	if not result then
		return
	end

	self._region_latency = data
	self._state = MatchmakingState.RequestingTicket
end

function MatchmakingStateFriendClient:_update_requesting_ticket(dt, t)
	local interface = Managers.backend:get_interface("versus")
	if not interface then
		return
	end

	
	local cb = callback(self, "_request_matchmaking_ticket_cb")
	interface:request_matchmaking_ticket(self._region_latency, cb)

	self._state = MatchmakingState.CollectingTicket
end

function MatchmakingStateFriendClient:_request_matchmaking_ticket_cb(result)
	if not Network.game_session() then
		
		return
	end

	if not result.success then
		if result.errorCode == 404 then






			
			local text = Localize("wrong_game_version") 
			Managers.simple_popup:queue_popup(text, Localize("popup_needs_restart_topic"), "confirm", Localize("button_ok"))
			
		end
		return 
	end

	self._base_url = result.url
	local packed_ticket = NetworkUtils.net_pack_flexmatch_ticket(result.ticket)
	self.network_transmit:send_rpc_server("rpc_matchmaking_ticket_response", packed_ticket)
	self._state = MatchmakingState.Default
end

function MatchmakingStateFriendClient:rpc_matchmaking_ticket_request()
	self._state = MatchmakingState.RequestingRegions
end

function MatchmakingStateFriendClient:rpc_matchmaking_queue_session_data(packed_session_id, eta)
	local session_id = NetworkUtils.unnet_pack_flexmatch_ticket(packed_session_id)
	self._session_id = session_id
	Managers.backend:get_interface("versus"):set_matchmaking_session_id(session_id)
	self._estimated_wait_time = eta
end

function MatchmakingStateFriendClient:_cancel_matchmaking_cb(result, code, headers, data)
	self._session_id = nil
end


function MatchmakingStateFriendClient:get_transition()
	if self._game_server_data then
		return "join_server", self._game_server_data
	end
end

function MatchmakingStateFriendClient:rpc_matchmaking_broadcast_game_server_ip_address(channel_id, ip_address)
	self._game_server_data = {
		server_info = {
			ip_port = ip_address
		}
	}
end

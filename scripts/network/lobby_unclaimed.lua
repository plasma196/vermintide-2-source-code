

LobbyUnclaimed = class(LobbyUnclaimed)
function LobbyUnclaimed:init() end
function LobbyUnclaimed:update(dt, t) end
function LobbyUnclaimed:_handle_state(dt, t) end
function LobbyUnclaimed:_handle_hosting(dt, t) end
function LobbyUnclaimed:lobby() end
function LobbyUnclaimed:is_host() end
function LobbyUnclaimed:unregister_rpcs() end
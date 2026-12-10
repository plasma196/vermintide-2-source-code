LobbyManager = class(LobbyManager)

function LobbyManager:init()
    self._lobbies = {}
    self._tags = {}
end

function LobbyManager:make_lobby(class, handle, tag, ...)
    fassert(not self._lobbies[handle], "[LobbyManager] Overwriting existing lobby with handle %s. Tag: %s", handle, self._tags[handle])
    local lobby = class:new(...)
    self._lobbies[handle] = lobby
    self._tags[handle] = tag
    return lobby
end

function LobbyManager:register_existing_lobby(lobby, handle, tag)
    fassert(not self._lobbies[handle], "[LobbyManager] Overwriting existing lobby with handle %s. Tag: %s", handle, self._tags[handle])
    self._lobbies[handle] = lobby
    self._tags[handle] = tag
end

function LobbyManager:move_lobby(old_handle, new_handle, tag)
    fassert(not self._lobbies[new_handle], "[LobbyManager] Overwriting existing lobby with handle %s. Existing tag: %s", new_handle, self._tags[old_handle])
    self._lobbies[new_handle] = self._lobbies[old_handle]
    self._tags[new_handle] = self._tags[old_handle] .. " -> " .. tag
    
    self._lobbies[old_handle] = nil
    self._tags[old_handle] = nil
    print("[LobbyManager] Renaming lobby %s to %s", old_handle, new_handle)
end

function LobbyManager:query_lobby(handle)
    return self._lobbies[handle]
end

function LobbyManager:get_lobby(handle)
    local lobby = self._lobbies[handle]
    if not lobby then
        ferror("[LobbyManager] Expected lobby with handle %s but found none. Existing lobbies:", handle, table.tostring(table.map_to_array(self._lobbies, function(h) return h .. ": " .. self._tags[h] end)))
    end

    return lobby
end

function LobbyManager:destroy_lobby(handle)
    local lobby = self:free_lobby(handle)
    lobby:destroy()
end

function LobbyManager:free_lobby(handle)
    local lobby = self._lobbies[handle]
    self._lobbies[handle] = nil
    return lobby
end
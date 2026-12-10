MockInputService = class(MockInputService)

function MockInputService:init()
    self._cursor_position = { -100000, -100000, -100000}
end

local KEYS = {
    left_press=true, 
    left_hold=true
}

function MockInputService:get(key)
    if key == "debug_pixeldistance" then
        return false
    elseif key == "cursor" then
        return self._cursor_position
    elseif KEYS[key] then
        return false
    end
    error(string.format("Wrong parameter %q", tostring(key)))
end

function MockInputService:is_blocked()
    return true
end


MockInputManager = class(MockInputManager)

function MockInputManager:init()    
    self._mock_input_service = MockInputService:new()
end

function MockInputManager:get_service()
    return self._mock_input_service
end




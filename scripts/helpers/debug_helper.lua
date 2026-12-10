
DebugHelper = DebugHelper or {}

function DebugHelper.remove_debug_stuff()
	Commands.script = function() end
	Commands.console = function() end
	Commands.game_speed = function() end
	Commands.fov = function() end
	Commands.free_flight_settings = function() end
	Commands.lag = function() end
	Commands.location = function() end
	Commands.next_level = function() end
end

function DebugHelper.enable_physics_dump()
	local physics_namespaces = { "PhysicsWorld", "Actor", "Mover" }

	for _, namespace in pairs(physics_namespaces) do
		local namespace_to_debug = _G[namespace]

		for func_name, func in pairs(namespace_to_debug) do
			if type(func) == "function" then
				namespace_to_debug[func_name] = function(...)
					local output = string.format("%s.%s() : ", namespace, func_name)
					print(output, select(2, ...))
					return func(...)
				end
			end
		end
	end
end
require "scripts/entity_system/systems/behaviour/nodes/bt_node"
local unit_alive = Unit.alive
local Profiler = Profiler

local function nop() 
end

BTSelector_shadow_skull = class( BTSelector_shadow_skull,BTNode )
BTSelector_shadow_skull.name = "BTSelector_shadow_skull"

function BTSelector_shadow_skull:init( ... )
	BTSelector_shadow_skull.super.init( self, ... )
	self._children = { }	
end

function BTSelector_shadow_skull:leave( unit, blackboard, t, reason )
	self:set_running_child(unit, blackboard, t, nil, reason)
end
	
function BTSelector_shadow_skull:run( unit, blackboard, t, dt )
	local Profiler_start, Profiler_stop = Profiler.start, Profiler.stop
	
	local child_running = self:current_running_child(blackboard)
	local children = self._children
	
	
	
	do
		local node_homing = children[1]
		local condition_result = unit_alive( blackboard.target_unit )

		if condition_result then
			self:set_running_child(unit, blackboard, t, node_homing, "aborted")
			
			Profiler_start("homing")
			local result, evaluate = node_homing:run(unit, blackboard, t, dt)
			Profiler_stop("homing")
			if result ~= "running" then
				self:set_running_child(unit, blackboard, t, nil, result)
			end
		
			if result ~= "failed" then
				return result, evaluate
			end
		elseif node_homing == child_running then
			self:set_running_child(unit, blackboard, t, nil, "failed")
		end
	end

end


	


function BTSelector_shadow_skull:add_child(node)
	self._children[#self._children + 1] = node
	
	
	
end

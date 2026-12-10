require "scripts/entity_system/systems/behaviour/nodes/bt_node"
local unit_alive = Unit.alive
local Profiler = Profiler

local function nop() 
end

BTSelector_chaos_spawn = class( BTSelector_chaos_spawn,BTNode )
BTSelector_chaos_spawn.name = "BTSelector_chaos_spawn"

function BTSelector_chaos_spawn:init( ... )
	BTSelector_chaos_spawn.super.init( self, ... )
	self._children = { }	
end

function BTSelector_chaos_spawn:leave( unit, blackboard, t, reason )
	self:set_running_child(unit, blackboard, t, nil, reason)
end
	
function BTSelector_chaos_spawn:run( unit, blackboard, t, dt )
	local Profiler_start, Profiler_stop = Profiler.start, Profiler.stop
	
	local child_running = self:current_running_child(blackboard)
	local children = self._children
	
	
	
	do
		local node_spawn = children[1]
		local condition_result = blackboard.spawn

		if condition_result then
			self:set_running_child(unit, blackboard, t, node_spawn, "aborted")
			
			Profiler_start("spawn")
			local result, evaluate = node_spawn:run(unit, blackboard, t, dt)
			Profiler_stop("spawn")
			if result ~= "running" then
				self:set_running_child(unit, blackboard, t, nil, result)
			end
		
			if result ~= "failed" then
				return result, evaluate
			end
		elseif node_spawn == child_running then
			self:set_running_child(unit, blackboard, t, nil, "failed")
		end
	end

	
	
	do
		local node_smartobject = children[2]
		local condition_result = nil
		if blackboard.keep_target then
			condition_result = false
		end
		if condition_result == nil then
			condition_result = BTConditions.at_smartobject( blackboard )
		end

		if condition_result then
			self:set_running_child(unit, blackboard, t, node_smartobject, "aborted")
			
			Profiler_start("smartobject")
			local result, evaluate = node_smartobject:run(unit, blackboard, t, dt)
			Profiler_stop("smartobject")
			if result ~= "running" then
				self:set_running_child(unit, blackboard, t, nil, result)
			end
		
			if result ~= "failed" then
				return result, evaluate
			end
		elseif node_smartobject == child_running then
			self:set_running_child(unit, blackboard, t, nil, "failed")
		end
	end

	
	
	do
		local node_stagger = children[3]
		local condition_result = nil
		if blackboard.stagger then
			if blackboard.stagger_prohibited then
				blackboard.stagger = false
			else
				condition_result = true
			end
		end

		if condition_result then
			self:set_running_child(unit, blackboard, t, node_stagger, "aborted")
			
			Profiler_start("stagger")
			local result, evaluate = node_stagger:run(unit, blackboard, t, dt)
			Profiler_stop("stagger")
			if result ~= "running" then
				self:set_running_child(unit, blackboard, t, nil, result)
			end
		
			if result ~= "failed" then
				return result, evaluate
			end
		elseif node_stagger == child_running then
			self:set_running_child(unit, blackboard, t, nil, "failed")
		end
	end

	
	
	do
		local node_victim_grabbed = children[4]
		local condition_result = blackboard.has_grabbed_victim

		if condition_result then
			self:set_running_child(unit, blackboard, t, node_victim_grabbed, "aborted")
			
			Profiler_start("victim_grabbed")
			local result, evaluate = node_victim_grabbed:run(unit, blackboard, t, dt)
			Profiler_stop("victim_grabbed")
			if result ~= "running" then
				self:set_running_child(unit, blackboard, t, nil, result)
			end
		
			if result ~= "failed" then
				return result, evaluate
			end
		elseif node_victim_grabbed == child_running then
			self:set_running_child(unit, blackboard, t, nil, "failed")
		end
	end

	
	
	do
		local node_has_target = children[5]
		local condition_result = unit_alive( blackboard.target_unit )

		if condition_result then
			self:set_running_child(unit, blackboard, t, node_has_target, "aborted")
			
			Profiler_start("has_target")
			local result, evaluate = node_has_target:run(unit, blackboard, t, dt)
			Profiler_stop("has_target")
			if result ~= "running" then
				self:set_running_child(unit, blackboard, t, nil, result)
			end
		
			if result ~= "failed" then
				return result, evaluate
			end
		elseif node_has_target == child_running then
			self:set_running_child(unit, blackboard, t, nil, "failed")
		end
	end

	
	
	local node_idle = children[6]
	self:set_running_child(unit, blackboard, t, node_idle, "aborted")
	
	Profiler_start("idle")
	local result, evaluate = node_idle:run(unit, blackboard, t, dt)
	Profiler_stop("idle")
	
	if result ~= "running" then
		self:set_running_child(unit, blackboard, t, nil, result)
	end

	if result ~= "failed" then
		return result, evaluate
	end
end


	
	
	
	
	
	


function BTSelector_chaos_spawn:add_child(node)
	self._children[#self._children + 1] = node
	
	
	
end

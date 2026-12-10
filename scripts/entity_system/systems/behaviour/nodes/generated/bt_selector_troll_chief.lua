require "scripts/entity_system/systems/behaviour/nodes/bt_node"
local unit_alive = Unit.alive
local Profiler = Profiler

local function nop() 
end

BTSelector_troll_chief = class( BTSelector_troll_chief,BTNode )
BTSelector_troll_chief.name = "BTSelector_troll_chief"

function BTSelector_troll_chief:init( ... )
	BTSelector_troll_chief.super.init( self, ... )
	self._children = { }	
end

function BTSelector_troll_chief:leave( unit, blackboard, t, reason )
	self:set_running_child(unit, blackboard, t, nil, reason)
end
	
function BTSelector_troll_chief:run( unit, blackboard, t, dt )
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
		local node_downed_sequence = children[3]
		local condition_result = blackboard.can_get_downed and blackboard.downed_state

		if condition_result then
			self:set_running_child(unit, blackboard, t, node_downed_sequence, "aborted")
			
			Profiler_start("downed_sequence")
			local result, evaluate = node_downed_sequence:run(unit, blackboard, t, dt)
			Profiler_stop("downed_sequence")
			if result ~= "running" then
				self:set_running_child(unit, blackboard, t, nil, result)
			end
		
			if result ~= "failed" then
				return result, evaluate
			end
		elseif node_downed_sequence == child_running then
			self:set_running_child(unit, blackboard, t, nil, "failed")
		end
	end

	
	
	do
		local node_stagger = children[4]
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

	
	
	do
		local node_move_to_goal = children[6]
		local condition_result = blackboard.goal_destination ~= nil

		if condition_result then
			self:set_running_child(unit, blackboard, t, node_move_to_goal, "aborted")
			
			Profiler_start("move_to_goal")
			local result, evaluate = node_move_to_goal:run(unit, blackboard, t, dt)
			Profiler_stop("move_to_goal")
			if result ~= "running" then
				self:set_running_child(unit, blackboard, t, nil, result)
			end
		
			if result ~= "failed" then
				return result, evaluate
			end
		elseif node_move_to_goal == child_running then
			self:set_running_child(unit, blackboard, t, nil, "failed")
		end
	end

	
	
	local node_idle = children[7]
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


	
	
	
	
	
	
	


function BTSelector_troll_chief:add_child(node)
	self._children[#self._children + 1] = node
	
	
	
end

require "scripts/entity_system/systems/behaviour/nodes/bt_node"
local unit_alive = Unit.alive
local Profiler = Profiler

local function nop() 
end

BTSelector_gutter_runner = class( BTSelector_gutter_runner,BTNode )
BTSelector_gutter_runner.name = "BTSelector_gutter_runner"

function BTSelector_gutter_runner:init( ... )
	BTSelector_gutter_runner.super.init( self, ... )
	self._children = { }	
end

function BTSelector_gutter_runner:leave( unit, blackboard, t, reason )
	self:set_running_child(unit, blackboard, t, nil, reason)
end
	
function BTSelector_gutter_runner:run( unit, blackboard, t, dt )
	local Profiler_start, Profiler_stop = Profiler.start, Profiler.stop
	
	local child_running = self:current_running_child(blackboard)
	local children = self._children
	
	
	
	do
		local node_falling = children[1]
		
		local condition_result = not blackboard.high_ground_opportunity and not blackboard.pouncing_target and (blackboard.is_falling or blackboard.fall_state ~= nil)

		if condition_result then
			self:set_running_child(unit, blackboard, t, node_falling, "aborted")
			
			Profiler_start("falling")
			local result, evaluate = node_falling:run(unit, blackboard, t, dt)
			Profiler_stop("falling")
			if result ~= "running" then
				self:set_running_child(unit, blackboard, t, nil, result)
			end
		
			if result ~= "failed" then
				return result, evaluate
			end
		elseif node_falling == child_running then
			self:set_running_child(unit, blackboard, t, nil, "failed")
		end
	end

	
	
	do
		local node_stagger = children[2]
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
		local node_spawn = children[3]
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
		local node_in_vortex = children[4]
		local condition_result = blackboard.in_vortex

		if condition_result then
			self:set_running_child(unit, blackboard, t, node_in_vortex, "aborted")
			
			Profiler_start("in_vortex")
			local result, evaluate = node_in_vortex:run(unit, blackboard, t, dt)
			Profiler_stop("in_vortex")
			if result ~= "running" then
				self:set_running_child(unit, blackboard, t, nil, result)
			end
		
			if result ~= "failed" then
				return result, evaluate
			end
		elseif node_in_vortex == child_running then
			self:set_running_child(unit, blackboard, t, nil, "failed")
		end
	end

	
	
	do
		local node_smartobject = children[5]
		local condition_result = nil
		if blackboard.jump_data then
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
		local node_ninja_vanish = children[6]
		local condition_result = blackboard.ninja_vanish

		if condition_result then
			self:set_running_child(unit, blackboard, t, node_ninja_vanish, "aborted")
			
			Profiler_start("ninja_vanish")
			local result, evaluate = node_ninja_vanish:run(unit, blackboard, t, dt)
			Profiler_stop("ninja_vanish")
			if result ~= "running" then
				self:set_running_child(unit, blackboard, t, nil, result)
			end
		
			if result ~= "failed" then
				return result, evaluate
			end
		elseif node_ninja_vanish == child_running then
			self:set_running_child(unit, blackboard, t, nil, "failed")
		end
	end

	
	
	do
		local node_quick_jump = children[7]
		local condition_result = blackboard.high_ground_opportunity

		if condition_result then
			self:set_running_child(unit, blackboard, t, node_quick_jump, "aborted")
			
			Profiler_start("quick_jump")
			local result, evaluate = node_quick_jump:run(unit, blackboard, t, dt)
			Profiler_stop("quick_jump")
			if result ~= "running" then
				self:set_running_child(unit, blackboard, t, nil, result)
			end
		
			if result ~= "failed" then
				return result, evaluate
			end
		elseif node_quick_jump == child_running then
			self:set_running_child(unit, blackboard, t, nil, "failed")
		end
	end

	
	
	do
		local node_approach_target = children[8]
		local t = Managers.time:time("game")
		local pounce_timer_is_finished = t > blackboard.initial_pounce_timer
	
		local condition_result = (blackboard.target_unit or blackboard.comitted_to_target) and pounce_timer_is_finished

		if condition_result then
			self:set_running_child(unit, blackboard, t, node_approach_target, "aborted")
			
			Profiler_start("approach_target")
			local result, evaluate = node_approach_target:run(unit, blackboard, t, dt)
			Profiler_stop("approach_target")
			if result ~= "running" then
				self:set_running_child(unit, blackboard, t, nil, result)
			end
		
			if result ~= "failed" then
				return result, evaluate
			end
		elseif node_approach_target == child_running then
			self:set_running_child(unit, blackboard, t, nil, "failed")
		end
	end

	
	
	do
		local node_skulking = children[9]
		local condition_result = unit_alive( blackboard.target_unit )

		if condition_result then
			self:set_running_child(unit, blackboard, t, node_skulking, "aborted")
			
			Profiler_start("skulking")
			local result, evaluate = node_skulking:run(unit, blackboard, t, dt)
			Profiler_stop("skulking")
			if result ~= "running" then
				self:set_running_child(unit, blackboard, t, nil, result)
			end
		
			if result ~= "failed" then
				return result, evaluate
			end
		elseif node_skulking == child_running then
			self:set_running_child(unit, blackboard, t, nil, "failed")
		end
	end

	
	
	do
		local node_abide = children[10]
		local condition_result = blackboard.secondary_target

		if condition_result then
			self:set_running_child(unit, blackboard, t, node_abide, "aborted")
			
			Profiler_start("abide")
			local result, evaluate = node_abide:run(unit, blackboard, t, dt)
			Profiler_stop("abide")
			if result ~= "running" then
				self:set_running_child(unit, blackboard, t, nil, result)
			end
		
			if result ~= "failed" then
				return result, evaluate
			end
		elseif node_abide == child_running then
			self:set_running_child(unit, blackboard, t, nil, "failed")
		end
	end

	
	
	local node_idle = children[11]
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


	
	
	
	
	
	
	
	
	
	
	


function BTSelector_gutter_runner:add_child(node)
	self._children[#self._children + 1] = node
	
	
	
end

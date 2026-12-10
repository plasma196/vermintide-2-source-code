
script_data.debug_state_machines = script_data.debug_state_machines or Development.parameter("debug_state_machines")

local no_write_meta = {
	__index = function(t, k)
		return nil
	end,
	__newindex = function(t, k, v)
		error( "FAIL : tried to set ["..k.."] to ["..tostring(v).."]")
	end,
}

GenericStateMachine = class(GenericStateMachine)

function GenericStateMachine:init(extension_init_context, unit, states, start_state)
	self.unit = unit

	self.debugging = false
end

function GenericStateMachine:post_init(states, start_state)
	self.states = states

	self.dummy_params = setmetatable({}, no_write_meta)
	self.dummy_state = setmetatable({name="dummy", update=function()end, on_exit=function()end}, no_write_meta)


	self.state_current = self.dummy_state
	self.state_next = start_state
	self.state_next_params = {}
end

function GenericStateMachine:update(unit, input, dt, context, t)
	if self.state_current ~= nil then
		Profiler.start(self.state_current.name)
		self.state_current:update(unit, input, dt, context, t)
		Profiler.stop(self.state_current.name)
	end

	if script_data.debug_state_machines then
		if self.state_next ~= nil then
			printf("Changing state from %s to %s on unit %s", self.state_current.name, self.state_next, self.unit)
			Debug.text("State: %s -> %s", self.state_current.name, self.state_next)
		else
			Debug.text("State: %s", self.state_current.name)
		end
	end

	if self.state_next ~= nil then
		local is_destroy = false
		self.state_current:on_exit(unit, input, dt, context, t, self.state_next, is_destroy)

		local state = self.states[self.state_next]
		state:on_enter(unit, input, dt, context, t, self.state_current.name, self.state_next_params or self.dummy_params)
		self.state_current = state

		self.state_next = nil
		self.state_next_params = nil
	end

	if self.debugging ~= script_data.debug_state_machines then
		self.debugging = not not script_data.debug_state_machines
		
	end
end

function GenericStateMachine:change_state(state_next, state_next_params)
	assert(self.state_next == nil , "next state is already set " )
	self.state_next = state_next
	self.state_next_params = state_next_params
end


function GenericStateMachine:exit_current_state(is_destroy)
	if self.state_current then
		local t = Managers.time:time("game")
		local input, context, next_state = nil
		local dt = nil 
		self.state_current:on_exit(self.unit, input, dt, context, t, next_state, is_destroy)
		self.state_current = nil
	end
end

function GenericStateMachine:current_state()
	return self.state_current and self.state_current.name or "none"
end

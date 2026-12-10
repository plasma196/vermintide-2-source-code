



require("scripts/ui/views/world_hero_previewer")

EndViewStateParadingVS = class(EndViewStateParadingVS)
EndViewStateParadingVS.NAME = "EndViewStateParadingVS"

function EndViewStateParadingVS:on_enter(params)
	self._parent = params.parent

	local context = params.context
	self._statistics_db = context.statistics_db
	self._profile_synchronizer = context.profile_synchronizer
	
	ShowCursorStack.show("EndViewStateParadingVS")

	self._parent:show_team()
end

function EndViewStateParadingVS:on_exit()
	ShowCursorStack.hide("EndViewStateParadingVS")
end


function EndViewStateParadingVS:update(dt, t)
	self._done = self._parent:parading_done(dt, t)
end


function EndViewStateParadingVS:done()
	return self._done
end


function EndViewStateParadingVS:exit()
	
end


function EndViewStateParadingVS:exit_done()
	return true
end
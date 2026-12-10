require "scripts/ui/views/level_end/states/end_view_state_summary"

EndViewStateSummaryVS = class(EndViewStateSummaryVS, EndViewStateSummary)
EndViewStateSummaryVS.NAME = "EndViewStateSummaryVS"

function EndViewStateSummaryVS:on_enter(params)
	self.super.on_enter(self, params)
end

function EndViewStateSummaryVS:_get_definitions()
	return local_require("scripts/ui/views/level_end/states/definitions/end_view_state_summary_deus_definitions")
end

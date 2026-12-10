require "scripts/ui/views/end_screens/base_end_screen_ui"
local definitions = local_require("scripts/ui/views/end_screens/versus_draw_end_screen_ui_definitions")

VersusDrawEndScreenUI = class(VersusDrawEndScreenUI, BaseEndScreenUI)

function VersusDrawEndScreenUI:init(ingame_ui_context, input_service, screen_context)
	VersusDrawEndScreenUI.super.init(self, ingame_ui_context, input_service, definitions)

end

function VersusDrawEndScreenUI:_start()
	local scenegraph_definition = definitions.scenegraph_definition
	local params = { draw_flags = self._draw_flags, wwise_world = self._wwise_world}

	self._draw_anim_id = self._ui_animator:start_animation("draw", self._widgets_by_name, scenegraph_definition, params)
end

function VersusDrawEndScreenUI:_update(dt)
	if self._completed then
		return
	end

	if self._draw_anim_id then
		if self._ui_animator:is_animation_completed(self._draw_anim_id) then
			self._draw_anim_id = nil
		end
	end

	if self._draw_anim_id == nil then
		if Managers.state.game_mode:setting("display_end_of_match_score_view") then
			
			local screen_name, screen_config, params = Managers.state.game_mode:get_end_of_round_screen_settings()
			Managers.ui:activate_end_screen_ui(screen_name, screen_config, params)
		else
			self:_on_completed()
		end
	end
end
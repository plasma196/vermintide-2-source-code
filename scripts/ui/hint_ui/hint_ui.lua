HintUI = class(HintUI)




function HintUI:init(ui_context, hint_name, hint_settings)
	self._ui_context = ui_context
	self._ui_renderer = ui_context.ui_renderer
	self._ui_top_renderer = ui_context.ui_top_renderer
	self._input_manager = ui_context.input_manager
	self._wwise_world = ui_context.wwise_world
	self._render_settings ={
		snap_pixel_positions = true,
		alpha_multiplier = 1,
	}
	self._hint_name = hint_name
	self._hint_settings = hint_settings
    self._hint_data = hint_settings.data
	self._animations = {}
	self:create_ui_elements()

	self._input_service_name = "hint_ui"
	self:setup_input()
	self.hint_id = 0

	self._has_widget_been_closed = false
end

function HintUI:destroy()
	if self._is_visible then self:hide() end
end


function HintUI:create_ui_elements()
	local settings = self._hint_settings
    local data = settings.data
	self._ui_scenegraph = UISceneGraph.init_scenegraph(data.definitions.scenegraph_definition)
	local widgets_by_name
	self._widgets, widgets_by_name = UIUtils.create_widgets(data.definitions.widget_definitions)
	self._widgets_by_name = widgets_by_name
	UIRenderer.clear_scenegraph_queue(self._ui_renderer)
	self._ui_animator = UIAnimator:new(self._ui_scenegraph, data.definitions.animation_definitions)
end



function HintUI:update(dt)
	if not self._is_visible then return end

	self:_handle_input(dt)
	self:_update_animations(dt)
	self:draw(dt)
end

function HintUI:_handle_input(dt)

end

function HintUI:draw(dt)
	local ui_top_renderer = self._ui_top_renderer
	local ui_scenegraph = self._ui_scenegraph
	local input_service = self:_get_input_service()
	local render_settings = self._render_settings
	local gamepad_active = Managers.input:is_device_active("gamepad")

	UIRenderer.begin_pass(ui_top_renderer, ui_scenegraph, input_service, dt, nil, render_settings)
	UIRenderer.draw_all_widgets(ui_top_renderer, self._widgets)
	UIRenderer.end_pass(ui_top_renderer)

	if gamepad_active and self._menu_input_description then
		self._menu_input_description:draw(ui_top_renderer, dt)
	end
end



function HintUI:show()
	assert(not self._is_visible)
	self._is_visible = true
	
end

function HintUI:hide()
	assert(self._is_visible)
	self._is_visible = false
	
end


function HintUI:exit_done()
	return not self._is_visible and self._has_widget_been_closed
end



function HintUI:_start_transition_animation(animation_name)
end

function HintUI:_update_animations(dt)
	local ui_animator = self._ui_animator
	ui_animator:update(dt)

	local animations = self._animations
	for animation_name, animation_id in pairs(animations) do
		if ui_animator:is_animation_completed(animation_id) then
			ui_animator:stop_animation(animation_id)
			animations[animation_name] = nil
		end
	end
end




function HintUI:acquire_input()
	local input_manager = self._input_manager
	if input_manager then
		ShowCursorStack.show("HintUI")
		input_manager:capture_input(ALL_INPUT_METHODS, 1, self._input_service_name, "HintUI")
	end
end


function HintUI:release_input()
	local input_manager = self._input_manager
	if input_manager then
		ShowCursorStack.hide("HintUI")
		input_manager:release_input(ALL_INPUT_METHODS, 1, self._input_service_name, "HintUI")
	end
end

function HintUI:setup_input()
	local input_manager = self._input_manager
	local service_name = self._input_service_name
	if input_manager then
		input_manager:create_input_service(service_name, "IngameMenuKeymaps", "IngameMenuFilters")
		input_manager:map_device_to_service(service_name, "keyboard")
		input_manager:map_device_to_service(service_name, "gamepad")
		input_manager:map_device_to_service(service_name, "mouse")
	end
end



function HintUI:_get_input_service()
	return Managers.input:get_service(self._input_service_name)
end

function HintUI:should_show()
	return not self._is_visible
end

function HintUI:is_hint_showing()
	return self._is_visible
end

function HintUI:start_animation(animation_name, widget, optional_params)
	local params = optional_params or { wwise_world = self._wwise_world, render_settings = self._render_settings }

	local animation_id = self._ui_animator:start_animation(animation_name, widget, self._hint_data.definitions.scenegraph_definition, params)
	local animation_key = animation_name
	self._animations[animation_key] = animation_id
	return animation_id
end

function HintUI:get_hint_name()
	return self._hint_name
end
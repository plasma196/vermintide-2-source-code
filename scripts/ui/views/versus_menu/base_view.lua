







BaseView = class(BaseView)



function BaseView:init(ingame_ui_context, definitions)
	fassert(definitions, "No definitions passed")
	fassert(definitions.scenegraph_definition, "No scenegraph in definitions")

	self._ingame_ui_context = ingame_ui_context
	self._world = ingame_ui_context.world
	self._ui_renderer = ingame_ui_context.ui_renderer
	self._ui_top_renderer = ingame_ui_context.ui_top_renderer
	self._render_settings = self._render_settings or {}
	
	local world = Managers.world:world("level_world")
	self._wwise_world = Managers.world:wwise_world(world)

	self._input_manager = ingame_ui_context.input_manager
	self._input_service_name = "ingame_menu"

	self._definitions = definitions
	self._retained_mode = not not definitions.retained_mode
	self._dirty = true

	self._animations = {}


end

function BaseView:destroy()
	
	
end



function BaseView:on_enter()
	ShowCursorStack.show("BaseView")

	local input_manager = self._input_manager
	local input_service_name = self._input_service_name
	input_manager:block_device_except_service(input_service_name, "keyboard", 1)
	input_manager:block_device_except_service(input_service_name, "mouse", 1)
	input_manager:block_device_except_service(input_service_name, "gamepad", 1)

	self:_create_ui_elements()
end

function BaseView:post_update_on_enter()
	 
end

function BaseView:on_exit()
	ShowCursorStack.hide("BaseView")
	
	local input_manager = self._input_manager
	input_manager:device_unblock_all_services("keyboard", 1)
	input_manager:device_unblock_all_services("mouse", 1)
	input_manager:device_unblock_all_services("gamepad", 1)

	self:_destroy_ui_elements()
end

function BaseView:post_update_on_exit()
	 
end



function BaseView:_create_ui_elements()

	local definitions = self._definitions

	local scenegraph_definition = definitions.scenegraph_definition 
	self._ui_scenegraph = UISceneGraph.init_scenegraph(scenegraph_definition)
	local widgets_by_name = {}
	self._widgets = UIUtils.create_widgets(definitions.widget_definitions, {}, widgets_by_name)
	local top_widget_definitions = definitions.top_widget_definitions 
	if top_widget_definitions then
		self._top_widgets = UIUtils.create_widgets(top_widget_definitions, {}, widgets_by_name)
	end
	self._widgets_by_name = widgets_by_name
	local animations = definitions.animations 
	if animations then
		self._ui_animator = UIAnimator:new(self._ui_scenegraph, definitions.animations)
	end
end

function BaseView:_destroy_ui_elements()
	if self._retained_mode then 
		UIUtils.destroy_widgets(self._ui_renderer, self._widgets_by_name)
	end

	self._ui_scenegraph = nil
	self._widgets = nil
	self._top_widgets = nil
	self._widgets_by_name = nil
	self._ui_animator = nil
end



function BaseView:post_update(dt, t)
	 
end

function BaseView:update(dt, t)


	
	local animator = self._ui_animator
	if animator then animator:update(dt, t) end

	
	if not self._retained_mode or self._dirty then
		self:_draw(dt, self:input_service())
		self._dirty = false
	end
end




function BaseView:_draw_widgets(ui_renderer, dt) end

function BaseView:_draw(dt, input_service)
	
	local ui_renderer = self._ui_renderer
	local ui_top_renderer = self._ui_top_renderer
	local ui_scenegraph = self._ui_scenegraph
	local render_settings = self._render_settings
	local alpha_multiplier = render_settings.alpha_multiplier or 1

	
	UIRenderer.begin_pass(ui_renderer, ui_scenegraph, input_service, dt, nil, render_settings)







	
	for i, widget in pairs(self._widgets) do
		render_settings.alpha_multiplier = widget.alpha_multiplier or alpha_multiplier
		UIRenderer.draw_widget(ui_renderer, widget)
	end

	
	render_settings.alpha_multiplier = alpha_multiplier
	self:_draw_widgets(ui_renderer, dt)

	UIRenderer.end_pass(ui_renderer)

	
	if self._top_widgets then
		UIRenderer.begin_pass(ui_top_renderer, ui_scenegraph, input_service, dt, nil, render_settings)
		for _, widget in pairs(self._top_widgets) do
			render_settings.alpha_multiplier = widget.alpha_multiplier or alpha_multiplier
			UIRenderer.draw_widget(ui_top_renderer, widget)
		end
		UIRenderer.end_pass(ui_top_renderer)
	end

	render_settings.alpha_multiplier = alpha_multiplier 
end



function BaseView:_start_animation(key, animation_name, widget, optional_params)
	local params = optional_params or { wwise_world = self._wwise_world, render_settings = self._render_settings }
	local scenegraph_definition = self._definitions.scenegraph_definition
	return self._ui_animator:start_animation(animation_name, widget, scenegraph_definition, params)
end



function BaseView:play_sound(event)
	return WwiseWorld.trigger_event(self._wwise_world, event)
end



function BaseView:input_service()
	return self._input_manager:get_service(self._input_service_name)
end



function BaseView:_set_widget_dirty(widget)
	widget.element.dirty = true
end

function BaseView:debug_set_definitions(definitions)
	self._definitions = definitions
end





local definitions = local_require("scripts/ui/dlc_versus/views/start_game_view/windows/definitions/start_game_window_versus_quickplay_definitions")

local scenegraph_definition = definitions.scenegraph_definition
local widget_definitions = definitions.widget_definitions
local animation_definitions = definitions.animation_definitions

local selector_input_definitions = definitions.selector_input_definitions

local START_GAME_INPUT = "refresh_press"
local SELECTION_INPUT = "confirm_press"

StartGameWindowVersusQuickplay = class(StartGameWindowVersusQuickplay)
StartGameWindowVersusQuickplay.NAME = "StartGameWindowVersusQuickplay"



function StartGameWindowVersusQuickplay:on_enter(params, offset)
	print("[StartGameViewWindow] Enter Substate StartGameWindowVersusQuickplay")

	self._parent = params.parent

	local ingame_ui_context = params.ingame_ui_context
	self._ingame_ui_context = ingame_ui_context
	self._ui_renderer = ingame_ui_context.ui_renderer
	self._ui_top_renderer = ingame_ui_context.ui_top_renderer

	self._input_manager = ingame_ui_context.input_manager 

	self._render_settings = { snap_pixel_positions = true }
	self._animations = {}



	self:_create_ui_elements(params, offset)









	self._input_index = params.input_index or 1
	self:_handle_new_selection(self._input_index)
	
	self._is_focused = false
	self._play_button_pressed = false

	self._previous_can_play = nil

	self._parent:change_generic_actions("versus_quickplay_default")

	self:_start_transition_animation("on_enter")
end

function StartGameWindowVersusQuickplay:_start_transition_animation(animation_name)
	local params = {
		render_settings = self._render_settings,
	}

	local widgets = {}
	local anim_id = self._ui_animator:start_animation(animation_name, widgets, scenegraph_definition, params)
	self._animations[animation_name] = anim_id
end

function StartGameWindowVersusQuickplay:_create_ui_elements(params, offset)
	self._ui_scenegraph = UISceneGraph.init_scenegraph(scenegraph_definition)

	self._widgets, self._widgets_by_name = UIUtils.create_widgets(definitions.widget_definitions)

	UIRenderer.clear_scenegraph_queue(self._ui_renderer)
	self._ui_animator = UIAnimator:new(self._ui_scenegraph, animation_definitions)

	if offset then
		local window_position = self._ui_scenegraph.window.local_position
		window_position[1] = window_position[1] + offset[1]
		window_position[2] = window_position[2] + offset[2]
		window_position[3] = window_position[3] + offset[3]
	end


end

function StartGameWindowVersusQuickplay:on_exit(params)
	print("[StartGameViewWindow] Exit Substate StartGameWindowVersusQuickplay")
	self._ui_animator = nil

	if self._play_button_pressed then
		params.input_index = nil
	else
		params.input_index = self._input_index
	end
end

function StartGameWindowVersusQuickplay:set_focus(focused)
	self._is_focused = focused
end

function StartGameWindowVersusQuickplay:update(dt, t)

	local gamepad_active = Managers.input:is_device_active("gamepad")
	self:_update_can_play()
	self:_update_animations(dt)
	self:_handle_gamepad_activity()
	self:_handle_input(dt, t)
	self:_update_play_button_texture(gamepad_active)
	self:_draw(dt)
end

function StartGameWindowVersusQuickplay:post_update(dt, t)
	
end

function StartGameWindowVersusQuickplay:_handle_gamepad_activity()
	local force_update = self.gamepad_active_last_frame == nil

	local mouse_active = Managers.input:is_device_active("mouse")
	if not mouse_active then
		if not self.gamepad_active_last_frame or force_update then
			self._input_index = 1

			local input_funcs = selector_input_definitions[self._input_index]
			if input_funcs and input_funcs.enter_requirements(self) then
				input_funcs.on_enter(self)
			end
			self.gamepad_active_last_frame = true
		end
	else
		if self.gamepad_active_last_frame or force_update then
			self.gamepad_active_last_frame = false

			local input_funcs = selector_input_definitions[self._input_index]
			input_funcs.on_exit(self)
		end
	end
end

function StartGameWindowVersusQuickplay:_update_can_play()
	local can_play, reason = self:_can_play()

	local play_button = self._widgets_by_name["play_button"]
	play_button.content.button_hotspot.disable_button = not can_play
	
	local quickplay_disabled_disclaimer = self._widgets_by_name["quickplay_disabled_disclaimer"]
	quickplay_disabled_disclaimer.content.visible = not can_play
	quickplay_disabled_disclaimer.content.text = reason

	if reason then
		local localize = Managers.localizer:exists(reason)
		quickplay_disabled_disclaimer.style.text.localize = localize
		quickplay_disabled_disclaimer.style.text_shadow.localize = localize
	end

	local input_desc = "versus_quickplay_default"
	if can_play then
		input_desc = "versus_quickplay_play"
	end
	
	if input_desc ~= self._prev_input_desc then
		self._parent:set_input_description(input_desc)
		
		self._prev_input_desc = input_desc
	end
end

function StartGameWindowVersusQuickplay:_handle_input(dt, t)
	if not self._is_focused then
		return
	end

	local parent = self._parent
	local input_service = parent:window_input_service()
	local mouse_active = Managers.input:is_device_active("mouse")
	local can_play = self:_can_play()

	if not mouse_active then
		
		local input_index = self._input_index
		local input_change = nil
		if input_service:get("move_down") then
			input_index = input_index + 1
			input_change = 1
		elseif input_service:get("move_up") then
			input_index = input_index - 1
			input_change = -1
		else
			local input_funcs = selector_input_definitions[input_index]
			input_funcs.update(self, input_service, can_play, dt, t)
		end

		if input_index ~= self._input_index then
			self:_gamepad_selector_input_func(input_index, input_change)
		end

		
		if can_play then
			if input_service:get(START_GAME_INPUT) then








				self._parent:play(t, "versus_quickplay") 
			end
		end
	else
		
		local widgets_by_name = self._widgets_by_name
		for i=1, #selector_input_definitions do
			local widget_name = selector_input_definitions[i].widget_name
			local widget = widgets_by_name[widget_name]
			local is_selected = widget.content.is_selected
			if widget_name == "play_button" then
				
				if self:_can_play() then
					if not is_selected and UIUtils.is_button_hover_enter(widgets_by_name.play_button) then
						self:_handle_new_selection(i)
						self:_play_sound("Play_hud_hover")
					end
					if UIUtils.is_button_pressed(widgets_by_name.play_button) then
						self:_option_selected(widget_name, "play_button", t)
					end
				end
			end
		end
	end

	
	local consume = true
	if input_service:get("right_stick_press", consume) then
		parent:set_window_input_focus("versus_additional_quickplay_settings")
	end
end

function StartGameWindowVersusQuickplay:_play_sound(event)
	return self._parent:play_sound(event)
end

function StartGameWindowVersusQuickplay:_can_play()
	
	if MODDED_REALM then
		return false, "versus_disabled_in_modded_realm_disclaimer"
	end
	














	local quickplay_enabled, disabled_reason = Managers.backend:get_interface("versus"):matchmaking_enabled("quickplay")
	if not quickplay_enabled then
		disabled_reason = disabled_reason or "Temporarily disabled"
		return false, disabled_reason
	end

	return true
end

function StartGameWindowVersusQuickplay:_option_selected(widget_name, button_name,t)
	if widget_name == "play_button" then








		self._parent:play(t, "versus_quickplay") 
	else
		ferror("Unknown selector_input_definition: %s", widget_name)
	end
end

function StartGameWindowVersusQuickplay:_verify_selection_index(input_index, input_change)
	local verified_index = self._input_index

	local num_inputs = #selector_input_definitions
	input_index = math.clamp(input_index, 1, num_inputs)
	if not input_change then
		return input_index
	end

	local input_funcs = selector_input_definitions[input_index]
	while( input_funcs and (input_index < num_inputs) and not input_funcs.enter_requirements(self) ) do
		input_index = input_index + input_change
		input_funcs = selector_input_definitions[input_index]
	end

	if input_funcs and input_funcs.enter_requirements(self) then
		verified_index = input_index
	end

	return verified_index
end

function StartGameWindowVersusQuickplay:_gamepad_selector_input_func(input_index, input_change)
	local mouse_active = Managers.input:is_device_active("mouse")
	input_index = self:_verify_selection_index(input_index, input_change)

	if self._input_index ~= input_index and not mouse_active then
		self._parent:play_sound("play_gui_lobby_button_02_mission_act_click")
		if self._input_index then
			local input_funcs = selector_input_definitions[self._input_index]
			input_funcs.on_exit(self)
		end

		local input_funcs = selector_input_definitions[input_index]
		input_funcs.on_enter(self)
	end

	self._input_index = input_index
end

function StartGameWindowVersusQuickplay:_handle_new_selection(input_index, input_change)
	local num_inputs = #selector_input_definitions
	input_index = math.clamp(input_index, 1, num_inputs)

	local widgets_by_name = self._widgets_by_name
	for i=1, #selector_input_definitions do
		local widget_name = selector_input_definitions[i].widget_name
		local widget = widgets_by_name[widget_name]
		local is_selected = (i==input_index) and self._gamepad_active
		widget.content.is_selected = is_selected
	end

	self._input_index = input_index
end

function StartGameWindowVersusQuickplay:_update_animations(dt)
	local ui_animator = self._ui_animator
	ui_animator:update(dt)
	if not Managers.input:is_device_active("gamepad") then
		self:_update_button_animations(dt)
	end

	local animations = self._animations
	for animation_name, animation_id in pairs(animations) do
		if ui_animator:is_animation_completed(animation_id) then
			ui_animator:stop_animation(animation_id)
			animations[animation_name] = nil
		end
	end

	local widgets_by_name = self._widgets_by_name
	UIWidgetUtils.animate_play_button(widgets_by_name.play_button, dt)
end

function StartGameWindowVersusQuickplay:_update_button_animations(dt)
	local widgets_by_name = self._widgets_by_name
end

function StartGameWindowVersusQuickplay:_draw(dt)
	local ui_top_renderer = self._ui_top_renderer
	local ui_scenegraph = self._ui_scenegraph
	local input_service = self._parent:window_input_service()
	local render_settings = self._render_settings
	local parent_scenegraph_id = nil

	UIRenderer.begin_pass(ui_top_renderer, ui_scenegraph, input_service, dt, parent_scenegraph_id, render_settings)
	UIRenderer.draw_all_widgets(ui_top_renderer, self._widgets)
	UIRenderer.end_pass(ui_top_renderer)
end

function StartGameWindowVersusQuickplay:_update_play_button_texture(gamepad_active)
	local widgets_by_name = self._widgets_by_name
	if self._gamepad_active ~= gamepad_active then
		self._gamepad_active = gamepad_active
		if gamepad_active then
			local input_service = self._parent:window_input_service()
			local input_action = "refresh"
			local button_texture_data = UISettings.get_gamepad_input_texture_data(input_service, input_action, gamepad_active)
			if button_texture_data then
				widgets_by_name.play_button.content.texture_icon_id = button_texture_data.texture
			end
		else
			widgets_by_name.play_button.content.texture_icon_id = "options_button_icon_quickplay"
		end
		self:_handle_new_selection(self._input_index)
	end
end
local settings = local_require "scripts/game_state/title_screen_substates/win32/state_title_screen_main_menu_settings"

StateTitleScreenMainMenu = class(StateTitleScreenMainMenu)
StateTitleScreenMainMenu.NAME = "StateTitleScreenMainMenu"



function StateTitleScreenMainMenu:on_enter( params )
	self._params = params
	self._world = params.world
	self._viewport = params.viewport 
	self._title_start_ui = params.ui
	self._auto_start = params.auto_start
	params.auto_start = nil

	if script_data.honduras_demo then
		Wwise.set_state( "menu_mute_ingame_sounds", "false" )
	end

	self._setup_sound()
	self:_init_menu_views()
	self:_setup_menu_options()

	self.parent:show_menu(true)
	self._title_start_ui:disable_input(false)
	Managers.transition:hide_loading_icon()
end

function StateTitleScreenMainMenu:_check_prologue_status()
	local success = true
	local has_completed_tutorial = Managers.backend:get_user_data("has_completed_tutorial") or SaveData.has_completed_tutorial or false
	if has_completed_tutorial or script_data.disable_tutorial_at_start then
		success = false
	else
		self._input_disabled = true
		Managers.transition:show_loading_icon(false)
		self._title_start_ui:disable_input(true)
	
		self._new_state = StateTitleScreenLoadSave
	end	
	
	return success
end

function StateTitleScreenMainMenu:_start_game(level_key)
	local is_tutorial = level_key == "prologue"
	self.parent.parent.loading_context.restart_network = true
	self.parent.parent.loading_context.level_key = level_key
	self.parent.parent.loading_context.play_trailer = is_tutorial or Application.user_setting("play_intro_cinematic")
	self.parent.parent.loading_context.force_run_tutorial = is_tutorial
	self.parent.parent.loading_context.first_time = is_tutorial
	
	Managers.level_transition_handler:set_next_level(level_key)
	Managers.level_transition_handler:promote_next_level_data()

	local current_mechanism_name
	if Managers.mechanism then
		current_mechanism_name = Managers.mechanism:current_mechanism_name()
		Managers.mechanism:destroy()
	end

	Managers.mechanism = GameMechanismManager:new(current_mechanism_name)

	self._input_disabled = true
	Managers.transition:show_loading_icon(false)
	self._title_start_ui:disable_input(true)
	self._title_start_ui:view_activated(true)

	self._new_state = StateTitleScreenLoadSave
end

function StateTitleScreenMainMenu:_quit_game()
	self._popup_id = Managers.popup:queue_popup(Localize("quit_game_popup_text"), Localize("popup_exit_game_topic"), "end_game", Localize("popup_choice_yes"), "cancel", Localize("popup_choice_no"))
end

function StateTitleScreenMainMenu:_initiate_quit_game()
	self._input_disabled = true
	self._title_start_ui:disable_input(true)
	Managers.transition:fade_in(GameSettings.transition_fade_in_speed, callback(self, "cb_quit_game"))
end

function StateTitleScreenMainMenu:cb_quit_game()
	Boot.quit_game = true
end

function StateTitleScreenMainMenu:_setup_menu_options()
	local menu_layout = settings.create_menu_layout(self)
	self._title_start_ui:create_menu_options(menu_layout)


end

function StateTitleScreenMainMenu:_setup_sound()
	local master_bus_volume = Application.user_setting("master_bus_volume") or 90
	local music_bus_volume = Application.user_setting("music_bus_volume") or 90
	
	local wwise_world
	if GLOBAL_MUSIC_WORLD then
		wwise_world = MUSIC_WWISE_WORLD
	else
		local music_world = Managers.world:world("music_world")
		wwise_world = Managers.world:wwise_world(music_world)
	end
	
	WwiseWorld.set_global_parameter(wwise_world, "master_bus_volume", master_bus_volume)
	Managers.music:set_master_volume(master_bus_volume)
	
	Managers.music:set_music_volume(music_bus_volume)
end

function StateTitleScreenMainMenu:cb_camera_animation_complete()
	ShowCursorStack.show("StateTitleScreenMainMenu")
	self._title_start_ui:activate_career_ui(true)
end

function StateTitleScreenMainMenu:cb_camera_animation_complete_back()
	self._new_state = StateTitleScreenMain
end

function StateTitleScreenMainMenu:_init_menu_views()
	local ui_renderer = self._title_start_ui:get_ui_renderer()
	local view_context = {
		ui_renderer = ui_renderer,
		ui_top_renderer = ui_renderer,
		input_manager = Managers.input,
		world_manager = Managers.world,
		in_title_screen = true,
	}
	

	self._views = {
		credits_view = CreditsView:new(view_context),
		options_view = OptionsView:new(view_context),
		cinematics_view = CinematicsView:new(view_context),
	}
	ShowCursorStack.show("StateTitleScreenMainMenu")

	for name, view in pairs(self._views) do
		view.exit = function()
			self:exit_current_view()
		end
	end
end

function StateTitleScreenMainMenu:update(dt, t)






	local active_view = self._active_view
	if self._auto_start and (Development.parameter("auto_host_level") or Development.parameter("auto_join") or Development.parameter("deus_auto_host") or Development.parameter("vs_auto_search") or Development.parameter("weave_name")) then
		self._input_disabled = true
		Managers.transition:show_loading_icon(false)
		self._title_start_ui:disable_input(true)
		self._new_state = StateTitleScreenLoadSave
		self._auto_start = nil
	elseif self._auto_start and Development.parameter("skip_splash") then
		local index = 1
		self._title_start_ui:_activate_menu_widget(index)
		self._auto_start = nil
	elseif active_view then
		Profiler.start(active_view)
		self._views[active_view]:update(dt, t)
		Profiler.stop(active_view)
	end

	local title_start_ui = self._title_start_ui
	title_start_ui:update(dt, t)
		
	if not self._input_disabled then
		local input_service = Managers.input:get_service("main_menu")
		if input_service:get("back") then
			self:_close_menu()
		end
	end

	self:_handle_popups()

	return self._new_state
end

function StateTitleScreenMainMenu:_handle_popups()
	if not self._popup_id then
		return
	end

	local result = Managers.popup:query_result(self._popup_id)
	if result then
		self._popup_id = nil
		self:_handle_popup_result(result)
	end
end

function StateTitleScreenMainMenu:_handle_popup_result(result)
	if result == "end_game" then
		self:_initiate_quit_game()
	
	elseif result == "confirm_update_offline_data" then
		self._input_disabled = true
		self._title_start_ui:disable_input(true)
		Managers.transition:show_loading_icon(false)
		print("[StateTitleScreenMainMenu] Updating offline data...")
		PlayfabBackendSaveDataUtils.update_offline_data(callback(self, "cb_offline_data_updated"))
	
	end
end


function StateTitleScreenMainMenu:_request_update_offline_data()
	self._popup_id = Managers.popup:queue_popup(Localize("popup_update_offline_data"), Localize("popup_update_offline_data_header"), "confirm_update_offline_data", Localize("popup_choice_yes"), "cancel_update_offline_data", Localize("popup_choice_no"))
end

function StateTitleScreenMainMenu:cb_offline_data_updated(success)
	if success then
		print("[StateTitleScreenMainMenu] Offline data update SUCCESS")

		
		Managers.backend:reset()
		self._new_state = StateTitleScreenInitNetwork

		return
	end

	
	print("[StateTitleScreenMainMenu] Offline data update ERROR")

	self._input_disabled = false
	self._title_start_ui:disable_input(false)
	Managers.transition:hide_loading_icon()

	
	self:_setup_menu_options()
end


function StateTitleScreenMainMenu:_close_menu()
	self.parent:show_menu(false)
	self._title_start_ui:set_start_pressed(false)
	self._title_start_ui:disable_input(false)
	self._closing_menu = true
	Managers.transition:hide_loading_icon()
	Managers.transition:force_fade_in()
	Managers.transition:fade_out( GameSettings.transition_fade_in_speed * 2 )

	self._new_state = StateTitleScreenMain
end

function StateTitleScreenMainMenu:on_exit()
	for k, view in pairs(self._views) do
		if view.destroy then
			view:destroy()
		end
	end
	self._views = nil
	ShowCursorStack.hide("StateTitleScreenMainMenu")
end


function StateTitleScreenMainMenu:cb_fade_in_done(level_key, profile_name)
	self._new_state = StateTitleScreenLoadSave
	self.parent.parent.loading_context.restart_network = true
	self.parent.parent.loading_context.level_key = level_key
	self.parent.parent.loading_context.play_trailer = level_key == "prologue" or Application.user_setting("play_intro_cinematic")

	if level_key == "tutorial" then
		Managers.backend:make_tutorial()
		self.parent.parent.loading_context.wanted_profile_index = 4 
	elseif script_data.honduras_demo then
		self.parent.parent.loading_context.wanted_profile_index = profile_name and FindProfileIndex( profile_name ) or DemoSettings.wanted_profile_index
		GameSettingsDevelopment.disable_free_flight = DemoSettings.disable_free_flight
		GameSettingsDevelopment.disable_intro_trailer = DemoSettings.disable_intro_trailer
	end
end

function StateTitleScreenMainMenu:_activate_view(new_view)
	self._active_view = new_view
	local views = self._views
	assert(views[new_view])

	
	if new_view and views[new_view] and views[new_view].on_enter then
		views[new_view]:on_enter()

		self._input_disabled = true
		self._title_start_ui:disable_input(true)
		self._title_start_ui:view_activated(true)
	end
end

function StateTitleScreenMainMenu:exit_current_view()
	local active_view = self._active_view
	local views = self._views
	assert(active_view)

	
	if views[active_view] and views[active_view].on_exit then
		views[active_view]:on_exit()

		self._input_disabled = false
		self._title_start_ui:disable_input(false)
		self._title_start_ui:view_activated(false)
	end

	self._active_view = nil

	local input_manager = Managers.input
	input_manager:block_device_except_service("main_menu", "gamepad", 1)
end

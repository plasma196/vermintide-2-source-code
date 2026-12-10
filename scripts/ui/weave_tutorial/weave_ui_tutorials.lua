










local start_onboarding = 0
local before_first_weave = 4
local after_first_weave = 7
local after_second_weave = 9

require("scripts/ui/weave_tutorial/custom_popups/new_ui_popup")



WeaveUITutorials = WeaveUITutorials or {}
WeaveUITutorials.forge_initial = {
	onboarding_step = start_onboarding,
	ui_onboarding_bit = 2^0,

	popup_title = "menu_weave_tutorial_athanor_01_title",
	popup_sub_title = "menu_weave_tutorial_athanor_01_subtitle",
	popup_body = "menu_weave_tutorial_athanor_01_body",
}
WeaveUITutorials.book_initial = {
	onboarding_step = start_onboarding,
	ui_onboarding_bit = 2^1,

	popup_title = "menu_weave_tutorial_weave_selection_01_title",
	popup_sub_title = "menu_weave_tutorial_weave_selection_01_subtitle",
	popup_body = "menu_weave_tutorial_weave_selection_01_body",
}
WeaveUITutorials.forge_weapon = {
	onboarding_step = start_onboarding,
	ui_onboarding_bit = 2^2,

	popup_title = "menu_weave_tutorial_weapon_selection_01_title",
	popup_sub_title = "menu_weave_tutorial_weapon_selection_01_subtitle",
	popup_body = "menu_weave_tutorial_weapon_selection_01_body",
}
WeaveUITutorials.equip_weapon = {
	onboarding_step = start_onboarding,
	ui_onboarding_bit = 2^3,

	delay = 1.0, 
	
	popup_title = "menu_weave_tutorial_weapon_selection_02_title",
	popup_sub_title = "menu_weave_tutorial_weapon_selection_02_subtitle",
	popup_body = "menu_weave_tutorial_weapon_selection_02_body",
}
WeaveUITutorials.amulet = {
	onboarding_step = after_first_weave,
	ui_onboarding_bit = 2^4,

	popup_title = "menu_weave_tutorial_athanor_02_title",
	popup_sub_title = "menu_weave_tutorial_athanor_02_subtitle",
	popup_body = "menu_weave_tutorial_athanor_02_body",
}
WeaveUITutorials.temper_item = {
	onboarding_step = after_first_weave,
	ui_onboarding_bit = 2^5,
	
	delay = 1.0, 
	
	popup_title = "menu_weave_tutorial_item_01_title",
	popup_sub_title = "menu_weave_tutorial_item_01_subtitle",
	popup_body = "menu_weave_tutorial_item_01_body",
}
WeaveUITutorials.mastery = {
	onboarding_step = after_first_weave,
	ui_onboarding_bit = 2^6,

	delay = 1.0, 

	popup_title = "menu_weave_tutorial_item_02_title",
	popup_sub_title = "menu_weave_tutorial_item_02_subtitle",
	popup_body = "menu_weave_tutorial_item_02_body",
}
WeaveUITutorials.upgrade_forge = {
	onboarding_step = after_second_weave,
	ui_onboarding_bit = 2^7,

	popup_title = "menu_weave_tutorial_athanor_03_title",
	popup_sub_title = "menu_weave_tutorial_athanor_03_subtitle",
	popup_body = "menu_weave_tutorial_athanor_03_body",
}
WeaveUITutorials.forge_upgrade = {
	onboarding_step = after_second_weave,
	ui_onboarding_bit = 2^8,
}
WeaveUITutorials.requirements_not_met = {
	onboarding_step = 0,
	ui_onboarding_bit = 0,
	
	popup_title = "menu_weave_area_locked_title",
	popup_body = "menu_weave_area_locked_body",
}

WeaveUITutorials.twitch_not_supported_for_weaves = {
	onboarding_step = 0,
	ui_onboarding_bit = 0,
	
	popup_title = "menu_weave_play_title",
	popup_body = "menu_weave_area_locked_twitch_body",
	optional_button_2 = "input_description_disconnect",
	optional_button_2_func = function(self)
		local twitch_connection = Managers.twitch and (Managers.twitch:is_connected() or Managers.twitch:is_activated())
		if twitch_connection then		 
			Managers.twitch:disconnect()
		end
	end,
	optional_button_2_input_actions = {
		actions = {
			{
				priority = 1,
				input_action = "special_1",
				description_text = "input_description_disconnect",
			},
		},
	},
}

WeaveUITutorials.twitch_not_supported_for_weaves_client = {
	onboarding_step = 0,
	ui_onboarding_bit = 0,
	
	popup_title = "menu_weave_play_title",
	popup_body = "menu_weave_area_locked_twitch_client_body",
}

WeaveUITutorials.chat_info = {
	onboarding_step = 0,
	ui_onboarding_bit = 0,
	
	popup_title = "menu_chat_info_title",
	popup_body = "menu_chat_info_descripttion",
}

WeaveUITutorials.weave_quickplay_desc = {
	onboarding_step = 0,
	ui_onboarding_bit = 0,
	
	popup_title = "start_game_window_weave_quickplay_title",
	popup_body = "menu_weave_quick_play_body",
}

WeaveUITutorials.ranked_weave_desc = {
	onboarding_step = 0,
	ui_onboarding_bit = 0,
	
	popup_title = "start_game_window_ranked_weave_title",
	popup_body = "menu_ranked_weaves_body",
}

WeaveUITutorials.new_ui_disclaimer = {
	onboarding_step = 0,
	ui_onboarding_bit = 0,
	custom_popup = "NewUIPopup"
}
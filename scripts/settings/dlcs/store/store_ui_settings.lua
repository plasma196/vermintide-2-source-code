local settings = DLCSettings.store

settings.hero_view = {
	store = {
		filename = "scripts/ui/views/hero_view/states/hero_view_state_store",
	},
}
settings.hero_view_settings_by_screen = {
	{
		name = "store",
		state_name = "HeroViewStateStore",
		camera_position = {0,0,0},
		camera_rotation = {0,0,0},
		draw_background_world = false,
		hotkey_disabled = false,
	},
}
settings.controller_settings = {
	IngameMenuKeymaps = {
		win32 = {
			hotkey_store = { "keyboard", 	"p", 	"pressed" },
		},
	},
}
settings.hotkey_mapping = {
	hotkey_store = {
		view = "hero_view",
		in_transition = "hero_view_force",
		in_transition_menu = "hero_view",
		transition_state = "store",
		disable_for_mechanism = {
			adventure = {
				not_matchmaking = false,
				matchmaking = false,
				matchmaking_ready = true
			},
			versus = {
				not_matchmaking = false,
				matchmaking = false,
				matchmaking_ready = true
			},
			deus = {
				not_matchmaking = false,
				matchmaking = false,
				matchmaking_ready = true
			},
		},

		error_message = "matchmaking_ready_interaction_message_store",
	},
}
settings.store_state_filenames = {
	"scripts/ui/ui_widgets_store",
	"scripts/settings/store_dlc_settings",
	"scripts/settings/store_bundle_layouts",
	"scripts/settings/store_bundle_featured_settings",
	"scripts/settings/store_layout",
	"scripts/ui/views/store_welcome_popup",
	"scripts/ui/views/store_item_purchase_popup",

	"scripts/ui/views/store_login_rewards_popup",
	"scripts/ui/views/hero_view/states/store_window_layout",
	"scripts/ui/views/hero_view/windows/store/store_window_item_list",
	"scripts/ui/views/hero_view/windows/store/store_window_panel",
	"scripts/ui/views/hero_view/windows/store/store_window_background",
	"scripts/ui/views/hero_view/windows/store/store_window_category_list",
	"scripts/ui/views/hero_view/windows/store/store_window_item_preview",
	"scripts/ui/views/hero_view/windows/store/store_window_path_title",
	"scripts/ui/views/hero_view/windows/store/store_window_featured",
	"scripts/ui/views/hero_view/windows/store/store_window_item_details",
	"scripts/ui/views/hero_view/windows/store/store_window_category_item_list",
}
settings.ui_materials_in_inn = {
	"materials/ui/ui_1080p_store_menu",
}
settings.ui_texture_settings = {
	filenames = {
		"scripts/ui/atlas_settings/gui_store_menu_atlas",
	},
	atlas_settings = {
		store_menu_atlas = {
			material_name = "gui_store_menu_atlas",
			masked_material_name = "gui_store_menu_atlas_masked",
			saturated_material_name = "gui_store_menu_atlas_saturated",
			masked_saturated_material_name = "gui_store_menu_atlas_masked_saturated",
			masked_point_sample_material_name = "gui_store_menu_atlas_point_sample_masked",
			point_sample_material_name = "gui_store_menu_atlas_point_sample",
			offscreen_material_name = "gui_store_menu_atlas_offscreen",
			masked_offscreen_material_name = "gui_store_menu_atlas_masked_offscreen",
			masked_point_sample_offscreen_material_name = "gui_store_menu_atlas_point_sample_masked_offscreen",
			point_sample_offscreen_material_name = "gui_store_menu_atlas_point_sample_offscreen",
			saturated_offscreen_material_name = "gui_store_menu_atlas_saturated",
		},
	},
	single_textures = {
		"dlc_store_banner_bogenhafen",
		"dlc_store_banner_premium",
		"dlc_store_banner_holly",
		"dlc_store_banner_wom",
	},
}

settings.currency_ui_settings = {
	["SM"] = {
		currency_type = "SM",
		icon_big = "store_icon_currency_ingame_big",
		icon_small = "store_icon_currency_ingame",
		name = "menu_store_panel_currency_tooltip_title",
		frame = "button_frame_01_gold",
		background_ui_settings = {
			texture = "menu_frame_bg_07",
			size = { 512, 256 },
		},
		
		tooltip_title = "menu_store_panel_currency_tooltip_title", 
		tooltip_description = "menu_store_panel_currency_tooltip_desc", 
		tooltip_input = "menu_store_panel_currency_tooltip_obtain_desc",
	},
	
	["VS"] = {
		currency_type = "VS",
		icon_big = "store_icon_currency_versus_coin_big",
		icon_small = "store_icon_currency_versus_coin",
		name = "menu_store_versus_panel_currency_tooltip_title",
		frame = "button_frame_01_gold",
		background_ui_settings = {
			texture = "menu_frame_bg_07",
			size = { 512, 256 },
		},
		
		tooltip_title = "menu_store_versus_panel_currency_tooltip_title", 
		tooltip_description = "menu_store_panel_versus_currency_tooltip_desc", 
		tooltip_input = "menu_store_panel_versus_currency_tooltip_obtain_desc",
		max_amount = 999,
	}
	
}

settings.allowed_store_item_types = {
	["hat"] = true,
	["skin"] = true,
	["weapon_skin"] = true,
	["frame"] = true,
	["weapon_pose_bundle"] = true,
	["weapon_pose"] = true,
	["chips"] = true,
}





settings.currency_types = {
	[1] = "SM",
	[2] = "VS",
}

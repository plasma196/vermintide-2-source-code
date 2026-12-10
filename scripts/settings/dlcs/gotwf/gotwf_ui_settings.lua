local settings = DLCSettings.gotwf

settings.store_state_filenames = {
	"scripts/ui/views/hero_view/windows/hero_window_gotwf_overview",
	"scripts/ui/views/hero_view/windows/hero_window_gotwf_panel",
	"scripts/ui/views/hero_view/windows/hero_window_gotwf_item_preview",
	"scripts/ui/views/hero_view/windows/hero_window_gotwf_background",
}

settings.store_windows = {
	gotwf_overview = {
		name = "gotwf_overview",
		class_name = "HeroWindowGotwfOverview",
	},
	gotwf_background = {
		name = "gotwf_background",
		class_name = "HeroWindowGotwfBackground",
		ignore_alignment = true,
	},
	gotwf_panel = {
		name = "panel",
		class_name = "HeroWindowGotwfPanel",
		ignore_alignment = true,
	},
	gotwf_item_preview = {
		name = "gotwf_item_preview",
		class_name = "HeroWindowGotwfItemPreview",
		ignore_alignment = true,
	},
}

settings.store_window_layouts = {
	[1] = {
		name = "gotwf_overview",
		close_on_exit = false,
		windows = {
			gotwf_background = 1,
			gotwf_overview = 2,
			gotwf_panel = 3,
			gotwf_item_preview = 4,
		},
		sound_event_enter = "Play_hud_gotwf_open",
		sound_event_exit = "play_gui_equipment_close",
	},
}

settings.store_layout = {
	pages = {
		display_name = "inventory_discounts",
		item_filter = "discounted_items",
		layout = "category",
		sound_event_enter = "Play_hud_store_kruber",
		category_button_texture = "store_category_icon_kruber_mercenary",
		sort_order = 6,
	}
}
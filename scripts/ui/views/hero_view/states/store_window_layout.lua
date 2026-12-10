
local windows = {
	panel = {
		name = "panel",
		class_name = "StoreWindowPanel",
		ignore_alignment = true,
		always_reload = true,
	},
	background = {
		name = "background",
		class_name = "StoreWindowBackground",
		ignore_alignment = true,
	},
	item_list = {
		name = "item_list",
		class_name = "StoreWindowItemList",
		ignore_alignment = true,
		always_reload = true,
	},
	item_preview = {
		name = "item_preview",
		class_name = "StoreWindowItemPreview",
		ignore_alignment = true,
		always_reload = false,
	},
	dlc_preview = {
		name = "dlc_preview",
		class_name = "StoreWindowItemPreview",
		ignore_alignment = true,
		always_reload = true,
	},
	category_list = {
		name = "category_list",
		class_name = "StoreWindowCategoryList",
		ignore_alignment = true,
		always_reload = true,
	},
	category_item_list = {
		name = "category_item_list",
		class_name = "StoreWindowCategoryItemList",
		ignore_alignment = true,
		always_reload = false,
	},
	path_title = {
		name = "path_title",
		class_name = "StoreWindowPathTitle",
		ignore_alignment = true,
	},
	featured = {
		name = "featured",
		class_name = "StoreWindowFeatured",
		ignore_alignment = true,
	},
	item_details = {
		name = "item_details",
		class_name = "StoreWindowItemDetails",
		ignore_alignment = true,
	},
}

DLCUtils.merge("store_windows", windows)

local window_layouts = {
	{
		name = "featured",
		display_name = "featured",
		menu_option = true,
		close_on_exit = true,
		windows = {
			panel = 1,
			background = 2,
			featured = 3,
		},

		object_sets = {
			
		},
		level_events = {
			"main_menu",
		},
		draw_character = true,
	},
	{
		name = "category",
		display_name = "category",
		menu_option = true,
		close_on_exit = true,
		windows = {
			panel = 1,
			background = 2,
			path_title = 3,
			category_list = 4,
			category_item_list = 5,
		},

		object_sets = {
			
		},
		level_events = {
			"main_menu",
		},
		draw_character = true,
	},
	{
		name = "item_list",
		display_name = "item_list",
		menu_option = false,
		close_on_exit = true,
		windows = {
			panel = 1,
			background = 2,
			path_title = 3,
			item_list = 4,
			item_preview = 5,
		},
		object_sets = {
			
		},
		level_events = {
			"main_menu",
		},
		draw_character = true,
	},
	{
		name = "bundle_list",
		display_name = "bundle_list",
		menu_option = false,
		close_on_exit = true,
		windows = {
			panel = 1,
			background = 2,
			path_title = 3,
			item_list = 4,
			item_preview = 5,
		},
		object_sets = {
			
		},
		level_events = {
			"main_menu",
		},
		draw_character = true,
	},	
	{
		name = "dlc_list",
		display_name = "dlc_list",
		menu_option = false,
		close_on_exit = true,
		windows = {
			panel = 1,
			background = 2,
			path_title = 3,
			item_list = 4,
			dlc_preview = 5,
		},
		object_sets = {
			
		},
		level_events = {
			"main_menu",
		},
		draw_character = true,
	},
	{
		name = "item_detailed",
		display_name = "item_detailed",
		menu_option = false,
		close_on_exit = true,
		windows = {
			panel = 1,
			background = 2,
			path_title = 3,
			item_details = 4,
			item_preview = 5,
		},

		object_sets = {
			
		},
		level_events = {
			"main_menu",
		},
		draw_character = true,
	},
}

DLCUtils.append("store_window_layouts", window_layouts)

local MAX_ACTIVE_WINDOWS = 5

return {
	max_active_windows = MAX_ACTIVE_WINDOWS,
	windows = windows,
	window_layouts = window_layouts,
}
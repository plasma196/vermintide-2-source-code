local windows = {
	overview = {
		name = "overview",
		class_name = "HeroWindowWeaveForgeOverview",
		alignment_index = 2,
	},
	weapon_select = {
		name = "weapon_select",
		class_name = "HeroWindowWeaveForgeWeapons",
		alignment_index = 2,
	},
	properties = {
		name = "properties",
		class_name = "HeroWindowWeaveProperties",
		alignment_index = 2,
	},
	background = {
		name = "background",
		class_name = "HeroWindowWeaveForgeBackground",
		alignment_index = 2,
	},
	panel = {
		name = "panel",
		class_name = "HeroWindowWeaveForgePanel",
		alignment_index = 2,
	},
}

local window_layouts = {
	[1] = {
		name = "weave_overview",
		close_on_exit = true,
		windows = {
			background = 1,
			overview = 2,
			panel = 3,
			
			
			
		},
		sound_event_enter = "menu_magic_forge_overview_menu",
		sound_event_exit = "play_gui_equipment_close",
	},
	[2] = {
		name = "weave_weapon_select",
		close_on_exit = false,
		windows = {
			background = 1,
			weapon_select = 2,
			panel = 3,
			
			
			
		},
		sound_event_enter = "menu_magic_forge_enter_weapon_switch_menu",
		sound_event_exit = "play_gui_equipment_close",
	},
	[3] = {
		name = "weave_properties",
		close_on_exit = false,
		windows = {
			background = 1,
			properties = 2,
			panel = 3,
			
			
			
		},
		
		sound_event_exit = "play_gui_equipment_close",
	},
}

local MAX_ACTIVE_WINDOWS = 5

return {
	max_active_windows = MAX_ACTIVE_WINDOWS,
	windows = windows,
	window_layouts = window_layouts,
}
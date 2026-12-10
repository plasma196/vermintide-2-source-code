
local windows = {
	panel = {
		name = "panel",
		class_name = "HeroWindowPanelConsole",
		ignore_alignment = true,
	},
	background = {
		name = "background",
		class_name = "HeroWindowBackgroundConsole",
		ignore_alignment = true,
	},
	crafting_inventory = {
		name = "crafting_inventory",
		class_name = "HeroWindowCraftingInventoryConsole",
		ignore_alignment = true,
	},
	loadout_inventory = {
		name = "loadout_inventory",
		class_name = "HeroWindowLoadoutInventoryConsole",
		ignore_alignment = true,
	},
	loadout = {
		name = "loadout",
		class_name = "HeroWindowLoadoutConsole",
		ignore_alignment = true,
	},
	talents = {
		name = "talents",
		class_name = "HeroWindowTalentsConsole",
		ignore_alignment = true,
	},
	crafting = {
		name = "crafting",
		class_name = "HeroWindowCraftingConsole",
		ignore_alignment = true,
	},
	prestige = {
		name = "prestige",
		class_name = "HeroWindowPrestige",
		ignore_alignment = true,
	},
	cosmetics_loadout = {
		name = "cosmetics_loadout",
		class_name = "HeroWindowCosmeticsLoadoutConsole",
		ignore_alignment = true,
	},
	cosmetics_inventory = {
		name = "cosmetics_inventory",
		class_name = "HeroWindowCosmeticsLoadoutInventoryConsole",
		ignore_alignment = true,
	},
	
	pose_inventory = {
		name = "pose_inventory",
		class_name = "HeroWindowCosmeticsLoadoutPoseInventoryConsole",
		ignore_alignment = true,
	},
	
	character_info = {
		name = "character_info",
		class_name = "HeroWindowCharacterInfo",
		ignore_alignment = true,
	},
	crafting_list = {
		name = "crafting_list",
		class_name = "HeroWindowCraftingListConsole",
		ignore_alignment = true,
	},
	hero_power = {
		name = "hero_power",
		class_name = "HeroWindowHeroPowerConsole",
		ignore_alignment = true,
	},
	loadout_selection = {
		name = "loadout_selection",
		class_name = "HeroWindowLoadoutSelectionConsole",
		ignore_alignment = true,
	},
	ingame_view = {
		name = "ingame_view",
		class_name = "HeroWindowIngameView",
		ignore_alignment = true,
	},
	character_selection = {
		name = "character_selection",
		class_name = "HeroWindowCharacterSelectionConsole",
		ignore_alignment = true,
	},
	item_customization = {
		name = "item_customization",
		class_name = "HeroWindowItemCustomization",
		ignore_alignment = true,
	},
	
	dark_pact_character_selection = {
		name = "dark_pact_character_selection",
		class_name = "HeroWindowDarkPactCharacterSelectionConsole",
		ignore_alignment = true,
	},
	
	
	
	
	
	
}

local window_layouts = {
	{
		name = "equipment",
		close_on_exit = true,
		windows = {
			panel = 1,
			background = 2,
			character_info = 3,
			loadout = 4,
			hero_power = 5,
			loadout_selection = 6,
		},
		sound_event_enter = "play_gui_equipment_button",
		sound_event_exit = "play_gui_equipment_close",
	},
	{
		name = "talents",
		close_on_exit = true,
		windows = {
			panel = 1,
			background = 2,
			character_info = 3,
			talents = 4,
			loadout_selection = 5,
		},
		sound_event_enter = "play_gui_talents_button",
		sound_event_exit = "play_gui_talents_close",
	},
	{
		name = "forge",
		close_on_exit = true,
		windows = {
			panel = 1,
			background = 2,
			crafting_list = 3,
			character_info = 4,
			
		},
		can_add_function = function(mechanism_name)
			return mechanism_name ~= "versus" and mechanism_name ~= "inn_vs"
		end,		
		sound_event_enter = "play_gui_craft_button",
		sound_event_exit = "play_gui_craft_close",
	},
	{
		name = "cosmetics",
		close_on_exit = true,
		windows = {
			panel = 1,
			background = 2,
			cosmetics_loadout = 3,
			character_info = 4,
			hero_power = 5,
			loadout_selection = 6,
		},
		sound_event_enter = "play_gui_cosmetics_button",
		sound_event_exit = "play_gui_cosmetics_close",
	},
	{
		name = "crafting_recipe",
		close_on_exit = false,
		windows = {
			panel = 1,
			background = 2,
			crafting = 3,
			crafting_inventory = 4,
			character_info = 5,
		},
		input_focus_window = "crafting",
		sound_event_enter = "play_gui_craft_button",
		sound_event_exit = "play_gui_craft_close",
	},
	{
		name = "equipment_selection",
		close_on_exit = false,
		windows = {
			panel = 1,
			background = 2,
			character_info = 3,
			loadout_inventory = 4,
			hero_power = 5,
		},
		input_focus_window = "loadout_inventory",
		sound_event_enter = "play_gui_equipment_button",
		sound_event_exit = "play_gui_equipment_close",
	},
	{
		name = "cosmetics_selection",
		close_on_exit = false,
		windows = {
			panel = 1,
			background = 2,
			character_info = 3,
			cosmetics_inventory = 4,
			hero_power = 5,
		},
		input_focus_window = "cosmetics_inventory",
		sound_event_enter = "play_gui_equipment_button",
		sound_event_exit = "play_gui_equipment_close",
	},
	
	{
		name = "cosmetics_selection_dark_pact",
		close_on_exit = false,
		windows = {
			panel = 1,
			background = 2,
			character_info = 3,
			cosmetics_inventory = 4,
		},
		input_focus_window = "cosmetics_inventory",
		sound_event_enter = "play_gui_equipment_button",
		sound_event_exit = "play_gui_equipment_close",
	},
	
	
	{
		name = "pose_selection",
		close_on_exit = false,
		windows = {
			panel = 1,
			background = 2,
			character_info = 3,
			pose_inventory = 4,
			hero_power = 5,
		},
		input_focus_window = "pose_inventory",
		sound_event_enter = "play_gui_equipment_button",
		sound_event_exit = "play_gui_equipment_close",
	},
	
	{
		name = "system",
		close_on_exit = true,
		windows = {
			panel = 1,
			background = 2,
			character_info = 3,
			ingame_view = 4,
		},
		sound_event_enter = "Play_hud_button_open",
		sound_event_exit = "Play_hud_button_close",
	},
	{
		name = "store",
		close_on_exit = true,
		windows = {
			background = 1,
		},
		sound_event_enter = "Play_hud_button_open",
		sound_event_exit = "Play_hud_button_close",
	},
	{
		name = "character_selection",
		close_on_exit = false,
		windows = {
			panel = 1,
			background = 2,
			character_selection = 3,			
		},
		sound_event_enter = "Play_hud_button_open",
		sound_event_exit = "Play_hud_button_close",
	},
	{
		name = "item_customization",
		close_on_exit = false,
		windows = {
			panel = 1,
			background = 2,
			character_info = 3,
			item_customization = 4,
		},
		sound_event_enter = "Play_hud_button_open",
		sound_event_exit = "Play_hud_button_close",
	},
	
	{
		name = "pactsworn_equipment",
		close_on_exit = true,
		windows = {
			panel = 1,
			background = 2,
			dark_pact_character_selection = 3,
		},
		sound_event_enter = "Play_hud_button_open",
		sound_event_exit = "Play_hud_button_close",
		can_add_function = function(mechanism_name)
			return mechanism_name == "versus"
		end,
		on_exit = function(parent)
			
			local local_player = Managers.player:local_player()
			local profile_index = local_player:profile_index()
			local career_index = local_player:career_index()
			parent:change_profile(profile_index, career_index)
			local profile =SPProfiles[profile_index] 
			Managers.state.event:trigger("respawn_hero", { hero_name = profile.display_name, career_index = career_index} )

			
			local mood_settings = DLCSettings.carousel and DLCSettings.carousel.hero_window_mood_settings
			local mood_setting = mood_settings.default or "default"
			parent:set_background_mood(mood_setting)
		end
		
	},
	
}

local MAX_ACTIVE_WINDOWS = 6

DLCUtils.map("hero_view_window_layout_console", function(hero_view_window_layout_console)
	local new_windows = hero_view_window_layout_console.windows
	if new_windows then
		for name, window in pairs(new_windows) do
			windows[name] = window
		end
	end
	local new_window_layouts = hero_view_window_layout_console.window_layouts
	if new_window_layouts then
		for i=1, #new_window_layouts do
			window_layouts[#window_layouts+1] = new_window_layouts[i]
		end
	end
end)

DLCUtils.map("hero_view_window_layout_console", function(hero_view_window_layout_console)
	local new_windows = hero_view_window_layout_console.windows
	if new_windows then
		for name, window in pairs(new_windows) do
			windows[name] = window
		end
	end
	local new_window_layouts = hero_view_window_layout_console.window_layouts
	if new_window_layouts then
		for i=1, #new_window_layouts do
			window_layouts[#window_layouts+1] = new_window_layouts[i]
		end
	end
end)

return {
	max_active_windows = MAX_ACTIVE_WINDOWS,
	windows = windows,
	window_layouts = window_layouts,
}
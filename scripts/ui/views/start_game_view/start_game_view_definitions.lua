
local_require("scripts/ui/ui_widgets")

local scenegraph_definition = {
	root_1 = 						{ is_root = true,																								size = { 1920, 1080 },		position = { 0, 0, UILayer.default } },
	dead_space_filler =				{ scale = "fit",																								size = { 1920, 1080 },		position = { 0, 0, 0 } },
	screen =						{ scale = "fit",																								size = { 1920, 1080 },		position = { 0, 0, UILayer.default } },
	menu_root = 					{ parent = "root_1",						horizontal_alignment = "center",	vertical_alignment = "center",	size = { 1920, 1080 },		position = { 0, 0, 0 } },
	title_divider = 				{ parent = "dead_space_filler",				horizontal_alignment = "center",	vertical_alignment = "top",		size = { 1800,  2 },		position = { 0, -150, 1 } },
	console_cursor = 				{ parent = "root_1",						horizontal_alignment = "center",	vertical_alignment = "center",	size = { 1920, 1080 },		position = { 0, 0, 0 } },
}

local settings_by_screen = {
	{
		name = "play",
		display_name = "PLAY",
		description = "Start game",
		icons = {
			normal = "tabs_icon_matchmaking",
			selected = "tabs_icon_matchmaking_glow",
		},
		state_name = "StartGameStateSettingsOverview",
		camera_position = {0,0,0},
		camera_rotation = {0,0,-0.1},
		require_function = function()
		end,
		tab_screen = true,
		draw_background_world = true,
		contains_new_content = function()
			return false
		end,
	},
	{
		name = "lobby_browser",
		display_name = "Lobby Browser",
		description = "Start game",
		icons = {
			normal = "tabs_icon_matchmaking",
			selected = "tabs_icon_matchmaking_glow",
		},
		state_name = "StartGameStateLobbyBrowser",
		camera_position = {0,0,0},
		camera_rotation = {0,0,-0.1},
		require_function = function()
		end,
		tab_screen = true,
		draw_background_world = true,
		contains_new_content = function()
			return false
		end,
	},
	{
		name = "leaderboard",
		display_name = "Leaderboard",
		description = "Start game",
		icons = {
			normal = "tabs_icon_matchmaking",
			selected = "tabs_icon_matchmaking_glow",
		},
		state_name = "StartGameStateWeaveLeaderboard",
		camera_position = {0,0,0},
		camera_rotation = {0,0,-0.1},
		require_function = function()
		end,
		tab_screen = true,
		draw_background_world = true,
		contains_new_content = function()
			return false
		end,
	},
}

local title_text_style = {
	localize = false,
	font_size = 36,
	word_wrap = true,
	font_type = "hell_shark",
	vertical_alignment = "center",
	horizontal_alignment = "center",
	text_color 	= Colors.get_color_table_with_alpha("font_title", 255),
	offset = {0,0,2},
}
local hero_name_text_style = {
	localize = false,
	font_size = 36,
	word_wrap = true,
	font_type = "hell_shark",
	vertical_alignment = "bottom",
	horizontal_alignment = "left",
	text_color 	= Colors.get_color_table_with_alpha("font_title", 255),
	offset = {0,0,2},
}
local hero_level_text_style = {
	localize = false,
	font_size = 20,
	word_wrap = true,
	font_type = "hell_shark",
	vertical_alignment = "bottom",
	horizontal_alignment = "left",
	text_color 	= Colors.get_color_table_with_alpha("font_default", 255),
	offset = {0,0,2},
}
local title_description_text_style = {
	localize = false,
	font_size = 20,
	word_wrap = true,
	font_type = "hell_shark",
	vertical_alignment = "top",
	horizontal_alignment = "center",
	text_color 	= Colors.get_color_table_with_alpha("font_default", 255),
	offset = {0,0,2},
}
local loading_text_style = {
	word_wrap = true,
	upper_case = true,
	font_size = 72,
	font_type = "hell_shark_header",
	vertical_alignment = "center",
	horizontal_alignment = "center",
	text_color 	= Colors.get_color_table_with_alpha("font_title", 255),
	offset = {0,0,16},
}

local hero_icons = { "unit_frame_portrait_dead", "unit_frame_portrait_dead", "unit_frame_portrait_dead", "unit_frame_portrait_dead" }

local widgets_definitions = {
	title_text = 					UIWidgets.create_simple_text("n/a", "title_text", nil, nil, title_text_style),
	title_description_text = 		UIWidgets.create_simple_text("n/a", "title_description_text", nil, nil, title_description_text_style),

	background = 					UIWidgets.create_simple_texture("large_frame_01", "dead_space_filler"),
	
	console_cursor =				UIWidgets.create_console_cursor("console_cursor"),


	loading_bg = {
		element = UIElements.SimpleTexture,
		content = {
			texture_id = "gradient_dice_game_reward",
		},
		style = {
			color = {255,255,255,255},
			offset = { 0, 0, 15 },
		},
		scenegraph_id = "screen",
	},
	loading_text =	UIWidgets.create_simple_text("n/a", "screen", nil, nil, loading_text_style),
}

local animations = {}

local attachments = {
	witch_hunter = {
		
		{
			unit_name = "units/beings/player/witch_hunter/headpiece/wh_hat_03",
			linking = AttachmentNodeLinking.hat.slot_hat,
		},
	},
	bright_wizard = {
		
		{
			unit_name = "units/weapons/player/wpn_brw_skullstaff/wpn_brw_skullstaff_3p",
			linking = AttachmentNodeLinking.staff.third_person.wielded,
		},
		{
			unit_name = "units/beings/player/bright_wizard/headpiece/bw_clothgate_01",
			linking = AttachmentNodeLinking.bw_gate.slot_hat,
		},
	},
	dwarf_ranger = {
		
		{
			unit_name = "units/weapons/player/wpn_dw_hammer_02_t1/wpn_dw_hammer_02_t1_3p",
			linking = AttachmentNodeLinking.one_handed_melee_weapon.right.third_person.wielded,
		},
		{
			unit_name = "units/weapons/player/wpn_dw_shield_04_t1/wpn_dw_shield_04_3p",
			linking = AttachmentNodeLinking.one_handed_melee_weapon.left.third_person.wielded,
		},
		{
			unit_name = "units/beings/player/dwarf_ranger/headpiece/dr_helmet_01",
			linking = AttachmentNodeLinking.hat.slot_hat,
		},
	},
	wood_elf = {
		
		{
			unit_name = "units/weapons/player/wpn_we_quiver_t1/wpn_we_arrow_t1_3p",
			linking = AttachmentNodeLinking.arrow.third_person.wielded,
		},
		{
			unit_name = "units/weapons/player/wpn_we_bow_01_t2/wpn_we_bow_01_t2_3p",
			linking = AttachmentNodeLinking.bow.third_person.wielded,
		},
		{
			unit_name = "units/beings/player/way_watcher/headpiece/ww_hood_01",
			linking = AttachmentNodeLinking.hat_skinned.slot_hat,
		},
	},
	empire_soldier = {
		
		{
			unit_name = "units/beings/player/empire_soldier/headpiece/es_hat_01",
			linking = AttachmentNodeLinking.hat.slot_hat,
		},
		{
			unit_name = "units/weapons/player/wpn_empire_2h_sword_01_t2/wpn_2h_sword_01_t2_3p",
			linking = AttachmentNodeLinking.one_handed_melee_weapon.right.third_person.wielded,
		},
	},

}

local flow_events = {
	witch_hunter = {
		selected    = "witch_hunter_selected",
		unselected  = "witch_hunter_unselected",
		hovered     = "witch_hunter_hovered",
		unhovered   = "witch_hunter_unhovered",
		available   = "witch_hunter_available",
		unavailable = "witch_hunter_unavailable",
	},
	bright_wizard = {
		selected    = "bright_wizard_selected",
		unselected  = "bright_wizard_unselected",
		hovered     = "bright_wizard_hovered",
		unhovered   = "bright_wizard_unhovered",
		available   = "bright_wizard_available",
		unavailable = "bright_wizard_unavailable",
	},
	dwarf_ranger = {
		selected    = "dwarf_ranger_selected",
		unselected  = "dwarf_ranger_unselected",
		hovered     = "dwarf_ranger_hovered",
		unhovered   = "dwarf_ranger_unhovered",
		available   = "dwarf_ranger_available",
		unavailable = "dwarf_ranger_unavailable",
	},
	wood_elf = {
		selected    = "wood_elf_selected",
		unselected  = "wood_elf_unselected",
		hovered     = "wood_elf_hovered",
		unhovered   = "wood_elf_unhovered",
		available   = "wood_elf_available",
		unavailable = "wood_elf_unavailable",
	},
	empire_soldier = {
		selected    = "empire_soldier_selected",
		unselected  = "empire_soldier_unselected",
		hovered     = "empire_soldier_hovered",
		unhovered   = "empire_soldier_unhovered",
		available   = "empire_soldier_available",
		unavailable = "empire_soldier_unavailable",
	},
}



return {
	scenegraph_definition = scenegraph_definition,
	widgets_definitions = widgets_definitions,
	settings_by_screen = settings_by_screen,
	attachments = attachments,
	flow_events = flow_events,
	animations = animations,
}
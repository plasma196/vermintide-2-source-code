
local user_list_height = 800
local user_list_frame_name = "menu_frame_06"
local user_list_frame_settings = UIFrameSettings[user_list_frame_name]
local user_list_frame_height = user_list_frame_settings.texture_sizes.corner[2]
local num_users_in_list = 12

local chat_frame_name = "menu_frame_06"
local chat_frame_settings = UIFrameSettings[ chat_frame_name ]
local chat_frame_edge_height = chat_frame_settings.texture_sizes.horizontal[2]


local window_size = user_list_height - user_list_frame_height*2
local user_list_entry_size = window_size/num_users_in_list

local emoji_list_settings = {
	emoji_size = { 35, 35 },
	emoji_offset = { 5, 2 },
	emoji_width_spacing = 5,
	emoji_height_spacing = 5,
	max_rows = 7,
	emojis_per_row = 9,
}

local channels_list_settings = {
	channels_offset = { 10, -10 , 0},
	channels_width_spacing = 5,
	channels_height_spacing = 5,
	max_rows = 6,
	channels_per_row = 3,
}

local scenegraph_definition = {
	root = { 
		position = { 0, 0, UILayer.default },
		size = { 1920, 1080 }, 
		is_root = true 
	},
	screen = {
		position = {0,0,UILayer.default},
		size = {1920, 1080},
		scale = "fit",
	},
	popup_root = {
		parent = "root",
		position = { 0, 0, 1 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
		size = { 1200, 1000 },
	},
	input_field = {
		parent = "popup_root",
		position = { 0, 100, 1 },
		horizontal_alignment = "left",
		vertical_alignment = "bottom",
		size = { 615 + 10, 50 },
		position = { 150, 50, 2 },
	},
	commands_list = {
		parent = "input_field",
		position = { 25, 65, 12 },
		horizontal_alignment = "left",
		vertical_alignment = "bottom",
		size = { 400, 300},
	},
	commands_list_entry = {
		parent = "commands_list",
		position = { 0, 5, 1 }, 
		horizontal_alignment = "left",
		vertical_alignment = "top",
		size = { 500, 20},
	},
	filtered_user_names_list = {
		parent = "input_field",
		position = { 25, 60, 12 },
		horizontal_alignment = "left",
		vertical_alignment = "bottom",
		size = { 400, 300},
	},
	filtered_user_names_list_entry = {
		parent = "filtered_user_names_list",
		position = { 0, 5, 1 }, 
		horizontal_alignment = "left",
		vertical_alignment = "top",
		size = { 500, 20},
	},	
	logo = {
		parent = "popup_root",
		position = { 0, -50, 1 },
		horizontal_alignment = "center",
		vertical_alignment = "top",
		size = { 1200 * 0.5, 432 * 0.5 },
	},
	title_text = {
		parent = "logo",
		position = { 0, -100, 1 },
		horizontal_alignment = "center",
		vertical_alignment = "top",
		size = { 800, 0 },
	},
	connecting = {
		parent = "popup_root",
		horizontal_alignment = "center",
		vertical_alignment = "center",
		position = { 120, -50, 1 },
		size = { 400, 50 },
	},
	popup_text_box = {
		parent = "popup_root",
		horizontal_alignment = "center",
		vertical_alignment = "center",
		position = { -100, -50, 1 },
		size = { 400, 50 },
	},
	popup_text = {
		parent = "logo",
		horizontal_alignment = "center",
		vertical_alignment = "top",
		position = { 0, -150, 2 },
		size = { 520, 260 },
	},
	twitch_connect_button = {
		parent = "popup_text_box",
		horizontal_alignment = "left",
		vertical_alignment = "center",
		position = { 420, 0, 2 },
		size = {188,50},
	},
	twitch_disconnect_button = {
		parent = "popup_root",
		horizontal_alignment = "center",
		vertical_alignment = "center",
		position = { 0, -50, 2 },
		size = {188,50},
	},
	glass_indicator = {
		parent = "popup_root",
		horizontal_alignment = "right",
		vertical_alignment = "top",
		size = {40,40},
		position = { -20, -20, 1 },
	},
	fuzzy_circle = {
		parent = "glass_indicator",
		horizontal_alignment = "center",
		vertical_alignment = "center",
		size = {90,90},
	},
	feed_area_edge = {
		parent = "popup_root",
		horizontal_alignment = "left",
		vertical_alignment = "bottom",
		size = { 690 + 40, 800 },
		position = { 50, 110, 2 },
	},
	feed_area_top = {
		parent = "feed_area_edge",
		horizontal_alignment = "center",
		vertical_alignment = "center",
		size = { 690 - 4, 800 - 4 },
	},
	channel_tab_anchor = {
		parent = "feed_area_top",
		horizontal_alignment = "left",
		vertical_alignment = "top",
		size = { 167, 40 },
		position = { 10, 40, 2 },
	},
	feed_area = {
		parent = "feed_area_top",
		horizontal_alignment = "center",
		vertical_alignment = "center",
		size = { 690 - chat_frame_edge_height*2 + 25, 800 - chat_frame_edge_height*2 - 7.5},
	},
	list_area = {
		parent = "feed_area_edge",
		horizontal_alignment = "right",
		vertical_alignment = "top",
		size = { 370, user_list_height },
		position = { 420 - 40, 0, 1 },
	},
	entry_root = {
		parent = "list_area",
		horizontal_alignment = "left", 
		vertical_alignment = "top",
		size = { 400 - user_list_frame_height*2 - 30, user_list_entry_size },
		position = { user_list_frame_height, -user_list_frame_height, 0},
	},

	temp_user_list_area = {
		parent = "list_area",
		horizontal_alignment = "center",
		vertical_alignment = "center",
		position = { 300, 0, 0},
		size = { 200 - 10, 800 - 20 },
	},
	down_arrow = {
		parent = "popup_root",
		position = { 25, -20, 10 },
		horizontal_alignment = "left",
		vertical_alignment = "top",
		size = { 60, 45},
	},
	channel_list = {
		parent = "down_arrow",
		position = { 25, -55, 12 },
		horizontal_alignment = "left",
		vertical_alignment = "top",
		size = { 400, 300},
	},
	channel_list_entry = {
		parent = "channel_list",
		position = { 0, -5, 1 },
		horizontal_alignment = "left",
		vertical_alignment = "top",
		size = { 500, 30},
	},
	exit_button = {
		parent = "channel_list",
		position = { -25, 0, 1 },
		horizontal_alignment = "right",
		vertical_alignment = "top",
		size = { 40, 40},	
	},
	private_messages_button = {
		parent = "list_area",
		position = { 0,-53,1 },
		horizontal_alignment = "left",
		vertical_alignment = "bottom",
		size = { 120, 44 },
	},
	private_user_list = {
		parent = "private_messages_button",
		position = { 0, 0, 12 },
		horizontal_alignment = "left",
		vertical_alignment = "top",
		size = { 400, 300},
	},
	private_user_list_entry = {
		parent = "private_user_list",
		position = { 0, 5, 1 },
		horizontal_alignment = "left",
		vertical_alignment = "top",
		size = { 500, 30},
	},
	exit_button_private_user = {
		parent = "private_user_list",
		position = { -25, 0, 1 },
		horizontal_alignment = "right",
		vertical_alignment = "top",
		size = { 25, 25},	
	},
	channels_button = {
		parent = "private_messages_button",
		position = { 125,0,1 },
		horizontal_alignment = "right",
		vertical_alignment = "bottom",
		size = { 120, 44 },
	},
	channels_button_list = {
		parent = "channels_button",
		position = { 0, 0, 12 },
		horizontal_alignment = "left",
		vertical_alignment = "top",
		size = { 400, 300},
	},
	channels_button_list_entry = {
		parent = "channels_button_list",
		position = { 0, 5, 1 }, 
		horizontal_alignment = "left",
		vertical_alignment = "top",
		size = { 500, 30},
	},
	exit_button_channel = {
		parent = "channels_button_list",
		position = { -25, 0, 1 },
		horizontal_alignment = "right",
		vertical_alignment = "top",
		size = { 25, 25},	
	},
	popular_channels_button = {
		parent = "channels_button",
		position = { 125,0,1 },
		horizontal_alignment = "right",
		vertical_alignment = "bottom",
		size = { 120, 44 },
	},
	popular_channels_button_list = {
		parent = "popular_channels_button",
		position = { 0, 0, 12 },
		horizontal_alignment = "right",
		vertical_alignment = "top",
		size = { 400, 300},
	},
	popular_channels_button_list_entry = {
		parent = "popular_channels_button_list",
		position = { 0, 5, 1 }, 
		horizontal_alignment = "left",
		vertical_alignment = "top",
		size = { 500, 30},
	},
	commands_button = {
		parent = "input_field",
		position = { -50,7.5,1 },
		horizontal_alignment = "left",
		vertical_alignment = "bottom",
		size = { 44, 44 },
	},
	emoji_button = {
		parent = "commands_button",
		position = { -50,0,0 },
		horizontal_alignment = "left",
		vertical_alignment = "bottom",
		size = { 44, 44 },
	},
	emoji_frame = {
		parent = "feed_area",
		position = { 0, 0, 15 },
		horizontal_alignment = "left",
		vertical_alignment = "bottom",
		size = { 500, 500 },
	},
	emoji_scrollbar = {
		parent = "emoji_frame",
		position = { -15, -12, 10 },
		horizontal_alignment = "right",
		vertical_alignment = "top",
		size = { 10, 500 },
	},
	emoji = {
		parent = "feed_area",
		position = { 0, 0, 16 },
		horizontal_alignment = "left",
		vertical_alignment = "bottom",
		size = { 32, 32 },
	},
	channels_window_root = {
		parent = "root",
		position = { 0, 0, 100 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
		size = { 800, 500 },
	},
	channels_window_text_box = {
		parent = "channels_window_root",
		horizontal_alignment = "right",
		vertical_alignment = "top",
		position = { -40, -110, 1 },
		size = { 300, 40 },
	},
	channels_window_text = {
		parent = "channels_window_text_box",
		horizontal_alignment = "center",
		vertical_alignment = "top",
		position = { 0, -150, 2 },
		size = { 520, 260 },
	},
	channels_window_list_box = {
		parent = "channels_window_root",
		horizontal_alignment = "center",
		vertical_alignment = "bottom",
		position = { 0, 80, 2 },
		size = { 720, 260 },
	},
	channels_window_list_box_entry = {
		parent = "channels_window_list_box",
		horizontal_alignment = "left",
		vertical_alignment = "top",
		position = { 0, 0, 2 },
		size = { 0, 0},
	},
	channels_window_close = {
		parent = "channels_window_root",
		horizontal_alignment = "right",
		vertical_alignment = "top",
		position = { -10, -10, 2 },
		size = { 40, 40},
	},
	join_channel_button = {
		parent = "channels_window_root",
		horizontal_alignment = "right",
		vertical_alignment = "bottom",
		position = { -40, 20, 1 },
		size = { 120, 44 },
	},
	create_channel_button = {
		parent = "channels_window_root",
		horizontal_alignment = "left",
		vertical_alignment = "bottom",
		position = { 40, 20, 1 },
		size = { 120, 44 },
	},
	recent_channels_button = {
		parent = "create_channel_button",
		horizontal_alignment = "left",
		vertical_alignment = "bottom",
		position = { 140, 0, 1 },
		size = { 120, 44 },
	},
	channels_window_list_header = {
		parent = "channels_window_root",
		horizontal_alignment = "center",
		vertical_alignment = "top",
		position = { 0, 25, 5 },
		size = { 200, 50 },
	},
	create_channels_window_root = {
		parent = "root",
		position = { 0, 0, 100 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
		size = { 500, 250 },
	},
	create_channel_input = {
		parent = "create_channels_window_root",
		horizontal_alignment = "center",
		vertical_alignment = "center",
		position = { 0, 0, 1 },
		size = { 300, 40 },
	},
	create_channel_window_close = {
		parent = "create_channels_window_root",
		horizontal_alignment = "right",
		vertical_alignment = "top",
		position = { -10, -10, 2 },
		size = { 40, 40},
	},
	create_channel_window_list_header = {
		parent = "create_channels_window_root",
		horizontal_alignment = "center",
		vertical_alignment = "top",
		position = { 0, 25, 5 },
		size = { 300, 50 },
	},
	inner_create_channel_button = {
		parent = "create_channels_window_root",
		horizontal_alignment = "center",
		vertical_alignment = "bottom",
		position = { 0, 20, 1 },
		size = { 120, 44 },
	},
	recent_channels_window_root = {
		parent = "root",
		position = { 0, 0, 100 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
		size = { 500, 500 },
	},
	recent_join_channel_button = {
		parent = "recent_channels_window_root",
		horizontal_alignment = "center",
		vertical_alignment = "bottom",
		position = { 0, 20, 1 },
		size = { 120, 44 },
	},
	recent_channel_window_list_header = {
		parent = "recent_channels_window_root",
		horizontal_alignment = "center",
		vertical_alignment = "top",
		position = { 0, 25, 5 },
		size = { 300, 50 },
	},
	recent_channels_window_list_box = {
		parent = "recent_channels_window_root",
		horizontal_alignment = "center",
		vertical_alignment = "center",
		position = { 0, 0, 2 },
		size = { 260, 290 },
	},
	recent_channels_window_list_box_entry = {
		parent = "recent_channels_window_list_box",
		horizontal_alignment = "center",
		vertical_alignment = "top",
		position = { 0, -5, 2 },
		size = { 250, 52 },	
	},
	recent_channels_window_close = {
		parent = "recent_channels_window_root",
		horizontal_alignment = "right",
		vertical_alignment = "top",
		position = { -10, -10, 2 },
		size = { 40, 40},
	},
	send_invite_button = {
		parent = "create_channels_window_root",
		horizontal_alignment = "center",
		vertical_alignment = "bottom",
		position = { 0, 20, 1 },
		size = { 200, 44 },
	},
}

local function create_window(scenegraph_id, size)
	local background_texture = "menu_frame_bg_03"
	local background_texture_settings = UIAtlasHelper.get_atlas_settings_by_texture_name(background_texture)

	local frame_settings = UIFrameSettings.menu_frame_02
	local inner_frame_settings = UIFrameSettings.menu_frame_06

	local widget = { element = {} }
	local passes = {
		{
			pass_type = "triangle",
			style_id = "left_arrow_top",
			content_change_function = function(content, style)
				style.color = content.left_hotspot.is_hover and style.hover_color or style.base_color
			end,
		},
		{
			pass_type = "triangle",
			style_id = "left_arrow_bottom",
			content_change_function = function(content, style)
				style.color = content.left_hotspot.is_hover and style.hover_color or style.base_color
			end,
		},
		{
			pass_type = "triangle",
			style_id = "right_arrow_top",
			content_change_function = function(content, style)
				style.color = content.right_hotspot.is_hover and style.hover_color or style.base_color
			end,
		},
		{
			pass_type = "triangle",
			style_id = "right_arrow_bottom",
			content_change_function = function(content, style)
				style.color = content.right_hotspot.is_hover and style.hover_color or style.base_color
			end,
		},
		{
			pass_type = "rect",
			style_id = "outer_tab_bg_left",
		},
		{
			pass_type = "rect",
			style_id = "inner_tab_bg_left",
		},
		{
			pass_type = "rect",
			style_id = "outer_tab_bg_right",
		},
		{
			pass_type = "rect",
			style_id = "inner_tab_bg_right",
		},
		{
			pass_type = "hotspot",
			content_id = "left_hotspot",
			style_id = "left_hotspot",
		},
		{
			pass_type = "hotspot",
			content_id = "right_hotspot",
			style_id = "right_hotspot",
		},
		{
			pass_type = "texture",
			texture_id = "mask_id",
			style_id = "mask",
		},
		{	pass_type = "hotspot",
			content_id = "text_input_hotspot",
			scenegraph_id = "input_field",
		},
		{	pass_type = "hotspot",
			content_id = "screen_hotspot",
			scenegraph_id = "root",
		},
		
		
		
		
		{	pass_type = "tiled_texture",
			texture_id = "background_id",
			style_id = "background",
		},
		
		
		
		
		{	pass_type = "texture_frame",
			texture_id = "frame",
			style_id = "frame",
		},
		{	pass_type = "rect",
			style_id = "inner_rect",
		},
		{	pass_type = "rect",
			style_id = "inner_inner_rect",
		},
		{	pass_type = "texture",
			texture_id = "background_tint", 
			style_id = "background_tint",
		},
		
		
		
		
		
		
		
		
		
		
				
		
		
		
		{	style_id = "chat_text",
			pass_type = "text",
			text_id = "real_chat_text",
			content_check_function = function(content, style)
				if not content.text_field_active then
					return false
				else
					style.caret_color[1] = 128 + math.sin(Managers.time:time("ui") * 5) * 128
				end
				content.real_chat_text = content.chat_text.text
				return true
			end,
		},
		{	style_id = "chat_hint",
			pass_type = "text",
			text_id = "chat_hint",
			content_check_function = function(content, style)
				local hotspot = content.text_input_hotspot 
				if hotspot.is_hover then
					style.text_color = {128,255,255,255}
				else
					style.text_color = {60,255,255,255}
				end
				return content.chat_text.text == "" and not content.text_field_active
			end,
		},
		
		
		
		
		
		
		

		
		
		
		{	style_id = "private_user_name",
			pass_type = "text",
			text_id = "trimmed_private_user_name",
			content_check_function = function(content)
				if not content.private_user_name then
					return false
				end

				return true
			end,
		},
	}
	local content = {
		frame = frame_settings.texture, 
		background = {
			uvs = { { 0, 0 }, { math.min(size[1]/background_texture_settings.size[1], 1), math.min(size[2]/background_texture_settings.size[2], 1) } },
			texture_id = background_texture,
		},

		background_id = background_texture,

		background_tint = "gradient_dice_game_reward",
		text_start_offset = 0, 
		text_input_hotspot = {},
		screen_hotspot = {},
		channel_hotspot = {},
		left_hotspot = {},
		right_hotspot = {},
		text_field_active = false,
		text_index = 1,
		caret_index = 1,
		chat_hint = "Press Enter to chat or / for commands",
		chat_text = { text = "" },
		channel_name = " ",
		private_user_name = nil,
		channel_arrow_id = "down_arrow",
		trimmed_private_user_name = nil,
		mask_id = "mask_rect",
	}
	local style = {
		left_hotspot = {
			color = { 50,255,255,255},
			offset = { 50, 910, 100},
			size = { 28, 35},
		},
		right_hotspot = {
			color = { 50,255,255,255},
			offset = { 750, 910, 100},
			size = { 28, 35},
		},
		left_arrow_top = {
			base_color = {255,210 * 0.5,180 * 0.5,140 * 0.5},
			hover_color = {255,210,180,140},
			horizontal_alignment = "left",
			vertical_alignment = "top",
			texture_size = { 12, 12},
			offset = { 63,-61,100},
			triangle_alignment = "bottom_right",
		},
		left_arrow_bottom = {
			base_color = {255,210 * 0.5,180 * 0.5,140 * 0.5},
			hover_color = {255,210,180,140},
			horizontal_alignment = "left",
			vertical_alignment = "top",
			texture_size = { 12, 12},
			offset = { 63,-61 -12,100},
			triangle_alignment = "top_right",
		},
		right_arrow_top = {
			base_color = {255,210 * 0.5,180 * 0.5,140 * 0.5},
			hover_color = {255,210,180,140},
			horizontal_alignment = "left",
			vertical_alignment = "top",
			texture_size = { 12, 12},
			offset = { 758,-61,100},
			triangle_alignment = "bottom_left",
		},
		right_arrow_bottom = {
			base_color = {255,210 * 0.5,180 * 0.5,140 * 0.5},
			hover_color = {255,210,180,140},
			horizontal_alignment = "left",
			vertical_alignment = "top",
			texture_size = { 12, 12},
			offset = { 758,-61-12,100},
			triangle_alignment = "top_left",
		},
		inner_tab_bg_left = {
			horizontal_alignment = "left",
			vertical_alignment = "top",
			color = {255,20,20,20},
			texture_size = { 25 - 4, 35 - 2},
			offset = {60,-57, 3},
		},
		outer_tab_bg_left = {
			horizontal_alignment = "left",
			vertical_alignment = "top",
			color = {255,0,0,0},
			texture_size = { 25, 35},
			offset = {58,-55, 2},
		},
		inner_tab_bg_right = {
			horizontal_alignment = "left",
			vertical_alignment = "top",
			color = {255,20,20,20},
			texture_size = { 25 - 4, 35 - 2},
			offset = {752,-57, 3},
		},
		outer_tab_bg_right = {
			horizontal_alignment = "left",
			vertical_alignment = "top",
			color = {255,0,0,0},
			texture_size = { 25, 35},
			offset = {752 - 2,-55, 2},
		},
		mask = {
			texture_size = { 700 - 29, 35},
			horizontal_alignment = "left",
			vertical_alignment = "top",
			color = {255,255,255,255},
			offset = {79,-55, 100},
		},
		background = {
			color = {255,60,60,60},
			offset = {0,0,1},
			texture_tiling_size = background_texture_settings.size,
		},
		frame = {
			texture_size = frame_settings.texture_size,
			texture_sizes = frame_settings.texture_sizes,
			color = {255,255,255,255},
			offset = {0,0,5},
		},
		background_tint = {
			offset = {0,0,0},
			color = {255,255,255,255},
			scenegraph_id = "screen",
		},
		inner_rect = {
			scenegraph_id = "popup_text_box",
			color = {255,128,128,128},
			offset = {0,10,0},
			size = { 630 - 5, 40 },
			scenegraph_id = "input_field",
		},
		inner_inner_rect = {
			scenegraph_id = "popup_text_box",
			color = {255,0,0,0},
			offset = {2,12,0},
			size = { 626 - 5, 36 },
			scenegraph_id = "input_field",
		},
		chat_hint = {
			word_wrap = true,
			dynamic_font_size = true,
			pixel_perfect = true,
			word_wrap = true,
			text_color = {60,255,255,255},
			font_type = "hell_shark",
			font_size = 28,
			vertical_alignment = "bottom",
			horizontal_alignment = "left",
			offset = { 25, 10, 10 },
			scenegraph_id = "input_field",
		},
		chat_text = {
			horizontal_scroll = true,
			word_wrap = true,
			dynamic_font = true,
			pixel_perfect = true,
			word_wrap = false,
			text_color = Colors.get_table("white"),
			font_type = "hell_shark_arial",
			font_size = 16,
			vertical_alignment = "bottom",
			horizontal_alignment = "left",
			offset = { 10, 20, 10 },
			size = { scenegraph_definition.input_field.size[1] - 10, scenegraph_definition.input_field.size[2] },
			scenegraph_id = "input_field",

			caret_size = { 2, 18 },
			caret_offset = { -2, -2, 4 },
			caret_color = Colors.get_table("white"),
		},
		channel = {
			dynamic_font = true,
			pixel_perfect = true,
			word_wrap = false,
			text_color = Colors.get_table("cheeseburger"),
			font_type = "hell_shark_arial",
			font_size = 36,
			vertical_alignment = "top",
			horizontal_alignment = "left",
			offset = { 85, -35, 10 },
			scenegraph_id = "popup_root",
		},
		private_user_name = {
			dynamic_font = true,
			pixel_perfect = true,
			word_wrap = false,
			text_color = Colors.get_table("medium_purple"),
			font_type = "hell_shark_arial",
			font_size = 36,
			vertical_alignment = "top",
			horizontal_alignment = "left",
			offset = { 85, -35, 10 },
			scenegraph_id = "popup_root",
		},
		channel_arrow = {
			scenegraph_id = "popup_root",
			offset = { 50, -43, 10 },
			horizontal_alignment = "left",
			vertical_alignment = "top",
			texture_size = { 20, 15 },
			color = Colors.get_table("cheeseburger"),
		},
	}

	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,0,0}
	widget.scenegraph_id = scenegraph_id

	return widget
end

local function create_chat_output_widget(in_scenegraph_id, offset)

	local widget = { element = {} }

	local passes = {



 
		{	style_id = "frame",
			texture_id = "frame",
			pass_type = "texture_frame",
		},
		{	style_id = "background",
			pass_type = "rect",
		},
		{	style_id = "text",
			pass_type = "text_area_chat",
			text_id = "text_field",
			content_check_function = function(content, style)
				if content.private_user_name then
					return false
				end

				content.message_tables = content.channel_messages_table[content.channel_name] or {}

				return true
			end,
		},
		{	style_id = "text",
			pass_type = "text_area_chat",
			text_id = "text_field",
			content_check_function = function(content, style)
				if not content.private_user_name then
					return false
				end

				content.message_tables = content.private_messages_table[content.private_user_name] or {}

				return true
			end,
		},
	}
	local content = {
		channel_messages_table = {},
		private_messages_table = {},
		message_tables = {},
		text_start_offset = 0,
		mask_id = "mask_rect",
		channel_name = " ",
		private_user_name = nil,
		trimmed_private_user_name = nil,
		frame = chat_frame_settings.texture,
	}
	local style = {
		mask = {
			corner_radius = 0,
			offset = { 0, 0, 1 },
			color = { 255, 255, 255, 255 },
		},
		frame = {
			texture_size = chat_frame_settings.texture_size,
			texture_sizes = chat_frame_settings.texture_sizes,
			offset = { 0, 0, 1 },
			color = { 255, 255, 255, 255 },
		},
		background = {
			offset = { 0, 0, 0 },
			color = { 128 + 32, 0, 0, 0},
		},
		text = {
			word_wrap = true,
			text_color = Colors.get_table("white"),
			name_color = Colors.get_table("sky_blue"),
			name_color_dev = Colors.get_table("cheeseburger"),
			name_color_system = Colors.get_table("gold"),
			
			spacing = 7,
			font_size = 16,
			dynamic_font = true,
			pixel_perfect = false,
			font_type = "chat_output_font",
			emoji_size = { 24, 24 },
			
			vertical_alignment = "bottom",
			offset = { 0, 0, 3 },
			scenegraph_id = "feed_area",
		},
	}

	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,0,0}
	widget.scenegraph_id = in_scenegraph_id

	return widget
end

local function create_chat_user_list_widget(in_scenegraph_id, offset)

	local widget = { element = {} }

	local passes = {
		{	style_id = "mask",
			texture_id = "mask_id",
			pass_type = "texture",
		},
		{	style_id = "edge",
			pass_type = "rounded_background",
		},
		{	style_id = "background",
			pass_type = "rounded_background",
		},
		{	style_id = "text",
			pass_type = "user_list_chat",
			text_id = "text_field",
			content_check_function = function(content, style)
				content.message_tables = content.channel_messages_table[content.channel_name] or {}

				return true
			end,
		},
	}
	local content = {
		channel_messages_table = {},
		message_tables = {},
		text_start_offset = 0,
		mask_id = "mask_rect",
		channel_name = " ",
	}
	local style = {
		mask = {
			corner_radius = 0,
			offset = { 0, 0, 1 },
			color = { 255, 255, 255, 255 },
			scenegraph_id = in_scenegraph_id .. "_top",
		},
		edge = {
			corner_radius = 0,
			offset = { 0, 0, 1 },
			color = { 60, 255, 255, 255 },
			scenegraph_id = in_scenegraph_id .. "_edge",
		},
		background = {
			corner_radius = 0,
			offset = { 0, 0, 0 },
			color = Colors.get_color_table_with_alpha("black", 255),
			scenegraph_id = in_scenegraph_id .. "_top",
		},
		text = {
			word_wrap = true,
			text_color = Colors.get_table("white"),
			name_color = Colors.get_table("sky_blue"),
			name_color_dev = Colors.get_table("cheeseburger"),
			name_color_system = Colors.get_table("gold"),
			
			font_size = 18,
			dynamic_font = true,
			pixel_perfect = false,
			font_type = "hell_shark_arial_masked",
			
			vertical_alignment = "top",
			offset = { 0, offset, 3 },
			scenegraph_id = in_scenegraph_id,
		},
	}

	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,0,0}
	widget.scenegraph_id = in_scenegraph_id

	return widget
end

local function create_user_entry(index)
	local scenegraph_id = "entry_root"
	local size = scenegraph_definition[scenegraph_id].size

	local frame_settings = UIFrameSettings.menu_frame_06

	local offset = { 0, -(user_list_entry_size*(index-1)), 0}

	return  {
		element = {
			passes = {
				{	pass_type = "hotspot",
					content_id = "button_hotspot",
					style_id = "frame",
				},
				{	pass_type = "texture_frame",
					style_id = "frame",
					texture_id = "frame",
				},
				{	pass_type = "texture",
					style_id = "icon",
					texture_id = "icon",
				},
				{	pass_type = "text",
					text_id = "level_text",
					style_id = "level_text",
				},
				{	pass_type = "text",
					text_id = "description_text",
					style_id = "description_text",
				},				
				{	pass_type = "text",
					text_id = "title_text",
					style_id = "title_text",
					content_check_function = function(content)
						local button_hotspot = content.button_hotspot
						return not button_hotspot.is_selected and not button_hotspot.is_hover
					end,
				},
				{	pass_type = "text",
					text_id = "title_text",
					style_id = "title_text_hover",
					content_check_function = function(content)
						local button_hotspot = content.button_hotspot
						return not button_hotspot.disable_button and (button_hotspot.is_selected or button_hotspot.is_hover)
					end,
				},
				{	pass_type = "texture",
					style_id = "glow",
					texture_id = "glow",
					content_check_function = function(content)
						local button_hotspot = content.button_hotspot
						return not button_hotspot.disable_button and (button_hotspot.is_selected or button_hotspot.is_hover)
					end,
				},
			},
		},
		content = {
			icon = "icons_placeholder",
			glow = "tabs_glow",
			button_hotspot = {},
			title_text = "n/a",
			level_text = "n/a",
			description_text = "n/a",
			frame = frame_settings.texture,
		},
		style = {
			icon = {
				color = {255,255,255,255},
				offset = {0,0,0},
				size = { size[2], size[2] },
			},
			background = {
				color = {255,255,255,255},
				offset = {0,0,0},
			},

			title_text = {
				dynamic_font_size = true,
				font_size = 24,
				font_type = "hell_shark",
				vertical_alignment = "top",
				horizontal_alignment = "left",
				text_color = Colors.get_color_table_with_alpha("font_title", 255),
				size = { scenegraph_definition[scenegraph_id].size[1] - 70, scenegraph_definition[scenegraph_id].size[2] },
				offset = {size[2] + user_list_frame_height,-10,3},
			},
			title_text_hover = {
				dynamic_font_size = true,
				font_size = 24,
				font_type = "hell_shark",
				vertical_alignment = "top",
				horizontal_alignment = "left",
				text_color = Colors.get_color_table_with_alpha("font_default", 255),
				size = { scenegraph_definition[scenegraph_id].size[1] - 70, scenegraph_definition[scenegraph_id].size[2] },
				offset = {size[2] + user_list_frame_height,-10,3},
			},
			level_text = {
				word_wrap = true,
				font_size = 20,
				font_type = "hell_shark",
				vertical_alignment = "bottom",
				horizontal_alignment = "left",
				text_color = Colors.get_color_table_with_alpha("rosy_brown", 255),
				offset = {size[2] + user_list_frame_height, 4,3},
			},			
			description_text = {
				word_wrap = true,
				font_size = 20,
				font_type = "hell_shark",
				vertical_alignment = "bottom",
				horizontal_alignment = "center",
				text_color = Colors.get_color_table_with_alpha("white", 255),
				offset = {size[2] + user_list_frame_height, 4,3},
			},			
			frame = {
				texture_size = frame_settings.texture_size,
				texture_sizes = frame_settings.texture_sizes,
				color = {0,255,255,255},
				offset = { 0, 0, 4},
			},
			glow = {
				color = {255,255,255,255},
				offset = { 0, 0, 0 },
			},
		},
		scenegraph_id = scenegraph_id,
		offset = offset,
	}
end

local channel_list_frame = {
	element = {
		passes = {
			{	pass_type = "hotspot",
				content_id = "hotspot",
			},
			{	pass_type = "hotspot",
				content_id = "screen_hotspot",
				scenegraph_id = "root",
			},
			{	pass_type = "texture_frame",
				texture_id = "frame",
				style_id = "frame",
			},
			{	pass_type = "rect",
				style_id = "rect",
			},
		}
	},
	content = {
		frame = UIFrameSettings.menu_frame_06.texture,
		hotspot = {},
		screen_hotspot = {}
	},
	style = {
		frame = {
			texture_size = UIFrameSettings.menu_frame_06.texture_size,
			texture_sizes = UIFrameSettings.menu_frame_06.texture_sizes,
			color = {255,255,255,255},
			offset = {0,0,5},
		},
		rect = {
			color = Colors.get_table("black"),
			offset = {0,0,0},
			vertical_alignment = "top",
			horizontal_alignment = "left",
		},
	},
	offset = {0,0,0},
	scenegraph_id = "channel_list",
}


local function create_channel_tab(channel_name, index, current_channel_name)

	local frame_settings = UIFrameSettings.button_frame_01

	local widget = { element = {} }

	local passes = {
		
		
		
		
		{
			pass_type = "texture_frame",
			style_id = "frame",
			texture_id = "frame",
		},
		
		
		
		
		
		
		
		{	
			pass_type = "texture",
			texture_id = "texture_id",
			style_id = "inner_tab",
		},
		{
			pass_type = "hotspot",
			content_id = "tab_hotspot",
		},
		{
			pass_type = "text",
			style_id = "channel_name",
			text_id = "channel_name",
			content_check_function = function(content, style)
				if content.tab_hotspot.is_hover then
					style.text_color = style.hover_color
				elseif content.selected then
					style.text_color = style.selected_color
				else
					style.text_color = style.base_color
				end
				return true		
			end,
		},
	}
	local content = {
		texture_id = "rect_masked",
		tab_hotspot = {},
		exit_button_hotspot = {},
		channel_name = channel_name,	
		frame = frame_settings.texture,
		selected = current_channel_name == channel_name,
	}
	local style = {
		channel_name = {
			dynamic_font_size = true,
			word_wrap = false,
			text_color = Colors.get_table("white"),
			base_color = { 255, 128, 128, 128 },
			selected_color = Colors.get_table("cheeseburger"),
			hover_color = Colors.get_table("white"),
						
			font_size = 18,
			dynamic_font = true,
			pixel_perfect = false,
			font_type = "hell_shark_arial_masked",
			size =  { scenegraph_definition.channel_tab_anchor.size[1] - 10, scenegraph_definition.channel_tab_anchor.size[2] },
			
			vertical_alignment = "center",
			horizontal_alignment = "center",
			offset = { 0, -5, -1 },
		},
		tab = {
			masked = true,
			color = { 255, 255, 255, 255 },
			texture_size = scenegraph_definition.channel_tab_anchor.size,
			vertical_alignment = "top",
			horizontal_alignment = "left",
			offset = { 0, 0, -3 },
		},
		inner_tab = {
			color = { 255, 0, 0, 0 },
			texture_size =  { scenegraph_definition.channel_tab_anchor.size[1] - 4, scenegraph_definition.channel_tab_anchor.size[2] - 2 },
			vertical_alignment = "top",
			horizontal_alignment = "left",
			offset = { 2, -2, -2 },
		},
		frame = {
			masked = true,
			texture_size = frame_settings.texture_size,
			texture_sizes = frame_settings.texture_sizes,
			color = {255,255,255,255},
			offset = { 0, -4, 0},
		},
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
	}

	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {(index-1) * scenegraph_definition.channel_tab_anchor.size[1],0,0}
	widget.scenegraph_id = "channel_tab_anchor"

	return widget
end

local private_user_list_frame = {
	element = {
		passes = {
			{	pass_type = "hotspot",
				content_id = "hotspot",
			},
			{	pass_type = "hotspot",
				content_id = "screen_hotspot",
				scenegraph_id = "root",
			},
			{	pass_type = "texture_frame",
				texture_id = "frame",
				style_id = "frame",
			},
			{	pass_type = "rect",
				style_id = "rect",
			},
		}
	},
	content = {
		frame = UIFrameSettings.menu_frame_06.texture,
		hotspot = {},
		screen_hotspot = {}
	},
	style = {
		frame = {
			texture_size = UIFrameSettings.menu_frame_06.texture_size,
			texture_sizes = UIFrameSettings.menu_frame_06.texture_sizes,
			color = {255,255,255,255},
			offset = {0,0,5},
		},
		rect = {
			color = Colors.get_table("black"),
			offset = {0,0,0},
			vertical_alignment = "top",
			horizontal_alignment = "left",
		},
	},
	offset = {0,0,0},
	scenegraph_id = "private_user_list",
}

local recent_channels_list_frame = {
	element = {
		passes = {
			{	pass_type = "hotspot",
				content_id = "hotspot",
			},
			{	pass_type = "hotspot",
				content_id = "screen_hotspot",
				scenegraph_id = "root",
			},
			{	pass_type = "texture_frame",
				texture_id = "frame",
				style_id = "frame",
			},
			{	pass_type = "rect",
				style_id = "rect",
			},
		}
	},
	content = {
		frame = UIFrameSettings.menu_frame_06.texture,
		hotspot = {},
		screen_hotspot = {},
		num_recent_channels = 0,
	},
	style = {
		frame = {
			texture_size = UIFrameSettings.menu_frame_06.texture_size,
			texture_sizes = UIFrameSettings.menu_frame_06.texture_sizes,
			color = {255,255,255,255},
			offset = {0,0,5},
		},
		rect = {
			color = Colors.get_table("black"),
			offset = {0,0,0},
			vertical_alignment = "top",
			horizontal_alignment = "left",
		},
	},
	offset = {0,0,0},
	scenegraph_id = "channels_button_list",
}

local popular_channels_list_frame = {
	element = {
		passes = {
			{	pass_type = "hotspot",
				content_id = "hotspot",
			},
			{	pass_type = "hotspot",
				content_id = "screen_hotspot",
				scenegraph_id = "root",
			},
			{	pass_type = "texture_frame",
				texture_id = "frame",
				style_id = "frame",
			},
			{	pass_type = "rect",
				style_id = "rect",
			},
		}
	},
	content = {
		frame = UIFrameSettings.menu_frame_06.texture,
		hotspot = {},
		screen_hotspot = {}
	},
	style = {
		frame = {
			texture_size = UIFrameSettings.menu_frame_06.texture_size,
			texture_sizes = UIFrameSettings.menu_frame_06.texture_sizes,
			color = {255,255,255,255},
			offset = {0,0,5},
		},
		rect = {
			color = Colors.get_table("black"),
			offset = {0,0,0},
			vertical_alignment = "top",
			horizontal_alignment = "left",
		},
	},
	offset = {0,0,0},
	scenegraph_id = "popular_channels_button_list",
}

function create_channel_entry(name, offset_y)
	local widget = { element = {} }

	local passes = {
		{	pass_type = "hotspot",
			content_id = "exit_button_hotspot",
			style_id = "exit_button_hotspot",
		},
		{	pass_type = "texture",
			texture_id = "exit_texture_id",
			style_id = "exit_button",
			content_check_function = function(content)
				return not content.exit_button_hotspot.is_hover
			end,
		},
		{	pass_type = "texture",
			texture_id = "exit_texture_hover_id",
			style_id = "exit_button_hover",
			content_check_function = function(content)
				return content.exit_button_hotspot.is_hover
			end,
		},
		{
			pass_type = "hotspot",
			content_id = "channel_hotspot",
		},
		{
			pass_type = "text",
			style_id = "channel_name",
			text_id = "channel_name",
			content_check_function = function(content, style)
				if content.channel_hotspot.is_hover then
					style.text_color = Colors.get_table("white")
				else
					style.text_color = Colors.get_table("cheeseburger")
				end
				return true		
			end,
		},
	}
	local content = {
		channel_hotspot = {},
		channel_name = name,	
		exit_texture_id = "tabs_icon_power",
		exit_texture_hover_id = "tabs_icon_power_glow",
		exit_button_hotspot = {},
	}
	local style = {
		channel_name = {
			word_wrap = false,
			text_color = Colors.get_table("white"),
						
			font_size = 18,
			dynamic_font = true,
			pixel_perfect = false,
			font_type = "hell_shark_arial",
			
			vertical_alignment = "center",
			horizontal_alignment = "left",
			offset = { 50, 0, 3 },
		},
		exit_button_hotspot = {
			vertical_alignment = "top",
			horizontal_alignment = "right",
			offset = {0,offset_y,0},
			scenegraph_id = "exit_button",
		},
		exit_button_hover = {
			vertical_alignment = "top",
			horizontal_alignment = "right",
			offset = {0,offset_y - 3,0},
			scenegraph_id = "exit_button",
			color = { 255,255,30,30 },
			texture_size = { 30, 30 },
		},
		exit_button = {
			vertical_alignment = "top",
			horizontal_alignment = "right",
			offset = {0,offset_y - 3,0},
			scenegraph_id = "exit_button",
			texture_size = { 30, 30 },
		},
	}

	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,offset_y,0}
	widget.scenegraph_id = "channel_list_entry"

	return widget
end

function create_recent_channel_entry(name, offset_y)
	local widget = { element = {} }

	local passes = {
		{
			pass_type = "hotspot",
			content_id = "channel_hotspot",
		},
		{
			pass_type = "text",
			style_id = "channel_name",
			text_id = "channel_name",
			content_check_function = function(content, style)
				if content.channel_hotspot.is_hover then
					style.text_color = Colors.get_table("white")
				else
					style.text_color = Colors.get_table("cheeseburger")
				end
				return true		
			end,
		},
	}
	local content = {
		channel_hotspot = {},
		channel_name = name,	
		exit_texture_id = "tabs_icon_power",
		exit_texture_hover_id = "tabs_icon_power_glow",
		exit_button_hotspot = {},
	}
	local style = {
		channel_name = {
			word_wrap = false,
			text_color = Colors.get_table("white"),
						
			font_size = 28,
			dynamic_font = true,
			pixel_perfect = false,
			font_type = "hell_shark_arial",
			
			vertical_alignment = "center",
			horizontal_alignment = "left",
			offset = { 50, 0, 3 },
		},
	}

	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,offset_y,0}
	widget.scenegraph_id = "channels_button_list_entry"

	return widget
end

function create_popular_channels_entry(name, num_users, offset_y)
	local widget = { element = {} }

	local passes = {
		{
			pass_type = "hotspot",
			content_id = "channel_hotspot",
		},
		{
			pass_type = "text",
			style_id = "channel_name",
			text_id = "channel_name",
			content_check_function = function(content, style)
				if content.channel_hotspot.is_hover then
					style.text_color = Colors.get_table("white")
				else
					style.text_color = Colors.get_table("cheeseburger")
				end
				return true		
			end,
		},
		{
			pass_type = "text",
			style_id = "num_users",
			text_id = "num_users",
		},
	}
	local content = {
		channel_hotspot = {},
		channel_name = name,	
		num_users = num_users,
		exit_texture_id = "tabs_icon_power",
		exit_texture_hover_id = "tabs_icon_power_glow",
		exit_button_hotspot = {},
	}
	local style = {
		channel_name = {
			word_wrap = false,
			text_color = Colors.get_table("white"),
						
			font_size = 28,
			dynamic_font = true,
			pixel_perfect = false,
			font_type = "hell_shark_arial",
			
			vertical_alignment = "center",
			horizontal_alignment = "left",
			offset = { 50, 0, 3 },
		},
		num_users = {
			word_wrap = false,
			text_color = Colors.get_table("white"),
						
			font_size = 28,
			dynamic_font = true,
			pixel_perfect = false,
			font_type = "hell_shark_arial",
			
			vertical_alignment = "center",
			horizontal_alignment = "right",
			offset = { 50, 0, 3 },
		},
	}

	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,offset_y,0}
	widget.scenegraph_id = "popular_channels_button_list_entry"

	return widget
end

function create_filtered_user_name_entry(name, offset_y)
	local widget = { element = {} }

	local passes = {
		{
			pass_type = "hotspot",
			content_id = "user_name_hotspot",
		},
		{
			pass_type = "text",
			style_id = "user_name",
			text_id = "user_name",
			content_check_function = function(content, style)
				if content.user_name_hotspot.is_hover then
					style.text_color = Colors.get_table("white")
				else
					style.text_color = Colors.get_table("medium_purple")
				end
				return true		
			end,
		},
	}
	local content = {
		user_name_hotspot = {},
		user_name = name,	
		exit_texture_id = "tabs_icon_power",
		exit_texture_hover_id = "tabs_icon_power_glow",
		exit_button_hotspot = {},
	}
	local style = {
		user_name = {
			word_wrap = false,
			text_color = Colors.get_table("white"),
						
			font_size = 16,
			dynamic_font = true,
			pixel_perfect = false,
			font_type = "hell_shark_arial",
			
			vertical_alignment = "center",
			horizontal_alignment = "left",
			offset = { 30, 0, 3 },
		},
	}

	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,offset_y,0}
	widget.scenegraph_id = "filtered_user_names_list_entry"

	return widget
end

function create_private_user_entry(name, offset_y, new)
	local widget = { element = {} }

	local trimmed_name = string.sub(name, 1, -11)

	local passes = {
		{	pass_type = "hotspot",
			content_id = "exit_button_hotspot",
			style_id = "exit_button_hotspot",
		},
		{	pass_type = "texture",
			texture_id = "exit_texture_id",
			style_id = "exit_button",
			content_check_function = function(content)
				return not content.exit_button_hotspot.is_hover
			end,
		},
		{	pass_type = "texture",
			texture_id = "exit_texture_hover_id",
			style_id = "exit_button_hover",
			content_check_function = function(content)
				return content.exit_button_hotspot.is_hover
			end,
		},
		{
			pass_type = "hotspot",
			content_id = "user_hotspot",
		},
		{
			pass_type = "text",
			style_id = "user_name",
			text_id = "trimmed_name",
			content_check_function = function(content, style)
				local selected_color = style.selected_color
				local unselected_color = style.unselected_color
				if content.user_hotspot.is_hover then
					style.text_color = selected_color
				else
					local blend = 1
					if content.new then	
						local time = Managers.time:time("main")
						blend = 0.5 + math.sin(time * 8) * 0.5
					end
					style.current_color[2] = math.lerp(selected_color[2], unselected_color[2], blend)
					style.current_color[3] = math.lerp(selected_color[3], unselected_color[3], blend)
					style.current_color[4] = math.lerp(selected_color[4], unselected_color[4], blend)

					style.text_color = style.current_color
				end
				return true		
			end,
		},
	}
	local content = {
		user_hotspot = {},
		user_name = name,	
		trimmed_name = trimmed_name,
		exit_texture_id = "tabs_icon_power",
		exit_texture_hover_id = "tabs_icon_power_glow",
		exit_button_hotspot = {},
		new = new,
	}
	local style = {
		user_name = {
			word_wrap = false,
			text_color = Colors.get_table("medium_purple"),
			unselected_color = Colors.get_table("medium_purple"),
			selected_color = Colors.get_table("white"),
			current_color = Colors.get_table("white"),
						
			font_size = 16,
			dynamic_font = true,
			pixel_perfect = false,
			font_type = "hell_shark_arial",
			
			vertical_alignment = "center",
			horizontal_alignment = "left",
			offset = { 50, 0, 3 },
		},
		exit_button_hotspot = {
			vertical_alignment = "top",
			horizontal_alignment = "right",
			offset = {0,offset_y + 5,0},
			scenegraph_id = "exit_button_private_user",
		},
		exit_button_hover = {
			vertical_alignment = "top",
			horizontal_alignment = "right",
			offset = {0,offset_y + 5,0},
			scenegraph_id = "exit_button_private_user",
			color = { 255,255,30,30 },
		},
		exit_button = {
			vertical_alignment = "top",
			horizontal_alignment = "right",
			offset = {0,offset_y + 5,0},
			scenegraph_id = "exit_button_private_user",
		},
	}

	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,offset_y,0}
	widget.scenegraph_id = "private_user_list_entry"

	return widget
end

local commands_list_frame = {
	element = {
		passes = {
			{	pass_type = "hotspot",
				content_id = "hotspot",
			},
			{	pass_type = "hotspot",
				content_id = "screen_hotspot",
				scenegraph_id = "root",
			},
			{	pass_type = "texture_frame",
				texture_id = "frame",
				style_id = "frame",
			},
			{	pass_type = "rect",
				style_id = "rect",
			},
		}
	},
	content = {
		frame = UIFrameSettings.menu_frame_06.texture,
		hotspot = {},
		screen_hotspot = {}
	},
	style = {
		frame = {
			texture_size = UIFrameSettings.menu_frame_06.texture_size,
			texture_sizes = UIFrameSettings.menu_frame_06.texture_sizes,
			color = {255,255,255,255},
			offset = {0,0,5},
		},
		rect = {
			color = Colors.get_table("black"),
			offset = {0,0,0},
			vertical_alignment = "top",
			horizontal_alignment = "left",
		},
	},
	offset = {0,0,0},
	scenegraph_id = "commands_list",
}

local filtered_user_names_list_frame = {
	element = {
		passes = {
			{	pass_type = "hotspot",
				content_id = "hotspot",
			},
			{	pass_type = "hotspot",
				content_id = "screen_hotspot",
				scenegraph_id = "root",
			},
			{	pass_type = "texture_frame",
				texture_id = "frame",
				style_id = "frame",
			},
			{	pass_type = "rect",
				style_id = "rect",
			},
		}
	},
	content = {
		frame = UIFrameSettings.menu_frame_06.texture,
		hotspot = {},
		screen_hotspot = {}
	},
	style = {
		frame = {
			texture_size = UIFrameSettings.menu_frame_06.texture_size,
			texture_sizes = UIFrameSettings.menu_frame_06.texture_sizes,
			color = {255,255,255,255},
			offset = {0,0,5},
		},
		rect = {
			color = Colors.get_table("black"),
			offset = {0,0,0},
			vertical_alignment = "top",
			horizontal_alignment = "left",
		},
	},
	offset = {0,0,0},
	scenegraph_id = "filtered_user_names_list",
}

function create_command_entry(command, description, parameter, description_offset, command_color, offset_y, chat_text)
	local widget = { element = {} }

	local passes = {
		{
			pass_type = "hotspot",
			content_id = "command_hotspot",
		},
		{
			pass_type = "text",
			style_id = "command",
			text_id = "command",
		},
		{
			pass_type = "text",
			style_id = "command_compare",
			text_id = "command_compare",
			content_check_function = function(content, style)
				if content.command_hotspot.is_hover then
					content.command_compare = content.command
					return true
				end

				local input = chat_text.text
				local command = content.command 
				local length = string.len(command)
				local start_idx, end_idx = string.find(command, input)
				if start_idx ~= 1 and end_idx ~= length then
					return false
				else
					content.command_compare = input
					return true		
				end
			end,
		},
		{
			pass_type = "text",
			style_id = "description",
			text_id = "description",
			content_check_function = function(content, style)
				return content.description ~= nil
			end,
		},
	}
	local content = {
		command_hotspot = {},
		command = command,	
		command_compare = " ",
		description = description,
		parameter = parameter,
		chat_text = chat_text,
	}
	local style = {
		command = {
			word_wrap = false,
			text_color = Colors.get_table("white"),
									
			font_size = 16,
			dynamic_font = true,
			pixel_perfect = false,
			font_type = "hell_shark_arial",
			
			vertical_alignment = "center",
			horizontal_alignment = "left",
			offset = { 30, 0, 3 },
		},
		command_compare = {
			word_wrap = false,
			text_color = command_color or Colors.get_table("light_blue"),
						
			font_size = 16,
			dynamic_font = true,
			pixel_perfect = false,
			font_type = "hell_shark_arial",
			
			vertical_alignment = "center",
			horizontal_alignment = "left",
			offset = { 30, 0, 4 },
		},
		description = {
			word_wrap = false,
			text_color = Colors.get_table("gray"),
						
			font_size = 16,
			dynamic_font = true,
			pixel_perfect = false,
			font_type = "hell_shark_arial",
			
			vertical_alignment = "center",
			horizontal_alignment = "left",
			offset = { 30 + description_offset, 0, 3 },
		},
	}

	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,offset_y,0}
	widget.scenegraph_id = "commands_list_entry"

	return widget
end

function create_private_button(scenegraph_id, size, frame_name, background_texture, text, font_size, optional_color_name)
	local button_color_name
	if optional_color_name then
		button_color_name = "button_" .. optional_color_name
	else
		button_color_name = "button_normal"
	end
	local background_color = Colors.get_color_table_with_alpha(button_color_name, 255)

	background_texture = background_texture or "button_bg_01"
	local background_texture_settings = UIAtlasHelper.get_atlas_settings_by_texture_name(background_texture)
	local frame_settings = frame_name and UIFrameSettings[frame_name] or UIFrameSettings.button_frame_01

	return  {
		element = {
			passes = {
				{	pass_type = "hotspot",
					content_id = "button_hotspot",
					style_id = "frame",
					content_check_function = function( content)
						content.disable_button = not content.parent.has_private_conversations 
						return true
					end,
				},
				{	pass_type = "texture_frame",
					style_id = "frame",
					texture_id = "frame",
				},
				{	pass_type = "texture_uv",
					style_id = "background",
					content_id = "background",
					
					
					
					
					
					
				},
				{	pass_type = "rect",
					style_id = "clicked_rect",
					content_check_function = function(content)
						local button_hotspot = content.button_hotspot
						local is_clicked = button_hotspot.is_clicked
						return not is_clicked or is_clicked == 0 
					end,
				},
				{	pass_type = "rect",
					style_id = "disabled_rect",
					content_check_function = function(content)
						local button_hotspot = content.button_hotspot
						return button_hotspot.disable_button
					end,
				},
				{	pass_type = "text",
					text_id = "title_text",
					style_id = "title_text",
					content_check_function = function(content)
						local button_hotspot = content.button_hotspot
						return not button_hotspot.disable_button 
					end,
				},
				{	pass_type = "text",
					text_id = "title_text",
					style_id = "title_text_disabled",
					content_check_function = function(content)
						local button_hotspot = content.button_hotspot
						return button_hotspot.disable_button 
					end,
				},
				{	pass_type = "text",
					text_id = "title_text",
					style_id = "title_text_shadow",
				},
				{	pass_type = "texture",
					style_id = "glass_top",
					texture_id = "glass_top",
				},
				{	pass_type = "texture",
					style_id = "glow",
					texture_id = "glow",
				},
				{	pass_type = "texture",
					style_id = "hover_glow",
					texture_id = "hover_glow",
					content_check_function = function(content)
						local button_hotspot = content.button_hotspot
						return not button_hotspot.disable_button and (button_hotspot.is_selected or button_hotspot.is_hover)
					end,
				},
				{	pass_type = "texture",
					style_id = "speech_bubble",
					texture_id = "speech_bubble_id",
					content_check_function = function(content, style)
						return content.num_private_messages > 0
					end,
				},
				{	pass_type = "text",
					text_id = "message_number_text",
					style_id = "message_number",
					content_check_function = function(content)
						local num_private_messages = content.num_private_messages
						if num_private_messages <= 0 then
							return false
						end

						if num_private_messages > 10 then
							content.message_number_text = "..."
						else
							content.message_number_text = tostring(num_private_messages)
						end

						return true
					end,
				},
			},
		},
		content = {
			hover_glow = optional_color_name and ("button_state_hover_" .. optional_color_name) or "button_state_hover",
			glow = optional_color_name and ("button_state_normal_" .. optional_color_name) or "button_state_normal",
			glass_top = "button_glass_01",
			button_hotspot = {},
			title_text = text or "n/a",
			frame = frame_settings.texture,
			num_private_messages = 0,
			has_private_conversations = false,
			background = {
				uvs = { 
					{ 0, 1 - (size[2]/background_texture_settings.size[2]) }, 
					{ size[1]/background_texture_settings.size[1], 1 } 
				},
				texture_id = background_texture,
			},

			speech_bubble_id = "speech_bubble",
			num_private_messages = 0,
			message_number_text = "",
			new_per_user = {},
		},
		style = {
			background = {
				color = background_color,
				offset = {0,0,0},
			},
			clicked_rect = {
				color = {100,0,0,0},
				offset = {0,0,6},
			},
			disabled_rect = {
				color = {150,5,5,5},
				offset = {0,0,6},
			},
			title_text = {
				upper_case = true,
				word_wrap = true,
				font_size = font_size or 24,
				font_type = "hell_shark",
				vertical_alignment = "center",
				horizontal_alignment = "center",
				text_color = Colors.get_color_table_with_alpha("font_button_normal", 255),
				offset = {0,0,5},
			},
			title_text_disabled = {
				upper_case = true,
				word_wrap = true,
				font_size = font_size or 24,
				font_type = "hell_shark",
				vertical_alignment = "center",
				horizontal_alignment = "center",
				text_color = Colors.get_color_table_with_alpha("gray", 255),
				offset = {0,0,5},
			},
			title_text_shadow = {
				upper_case = true,
				word_wrap = true,
				font_size = font_size or 24,
				font_type = "hell_shark",
				vertical_alignment = "center",
				horizontal_alignment = "center",
				text_color = Colors.get_color_table_with_alpha("black", 255),
				offset = {2,-2,4},
			},
			frame = {
				texture_size = frame_settings.texture_size,
				texture_sizes = frame_settings.texture_sizes,
				color = {255,255,255,255},
				offset = { 0, 0, 7},
			},
			hover_glow = {
				color = {255,255,255,255},
				offset = { 0, frame_settings.texture_sizes.horizontal[2], 1 },
				size = { size[1], math.min(60, size[2] - frame_settings.texture_sizes.horizontal[2]*2) },
			},
			glass_top = {
				color = {255,255,255,255},
				offset = { 0, (size[2] - frame_settings.texture_sizes.horizontal[2]) - 4, 3 },
				size = { size[1], 5 },
			},
			glow = {
				color = {255,255,255,255},
				offset = { 0, frame_settings.texture_sizes.horizontal[2] - 1, 2 },
				size = { size[1], math.min(60, size[2] - frame_settings.texture_sizes.horizontal[2]*2) },
			},
			speech_bubble = {
				texture_size = {35,35 },
				horizontal_alignment = "right",
				vertical_alignment = "top",
				offset = { 10, 10, 10 },
			},
			message_number = {
				word_wrap = true,
				font_size = 18,
				font_type = "hell_shark_arial",
				vertical_alignment = "center",
				horizontal_alignment = "center",
				text_color = { 255,0,0,0 },
				offset = {57,17,11},
			},
		},
		scenegraph_id = scenegraph_id,
		offset = {0,0,0},
	}
end

local function create_emoji()
	return  {
		element = {
			passes = {
				{	
					pass_type = "hotspot",
					content_id = "hotspot",
				},
				{	pass_type = "rounded_background",
					style_id = "rect",
					content_check_function = function(content)
						return content.texture_id and content.hotspot.is_hover
					end,
				},
				{	pass_type = "texture",
					style_id = "texture_id",
					texture_id = "texture_id",
					content_check_function = function(content)
						return content.texture_id
					end,
				},
			},
		},
		content = {
			texture_id = nil,
			hotspot = {},
		},
		style = {
			rect = {
				color = Colors.get_color_table_with_alpha("font_button_normal", 128),
				offset = {7.5,-2.5,-1},
				size = {32 + 5, 32 + 5},
				masked = false,
				corner_radius = 5,
			},
			texture_id = {
				color = {255,255,255,255},
				offset = {10,0,0},
				masked = true,
			},
		},
		offset = {0,0,0},
		scenegraph_id = "emoji",
	}
end

local function create_emoji_frame()

	local frame_settings = UIFrameSettings.menu_frame_06

	local widget = { element = {} }
	local passes = {
		{	pass_type = "hotspot",
			content_id = "hotspot",
		},
		{	pass_type = "hotspot",
			content_id = "screen_hotspot",
			scenegraph_id = "root",
		},
		{	pass_type = "rect",
			style_id = "rect",
		},
		{	pass_type = "texture",
			texture_id = "mask_texture",
			style_id = "mask_rect",
		},
		{
			pass_type = "text",
			text_id = "emoji_text_id",
			style_id = "emoji_text",
			content_check_function = function(content)
				return content.emoji_text_id ~= nil
			end,
		},
		{	pass_type = "texture",
			style_id = "emoji_texture",
			texture_id = "emoji_texture_id",
			content_check_function = function(content)
				return content.emoji_texture_id
			end,
		},
		{	pass_type = "texture_frame",
			texture_id = "frame",
			style_id = "frame",
		},
	}
	local content = {
		frame = frame_settings.texture,
		emoji_text_id = nil,
		emoji_texture_id = nil,
		hotspot = {},
		screen_hotspot = {},
		mask_texture = "mask_rect",
	}
	local style = {
		rect = {
			offset = {0,0,0},
			color = { 255,0,0,0 },
		},
		mask_rect = {
			offset = {0,0,5},
		},
		frame = {
			texture_size = frame_settings.texture_size,
			texture_sizes = frame_settings.texture_sizes,
			color = {255,255,255,255},
			offset = {0,0,5},
		},
		emoji_text = {
			pixel_perfect = true,
			word_wrap = false,
			text_color = Colors.get_table("white"),
			font_type = "hell_shark_arial",
			font_size = 22,
			vertical_alignment = "bottom",
			horizontal_alignment = "left",
			offset = { 0, 10, 0 },
		},
		emoji_texture = {
			vertical_alignment = "bottom",
			horizontal_alignment = "left",
			color = {255,255,255,255},
			offset = {0,10,0},
			masked = false,
			texture_size = { 32, 32 },
		},
	}

	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,0,0}
	widget.scenegraph_id = "emoji_frame"

	return widget
end

local function create_emoji_scroller_func()
	local widget = { element = {} }
	local passes = {
		{	pass_type = "hotspot",
			content_id = "hotspot",
		},
		{	pass_type = "rect",
			style_id = "scrollbar",
		},
	}
	local content = {
		hotspot = {},
	}
	local style = {
		scrollbar = {
			color = Colors.get_color_table_with_alpha("font_button_normal", 128),
		},
	}

	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,0,0}
	widget.scenegraph_id = "emoji_scrollbar"

	return widget
end

local function create_channel_list_entry(scenegraph_id, frame_setting, selected_frame_setting)
	local frame_settings = frame_setting and UIFrameSettings[frame_setting] or UIFrameSettings.menu_frame_06
	local selected_frame_settings = selected_frame_setting and UIFrameSettings[selected_frame_setting] or UIFrameSettings.frame_outer_glow_01

	local widget = { element = {} }
	local passes = {
		{ 	pass_type = "hotspot",
			content_id = "hotspot",
		},
		{	pass_type = "texture_frame",
			texture_id = "frame_id",
			style_id = "frame",
		},
		{
			pass_type = "texture",
			texture_id = "icon_id",
			style_id = "icon",
		},
		{
			pass_type = "text",
			text_id = "channel_name_id",
			style_id = "channel_name",
		},
		{
			pass_type = "text",
			text_id = "num_members_id",
			style_id = "num_members",
		},
		{
			pass_type = "rect",
			style_id = "background",
			content_check_function = function(content, style)
				style.color = content.hotspot.is_hover and style.hover_color or style.base_color

				return true
			end
		},
		{	pass_type = "texture_frame",
			texture_id = "selected_frame_id",
			style_id = "selected_frame",
			content_check_function = function(content)
				return content.channel_name == content.selected_channel
			end,
		},
	}
	local content = {
		frame_id = frame_settings.texture,
		selected_frame_id = selected_frame_settings.texture,
		icon_id = "icons_placeholder",
		channel_name_id = "",
		num_members_id = "0",
		hotspot = {},
	}
	local style = {
		background = {
			color = { 0,0,0,0 },
			base_color = { 255,0,0,0 },
			hover_color = { 255,30,30,30 },
			offset = { 0,0, -1},
			size = {0,0},
		},
		icon = {
			vertical_alignment = "center",
			horizontal_alignment = "left",
			texture_size = { 0,0 },
		},	
		frame = {
			texture_size = frame_settings.texture_size,
			texture_sizes = frame_settings.texture_sizes,
			color = {255,255,255,255},
			offset = {0,0,5},
		},
		selected_frame = {
			texture_size = selected_frame_settings.texture_size,
			texture_sizes = selected_frame_settings.texture_sizes,
			color = {255,255,255,255},
			offset = {0,-5,4},
			frame_margins = { -13, -13 },
		},
		channel_name = {
			dynamic_font = true,
			pixel_perfect = true,
			word_wrap = false,
			text_color = Colors.get_table("font_button_normal"),
			font_type = "hell_shark_arial",
			font_size = 16,
			vertical_alignment = "top",
			horizontal_alignment = "left",
			offset = { 0, -10, 0 },
		},
		num_members = {
			dynamic_font = true,
			pixel_perfect = true,
			word_wrap = false,
			text_color = Colors.get_table("white"),
			font_type = "hell_shark_arial",
			font_size = 12,
			vertical_alignment = "bottom",
			horizontal_alignment = "left",
			offset = { 0, 0, 0 },
		},
	}

	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,0,0}
	widget.scenegraph_id = scenegraph_id

	return widget
end

local function create_channels_window(scenegraph_id, size)
	local background_texture = "menu_frame_bg_03"
	local background_texture_settings = UIAtlasHelper.get_atlas_settings_by_texture_name(background_texture)

	local frame_settings = UIFrameSettings.menu_frame_02
	local inner_frame_settings = UIFrameSettings.menu_frame_06
	local channels_frame_settings = UIFrameSettings.menu_frame_06

	local widget = { element = {} }
	local passes = {
		{	pass_type = "hotspot",
			content_id = "input_hotspot",
			scenegraph_id = "channels_window_text_box",
		},
		{	pass_type = "hotspot",
			content_id = "widget_hotspot",
			scenegraph_id = "channels_window_root",
		},
		{	pass_type = "hotspot",
			content_id = "channels_list_hotspot",
			scenegraph_id = "channels_window_root",
		},
		{	pass_type = "hotspot",
			content_id = "screen_hotspot",
			scenegraph_id = "root",
		},
		{	pass_type = "hotspot",
			content_id = "close_hotspot",
			scenegraph_id = "channels_window_close",
		},
		{	pass_type = "rotated_texture",
			texture_id = "connecting_icon",
			style_id = "connecting_icon",
			content_check_function = function(content, style)
				if not content.fetching_channels then
					return false
				end
				
				local dt = Managers.time:mean_dt()
				local connecting_rotation_speed = 400
				local connecting_rotation_angle = ((dt*connecting_rotation_speed)) % 360
				local connecting_radians = math.degrees_to_radians(connecting_rotation_angle)

				style.angle = style.angle + connecting_radians

				return true
			end,
		},
		{	style_id = "mask",
			texture_id = "mask_id",
			pass_type = "texture",
			scenegraph_id = "channels_window_text_box",
		},
		{	pass_type = "tiled_texture",
			texture_id = "background_id",
			style_id = "background",
		},
		{	pass_type = "texture_frame",
			texture_id = "frame",
			style_id = "frame",
		},
		{	pass_type = "texture_frame",
			texture_id = "inner_frame",
			style_id = "inner_frame",
		},
		{	pass_type = "rect",
			style_id = "inner_rect",
		},
		{	pass_type = "texture_frame",
			texture_id = "inner_frame",
			style_id = "list_frame",
		},
		{	pass_type = "texture",
			texture_id = "search_icon_id",
			style_id = "search_icon",
			content_check_function = function(content, style)
				if content.text_field_active then
					return
				end

				if content.input_hotspot.is_hover then
					style.color[1] = 128
				else
					style.color[1] = 60
				end

				return true
			end,
		},
		{	pass_type = "rect",
			style_id = "list_inner_rect",
		},
		{	pass_type = "texture",
			texture_id = "background_tint",
			style_id = "background_tint",
		},
		{	style_id = "info_text",
			pass_type = "text",
			text_id = "info_id",
		},
		{	style_id = "search_text",
			pass_type = "text",
			text_id = "search_text_id",
		},
		{	style_id = "channel_text",
			pass_type = "text",
			text_id = "channel_text_id",
		},
		{	pass_type = "tiled_texture",
			texture_id = "background_id",
			style_id = "header_background",
		},
		{	style_id = "header_text",
			pass_type = "text",
			text_id = "header_id",
		},
		{	pass_type = "texture_frame",
			texture_id = "inner_frame",
			style_id = "header_frame",
		},
		{	style_id = "chat_text",
			pass_type = "text",
			text_id = "chat_text_id",
			content_check_function = function( content, style )
				if not content.text_field_active then
					return
				end

				local on = math.floor(Managers.time:time("main") * 2) % 2
				style.caret_color[1] = on == 0 and 255 or 0

				return true
			end,
		},
		{	style_id = "close_text",
			pass_type = "text",
			text_id = "close_text_id",
			content_check_function = function(content, style)
				if content.close_hotspot.is_hover then
					style.text_color[1] = 255
				else
					style.text_color[1] = 128
				end
				return true
			end
		},
	}
	local content = {
		input_hotspot = {},
		screen_hotspot = {},
		widget_hotspot = {},
		channels_list_hotspot = {},
		close_hotspot = {},
		frame = frame_settings.texture,
		inner_frame = inner_frame_settings.texture,
		background = {
			uvs = { { 0, 0 }, { math.min(size[1]/background_texture_settings.size[1], 1), math.min(size[2]/background_texture_settings.size[2], 1) } },
			texture_id = background_texture,
		},

		background_id = background_texture,
		background_tint = "gradient_dice_game_reward",
		header_id = "CHANNELS",
		info_id = "",
		text_start_offset = 0, 
		chat_text_id = "",
		caret_index = 1,
		text_index = 1,
		mask_id = "mask_rect",
		search_icon_id = "search_icon",
		channel_text_id = "Channels",
		search_text_id = "Search",
		close_text_id = "X",

		connecting_icon = "matchmaking_connecting_icon",
	}
	local style = {
		connecting_icon = {
			angle = 0,
			pivot = { 25, 25 },
			vertical_alignment = "center",
			horizontal_alignment = "center",
			texture_size = {50,50},
			offset = {0,0,12},
			color = {255,255,255,255},
			scenegraph_id = "channels_window_list_box",
		},
		background = {
			color = {255,60,60,60},
			offset = {0,0,1},
			texture_tiling_size = background_texture_settings.size,
		},
		mask = {
			offset = { 0, 0, 1 },
			color = { 255, 255, 255, 255 },
		},
		frame = {
			texture_size = frame_settings.texture_size,
			texture_sizes = frame_settings.texture_sizes,
			color = {255,255,255,255},
			offset = {0,0,5},
		},
		inner_rect = {
			scenegraph_id = "channels_window_text_box",
			color = {200,10,10,10},
			offset = {0,0,0},
		},
		inner_frame = {
			scenegraph_id = "channels_window_text_box",
			texture_size = inner_frame_settings.texture_size,
			texture_sizes = inner_frame_settings.texture_sizes,
			color = {255,255,255,255},
			offset = {0,0,1},
		},
		search_icon = {
			horizontal_alignment = "right",
			vertical_alignment = "center",
			texture_size = { 24, 24 },
			color = {60,255,255,255 },
			offset =  { -10,0,1 },
			scenegraph_id = "channels_window_text_box",
		},
		background_tint = {
			offset = {0,0,100},
			color = {255,255,255,255},
			scenegraph_id = "screen",
		},
		info_text = {
			word_wrap = true,
			dynamic_font = true,
			pixel_perfect = true,
			word_wrap = true,
			text_color = Colors.get_color_table_with_alpha("font_default", 255),
			font_type = "hell_shark",
			font_size = 16,
			vertical_alignment = "center",
			horizontal_alignment = "right",
			offset = { -320, 0, 2 },
			scenegraph_id = "channels_window_text_box",
		},
		search_text = {
			dynamic_font = true,
			pixel_perfect = true,
			word_wrap = false,
			text_color = Colors.get_table("font_default"),
			font_type = "hell_shark",
			font_size = 22,
			vertical_alignment = "top",
			horizontal_alignment = "left",
			offset = { 5, 25, 10 },
			scenegraph_id = "channels_window_text_box",
		},
		chat_text = {
			horizontal_scroll = true,
			word_wrap = true,
			dynamic_font = true,
			pixel_perfect = true,
			word_wrap = false,
			text_color = Colors.get_table("white"),
			font_type = "hell_shark_arial",
			font_size = 16,
			vertical_alignment = "center",
			horizontal_alignment = "left",
			offset = { 5, 13, 10 },
			scenegraph_id = "channels_window_text_box",

			caret_size = { 2, 18 },
			caret_offset = { -2, -2, 4 },
			caret_color = Colors.get_table("white"),
		},
		channel_text = {
			dynamic_font = true,
			pixel_perfect = true,
			word_wrap = false,
			text_color = Colors.get_table("font_default"),
			font_type = "hell_shark",
			font_size = 22,
			vertical_alignment = "top",
			horizontal_alignment = "left",
			offset = { 5, 25, 10 },
			scenegraph_id = "channels_window_list_box",
		},
		header_text = {
			word_wrap = true,
			dynamic_font = true,
			pixel_perfect = true,
			word_wrap = true,
			text_color = Colors.get_color_table_with_alpha("font_button_normal", 255),
			font_type = "hell_shark_header",
			font_size = 28,
			vertical_alignment = "center",
			horizontal_alignment = "center",
			offset = { 0, 0, 10 },
			scenegraph_id = "channels_window_list_header",
		},
		header_frame = {
			texture_size = channels_frame_settings.texture_size,
			texture_sizes = channels_frame_settings.texture_sizes,
			color = {255,255,255,255},
			offset = {0,0,5},
			scenegraph_id = "channels_window_list_header",
		},
		header_background = {
			color = {255,60,60,60},
			offset = {0,0,1},
			scenegraph_id = "channels_window_list_header",
			texture_tiling_size = background_texture_settings.size,
		},
		close_text = {
			dynamic_font = true,
			pixel_perfect = true,
			word_wrap = false,
			text_color = Colors.get_color_table_with_alpha("font_button_normal", 128),
			font_type = "hell_shark",
			font_size = 22,
			vertical_alignment = "center",
			horizontal_alignment = "center",
			offset = { 0, 0, 10 },
			scenegraph_id = "channels_window_close",
		},
		list_inner_rect = {
			scenegraph_id = "channels_window_list_box",
			color = {200,10,10,10},
			offset = {0,0,0},
		},
		list_frame = {
			scenegraph_id = "channels_window_list_box",
			texture_size = inner_frame_settings.texture_size,
			texture_sizes = inner_frame_settings.texture_sizes,
			color = {255,255,255,255},
			offset = {0,0,1},
		},
	}

	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,0,0}
	widget.scenegraph_id = scenegraph_id

	return widget
end

local function create_create_channel_window(scenegraph_id, size)
	local background_texture = "menu_frame_bg_03"
	local background_texture_settings = UIAtlasHelper.get_atlas_settings_by_texture_name(background_texture)

	local frame_settings = UIFrameSettings.menu_frame_02
	local inner_frame_settings = UIFrameSettings.menu_frame_06
	local channels_frame_settings = UIFrameSettings.menu_frame_06

	local widget = { element = {} }
	local passes = {
		{	pass_type = "hotspot",
			content_id = "input_hotspot",
			scenegraph_id = "create_channel_input",
		},
		{	pass_type = "hotspot",
			content_id = "widget_hotspot",
			scenegraph_id = "create_channels_window_root",
		},
		{	pass_type = "hotspot",
			content_id = "screen_hotspot",
			scenegraph_id = "root",
		},
		{	pass_type = "hotspot",
			content_id = "close_hotspot",
			scenegraph_id = "create_channel_window_close",
		},
		{	pass_type = "tiled_texture",
			texture_id = "background_id",
			style_id = "background",
		},
		{	pass_type = "texture_frame",
			texture_id = "frame",
			style_id = "frame",
		},
		{	pass_type = "texture_frame",
			texture_id = "inner_frame",
			style_id = "inner_frame",
		},
		{	pass_type = "rect",
			style_id = "inner_rect",
		},
		{	pass_type = "texture",
			texture_id = "background_tint",
			style_id = "background_tint",
		},
		{	style_id = "channel_name_text",
			pass_type = "text",
			text_id = "channel_name_id",
		},
		{	pass_type = "texture_uv",
			content_id = "background",
			style_id = "header_background",
		},
		{	style_id = "header_text",
			pass_type = "text",
			text_id = "header_id",
		},
		{	pass_type = "texture_frame",
			texture_id = "inner_frame",
			style_id = "header_frame",
		},
		{	style_id = "chat_text",
			pass_type = "text",
			text_id = "chat_text_id",
			content_check_function = function( content, style )
				if not content.text_field_active then
					return
				end

				local on = math.floor(Managers.time:time("main") * 2) % 2
				style.caret_color[1] = on == 0 and 255 or 0

				return true
			end,
		},
		{	style_id = "close_text",
			pass_type = "text",
			text_id = "close_text_id",
			content_check_function = function(content, style)
				if content.close_hotspot.is_hover then
					style.text_color[1] = 255
				else
					style.text_color[1] = 128
				end
				return true
			end
		},
	}
	local content = {
		input_hotspot = {},
		screen_hotspot = {},
		widget_hotspot = {},
		channels_list_hotspot = {},
		close_hotspot = {},
		frame = frame_settings.texture,
		inner_frame = inner_frame_settings.texture,
		background = {
			uvs = { { 0, 0 }, { math.min(size[1]/background_texture_settings.size[1], 1), math.min(size[2]/background_texture_settings.size[2], 1) } },
			texture_id = background_texture,
		},

		background_id = background_texture,
		background_tint = "gradient_dice_game_reward",
		header_id = "CREATE CHANNEL",
		text_start_offset = 0, 
		chat_text_id = "",
		caret_index = 1,
		text_index = 1,
		channel_name_id = "Channel Name",
		close_text_id = "X",
	}
	local style = {
		background = {
			color = {255,60,60,60},
			offset = {0,0,1},
			texture_tiling_size = background_texture_settings.size,
		},
		frame = {
			texture_size = frame_settings.texture_size,
			texture_sizes = frame_settings.texture_sizes,
			color = {255,255,255,255},
			offset = {0,0,5},
		},
		inner_rect = {
			scenegraph_id = "create_channel_input",
			color = {200,10,10,10},
			offset = {0,0,0},
		},
		inner_frame = {
			scenegraph_id = "create_channel_input",
			texture_size = inner_frame_settings.texture_size,
			texture_sizes = inner_frame_settings.texture_sizes,
			color = {255,255,255,255},
			offset = {0,0,1},
		},
		search_icon = {
			horizontal_alignment = "right",
			vertical_alignment = "center",
			texture_size = { 24, 24 },
			color = {60,255,255,255 },
			offset =  { -10,0,1 },
			scenegraph_id = "create_channel_input",
		},
		background_tint = {
			offset = {0,0,100},
			color = {255,255,255,255},
			scenegraph_id = "screen",
		},
		channel_name_text = {
			dynamic_font = true,
			pixel_perfect = true,
			word_wrap = false,
			text_color = Colors.get_table("font_default"),
			font_type = "hell_shark",
			font_size = 22,
			vertical_alignment = "top",
			horizontal_alignment = "left",
			offset = { 5, 25, 10 },
			scenegraph_id = "create_channel_input",
		},
		chat_text = {
			horizontal_scroll = true,
			word_wrap = true,
			dynamic_font = true,
			pixel_perfect = true,
			word_wrap = false,
			text_color = Colors.get_table("white"),
			font_type = "hell_shark_arial",
			font_size = 16,
			vertical_alignment = "center",
			horizontal_alignment = "left",
			offset = { 5, 13, 10 },
			scenegraph_id = "create_channel_input",

			caret_size = { 2, 18 },
			caret_offset = { -2, -2, 4 },
			caret_color = Colors.get_table("white"),
		},
		header_text = {
			word_wrap = true,
			dynamic_font = true,
			pixel_perfect = true,
			word_wrap = true,
			text_color = Colors.get_color_table_with_alpha("font_button_normal", 255),
			font_type = "hell_shark_header",
			font_size = 28,
			vertical_alignment = "center",
			horizontal_alignment = "center",
			offset = { 0, 0, 10 },
			scenegraph_id = "create_channel_window_list_header",
		},
		header_frame = {
			texture_size = channels_frame_settings.texture_size,
			texture_sizes = channels_frame_settings.texture_sizes,
			color = {255,255,255,255},
			offset = {0,0,5},
			scenegraph_id = "create_channel_window_list_header",
		},
		header_background = {
			color = {255,60,60,60},
			offset = {0,0,1},
			scenegraph_id = "create_channel_window_list_header",
		},
		close_text = {
			dynamic_font = true,
			pixel_perfect = true,
			word_wrap = false,
			text_color = Colors.get_color_table_with_alpha("font_button_normal", 128),
			font_type = "hell_shark",
			font_size = 22,
			vertical_alignment = "center",
			horizontal_alignment = "center",
			offset = { 0, 0, 10 },
			scenegraph_id = "create_channel_window_close",
		},
	}

	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,0,0}
	widget.scenegraph_id = scenegraph_id

	return widget
end

local function create_send_invite_window(scenegraph_id, size)
	local background_texture = "menu_frame_bg_03"
	local background_texture_settings = UIAtlasHelper.get_atlas_settings_by_texture_name(background_texture)

	local frame_settings = UIFrameSettings.menu_frame_02
	local inner_frame_settings = UIFrameSettings.menu_frame_06
	local channels_frame_settings = UIFrameSettings.menu_frame_06

	local widget = { element = {} }
	local passes = {
		{	pass_type = "hotspot",
			content_id = "input_hotspot",
			scenegraph_id = "create_channel_input",
		},
		{	pass_type = "hotspot",
			content_id = "widget_hotspot",
			scenegraph_id = "create_channels_window_root",
		},
		{	pass_type = "hotspot",
			content_id = "screen_hotspot",
			scenegraph_id = "root",
		},
		{	pass_type = "hotspot",
			content_id = "close_hotspot",
			scenegraph_id = "create_channel_window_close",
		},
		{	pass_type = "tiled_texture",
			texture_id = "background_id",
			style_id = "background",
		},
		{	pass_type = "texture_frame",
			texture_id = "frame",
			style_id = "frame",
		},
		{	pass_type = "texture_frame",
			texture_id = "inner_frame",
			style_id = "inner_frame",
		},
		{	pass_type = "rect",
			style_id = "inner_rect",
		},
		{	pass_type = "texture",
			texture_id = "background_tint",
			style_id = "background_tint",
		},
		{	style_id = "channel_name_text",
			pass_type = "text",
			text_id = "channel_name_id",
		},
		{	pass_type = "tiled_texture",
			texture_id = "background_id",
			style_id = "header_background",
		},
		{	style_id = "header_text",
			pass_type = "text",
			text_id = "header_id",
		},
		{	pass_type = "texture_frame",
			texture_id = "inner_frame",
			style_id = "header_frame",
		},
		{	style_id = "chat_text",
			pass_type = "text",
			text_id = "chat_text_id",
			content_check_function = function( content, style )
				if not content.text_field_active then
					return
				end

				local on = math.floor(Managers.time:time("main") * 2) % 2
				style.caret_color[1] = on == 0 and 255 or 0

				return true
			end,
		},
		{	style_id = "close_text",
			pass_type = "text",
			text_id = "close_text_id",
			content_check_function = function(content, style)
				if content.close_hotspot.is_hover then
					style.text_color[1] = 255
				else
					style.text_color[1] = 128
				end
				return true
			end
		},
	}
	local content = {
		input_hotspot = {},
		screen_hotspot = {},
		widget_hotspot = {},
		channels_list_hotspot = {},
		close_hotspot = {},
		frame = frame_settings.texture,
		inner_frame = inner_frame_settings.texture,
		background = {
			uvs = { { 0, 0 }, { math.min(size[1]/background_texture_settings.size[1], 1), math.min(size[2]/background_texture_settings.size[2], 1) } },
			texture_id = background_texture,
		},

		background_id = background_texture,
		background_tint = "gradient_dice_game_reward",
		header_id = "POST INVITE LINK",
		text_start_offset = 0, 
		chat_text_id = "",
		caret_index = 1,
		text_index = 1,
		channel_name_id = "Description",
		close_text_id = "X",
	}
	local style = {
		background = {
			color = {255,60,60,60},
			offset = {0,0,1},
			texture_tiling_size = background_texture_settings.size,
		},
		frame = {
			texture_size = frame_settings.texture_size,
			texture_sizes = frame_settings.texture_sizes,
			color = {255,255,255,255},
			offset = {0,0,5},
		},
		inner_rect = {
			scenegraph_id = "create_channel_input",
			color = {200,10,10,10},
			offset = {0,0,0},
		},
		inner_frame = {
			scenegraph_id = "create_channel_input",
			texture_size = inner_frame_settings.texture_size,
			texture_sizes = inner_frame_settings.texture_sizes,
			color = {255,255,255,255},
			offset = {0,0,1},
		},
		search_icon = {
			horizontal_alignment = "right",
			vertical_alignment = "center",
			texture_size = { 24, 24 },
			color = {60,255,255,255 },
			offset =  { -10,0,1 },
			scenegraph_id = "create_channel_input",
		},
		background_tint = {
			offset = {0,0,100},
			color = {255,255,255,255},
			scenegraph_id = "screen",
		},
		channel_name_text = {
			dynamic_font = true,
			pixel_perfect = true,
			word_wrap = false,
			text_color = Colors.get_table("font_default"),
			font_type = "hell_shark",
			font_size = 22,
			vertical_alignment = "top",
			horizontal_alignment = "left",
			offset = { 5, 25, 10 },
			scenegraph_id = "create_channel_input",
		},
		chat_text = {
			horizontal_scroll = true,
			word_wrap = true,
			dynamic_font = true,
			pixel_perfect = true,
			word_wrap = false,
			text_color = Colors.get_table("white"),
			font_type = "hell_shark_arial",
			font_size = 16,
			vertical_alignment = "center",
			horizontal_alignment = "left",
			offset = { 5, 13, 10 },
			scenegraph_id = "create_channel_input",

			caret_size = { 2, 18 },
			caret_offset = { -2, -2, 4 },
			caret_color = Colors.get_table("white"),
		},
		header_text = {
			word_wrap = true,
			dynamic_font = true,
			pixel_perfect = true,
			word_wrap = true,
			text_color = Colors.get_color_table_with_alpha("font_button_normal", 255),
			font_type = "hell_shark_header",
			font_size = 28,
			vertical_alignment = "center",
			horizontal_alignment = "center",
			offset = { 0, 0, 10 },
			scenegraph_id = "create_channel_window_list_header",
		},
		header_frame = {
			texture_size = channels_frame_settings.texture_size,
			texture_sizes = channels_frame_settings.texture_sizes,
			color = {255,255,255,255},
			offset = {0,0,5},
			scenegraph_id = "create_channel_window_list_header",
		},
		header_background = {
			color = {255,60,60,60},
			offset = {0,0,1},
			scenegraph_id = "create_channel_window_list_header",
			texture_tiling_size = background_texture_settings.size,
		},
		close_text = {
			dynamic_font = true,
			pixel_perfect = true,
			word_wrap = false,
			text_color = Colors.get_color_table_with_alpha("font_button_normal", 128),
			font_type = "hell_shark",
			font_size = 22,
			vertical_alignment = "center",
			horizontal_alignment = "center",
			offset = { 0, 0, 10 },
			scenegraph_id = "create_channel_window_close",
		},
	}

	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,0,0}
	widget.scenegraph_id = scenegraph_id

	return widget
end

local function create_recent_channels_window(scenegraph_id, size)
	local background_texture = "menu_frame_bg_03"
	local background_texture_settings = UIAtlasHelper.get_atlas_settings_by_texture_name(background_texture)

	local frame_settings = UIFrameSettings.menu_frame_02
	local inner_frame_settings = UIFrameSettings.menu_frame_06
	local channels_frame_settings = UIFrameSettings.menu_frame_06

	local widget = { element = {} }
	local passes = {
		{	pass_type = "hotspot",
			content_id = "list_hotspot",
			scenegraph_id = "recent_channels_window_list_box",
		},
		{	pass_type = "hotspot",
			content_id = "widget_hotspot",
			scenegraph_id = "recent_channels_window_root",
		},
		{	pass_type = "hotspot",
			content_id = "screen_hotspot",
			scenegraph_id = "root",
		},
		{	pass_type = "hotspot",
			content_id = "close_hotspot",
			scenegraph_id = "recent_channels_window_close",
		},
		{	pass_type = "rotated_texture",
			texture_id = "connecting_icon",
			style_id = "connecting_icon",
			content_check_function = function(content, style)
				if not content.fetching_channels then
					return false
				end
				
				local dt = Managers.time:mean_dt()
				local connecting_rotation_speed = 400
				local connecting_rotation_angle = ((dt*connecting_rotation_speed)) % 360
				local connecting_radians = math.degrees_to_radians(connecting_rotation_angle)

				style.angle = style.angle + connecting_radians

				return true
			end,
		},
		{	pass_type = "tiled_texture",
			texture_id = "background_id",
			style_id = "background",
		},
		{	pass_type = "texture_frame",
			texture_id = "frame",
			style_id = "frame",
		},
		{	pass_type = "texture_frame",
			texture_id = "inner_frame",
			style_id = "inner_frame",
		},
		{	pass_type = "rect",
			style_id = "inner_rect",
		},
		{	pass_type = "texture",
			texture_id = "background_tint",
			style_id = "background_tint",
		},
		{	pass_type = "tiled_texture",
			texture_id = "background_id",
			style_id = "header_background",
		},
		{	style_id = "header_text",
			pass_type = "text",
			text_id = "header_id",
		},
		{	pass_type = "texture_frame",
			texture_id = "inner_frame",
			style_id = "header_frame",
		},
		{	style_id = "close_text",
			pass_type = "text",
			text_id = "close_text_id",
			content_check_function = function(content, style)
				if content.close_hotspot.is_hover then
					style.text_color[1] = 255
				else
					style.text_color[1] = 128
				end
				return true
			end
		},
	}
	local content = {
		list_hotspot = {},
		screen_hotspot = {},
		widget_hotspot = {},
		channels_list_hotspot = {},
		close_hotspot = {},
		frame = frame_settings.texture,
		inner_frame = inner_frame_settings.texture,
		background = {
			uvs = { { 0, 0 }, { math.min(size[1]/background_texture_settings.size[1], 1), math.min(size[2]/background_texture_settings.size[2], 1) } },
			texture_id = background_texture,
		},

		background_id = background_texture,
		background_tint = "gradient_dice_game_reward",
		header_id = "RECENT CHANNELS",
		text_start_offset = 0, 
		chat_text_id = "",
		caret_index = 1,
		text_index = 1,
		channel_name_id = "Channel Name",
		close_text_id = "X",

		connecting_icon = "matchmaking_connecting_icon",
	}
	local style = {
		connecting_icon = {
			angle = 0,
			pivot = { 25, 25 },
			vertical_alignment = "center",
			horizontal_alignment = "center",
			texture_size = {50,50},
			offset = {0,0,12},
			color = {255,255,255,255},
			scenegraph_id = "recent_channels_window_list_box",
		},
		background = {
			color = {255,60,60,60},
			offset = {0,0,1},
			texture_tiling_size = background_texture_settings.size,
		},
		frame = {
			texture_size = frame_settings.texture_size,
			texture_sizes = frame_settings.texture_sizes,
			color = {255,255,255,255},
			offset = {0,0,5},
		},
		inner_rect = {
			scenegraph_id = "recent_channels_window_list_box",
			color = {200,10,10,10},
			offset = {0,0,0},
		},
		inner_frame = {
			scenegraph_id = "recent_channels_window_list_box",
			texture_size = inner_frame_settings.texture_size,
			texture_sizes = inner_frame_settings.texture_sizes,
			color = {255,255,255,255},
			offset = {0,0,1},
		},
		background_tint = {
			offset = {0,0,100},
			color = {255,255,255,255},
			scenegraph_id = "screen",
		},
		header_text = {
			word_wrap = true,
			dynamic_font = true,
			pixel_perfect = true,
			word_wrap = true,
			text_color = Colors.get_color_table_with_alpha("font_button_normal", 255),
			font_type = "hell_shark_header",
			font_size = 28,
			vertical_alignment = "center",
			horizontal_alignment = "center",
			offset = { 0, 0, 10 },
			scenegraph_id = "recent_channel_window_list_header",
		},
		header_frame = {
			texture_size = channels_frame_settings.texture_size,
			texture_sizes = channels_frame_settings.texture_sizes,
			color = {255,255,255,255},
			offset = {0,0,5},
			scenegraph_id = "recent_channel_window_list_header",
		},
		header_background = {
			color = {255,60,60,60},
			offset = {0,0,1},
			scenegraph_id = "recent_channel_window_list_header",
			texture_tiling_size = background_texture_settings.size,
		},
		close_text = {
			dynamic_font = true,
			pixel_perfect = true,
			word_wrap = false,
			text_color = Colors.get_color_table_with_alpha("font_button_normal", 128),
			font_type = "hell_shark",
			font_size = 22,
			vertical_alignment = "center",
			horizontal_alignment = "center",
			offset = { 0, 0, 10 },
			scenegraph_id = "recent_channels_window_close",
		},
	}

	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,0,0}
	widget.scenegraph_id = scenegraph_id

	return widget
end

function create_default_button(scenegraph_id, size, frame_name, background_texture, text, font_size, disable_dynamic_font_size)
	background_texture = background_texture or "button_bg_01"
	local background_texture_settings = UIAtlasHelper.get_atlas_settings_by_texture_name(background_texture)

	local frame_settings = frame_name and UIFrameSettings[frame_name] or UIFrameSettings.button_frame_01  
	local frame_width = frame_settings.texture_sizes.corner[1]

	return  {
		element = {
			passes = {
				{	pass_type = "hotspot",
					content_id = "button_hotspot",
					style_id = "frame",
				},
				{	pass_type = "texture_frame",
					style_id = "frame",
					texture_id = "frame",
					content_check_function = function(content)
						return content.draw_frame
					end,
				},
				{	pass_type = "texture_uv",
					style_id = "background",
					content_id = "background",
				},
				{	pass_type = "texture",
					style_id = "background_fade",
					texture_id = "background_fade",
				},
				{	pass_type = "texture",
					style_id = "hover_glow",
					texture_id = "hover_glow",
				},
				{	pass_type = "rect",
					style_id = "clicked_rect",
				},
				{	pass_type = "rect",
					style_id = "disabled_rect",
					content_check_function = function(content)
						local button_hotspot = content.button_hotspot
						return button_hotspot.disable_button
					end,
				},
				{	pass_type = "text",
					text_id = "title_text",
					style_id = "title_text",
					content_check_function = function(content)
						local button_hotspot = content.button_hotspot
						return not button_hotspot.disable_button 
					end,
				},
				{	pass_type = "text",
					text_id = "title_text",
					style_id = "title_text_disabled",
					content_check_function = function(content)
						local button_hotspot = content.button_hotspot
						return button_hotspot.disable_button 
					end,
				},
				{	pass_type = "text",
					text_id = "title_text",
					style_id = "title_text_shadow",
				},
				{	pass_type = "texture",
					style_id = "glass_top",
					texture_id = "glass",
				},
				{	pass_type = "texture",
					style_id = "glass_bottom",
					texture_id = "glass",
				},
			},
		},
		content = {
			glass = "button_glass_02",
			button_hotspot = {},
			title_text = text or "n/a",
			frame = frame_settings.texture,
			draw_frame = true,

			hover_glow = "button_state_default",
			background_fade = "button_bg_fade",
			background = {
				uvs = { 
					{ 0, 1 - (size[2]/background_texture_settings.size[2]) }, 
					{ size[1]/background_texture_settings.size[1], 1 } 
				},
				texture_id = background_texture,
			},
		},
		style = {
			background = {
				color = {255,150,150,150},
				offset = {0,0,0},
			},
			background_fade = {
				color = {200,255,255,255},
				offset = { frame_width, frame_width - 2, 2 },
				size = { size[1] - frame_width*2, size[2] - frame_width*2 },
			},
			hover_glow = {
				color = {0,255,255,255},
				offset = { 0, frame_width - 2, 3 },
				size = { size[1], math.min(size[2] - 5, 80) },
			},
			clicked_rect = {
				color = {0,0,0,0},
				offset = {0,0,7},
			},
			disabled_rect = {
				color = {150,20,20,20},
				offset = {0,0,1},
			},
			title_text = {
				dynamic_font_size = not disable_dynamic_font_size,
				upper_case = true,
				
				font_size = font_size or 24,
				font_type = "hell_shark",
				vertical_alignment = "center",
				horizontal_alignment = "center",
				text_color = Colors.get_color_table_with_alpha("font_button_normal", 255),
				default_text_color = Colors.get_color_table_with_alpha("font_button_normal", 255),
				select_text_color = Colors.get_color_table_with_alpha("white", 255),
				size = { size[1] - 40, size[2] },
				offset = {20,-2,6},
			},
			title_text_disabled = {
				dynamic_font_size = true,
				upper_case = true,
				word_wrap = true,
				font_size = font_size or 24,
				font_type = "hell_shark",
				vertical_alignment = "center",
				horizontal_alignment = "center",
				text_color = Colors.get_color_table_with_alpha("gray", 255),
				default_text_color = Colors.get_color_table_with_alpha("gray", 255),
				size = { size[1] - 40, size[2] },
				offset = {20,0,6},
			},
			title_text_shadow = {
				dynamic_font_size = true,
				upper_case = true,
				word_wrap = true,
				font_size = font_size or 24,
				font_type = "hell_shark",
				vertical_alignment = "center",
				horizontal_alignment = "center",
				text_color = Colors.get_color_table_with_alpha("black", 255),
				default_text_color = Colors.get_color_table_with_alpha("black", 255),
				size = { size[1] - 40, size[2] },
				offset = {22,-2,5},
			},
			frame = {
				texture_size = frame_settings.texture_size,
				texture_sizes = frame_settings.texture_sizes,
				color = {255,255,255,255},
				offset = { 0, 0, 8},
			},
			glass_top = {
				color = {255,255,255,255},
				offset = { 0, size[2] - (frame_width + 11), 4 },
				size = { size[1], 11 },
			},
			glass_bottom = {
				color = {100,255,255,255},
				offset = { 0, (frame_width - 9), 4 },
				size = { size[1], 11 },
			},
		},
		scenegraph_id = scenegraph_id,
		offset = {0,0,0},
	}
end

local widget_definitions = {
	widgets = {
		frame_widget = create_window("popup_root", scenegraph_definition.popup_root.size),
		chat_output_widget = create_chat_output_widget("feed_area_edge", 0),	
		name_list_widget = UIWidgets.create_rect_with_frame("list_area", scenegraph_definition.list_area.size, { 128 + 32, 0, 0, 0 }, user_list_frame_name),
		list_area_hotspot_widget = UIWidgets.create_simple_hotspot("list_area"),
		private_messages_widget = create_private_button("private_messages_button", scenegraph_definition.private_messages_button.size, nil, nil, "Private", 20),
		
		send_invite_widget = create_default_button("channels_button", scenegraph_definition.channels_button.size, nil, nil, "Invite", 20),
		channels_widget = create_default_button("popular_channels_button", scenegraph_definition.popular_channels_button.size, nil, nil, "Channels", 20),
		commands_widget = create_default_button("commands_button", scenegraph_definition.commands_button.size, nil, nil, "?", 20, true),
		emoji_widget = create_default_button("emoji_button", scenegraph_definition.emoji_button.size, nil, nil, ":)", 20, true),
	},

	
	create_channel_entry_func = create_channel_entry,
	channel_list_frame = channel_list_frame,

	create_channel_tab = create_channel_tab,

	create_private_user_entry_func = create_private_user_entry,
	private_user_list_frame = private_user_list_frame,

	create_recent_channel_entry_func = create_recent_channel_entry,
	recent_channels_list_frame = recent_channels_list_frame,

	create_popular_channels_entry_func = create_popular_channels_entry,
	popular_channels_list_frame = popular_channels_list_frame,

	create_command_entry_func = create_command_entry,
	commands_list_frame = commands_list_frame,

	create_emoji_func = create_emoji,
	create_emoji_frame_func = create_emoji_frame,
	create_emoji_scroller_func = create_emoji_scroller_func,

	channels_window = create_channels_window("channels_window_root", scenegraph_definition.channels_window_root.size),
	channel_entry = create_channel_list_entry("channels_window_list_box_entry"),
	join_channel_button = create_default_button("join_channel_button", scenegraph_definition.join_channel_button.size, nil, nil, "Join", 20),
	create_channel_button = create_default_button("create_channel_button", scenegraph_definition.create_channel_button.size, nil, nil, "Create", 20),
	recent_channels_button = create_default_button("recent_channels_button", scenegraph_definition.recent_channels_button.size, nil, nil, "Recent", 20),
	
	create_channel_window = create_create_channel_window("create_channels_window_root", scenegraph_definition.create_channels_window_root.size),
	inner_create_channel_button = create_default_button("inner_create_channel_button", scenegraph_definition.inner_create_channel_button.size, nil, nil, "Create", 20),

	recent_channels_window = create_recent_channels_window("recent_channels_window_root", scenegraph_definition.recent_channels_window_root.size),
	recent_join_channel_button = create_default_button("recent_join_channel_button", scenegraph_definition.join_channel_button.size, nil, nil, "Join", 20),
	create_channel_list_entry_func = create_channel_list_entry,

	send_invite_window = create_send_invite_window("create_channels_window_root", scenegraph_definition.create_channels_window_root.size),
	send_invite_button = create_default_button("send_invite_button", scenegraph_definition.send_invite_button.size, nil, nil, "Send Invite", 20),

	create_filtered_user_name_entry_func = create_filtered_user_name_entry,
	filtered_user_names_list_frame = filtered_user_names_list_frame,
}

return {
	num_users_in_list = num_users_in_list,
	create_entry_func = create_user_entry,
	scenegraph_definition = scenegraph_definition,
	widget_definitions = widget_definitions,
	emoji_list_settings = emoji_list_settings,
	channels_list_settings = channels_list_settings,
}
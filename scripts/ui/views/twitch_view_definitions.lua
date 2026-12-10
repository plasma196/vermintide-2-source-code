local scenegraph_definition = {
	root = { 
		position = { 0, 0, UILayer.popup+1 },
		size = { 1920, 1080 }, 
		is_root = true 
	},
	screen = {
		position = {0,0,UILayer.popup},
		size = {1920, 1080},
		scale = "fit",
	},
	popup_root = {
		parent = "root",
		position = { -100, 100, 1 },
		horizontal_alignment = "right",
		vertical_alignment = "center",
		size = { 450, 700 },
	},
	exit_button = {
		parent = "popup_root",
		horizontal_alignment = "right",
		vertical_alignment = "top",
		position = { -10, -10, 1 },
		size = { 40, 40 },
	},
	logo = {
		parent = "popup_root",
		position = { 0, -65, 1 },
		horizontal_alignment = "center",
		vertical_alignment = "top",
		size = { 1200 * 0.35, 432 * 0.35 },
	},
	
	
	
	
	
	
	
	connecting = {
		parent = "popup_root",
		horizontal_alignment = "center",
		vertical_alignment = "center",
		position = { 120, -50, 1 },
		size = { 400, 50 },
	},
	error_field = {
		parent = "popup_root",
		horizontal_alignment = "center",
		vertical_alignment = "center",
		position = { 0, -100, 1 },
		size = { 400, 50 },
	},
	popup_text_box = {
		parent = "popup_root",
		horizontal_alignment = "center",
		vertical_alignment = "center",
		position = { -55, -50, 1 },
		size = { 300, 50 },
	},
	popup_text = {
		parent = "logo",
		horizontal_alignment = "center",
		vertical_alignment = "top",
		position = { 0, -90, 2 },
		size = { 450, 260 },
	},
	play_text = {
		parent = "popup_root",
		horizontal_alignment = "center",
		vertical_alignment = "top",
		position = { 0, 90, 2 },
		size = { 450, 260 },
	},
	twitch_connect_button = {
		parent = "popup_text_box",
		horizontal_alignment = "left",
		vertical_alignment = "center",
		position = { 310, -0, 2 },
		size = {100,50},
	},
	twitch_disconnect_button = {
		parent = "popup_root",
		horizontal_alignment = "center",
		vertical_alignment = "center",
		position = { 0, -10, 2 },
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
		horizontal_alignment = "center",
		vertical_alignment = "bottom",
		size = { 590 - 200, 250 },
		position = { 2, 50, 2 },
	},
	feed_area_top = {
		parent = "feed_area_edge",
		horizontal_alignment = "center",
		vertical_alignment = "center",
		size = { 586 - 200, 246 },
	},
	feed_area = {
		parent = "feed_area_top",
		horizontal_alignment = "center",
		vertical_alignment = "center",
		size = { 580 - 200, 230 },
	},
}

local function create_window(scenegraph_id, size)
	local background_texture = "menu_frame_bg_01"
	local background_texture_settings = UIAtlasHelper.get_atlas_settings_by_texture_name(background_texture)

	local frame_settings = UIFrameSettings.menu_frame_02
	local inner_frame_settings = UIFrameSettings.menu_frame_06

	local widget = { element = {} }
	local passes = {
		{	pass_type = "hotspot",
			content_id = "text_input_hotspot",
			scenegraph_id = "popup_text_box",
		},
		{	pass_type = "hotspot",
			content_id = "screen_hotspot",
			scenegraph_id = "root",
		},
		{	pass_type = "hotspot",
			content_id = "frame_hotspot",
			scenegraph_id = "popup_root",
		},
		{	pass_type = "texture_uv",
			content_id = "background",
			style_id = "background",
		},
		{	pass_type = "texture",
			texture_id = "logo",
			style_id = "logo",
		},
		{	pass_type = "texture_frame",
			texture_id = "frame",
			style_id = "frame",
		},
		{	pass_type = "rect",
			style_id = "inner_rect",
			content_check_function = function(content, style)
				return not Managers.twitch:is_connected() and not Managers.twitch:is_connecting()
			end,
		},
		{	pass_type = "rect",
			style_id = "inner_inner_rect",
			content_check_function = function(content, style)
				return not Managers.twitch:is_connected() and not Managers.twitch:is_connecting()
			end,
		},
		{	pass_type = "rect",
			
			style_id = "background_tint",
		},
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		
				
		
		
		
		{	style_id = "text",
			pass_type = "text",
			text_id = "text_field",
			content_check_function = function(content, style)
				local connected = Managers.twitch:is_connected()
				if connected then
					local user_name = Managers.twitch:user_name()
					content.text_field = Localize("start_game_window_twitch_confirm_connection") .. user_name
				else
					content.text_field = Localize("start_game_window_twitch_connect_description")
				end

				return true
			end,
		},
		{	style_id = "play_text",
			pass_type = "text",
			text_id = "play_text_field",
		},
		{	style_id = "login_hint",
			pass_type = "text",
			text_id = "login_hint",
			content_check_function = function(content, style)
				local hotspot = content.text_input_hotspot 
				if hotspot.is_hover then
					style.text_color = {128,255,255,255}
				else
					style.text_color = {60,255,255,255}
				end
				return content.twitch_name == "" and not Managers.twitch:is_connected() and not content.text_field_active and not Managers.twitch:is_connecting()
			end,
		},
		{	style_id = "twitch_name",
			pass_type = "text",
			text_id = "twitch_name",
			content_check_function = function(content, style)
				if not content.text_field_active then
					style.caret_color[1] = 0
				else
					style.caret_color[1] = 128 + math.sin(Managers.time:time("ui") * 5) * 128
				end
				return not Managers.twitch:is_connected() and not Managers.twitch:is_connecting()
			end,
		},
		{	style_id = "connecting",
			pass_type = "text",
			text_id = "connecting_id",
			content_check_function = function(content, style)
				local is_connecting = Managers.twitch:is_connecting()
				if not is_connecting then
					return
				end

				local timer = 10*Managers.time:time("ui")
				local dot_str = string.rep(".", timer % 5)
				content.connecting_id = "Connecting" .. dot_str
				
				return true
			end,
		},
		{	style_id = "error_field",
			pass_type = "text",
			text_id = "error_id",
			content_check_function = function(content, style)
				local is_connecting = Managers.twitch:is_connecting()
				local is_connected = Managers.twitch:is_connected()
				if is_connecting or is_connected then
					return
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

		logo = "twitch_logo",
		
		text_field = "Connect to your twitch chat to be able to interact with your twitch audience",
		play_text_field = "Play with",
		text_start_offset = 0, 
		login_hint = "Type your username here",
		twitch_name = "",
		fuzzy_circle = "fuzzy_circle",
		glass_indicator = "glass_indicator",
		text_input_hotspot = {},
		screen_hotspot = {},
		frame_hotspot = {},
		text_field_active = false,
		text_index = 1,
		caret_index = 1,
		connecting_id = "Connecting",
		error_id = " ",
	}
	local style = {
		background = {
			color = {255,255,255,255},
			offset = {0,0,1},
		},
		frame = {
			texture_size = frame_settings.texture_size,
			texture_sizes = frame_settings.texture_sizes,
			color = {255,255,255,255},
			offset = {0,0,5},
		},
		background_tint = {
			offset = {0,0,0},
			color = {60,0,0,0},
			scenegraph_id = "screen",
		},
		inner_rect = {
			scenegraph_id = "popup_text_box",
			color = {255,128,128,128},
			offset = {0,0,0},
		},
		inner_inner_rect = {
			scenegraph_id = "popup_text_box",
			color = {255,0,0,0},
			offset = {2,2,0},
			size = { 296, 46 },
		},
		logo = {
			offset = {0,0,1},
			color = {255,255,255,255},
			scenegraph_id = "logo",	
			vertical_alignment = "center",
			horizontal_alignment = "center",
		},
		glass_indicator = {
			offset = {0,0,1},
			color = {255,255,255,255},
			scenegraph_id = "glass_indicator",	
			vertical_alignment = "center",
			horizontal_alignment = "center",
		},
		fuzzy_circle = {
			offset = {0,0,2},
			color = {255,255,0,0},
			scenegraph_id = "fuzzy_circle",	
			vertical_alignment = "center",
			horizontal_alignment = "center",
		},
		text = {
			word_wrap = true,
			dynamic_font = true,
			pixel_perfect = true,
			word_wrap = true,
			text_color = Colors.get_color_table_with_alpha("font_default", 255),
			font_type = "hell_shark",
			font_size = 28,
			vertical_alignment = "center",
			horizontal_alignment = "center",
			offset = { 0, 0, 2 },
			scenegraph_id = "popup_text",
		},
		play_text = {
			word_wrap = true,
			dynamic_font = true,
			pixel_perfect = true,
			word_wrap = true,
			text_color = Colors.get_color_table_with_alpha("twitch", 255),
			font_type = "hell_shark_header",
			font_size = 60,
			vertical_alignment = "center",
			horizontal_alignment = "center",
			offset = { 0, 0, 2 },
			scenegraph_id = "play_text",
		},
		login_hint = { 
			word_wrap = true,
			dynamic_font = true,
			pixel_perfect = true,
			word_wrap = true,
			text_color = {60,255,255,255},
			font_type = "hell_shark",
			font_size = 24,
			vertical_alignment = "center",
			horizontal_alignment = "center",
			offset = { 5, 0, 10 },
			scenegraph_id = "popup_text_box",
		},
		connecting = {
			word_wrap = true,
			dynamic_font = true,
			pixel_perfect = true,
			word_wrap = true,
			text_color = {90,255,255,255},
			font_type = "hell_shark",
			font_size = 28,
			vertical_alignment = "center",
			horizontal_alignment = "left",
			offset = { 5, 0, 10 },
			scenegraph_id = "connecting",
		},
		error_field = {
			word_wrap = true,
			dynamic_font = true,
			pixel_perfect = true,
			word_wrap = true,
			text_color = {0,255,0,0},
			font_type = "hell_shark",
			font_size = 16,
			vertical_alignment = "center",
			horizontal_alignment = "left",
			offset = { 0, 0, 10 },
			scenegraph_id = "error_field",
		},
		twitch_name = {
			horizontal_scroll = true,
			word_wrap = true,
			dynamic_font = true,
			pixel_perfect = true,
			word_wrap = false,
			text_color = Colors.get_table("white"),
			font_type = "hell_shark_arial",
			font_size = 28,
			vertical_alignment = "center",
			horizontal_alignment = "left",
			offset = { 10, 10, 10 },
			scenegraph_id = "popup_text_box",

			caret_size = { 2, 26 },
			caret_offset = { -11, -4, 4 },
			caret_color = Colors.get_table("white"),
		},
	}

	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,0,0}
	widget.scenegraph_id = scenegraph_id

	return widget
end

local chat_output_widget = {
	element = {
		passes = {
			{	style_id = "mask",
				texture_id = "mask_id",
				pass_type = "texture",
				content_check_function = function(content)
					return Managers.twitch:is_connected()
				end,
			},
			{	style_id = "edge",
				pass_type = "rounded_background",
				content_check_function = function(content)
					return Managers.twitch:is_connected()
				end,
			},
			{	style_id = "background",
				pass_type = "rounded_background",
				content_check_function = function(content)
					return Managers.twitch:is_connected()
				end,
			},
			{	style_id = "text",
				pass_type = "text_area_chat",
				text_id = "text_field",
				content_check_function = function(content)
					return Managers.twitch:is_connected()
				end,
			},
		}
	},
	content = {
		message_tables = {},
		text_start_offset = 0,
		mask_id = "mask_rect",
	},
	style = {
		mask = {
			corner_radius = 0,
			offset = { 0, 0, 1 },
			color = { 255, 255, 255, 255 },
			scenegraph_id = "feed_area_top",
		},
		edge = {
			corner_radius = 0,
			offset = { 0, 0, 1 },
			color = { 60, 255, 255, 255 },
			scenegraph_id = "feed_area_edge",
		},
		background = {
			corner_radius = 0,
			offset = { 0, 0, 2 },
			color = Colors.get_table("black"),
			scenegraph_id = "feed_area_top",
		},
		text = {
			word_wrap = true,
			text_color = Colors.get_table("white"),
			name_color = Colors.get_table("sky_blue"),
			name_color_dev = Colors.get_table("cheeseburger"),
			name_color_system = Colors.get_table("gold"),
			
			font_size = 18,
			spacing = 0,
			dynamic_font = true,
			pixel_perfect = false,
			font_type = "chat_output_font_masked",
			
			vertical_alignment = "top",
			offset = { 0, 2, 3 },
			scenegraph_id = "feed_area",
		},
	},
	scenegraph_id = "feed_area",
}

local widget_definitions = {
	widgets = {
		frame_widget = create_window("popup_root", scenegraph_definition.popup_root.size),
		chat_output_widget = chat_output_widget,
		exit_button = UIWidgets.create_simple_two_state_button("exit_button", "tabs_icon_close", "tabs_icon_close_glow"),
	},
	connect_button = UIWidgets.create_default_button("twitch_connect_button", scenegraph_definition.twitch_connect_button.size, nil, nil, "connect"),
	disconnect_button = UIWidgets.create_default_button("twitch_disconnect_button", scenegraph_definition.twitch_disconnect_button.size, nil, nil, "disconnect"),
}

return {
	scenegraph_definition = scenegraph_definition,
	widget_definitions = widget_definitions,
}
local scenegraph_definition = {
	root = {
		position = { 0, 0, UILayer.default },
		size = { 1920, 1080 },
		is_root = true,
	},
	background_rect = {
		parent = "root",
		position = { 0, 0, 10 },
		size = { 1920, 1080 },
		horizontal_alignment = "left",
		vertical_alignment = "bottom",
	},
	sheet = {
		parent = "background_rect",
		position = { 0, 0, 10 },
		size = { 1440, 810 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},
	text_area = {
		parent = "sheet",
		position = { -150, 100, 10 },
		size = { 600, 500 },
		horizontal_alignment = "right",
		vertical_alignment = "bottom",
	},
	image = {
		parent = "text_area",
		position = { -540, 0, 10 },
		size = { 620, 834 * 0.5 },
		horizontal_alignment = "left",
		vertical_alignment = "top",
	},
	page_indicator = {
		parent = "sheet",
		size = { 250, 50 },
		offset = {0, 35, 2},
		horizontal_alignment = "center",
		vertical_alignment = "bottom",	
	}
}

local function help_screen_widget_func( num_pages, current_page )
	local debug = false
	num_pages = num_pages or 3
	local textures = {}
	for i=1, num_pages do
		if i == current_page then
			textures[#textures+1] = "trait_slot_cover"
		else
			textures[#textures+1] = "reroll_trait_slot_01"
		end
	end
	return {
		element = {
			passes = {
				{	
					pass_type = "rect",
					style_id = "background",
				},
				{	
					pass_type = "texture",
					style_id = "sheet",
					texture_id = "background_image",
				},
				{	
					pass_type = "rect",
					style_id = "text_area",
					content_check_function = function(content)
						return content.debug
					end
				},
				{	
					pass_type = "text",
					style_id = "text",
					text_id = "text_field",
				},
				{	
					pass_type = "text",
					style_id = "header",
					text_id = "header",
				},
				{	
					pass_type = "text",
					style_id = "page_header",
					text_id = "page_header",
				},
				{	
					pass_type = "texture",
					style_id = "image",
					texture_id = "image",
				},
				{	
					pass_type = "rect",
					style_id = "image_area",
					content_check_function = function(content)
						return content.debug
					end
				},
				{	
					pass_type = "texture",
					style_id = "image",
					texture_id = "image",
				},
				{	
					pass_type = "texture",
					style_id = "image",
					texture_id = "image",
				},
				{	
					pass_type = "rect",
					style_id = "page_indicator_area",
					content_check_function = function(content)
						return content.debug
					end
				},
				{	
					pass_type = "centered_texture_amount",
					style_id = "page_indicator",
					texture_id = "indicators",
				},

			},
		},
		content = {
			text_field = "Text Field",
			page_header = "Page Header",
			header = "Help Screen Header",
			image = "craft_bg",
			background_image = "large_frame_01",
			indicators = textures,
			num_pages = num_pages,
			debug = debug,
		},
		style = {
			background = {
				offset = { 0,0, 100 },
				color = {192,0,0,0},
				size = {1920,1080},
			},
			sheet = {
				offset = { 0, 0, 101 },
				scenegraph_id = "sheet",
			},
			text = {
				font_size = 24,
				localize = false,
				word_wrap = true,
				dynamic_font = true,
				pixel_perfect = true,
				font_type = "hell_shark",
				vertical_alignment = "top",
				horizontal_alignment = "left",
				text_color = Colors.color_definitions.white,
				offset = { 0, 0, 103 },
				size = { 600, 500 },
				scenegraph_id = "text_area",
			},
			header = {
				font_size = 26,
				localize = false,
				dynamic_font = true,
				pixel_perfect = true,
				font_type = "hell_shark",
				vertical_alignment = "top",
				horizontal_alignment = "center",
				text_color = Colors.color_definitions.cheeseburger,
				offset = { 0, -3, 103 },
				scenegraph_id = "sheet",
			},
			page_header = {
				font_size = 42,
				localize = false,
				dynamic_font = true,
				pixel_perfect = true,
				font_type = "hell_shark",
				vertical_alignment = "top",
				horizontal_alignment = "center",
				text_color = Colors.color_definitions.cheeseburger,
				offset = { 0, -100, 103 },
				scenegraph_id = "sheet",
			},
			text_area = {
				offset = { 0, 0, 102 },	
				color = {255,255,0,0},
				scenegraph_id = "text_area",
			},
			image = {
				scenegraph_id = "image",
				offset = { 0, 0, 103 },
				size = { 565 * 0.5, 834 * 0.5 },
			},
			image_area = {
				offset = { 0, 0, 102 },	
				color = {255,255,0,0},
				scenegraph_id = "image",
			},
			page_indicator_area = {
				offset = { 0, 0, 104 },
				color = { 255, 255, 0, 0 },
				scenegraph_id = "page_indicator",
			},
			page_indicator = {
				scenegraph_id = "page_indicator",
				offset = { 0, 0, 105 },
				spacing = 6,
				texture_size = { 29, 29 },
				texture_axis = 1,
				texture_amount = num_pages,
			},
		},
		scenegraph_id = "background_rect",
	}
end

return {
	scenegraph_definition = scenegraph_definition,
	help_screen_widget_func = help_screen_widget_func,
}
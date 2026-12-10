require "scripts/settings/ui_frame_settings"
require "scripts/settings/ui_player_portrait_frame_settings"

UIWidgets = UIWidgets or {}

function UIWidgets.create_store_category_entry_definition(scenegraph_id, size, masked)
	local frame_name = "button_frame_02_gold"
	local frame_settings = UIFrameSettings[ frame_name ]
	local frame_spacing = frame_settings.texture_sizes.horizontal[2]

	local hover_frame_name = "frame_outer_glow_04"
	local hover_frame_settings = UIFrameSettings[ hover_frame_name ]
	local hover_frame_spacing = hover_frame_settings.texture_sizes.horizontal[2]

	local pulse_frame_name = "frame_outer_glow_04_big"
	local pulse_frame_settings = UIFrameSettings[ pulse_frame_name ]
	local pulse_frame_spacing = pulse_frame_settings.texture_sizes.horizontal[2]

	local widget = { element = {} }
	local passes = {
		{	pass_type = "hotspot",
			content_id = "hotspot",
			style_id = "hotspot",
		},
		{	pass_type = "tiled_texture",
			texture_id = "background",
			style_id = "background",
		},
		{	pass_type = "texture",
			texture_id = "background_fade",
			style_id = "background_fade",
		},
		{	pass_type = "texture_frame",
			texture_id = "frame",
			style_id = "frame",
		},
		{	pass_type = "texture_frame",
			texture_id = "hover_frame",
			style_id = "hover_frame",
		},
		{	pass_type = "texture_frame",
			texture_id = "pulse_frame",
			style_id = "pulse_frame",
		},
		{	pass_type = "text",
			text_id = "title",
			style_id = "title",
		},
		{	pass_type = "text",
			text_id = "title",
			style_id = "title_shadow",
		},
		{	pass_type = "texture",
			texture_id = "category_texture",
			style_id = "category_texture",
			content_check_function = function(content)
				return content.category_texture
			end,
		},
	}
	local content = {
		hotspot = {},
		title = "n/a",
		background = "menu_frame_bg_03",
		background_fade = "options_window_fade_01",
		hover_frame = hover_frame_settings.texture,
		pulse_frame = pulse_frame_settings.texture,
		frame = frame_settings.texture,
		category_texture = "store_category_icon_hats",
		size = size,
	}
	local style = {
		hotspot = {
			size = size,
			offset = {0,0,0},
		},
		background = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "bottom",
			color = {255,100,100,100},
			texture_tiling_size = {256, 256},
			texture_size = size,
			offset = {0,0,0},
		},
		background_fade = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "bottom",
			texture_size = {size[1] - frame_spacing*2, size[2] - frame_spacing*2},
			color = {255,255,255,255},
			offset = {frame_spacing, frame_spacing, 1},
		},
		frame = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "bottom",
			area_size = size,

			texture_size = frame_settings.texture_size,
			texture_sizes = frame_settings.texture_sizes,
			frame_margins = { 0, 0 },
			color = {255,255,255,255},
			offset = {0,0,5},
		},
		hover_frame = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "bottom",
			area_size = size,

			texture_size = hover_frame_settings.texture_size,
			texture_sizes = hover_frame_settings.texture_sizes,
			frame_margins = { -hover_frame_spacing, -hover_frame_spacing },
			color = {0,255,255,255},
			offset = {0,0,6},
		},
		pulse_frame = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "bottom",
			area_size = size,

			texture_size = pulse_frame_settings.texture_size,
			texture_sizes = pulse_frame_settings.texture_sizes,
			frame_margins = { -pulse_frame_spacing, -pulse_frame_spacing },
			color = {0,255,255,255},
			offset = {0,0,12},
		},
		category_texture = {
			masked = masked,
			size = {size[1], size[2]},
			texture_size = { 258, 80 },
			horizontal_alignment = "right",
			vertical_alignment = "bottom",
			color = Colors.get_color_table_with_alpha("white", 255),
			offset = { 0, 0, 3 },
		},
		title = {
			localize = false,
			font_size = 42,
			upper_case = false,
			word_wrap = true,
			dynamic_font_size = true,
			font_type = masked and "hell_shark_header_masked" or "hell_shark_header",
			vertical_alignment = "center",
			horizontal_alignment = "left",
			text_color = Colors.get_color_table_with_alpha("font_button_normal", 255),
			default_text_color = Colors.get_color_table_with_alpha("font_button_normal", 255),
			select_text_color = Colors.get_color_table_with_alpha("white", 255),
			offset = {30, 0, 5},
			size = { size[1] - 40, size[2] },
		},
		title_shadow = {
			localize = false,
			font_size = 42,
			upper_case = false,
			word_wrap = true,
			dynamic_font_size = true,
			font_type = masked and "hell_shark_header_masked" or "hell_shark_header",
			vertical_alignment = "center",
			horizontal_alignment = "left",
			text_color = Colors.get_color_table_with_alpha("black", 255),
			normal_color = Colors.get_color_table_with_alpha("black", 255),
			offset = {30 + 2, -2, 4},
			size = { size[1] - 40, size[2] },
		},
	}

	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,0,0}
	widget.scenegraph_id = scenegraph_id

	return  widget
end

function UIWidgets.create_store_collection_entry_definition(scenegraph_id, size, masked)
	local frame_name = "button_frame_02_gold"
	local frame_settings = UIFrameSettings[ frame_name ]
	local frame_spacing = frame_settings.texture_sizes.horizontal[2]

	local hover_frame_name = "frame_outer_glow_04"
	local hover_frame_settings = UIFrameSettings[ hover_frame_name ]
	local hover_frame_spacing = hover_frame_settings.texture_sizes.horizontal[2]

	local pulse_frame_name = "frame_outer_glow_04_big"
	local pulse_frame_settings = UIFrameSettings[ pulse_frame_name ]
	local pulse_frame_spacing = pulse_frame_settings.texture_sizes.horizontal[2]

	local widget = { element = {} }
	local passes = {
		{	pass_type = "hotspot",
			content_id = "hotspot",
			style_id = "hotspot",
		},
		{	pass_type = "tiled_texture",
			texture_id = "background",
			style_id = "background",
		},
		{	pass_type = "texture",
			texture_id = "background_fade",
			style_id = "background_fade",
		},
		{	pass_type = "texture_frame",
			texture_id = "frame",
			style_id = "frame",
		},
		{	pass_type = "texture_frame",
			texture_id = "hover_frame",
			style_id = "hover_frame",
		},
		{	pass_type = "texture_frame",
			texture_id = "pulse_frame",
			style_id = "pulse_frame",
		},
		{	pass_type = "text",
			text_id = "title",
			style_id = "title",
		},
		{	pass_type = "text",
			text_id = "title",
			style_id = "title_shadow",
		},
		{	pass_type = "texture_uv",
			content_id = "category_texture",
			style_id = "category_texture",
			content_check_function = function(content)
				return content.texture_id
			end,
		},
		{	pass_type = "texture",
			texture_id = "owned_icon",
			style_id = "owned_icon",
			content_check_function = function( content )
				return content.owned
			end,
		},
		{	pass_type = "texture",
			texture_id = "owned_icon_bg",
			style_id = "owned_icon_bg",
			content_check_function = function( content )
				return content.owned
			end,
		},
	}
	local content = {
		hotspot = {},
		title = "n/a",
		background = "menu_frame_bg_03",
		background_fade = "options_window_fade_01",
		hover_frame = hover_frame_settings.texture,
		pulse_frame = pulse_frame_settings.texture,
		frame = frame_settings.texture,
		category_texture = { uvs = {{0,(size[2] / 220) * 0.5}, {1,1 -(size[2] / 220) * 0.5}}, texture_id = "icons_placeholder" },
		size = size,
		owned_icon = "store_owned_sigil",
		owned_icon_bg = "store_owned_ribbon",
	}
	local style = {
		hotspot = {
			size = size,
			offset = {0,0,0},
		},
		background = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "bottom",
			color = {255,100,100,100},
			texture_tiling_size = {256, 256},
			texture_size = size,
			offset = {0,0,0},
		},
		background_fade = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "bottom",
			texture_size = {size[1] - frame_spacing*2, size[2] - frame_spacing*2},
			color = {255,255,255,255},
			offset = {frame_spacing, frame_spacing, 1},
		},
		frame = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "bottom",
			area_size = size,

			texture_size = frame_settings.texture_size,
			texture_sizes = frame_settings.texture_sizes,
			frame_margins = { 0, 0 },
			color = {255,255,255,255},
			offset = {0,0,5},
		},
		hover_frame = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "bottom",
			area_size = size,

			texture_size = hover_frame_settings.texture_size,
			texture_sizes = hover_frame_settings.texture_sizes,
			frame_margins = { -hover_frame_spacing, -hover_frame_spacing },
			color = {0,255,255,255},
			offset = {0,0,6},
		},
		pulse_frame = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "bottom",
			area_size = size,

			texture_size = pulse_frame_settings.texture_size,
			texture_sizes = pulse_frame_settings.texture_sizes,
			frame_margins = { -pulse_frame_spacing, -pulse_frame_spacing },
			color = {0,255,255,255},
			offset = {0,0,12},
		},
		category_texture = {
			masked = masked,
			size = {size[1], size[2]},
			texture_size = { 260 / 2, 80 },
			horizontal_alignment = "right",
			vertical_alignment = "bottom",
			color = Colors.get_color_table_with_alpha("white", 255),
			offset = { 0, 0, 3 },
		},
		title = {
			localize = false,
			font_size = 42,
			upper_case = false,
			word_wrap = false,
			dynamic_font_size = true,
			font_type = masked and "hell_shark_header_masked" or "hell_shark_header",
			vertical_alignment = "center",
			horizontal_alignment = "left",
			text_color = Colors.get_color_table_with_alpha("font_button_normal", 255),
			default_text_color = Colors.get_color_table_with_alpha("font_button_normal", 255),
			select_text_color = Colors.get_color_table_with_alpha("white", 255),
			offset = {30, 0, 5},
			size = { size[1] - 170, size[2] },
		},
		title_shadow = {
			localize = false,
			font_size = 42,
			upper_case = false,
			word_wrap = false,
			dynamic_font_size = true,
			font_type = masked and "hell_shark_header_masked" or "hell_shark_header",
			vertical_alignment = "center",
			horizontal_alignment = "left",
			text_color = Colors.get_color_table_with_alpha("black", 255),
			normal_color = Colors.get_color_table_with_alpha("black", 255),
			offset = {30 + 2, -2, 4},
			size = { size[1] - 170, size[2] },
		},
		owned_icon = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "bottom",
			texture_size = {53, 53},
			default_texture_size = {53, 53},
			color = {255,255,255,255},
			offset = {size[1] - 45,0,12},
		},
		owned_icon_bg = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "bottom",
			texture_size = {34, 50},
			default_texture_size = {34, 50},
			color = {255,255,255,255},
			offset = {size[1] - 35,-15,11},
		},
	}

	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,0,0}
	widget.scenegraph_id = scenegraph_id

	return  widget
end

local dummy_table = {}
function UIWidgets.create_store_item_definition(scenegraph_id, size, masked, product, settings)
	local frame_name = "menu_frame_16"
	local frame_settings = UIFrameSettings[ frame_name ]

	local hover_frame_name = "frame_outer_glow_04"
	local hover_frame_settings = UIFrameSettings[ hover_frame_name ]
	local hover_frame_spacing = hover_frame_settings.texture_sizes.horizontal[2]

	local pulse_frame_name = "frame_outer_glow_04_big"
	local pulse_frame_settings = UIFrameSettings[ pulse_frame_name ]
	local pulse_frame_spacing = pulse_frame_settings.texture_sizes.horizontal[2]
	local settings = settings or product.parent_settings or product.settings or dummy_table
	local dlc_settings = product.dlc_settings or dummy_table
	local icon_size = settings.icon_size

	local widget = { element = {} }
	local passes = {
		{	pass_type = "hotspot",
			content_id = "hotspot",
			style_id = "hotspot",
		},
		{	pass_type = "texture",
			texture_id = "rect",
			style_id = "overlay",
		},
		{	pass_type = "texture",
			texture_id = "rect",
			style_id = "background_rect",
		},
		{	pass_type = "texture",
			texture_id = "background",
			style_id = "background",
			content_check_function = function( content )
				return content.background
			end,
		},
		{	pass_type = "texture",
			texture_id = "expire_time_icon",
			style_id = "expire_time_icon",
			content_check_function = function( content )
				return content.discount
			end,
		},
		{	pass_type = "texture",
			texture_id = "background_price",
			style_id = "background_price",
			content_check_function = function( content )
				return not content.owned and (IS_WINDOWS or not content.real_currency) and not content.hide_price and not content.old_price
			end,
		},
		{	pass_type = "tiled_texture",
			texture_id = "background_price_center",
			style_id = "background_price_center",
			content_check_function = function( content )
				return not content.owned and (IS_WINDOWS or not content.real_currency) and not content.hide_price and not content.old_price
			end,
		},
		{	pass_type = "texture",
			texture_id = "background_price_right",
			style_id = "background_price_right",
			content_check_function = function( content )
				return not content.owned and (IS_WINDOWS or not content.real_currency) and not content.hide_price and not content.old_price
			end,
		},
		{	pass_type = "texture",
			texture_id = "price_gradient",
			style_id = "price_gradient",
			content_check_function = function( content )
				return not content.owned and (IS_WINDOWS or not content.real_currency) and not content.hide_price and content.old_price
			end,
		},
		{	pass_type = "rotated_texture",
			style_id = "price_strike_through",
			texture_id = "price_strike_through",
			content_check_function = function(content)
				return not content.owned and (IS_WINDOWS or not content.real_currency) and not content.hide_price and content.old_price and content.discount
			end,
			
			
			
			

			
			
			
		},		

		{	pass_type = "texture",
			texture_id = "price_icon",
			style_id = "price_icon",
			content_check_function = function( content )
				return not content.owned and content.draw_price_icon
			end,
		},
		{	pass_type = "text",
			text_id = "optional_item_name",
			style_id = "optional_item_name",
			content_check_function = function( content )
				return content.optional_item_name ~= ""
			end,
		},
		{	pass_type = "text",
			text_id = "optional_subtitle",
			style_id = "optional_subtitle",
			content_check_function = function( content )
				return content.optional_item_name ~= ""
			end,
		},			
		{	pass_type = "text",
			text_id = "price_text",
			style_id = "price_text",
			content_check_function = function( content )
				return not content.owned and (IS_WINDOWS or not content.real_currency) and not content.hide_price and not content.old_price
			end,
		},
		{	pass_type = "text",
			text_id = "price_text_now",
			style_id = "price_text_now",
			content_check_function = function( content )
				return not content.owned and (IS_WINDOWS or not content.real_currency) and not content.hide_price and content.old_price
			end,
		},
		{	pass_type = "text",
			text_id = "price_text_before",
			style_id = "price_text_before",
			content_check_function = function( content )
				return not content.owned and (IS_WINDOWS or not content.real_currency) and not content.hide_price and content.old_price and content.discount
			end,
		},
		{	pass_type = "texture",
			texture_id = "owned_icon",
			style_id = "owned_icon",
			content_check_function = function( content )
				return content.owned
			end,
		},
		{	pass_type = "texture",
			texture_id = "owned_icon_bg",
			style_id = "owned_icon_bg",
			content_check_function = function( content )
				return content.owned
			end,
		},
		{	pass_type = "texture",
			texture_id = "discount_bg",
			style_id = "discount_bg",
			content_check_function = function( content )
				return content.discount and not content.hide_price
			end,
		},
		{	pass_type = "multi_texture",
			texture_id = "discont_number_icons",
			style_id = "discont_number_icons",
			content_check_function = function( content )
				return content.discount and not content.hide_price
			end,
		},
		{	pass_type = "texture_frame",
			texture_id = "frame",
			style_id = "frame",
		},
		{	pass_type = "texture_frame",
			texture_id = "hover_frame",
			style_id = "hover_frame",
		},
		{	pass_type = "texture_frame",
			texture_id = "pulse_frame",
			style_id = "pulse_frame",
		},
		{	pass_type = "rotated_texture",
			style_id = "loading_icon",
			texture_id = "loading_icon",
			content_check_function = function(content)
				return not content.icon
			end,
			content_change_function = function(content, style, _, dt)
				local progress = style.progress or 0
				progress = (progress + dt) % 1
				local angle = math.pow(2, math.smoothstep(progress, 0, 1))*(math.pi*2)

				style.angle = angle
				style.progress = progress
			end,
		},
		{	pass_type = "texture",
			texture_id = "icon",
			style_id = "icon",
			content_check_function = function( content )
				return content.icon and not content.rendering_loading_icon
			end,
		},
		{	pass_type = "text",
			text_id = "bundle_content_amount_text",
			style_id = "bundle_content_amount_text",
		},
		{	pass_type = "texture",
			texture_id = "type_tag_icon",
			style_id = "type_tag_icon",
			content_check_function = function(content, style)
				return content.type_tag_icon
			end,
		},
		{	pass_type = "texture",
			texture_id = "psplus_icon",
			style_id = "psplus_icon",
			content_check_function = function(content)
				return content.show_ps4_plus and IS_PS4 and content.real_currency
			end
		},
		{	pass_type = "texture",
			texture_id = "console_background_rect",
			style_id = "console_background_rect_bottom",
			content_check_function = function(content)
				return not IS_WINDOWS and content.real_currency
			end,
		},
		{	pass_type = "texture",
			texture_id = "console_background_rect",
			style_id = "console_background_rect_top",
			content_check_function = function(content)
				return not IS_WINDOWS and content.real_currency and content.console_secondary_price_text ~= ""
			end,
		},
		{	pass_type = "texture",
			style_id = "console_secondary_price_stroke",
			texture_id = "console_secondary_price_stroke",
			content_check_function = function(content)
				return content.show_secondary_stroke and not IS_WINDOWS and content.real_currency
			end,
		},
		{	pass_type = "texture",
			style_id = "console_third_price_stroke",
			texture_id = "console_third_price_stroke",
			content_check_function = function(content)
				return content.show_third_stroke and IS_PS4 and content.real_currency
			end,
		},
		{	pass_type = "text",
			text_id = "console_first_price_text",
			style_id = "console_first_price_text",
			content_check_function = function( content )
				return not IS_WINDOWS and content.real_currency
			end,
			content_change_function = function(content, style)
				style.text_color = content.show_ps4_plus and style.ps_plus_color or style.base_color
			end,
		},
		{	pass_type = "text",
			text_id = "console_secondary_price_text",
			style_id = "console_secondary_price_text",
			content_check_function = function( content )
				return content.console_secondary_price_text ~= "" and not IS_WINDOWS and content.real_currency
			end,
		},
		{	pass_type = "text",
			text_id = "console_third_price_text",
			style_id = "console_third_price_text",
			content_check_function = function( content )
				return content.console_third_price_text ~= "" and IS_PS4 and content.real_currency
			end,
		},
		{	pass_type = "texture",
			style_id = "new_marker",
			texture_id = "new_marker",
			content_check_function = function( content )
				if content.discount then return false end 
				return not PlayerData.seen_shop_items[ content.item_key ] and not content.hide_new
			end,
			content_change_function = function( content, style )
				if not (PlayerData.seen_shop_items[ content.item_key ]) then
					local new_marker_progress = 0.5 + math.sin( Managers.time:time("ui")*5 ) * 0.5
					style.color[1] = 100 + 155*new_marker_progress
				end
			end,			
		},
		{	pass_type = "text",
			text_id = "additional_content_added",
			style_id = "additional_content_added",
			content_check_function = function( content )
				return IS_CONSOLE and dlc_settings.additional_content_added and not content.owned
			end,
			content_change_function = function(content, style)
				local time = Application.time_since_launch()
				local progress = 0.5 + math.sin(time * 3) * 0.5
				style.text_color[2] = math.lerp(style.base_text_color[2], 225, progress)
				style.text_color[3] = math.lerp(style.base_text_color[3], 225, progress)
				style.text_color[4] = math.lerp(style.base_text_color[4], 225, progress)
			end
		},
		{	pass_type = "text",
			text_id = "additional_content_added",
			style_id = "additional_content_added_shadow",
			content_check_function = function( content )
				return IS_CONSOLE and dlc_settings.additional_content_added and not content.owned
			end,
		},
		{ 	pass_type = "text", text_id = "additional_disclaimer", style_id = "additional_disclaimer",
			content_check_function = function(content, style)
				return content.has_disclamer
			end
		},
		{	pass_type = "texture", texture_id = "disclaimer_marker", style_id = "disclaimer_marker",
			content_check_function = function(content, style)
				return content.has_disclamer
			end
		},









	}
	local content = {
		hide_new = settings.hide_new,
		item_key = product.product_id,

		optional_item_name = "",
		optional_subtitle = "",
		hotspot = {},
		price_text = "-",
		price_text_now = "-",
		price_text_before = "-",
		hide_price = settings.hide_price,
		owned = false,
		old_price = false,
		price_strike_through = "shop_bundle_line",
		masked_price_strike_through = not settings.mask_price_strike_through_hack,
		discount = false,
		draw_price_icon = not settings.hide_price,
		background = nil,
		discont_number_icons = { },
		expire_time_icon = "icon_store_timer",
		rect = masked and "rect_masked" or "simple_rect_texture",
		price_icon = "store_icon_currency_ingame",
		owned_icon = "store_owned_sigil",
		owned_icon_bg = "store_owned_ribbon",
		background_price = "store_thumbnail_pricetag_left",
		background_price_center = "store_thumbnail_pricetag_middle",
		background_price_right = "store_thumbnail_pricetag_right",
		price_gradient = "gradient",
		bundle_content_amount_text = "",
		type_tag_icon = nil,
		discount_bg = "store_thumbnail_sale",
		psplus_icon = "psplus_logo",
		icon = nil,
		frame = frame_settings.texture,
		hover_frame = hover_frame_settings.texture,
		pulse_frame = pulse_frame_settings.texture,
		size = size,
		console_first_price_text = "",
		console_secondary_price_text = "",
		console_third_price_text = "",
		show_ps4_plus = false,
		show_secondary_stroke = false,
		show_third_stroke = false,
		console_background_rect = masked and "rect_masked" or "simple_rect_texture",
		console_secondary_price_stroke = masked and "rect_masked" or "simple_rect_texture",
		console_third_price_stroke = masked and "rect_masked" or "simple_rect_texture",
		real_currency = false,
		loading_icon = "loot_loading",
		new_marker = "list_item_tag_new",
		additional_content_added = Localize("title_screen_store_new_additional_content"),
		disclaimer_marker = "tooltip_marker_gold",
		additional_disclaimer = "",
		has_disclamer = false,
	}
	local style = {
		hotspot = {
			size = size,
			offset = {0,-size[2],0},
		},
		loading_icon = {
			masked = true,
			angle = 0,
			pivot = { 50, 50},
			horizontal_alignment = "left",
			vertical_alignment = "top",
			color = {255,255,255,255},
			offset = {size[1] * 0.5 - 50,-50,6},
			texture_size = { 100,100},
		},
		price_text = {
			size = {45, 40},
			localize = false,
			font_size = 28,
			dynamic_font_size = false,
			upper_case = false,
			font_type = masked and "hell_shark_header_masked" or "hell_shark_header",
			vertical_alignment = "center",
			horizontal_alignment = "left",
			text_color 	= Colors.get_color_table_with_alpha("black", 255),
			offset = {50,-(size[2] + 4),12},
		},
		optional_item_name = {
			size = {320, 60},
			localize = false,
			font_size = 40,
			dynamic_font_size = true,
			upper_case = false,
			font_type = masked and "hell_shark_header_masked" or "hell_shark_header",
			vertical_alignment = "top",
			horizontal_alignment = "left",
			text_color 	= Colors.get_color_table_with_alpha("white", 255),
			offset = {40, -100, 12},
		},
		optional_subtitle = {
			size = {320, 60},
			localize = false,
			font_size = 28,
			dynamic_font_size = true,
			upper_case = false,
			font_type = masked and "hell_shark_header_masked" or "hell_shark_header",
			vertical_alignment = "top",
			horizontal_alignment = "left",
			text_color 	= Colors.get_color_table_with_alpha("white", 255),
			offset = {40, -150, 12},
		},			
		price_text_now = {
			size = {45, 40},
			localize = false,
			font_size = 28,
			dynamic_font_size = false,
			upper_case = false,
			font_type = masked and "hell_shark_header_masked" or "hell_shark_header",
			vertical_alignment = "center",
			horizontal_alignment = "left",
			text_color 	= Colors.get_color_table_with_alpha("white", 255),
			offset = {50,-(size[2] + 0),12},
		},
		price_text_before = {
			size = {45, 40},
			localize = false,
			font_size = 24,
			dynamic_font_size = false,
			upper_case = false,
			font_type = masked and "hell_shark_header_masked" or "hell_shark_header",
			vertical_alignment = "center",
			horizontal_alignment = "left",
			text_color 	= Colors.get_color_table_with_alpha("slate_gray", 255),
			offset = {50,-(size[2] - 1),12},
		},		
		price_strike_through = {		
			masked = content.masked_price_strike_through,
			angle = -0.17,
			pivot = { 0, 0 },
			horizontal_alignment = "left",
			vertical_alignment = "top",
			color = {255,255,0,0},
			offset = {50,-(size[2] - 12),13},
			texture_size = {110, 3},
		},				
		background_rect = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "top",
			texture_size = size,
			color = {200,0,0,0},
			offset = {0,0,0},
		},
		background = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "top",
			texture_size = size,
			color = {255,255,255,255},
			offset = {0,0,1},
		},
		expire_time_icon = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "top",
			texture_size = {1.5*33,1.5*39},
			color = {255,255,255,255},
			offset = {3,9,10},
		},
		overlay = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "top",
			texture_size = size,
			color = {0,5,5,5},
			offset = {0,0,8},
		},
		bundle_content_amount_text = {
			size = {30, 30},
			localize = false,
			font_size = 28,
			dynamic_font_size = false,
			upper_case = false,
			font_type = masked and "hell_shark_header_masked" or "hell_shark_header",
			vertical_alignment = "top",
			horizontal_alignment = "left",
			text_horizontal_alignment = "right",
			text_color 	= {255,255,116,246},
			offset = {size[1] - 80,-44,12},
		},
		type_tag_icon = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "top",
			texture_size = {56, 56},
			color = {255,255,255,255},
			offset = {size[1] - 56,0,9},
		},
		background_price = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "top",
			texture_size = {64, 92},
			color = {255,255,255,255},
			offset = {-6,-(size[2] - 90),11},
		},
		background_price_center = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "top",
			texture_size = {0, 36},
			texture_tiling_size = {12, 36},
			color = {255,255,255,255},
			offset = {58,-(size[2] - 34),11},
		},
		background_price_right = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "top",
			texture_size = {32, 40},
			default_size = {32, 40},
			color = {255,255,255,255},
			offset = {58,-(size[2] - 38),11},
			default_offset = {58,-(size[2] - 38),11},
		},


		price_gradient = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "top",
			texture_size = {313, 34},
			color = {255,255,0,0},
			offset = {6,-(size[2] - 40),10},
		},		

		price_icon = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "top",
			texture_size = {58, 58},
			color = {255,255,255,255},
			offset = {3,-(size[2] - 47),11},
		},
		owned_icon = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "bottom",
			texture_size = {53, 53},
			default_texture_size = {53, 53},
			color = {255,255,255,255},
			offset = {5,-(size[2] - 5),12},
			default_offset = {5,-(size[2] - 5),12},
		},
		owned_icon_bg = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "bottom",
			texture_size = {34, 50},
			default_texture_size = {34, 50},
			color = {255,255,255,255},
			offset = {15,-(size[2] + 8),11},
			default_offset = {15,-(size[2] + 8),11},
		},
		discount_bg = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "top",
			texture_size = {124, 112},
			color = {255,255,255,255},
			offset = {-3,4,11},
		},
		discont_number_icons = {
			masked = masked,
			texture_sizes = {},
			texture_offsets = {},
			axis = 1,
			direction = 1,
			spacing = {0, 0, 0},
			color = {255,255,255,255},
			offset = {25,-82,12},
			default_offset = {25,-82,12},
		},
		icon = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "top",
			texture_size = icon_size or size,
			color = {255,255,255,255},
			offset = { icon_size and (size[1] - icon_size[1]) * 0.5 or 0, icon_size and -(size[2] - icon_size[2]) * 0.5 or 0, 7}
		},
		frame = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "top",
			area_size = size,

			texture_size = frame_settings.texture_size,
			texture_sizes = frame_settings.texture_sizes,
			frame_margins = { 0, 0 },
			color = {255,255,255,255},
			offset = {0,0,10},
		},
		hover_frame = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "top",
			area_size = size,

			texture_size = hover_frame_settings.texture_size,
			texture_sizes = hover_frame_settings.texture_sizes,
			frame_margins = { -hover_frame_spacing, -hover_frame_spacing },
			color = {0,255,255,255},
			offset = {0,0,6},
		},
		pulse_frame = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "top",
			area_size = size,

			texture_size = pulse_frame_settings.texture_size,
			texture_sizes = pulse_frame_settings.texture_sizes,
			frame_margins = { -pulse_frame_spacing, -pulse_frame_spacing },
			color = {0,255,255,255},
			offset = {0,0,12},
		},
		console_background_rect_bottom = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "top",
			texture_size = { size[1], -85 * 0.5 },
			color = {192,0,0,0},
			offset = {0,-size[2],9},
		},
		console_background_rect_top = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "top",
			texture_size = { size[1], -65 * 0.5 },
			color = {192,0,0,0},
			offset = {0,-size[2] + 85 * 0.5,9},
		},
		console_first_price_text = {
			size = {45, 40},
			localize = false,
			font_size = 28,
			dynamic_font_size = false,
			upper_case = false,
			font_type = masked and "hell_shark_header_masked" or "hell_shark_header",
			vertical_alignment = "center",
			horizontal_alignment = "left",
			text_color 	= Colors.get_color_table_with_alpha("white", 255),
			base_color 	= Colors.get_color_table_with_alpha("white", 255),
			ps_plus_color = { 255, 255, 205, 0 },
			offset = {size[1],-(size[2] - 4),12},
		},
		console_secondary_price_text = {
			size = {45, 40},
			localize = false,
			font_size = 28,
			dynamic_font_size = false,
			upper_case = false,
			font_type = masked and "hell_shark_header_masked" or "hell_shark_header",
			vertical_alignment = "center",
			horizontal_alignment = "left",
			text_color 	= Colors.get_color_table_with_alpha("white", 255),
			offset = {size[1],-(size[2] - 4 - 30),12},
		},
		console_third_price_text = {
			size = {45, 40},
			localize = false,
			font_size = 20,
			dynamic_font_size = false,
			upper_case = false,
			font_type = masked and "hell_shark_header_masked" or "hell_shark_header",
			vertical_alignment = "center",
			horizontal_alignment = "left",
			text_color 	= Colors.get_color_table_with_alpha("white", 255),
			offset = {size[1],-(size[2] - 4 - 30),12},
		},
		console_secondary_price_stroke = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "top",
			texture_size = { 0, 2 },
			color = Colors.get_color_table_with_alpha("white", 255),
			offset = {size[1],-(size[2] - 4 - 50),13},
		},
		console_third_price_stroke = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "top",
			texture_size = { 0, 2 },
			color = Colors.get_color_table_with_alpha("white", 255),
			offset = {size[1],-(size[2] - 4 - 50),13},
		},
		psplus_icon = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "center",
			texture_size = {20, 20},
			color = {255,255,255,255},
			offset = {size[1],-size[2] + 25,10},
		},
		new_marker = {
			masked = masked,
			texture_size = { math.floor(126*0.7), math.floor(51*0.7) },
			horizontal_alignment = "left",
			vertical_alignment = "top",			
			color = Colors.get_color_table_with_alpha("white", 255),
			offset = { -35, -size[2]-5, 10 },
			size = size,
		},
		additional_content_added = {
			localize = false,
			font_size = 24,
			dynamic_font_size = false,
			upper_case = true,
			font_type = masked and "hell_shark_header_masked" or "hell_shark_header",
			vertical_alignment = "bottom",
			horizontal_alignment = "left",
			text_color 	= { 255, 159, 144, 101},
			base_text_color 	= { 255, 159, 144, 101},
			offset = {20,-180,12},
		},	
		additional_content_added_shadow = {
			localize = false,
			font_size = 24,
			dynamic_font_size = false,
			upper_case = true,
			font_type = masked and "hell_shark_header_masked" or "hell_shark_header",
			vertical_alignment = "bottom",
			horizontal_alignment = "left",
			text_color 	= { 255, 0,0,0},
			offset = {20 + 2,-180 - 2,11},
		},
		disclaimer_marker = {
			masked = true,
			texture_size = {20,20},
			offset = {40,76,15},
			color = Colors.get_color_table_with_alpha("white", 255),
		},
		additional_disclaimer = { 
			size = {size[1]-80,30},
			area_size = {size[1]-80,30},
			use_shadow = true,
			localize = false,
			font_size = 24,
			upper_case = false,
			font_type = masked and "hell_shark_header_masked" or "hell_shark_header",
			vertical_alignment = "center",
			horizontal_alignment = "left",
			text_color = Colors.get_color_table_with_alpha("white", 180),
			offset = {62,70,15},
		},	
















	}

	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,0,5}
	widget.scenegraph_id = scenegraph_id

	return  widget
end

function UIWidgets.create_store_pose_item_definition(scenegraph_id, size, masked, product)
	local settings = product.settings
	return UIWidgets.create_store_item_definition(scenegraph_id, size, masked, product, settings)
end

function UIWidgets.create_store_header_text_definition(scenegraph_id, size, masked)
	local default_height_offset = -size[2]
	local edge_spacing = 25

	local widget = { element = {} }
	local passes = {
		{	pass_type = "text",
			text_id = "text",
			style_id = "text",
		},
		{	pass_type = "text",
			text_id = "text",
			style_id = "text_shadow",
		},
	}
	local content = {
		text = "n/a",
		size = size,
	}
	local style = {
		text = {
			size = {size[1] - edge_spacing*2, size[2]},
			word_wrap = true,
			localize = false,
			font_size = 32,
			dynamic_font_size = false,
			upper_case = false,
			font_type = masked and "hell_shark_header_masked" or "hell_shark_header",
			vertical_alignment = "top",
			horizontal_alignment = "left",
			text_color 	= Colors.get_color_table_with_alpha("font_title", 255),
			offset = {edge_spacing,default_height_offset,9},
		},
		text_shadow = {
			size = {size[1] - edge_spacing*2, size[2]},
			word_wrap = true,
			localize = false,
			font_size = 32,
			dynamic_font_size = false,
			upper_case = false,
			font_type = masked and "hell_shark_header_masked" or "hell_shark_header",
			vertical_alignment = "top",
			horizontal_alignment = "left",
			text_color 	= Colors.get_color_table_with_alpha("black", 255),
			offset = {edge_spacing + 2,default_height_offset - 2,8},
		},
	}

	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,0,0}
	widget.scenegraph_id = scenegraph_id

	return  widget
end

function UIWidgets.create_store_body_text_definition(scenegraph_id, size, masked)
	local default_height_offset = -size[2]
	local edge_spacing = 25

	local widget = { element = {} }
	local passes = {
		{	pass_type = "text",
			text_id = "text",
			style_id = "text",
		},
		{	pass_type = "text",
			text_id = "text",
			style_id = "text_shadow",
		},
	}
	local content = {
		text = "n/a",
		size = size,
	}
	local style = {
		text = {
			size = {size[1] - edge_spacing*2, size[2]},
			word_wrap = true,
			localize = false,
			font_size = 20,
			dynamic_font_size = false,
			upper_case = false,
			font_type = masked and "hell_shark_masked" or "hell_shark",
			vertical_alignment = "top",
			horizontal_alignment = "left",
			text_color 	= Colors.get_color_table_with_alpha("font_default", 255),
			offset = {edge_spacing,default_height_offset,9},
		},
		text_shadow = {
			size = {size[1] - edge_spacing*2, size[2]},
			word_wrap = true,
			localize = false,
			font_size = 20,
			dynamic_font_size = false,
			upper_case = false,
			font_type = masked and "hell_shark_masked" or "hell_shark",
			vertical_alignment = "top",
			horizontal_alignment = "left",
			text_color 	= Colors.get_color_table_with_alpha("black", 255),
			offset = {edge_spacing + 2,default_height_offset - 2,8},
		},
	}

	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,0,0}
	widget.scenegraph_id = scenegraph_id

	return  widget
end

function UIWidgets.create_store_currency_summary_title_definition(scenegraph_id, size, masked)
	local default_height_offset = -size[2]
	local edge_spacing = 25

	local color = {255, 120, 120, 120}

	local widget = { element = {} }
	local passes = {
		{	pass_type = "text",
			text_id = "text",
			style_id = "text",
		},
		{	pass_type = "text",
			text_id = "text",
			style_id = "text_shadow",
		},
		{	pass_type = "text",
			text_id = "text2",
			style_id = "text2",
		},
		{	pass_type = "text",
			text_id = "text2",
			style_id = "text2_shadow",
		},
		{	pass_type = "texture",
			texture_id = "rect",
			style_id = "divider",
		},
		{	pass_type = "texture",
			texture_id = "rect",
			style_id = "divider_shadow",
		},
	}
	local content = {
		text = "n/a",
		text2 = "n/a",
		size = size,
		rect = masked and "rect_masked" or "simple_rect_texture",
	}
	local style = {
		text = {
			size = {size[1] - edge_spacing*2, size[2]},
			word_wrap = true,
			localize = false,
			font_size = 16,
			dynamic_font_size = false,
			upper_case = true,
			font_type = masked and "hell_shark_masked" or "hell_shark",
			vertical_alignment = "top",
			horizontal_alignment = "left",
			text_color 	= color,
			offset = {edge_spacing,default_height_offset,9},
		},
		text_shadow = {
			size = {size[1] - edge_spacing*2, size[2]},
			word_wrap = true,
			localize = false,
			font_size = 16,
			dynamic_font_size = false,
			upper_case = true,
			font_type = masked and "hell_shark_masked" or "hell_shark",
			vertical_alignment = "top",
			horizontal_alignment = "left",
			text_color 	= Colors.get_color_table_with_alpha("black", 255),
			offset = {edge_spacing + 2,default_height_offset - 2,8},
		},
		text2 = {
			size = {size[1] - edge_spacing*2, size[2]},
			word_wrap = true,
			localize = false,
			font_size = 16,
			dynamic_font_size = false,
			upper_case = true,
			font_type = masked and "hell_shark_masked" or "hell_shark",
			vertical_alignment = "top",
			horizontal_alignment = "right",
			text_color 	= color,
			offset = {edge_spacing,default_height_offset,9},
		},
		text2_shadow = {
			size = {size[1] - edge_spacing*2, size[2]},
			word_wrap = true,
			localize = false,
			font_size = 16,
			dynamic_font_size = false,
			upper_case = true,
			font_type = masked and "hell_shark_masked" or "hell_shark",
			vertical_alignment = "top",
			horizontal_alignment = "right",
			text_color 	= Colors.get_color_table_with_alpha("black", 255),
			offset = {edge_spacing + 2,default_height_offset - 2,8},
		},
		divider = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "bottom",
			texture_size = {size[1] - edge_spacing*2, 2},
			color = color,
			offset = {edge_spacing,0,8},
		},
		divider_shadow = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "bottom",
			texture_size = {size[1] - edge_spacing*2, 2},
			color = {255,0,0,0},
			offset = {edge_spacing + 2,0,7},
		},
	}

	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,0,0}
	widget.scenegraph_id = scenegraph_id

	return  widget
end

function UIWidgets.create_store_currency_summary_entry_definition(scenegraph_id, size, masked)
	local default_height_offset = -size[2]
	local edge_spacing = 25

	local color = {255, 120, 120, 120}

	local widget = { element = {} }
	local passes = {
		{	pass_type = "text",
			text_id = "text",
			style_id = "text",
		},
		{	pass_type = "text",
			text_id = "text",
			style_id = "text_shadow",
		},
		{	pass_type = "text",
			text_id = "text2",
			style_id = "text2",
		},
		{	pass_type = "text",
			text_id = "text2",
			style_id = "text2_shadow",
		},
	}
	local content = {
		text = "n/a",
		text2 = "n/a",
		size = size,
	}
	local style = {
		text = {
			size = {size[1] - edge_spacing*2, size[2]},
			word_wrap = true,
			localize = false,
			font_size = 20,
			dynamic_font_size = false,
			upper_case = false,
			font_type = masked and "hell_shark_masked" or "hell_shark",
			vertical_alignment = "top",
			horizontal_alignment = "left",
			text_color 	= color,
			offset = {edge_spacing,default_height_offset,9},
		},
		text_shadow = {
			size = {size[1] - edge_spacing*2, size[2]},
			word_wrap = true,
			localize = false,
			font_size = 20,
			dynamic_font_size = false,
			upper_case = false,
			font_type = masked and "hell_shark_masked" or "hell_shark",
			vertical_alignment = "top",
			horizontal_alignment = "left",
			text_color 	= Colors.get_color_table_with_alpha("black", 255),
			offset = {edge_spacing + 2,default_height_offset - 2,8},
		},
		text2 = {
			size = {size[1] - edge_spacing*2, size[2]},
			word_wrap = true,
			localize = false,
			font_size = 20,
			dynamic_font_size = false,
			upper_case = false,
			font_type = masked and "hell_shark_masked" or "hell_shark",
			vertical_alignment = "top",
			horizontal_alignment = "right",
			text_color 	= color,
			offset = {edge_spacing,default_height_offset,9},
		},
		text2_shadow = {
			size = {size[1] - edge_spacing*2, size[2]},
			word_wrap = true,
			localize = false,
			font_size = 20,
			dynamic_font_size = false,
			upper_case = false,
			font_type = masked and "hell_shark_masked" or "hell_shark",
			vertical_alignment = "top",
			horizontal_alignment = "right",
			text_color 	= Colors.get_color_table_with_alpha("black", 255),
			offset = {edge_spacing + 2,default_height_offset - 2,8},
		},
	}

	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,0,0}
	widget.scenegraph_id = scenegraph_id

	return  widget
end

function UIWidgets.create_store_dlc_feature_vertical_definition(scenegraph_id, size, masked, product)
	local frame_name = "menu_frame_16"
	local frame_settings = UIFrameSettings[ frame_name ]

	local image_size = { size[1], 220 }
	local default_height_offset = -size[2]
	local edge_spacing = 5
	local settings = product.settings or dummy_table
	local add_frame = settings.add_frame

	local widget = { element = {} }
	local passes = {
		{	pass_type = "texture",
			texture_id = "image",
			style_id = "image",
		},
		{	pass_type = "text",
			text_id = "text",
			style_id = "text",
		},
		{	pass_type = "text",
			text_id = "text",
			style_id = "text_shadow",
		},
		{	pass_type = "texture",
			texture_id = "background",
			style_id = "background",
			content_check_function = function( content )
				return content.add_frame
			end,
		},
		{	pass_type = "texture_frame",
			texture_id = "frame",
			style_id = "frame",
			content_check_function = function( content )
				return content.add_frame
			end,
		},
	}
	local content = {
		text = "n/a",
		image = masked and "rect_masked" or "simple_rect_texture",
		size = size,
		frame = frame_settings.texture,
		background = "store_thumbnail_bg_promo",
		add_frame = add_frame,
	}
	local style = {
		text = {
			size = { image_size[1] - edge_spacing, size[2] - image_size[2] },
			area_size = { image_size[1] - edge_spacing, size[2] - image_size[2] },
			word_wrap = true,
			localize = false,
			font_size = 20,
			dynamic_font_size_word_wrap = true,
			upper_case = false,
			font_type = masked and "hell_shark_masked" or "hell_shark",
			vertical_alignment = "top",
			horizontal_alignment = "left",
			text_color 	= Colors.get_color_table_with_alpha("font_default", 255),
			offset = {edge_spacing,default_height_offset - 0,9},
		},
		text_shadow = {
			size = { image_size[1] - edge_spacing, size[2] - image_size[2] },
			area_size = { image_size[1] - edge_spacing, size[2] - image_size[2] },
			word_wrap = true,
			localize = false,
			font_size = 20,
			dynamic_font_size_word_wrap = true,
			upper_case = false,
			font_type = masked and "hell_shark_masked" or "hell_shark",
			vertical_alignment = "top",
			horizontal_alignment = "left",
			text_color 	= Colors.get_color_table_with_alpha("black", 255),
			offset = {edge_spacing + 2,(default_height_offset - 0) - 2,8},
		},
		image = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "top",
			texture_size = image_size,
			color = {255,255,255,255},
			offset = {0,0,8},
		},
		background = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "top",
			texture_size = image_size,
			color = {255,255,255,255},
			offset = {0,0,1},
		},
		frame = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "top",
			area_size = image_size,

			texture_size = frame_settings.texture_size,
			texture_sizes = frame_settings.texture_sizes,
			frame_margins = { 0, 0 },
			color = {255,255,255,255},
			offset = {0,0,9},
		},
	}

	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,0,0}
	widget.scenegraph_id = scenegraph_id

	return  widget
end




function UIWidgets.create_store_dlc_feature_horizontal_definition(scenegraph_id, size, masked, product)
	local image_size, frame_name
	local settings = product.settings
	if settings then
		image_size = settings.image_size
		frame_name = settings.frame_name
	end
	image_size = image_size or { 260, size[2] }

	local frame_name = frame_name or "menu_frame_16"
	local frame_settings = frame_name and UIFrameSettings[frame_name]

	local default_height_offset = -size[2]
	local edge_spacing = 20

	local widget = { element = {} }
	local passes = {
		{	pass_type = "texture",
			texture_id = "image",
			style_id = "image",
		},
		{	pass_type = "text",
			text_id = "text",
			style_id = "text",
		},
		{	pass_type = "text",
			text_id = "text",
			style_id = "text_shadow",
		},
		{	pass_type = "texture_frame",
			style_id = "frame",
			texture_id = "frame",
			content_check_function = function( content )
				return content.show_frame
			end,			
		},	


	}
	local content = {
		text = "n/a",
		image = masked and "rect_masked" or "simple_rect_texture",
		size = size,
		show_frame = settings.show_frame,
		frame = frame_settings.texture,
	}
	local style = {
		text = {
			size = { (size[1] - image_size[1]) - edge_spacing, size[2] },
			word_wrap = true,
			localize = false,
			font_size = 20,
			dynamic_font_size_word_wrap = false,
			upper_case = false,
			font_type = masked and "hell_shark_masked" or "hell_shark",
			vertical_alignment = "top",
			horizontal_alignment = "left",
			text_color 	= Colors.get_color_table_with_alpha("font_default", 255),
			offset = {image_size[1] + edge_spacing, default_height_offset - 0,9},
		},
		text_shadow = {
			size = { (size[1] - image_size[1]) - edge_spacing, size[2] },
			word_wrap = true,
			localize = false,
			font_size = 20,
			dynamic_font_size_word_wrap = false,
			upper_case = false,
			font_type = masked and "hell_shark_masked" or "hell_shark",
			vertical_alignment = "top",
			horizontal_alignment = "left",
			text_color 	= Colors.get_color_table_with_alpha("black", 255),
			offset = {image_size[1] + edge_spacing + 2,(default_height_offset - 0) - 2,8},
		},
		image = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "top",
			texture_size = image_size,
			color = {255,255,255,255},
			offset = {0,0,8},
		},
		frame = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "top",
			texture_size = frame_settings.texture_size,
			texture_sizes = frame_settings.texture_sizes,
			color = {255,255,255,255},
			size = image_size,
			offset = { 0, -image_size[2], 9},
		},
	}

	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,0,0}
	widget.scenegraph_id = scenegraph_id

	return  widget
end

function UIWidgets.create_store_dlc_feature_pullet_point_definition(scenegraph_id, size, masked)
	local image_size = { 26, 28 }
	local default_height_offset = -size[2]
	local edge_spacing = 50

	local widget = { element = {} }
	local passes = {
		{	pass_type = "texture",
			texture_id = "image",
			style_id = "image",
		},
		{	pass_type = "text",
			text_id = "text",
			style_id = "text",
		},
		{	pass_type = "text",
			text_id = "text",
			style_id = "text_shadow",
		},
	}
	local content = {
		text = "n/a",
		image = "chain_link_horizontal_01_end",
		size = size,
	}
	local style = {
		text = {
			size = { (size[1] - image_size[1]) - edge_spacing, size[2] },
			word_wrap = true,
			localize = false,
			font_size = 20,
			dynamic_font_size_word_wrap = false,
			upper_case = false,
			font_type = masked and "hell_shark_masked" or "hell_shark",
			vertical_alignment = "top",
			horizontal_alignment = "left",
			text_color 	= Colors.get_color_table_with_alpha("font_default", 255),
			offset = {image_size[1] + edge_spacing, default_height_offset - 0,9},
		},
		text_shadow = {
			size = { (size[1] - image_size[1]) - edge_spacing, size[2] },
			word_wrap = true,
			localize = false,
			font_size = 20,
			dynamic_font_size_word_wrap = false,
			upper_case = false,
			font_type = masked and "hell_shark_masked" or "hell_shark",
			vertical_alignment = "top",
			horizontal_alignment = "left",
			text_color 	= Colors.get_color_table_with_alpha("black", 255),
			offset = {image_size[1] + edge_spacing + 2,(default_height_offset - 0) - 2,8},
		},
		image = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "top",
			texture_size = image_size,
			color = {255,255,255,255},
			offset = {edge_spacing/2,0,8},
		},
	}

	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,0,0}
	widget.scenegraph_id = scenegraph_id

	return  widget
end

function UIWidgets.create_store_list_spacing_definition(scenegraph_id, size, masked, product)
	local widget = { element = {} }
	local passes = {
	}
	local content = {
		size = size,
	}
	local style = {
	}

	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,0,0}
	widget.scenegraph_id = scenegraph_id

	return  widget
end

function UIWidgets.create_store_dlc_logo_definition(scenegraph_id, size, masked)
	local image_size = {440, 64 }
	local default_height_offset = -size[2]

	local widget = { element = {} }
	local passes = {
		{	pass_type = "texture",
			texture_id = "image",
			style_id = "image",
		},
	}
	local content = {
		image = masked and "rect_masked" or "simple_rect_texture",
		size = size,
	}
	local style = {
		image = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "top",
			texture_size = image_size,
			color = {255,255,255,255},
			offset = {size[1]/2 - image_size[1]/2,image_size[2],8},
		},
	}

	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,0,0}
	widget.scenegraph_id = scenegraph_id

	return  widget
end

function UIWidgets.create_store_list_divider_definition(scenegraph_id, size, masked)
	local image_size = {618, 32 }
	local default_height_offset = -size[2]

	local widget = { element = {} }
	local passes = {
		{	pass_type = "texture",
			texture_id = "image",
			style_id = "image",
		},
	}
	local content = {
		image = "store_divider",
		size = size,
	}
	local style = {
		image = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "top",
			texture_size = image_size,
			color = {255,255,255,255},
			offset = {size[1]/2 - image_size[1]/2,-(size[2]/2 - image_size[2]/2),8},
		},
	}

	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,0,0}
	widget.scenegraph_id = scenegraph_id

	return  widget
end

function UIWidgets.create_store_header_video_definition(scenegraph_id, size, masked)
	local fade_multiplier = 0.6
	local edge_multiplier = 0.2

	local background_height_offset = -(size[2]*0.6)

	local default_height_offset = -size[2]

	local widget = { element = {} }
	local passes = {
		{	pass_type = "hotspot",
			content_id = "button_hotspot",
			style_id = "button_hotspot",
		},
		{	pass_type = "video",
			content_id = "video_content",
			style_id = "video_style",
		},
		{	pass_type = "texture",
			texture_id = "rect",
			style_id = "background",
		},
		{	pass_type = "texture",
			texture_id = "icon",
			style_id = "icon",
		},
		{	pass_type = "texture",
			texture_id = "rect",
			style_id = "bottom_rect",
		},
		{	pass_type = "texture_uv",
			content_id = "bottom_fade",
			style_id = "bottom_fade",
		},
		{	pass_type = "texture",
			texture_id = "top_fade",
			style_id = "top_fade",
		},
	}
	local content = {
		button_hotspot = {},
		icon = "expand_video_icon",
		top_fade = "edge_fade_small",
		bottom_fade = {
			texture_id = "edge_fade_small",
			uvs = { {0,1}, {1,0} },
		},
		video_content = {
			material_name = nil,
			video_completed = false,
		},
		rect = masked and "rect_masked" or "simple_rect_texture",
		size = size,
	}
	local style = {
		button_hotspot = {
			size = size,
			offset = {0,default_height_offset,0},
		},
		video_style = {
			size = size,
			color = {255,255,255,255},
			offset = {0,default_height_offset,1},
		},
		icon = {
			masked = masked,
			horizontal_alignment = "center",
			vertical_alignment = "center",
			texture_size = { 85, 84 },
			color = { 255, 255, 255, 255 },
			offset = { size[1]/2, default_height_offset + size[2]/2 + (size[2]*fade_multiplier)/2 + background_height_offset*0.5, 5 },
		},
		background = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "top",
			texture_size = size,
			color = {255,0,0,0},
			offset = {0,0,0},
		},
		bottom_rect = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "top",
			texture_size = {size[1], size[2]*fade_multiplier},
			color = { 255, 0, 0, 0 },
			offset = {0,default_height_offset + size[2]*fade_multiplier - 1 + background_height_offset,3},
		},
		bottom_fade = {
			masked = masked,
			horizontal_alignment = "left",
			vertical_alignment = "top",
			texture_size = {size[1], size[2]*edge_multiplier},
			color = { 255, 0, 0, 0 },
			offset = {0,default_height_offset + background_height_offset,3},
		},
		top_fade = {
			masked = false,
			horizontal_alignment = "left",
			vertical_alignment = "top",
			texture_size = {size[1], size[2]*edge_multiplier},
			color = { 255, 0, 0, 0 },
			offset = {0,default_height_offset + (size[2]*fade_multiplier + size[2]*edge_multiplier - 2) + background_height_offset,3},
		},
	}

	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,0,0}
	widget.scenegraph_id = scenegraph_id

	return  widget
end

function UIWidgets.create_store_purchase_button(scenegraph_id, size, text, font_size, disable_with_gamepad)
	local background_texture = "menu_frame_bg_07"

	local background_size
	if UIAtlasHelper.has_atlas_settings_by_texture_name(background_texture) then
		local background_texture_settings = UIAtlasHelper.get_atlas_settings_by_texture_name(background_texture)
		background_size = { background_texture_settings.size[1], background_texture_settings.size[2] }
	else
		background_size = { 512, 256 }
	end

	local frame_name = "button_frame_01_gold"
	local frame_settings = frame_name and UIFrameSettings[frame_name] or UIFrameSettings.button_frame_01
	local frame_width = frame_settings.texture_sizes.corner[1]

	local side_detail_texture = "button_detail_09_gold"
	local side_detail_texture_settings = UIAtlasHelper.get_atlas_settings_by_texture_name(side_detail_texture)
	local side_detail_texture_size = side_detail_texture_settings.size
	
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
					style_id = "disabled_overlay",
					content_check_function = function(content)
						local button_hotspot = content.button_hotspot
						return button_hotspot.disable_button and not content.owned
					end,
				},
				{	pass_type = "texture_uv",
					style_id = "owned_overlay",
					content_id = "owned_overlay",
					content_check_function = function(content)
						return content.parent.owned
					end,
				},
				{	pass_type = "text",
					text_id = "owned_text",
					style_id = "owned_text_write_mask",
					content_check_function = function(content)
						return content.owned 
					end,
				},
				{	pass_type = "texture",
					style_id = "owned_text_gradient",
					texture_id = "owned_text_gradient",
					content_check_function = function(content)
						return content.owned
					end,
				},
				{	pass_type = "texture",
					texture_id = "owned_icon",
					style_id = "owned_icon",
					content_check_function = function(content)
						return content.owned
					end,
				},
				{	pass_type = "texture",
					texture_id = "owned_icon_bg",
					style_id = "owned_icon_bg",
					content_check_function = function(content)
						return content.owned
					end,
				},
				{	pass_type = "texture_uv",
					style_id = "side_detail_right",
					content_id = "side_detail",
				},
				{	pass_type = "texture",
					style_id = "side_detail_left",
					content_id = "side_detail",
					texture_id = "texture_id",
				},
				{	pass_type = "text",
					text_id = "currency_text",
					style_id = "currency_text",
					content_check_function = function(content)
						local button_hotspot = content.button_hotspot
						return not button_hotspot.disable_button and not content.owned and content.present_currency
					end,
				},
				{	pass_type = "text",
					text_id = "currency_text",
					style_id = "currency_text_disabled",
					content_check_function = function(content)
						local button_hotspot = content.button_hotspot
						return not content.owned and content.present_currency and button_hotspot.disable_button
					end,
				},
				{	pass_type = "text",
					text_id = "currency_text",
					style_id = "currency_text_shadow",
					content_check_function = function(content)
						return not content.owned and content.present_currency
					end,
				},
				{	pass_type = "text",
					text_id = "title_text",
					style_id = "title_text",
					content_check_function = function(content)
						local button_hotspot = content.button_hotspot
						return not button_hotspot.disable_button and content.title_text and (IS_WINDOWS or not content.real_currency)
					end,
				},
				{	pass_type = "text",
					text_id = "title_text",
					style_id = "title_text_disabled",
					content_check_function = function(content)
						local button_hotspot = content.button_hotspot
						return button_hotspot.disable_button and not content.owned and content.title_text  and (IS_WINDOWS or not content.real_currency)
					end,
				},
				{	pass_type = "text",
					text_id = "title_text",
					style_id = "title_text_shadow",
					content_check_function = function(content)
						return not content.owned and content.title_text and (IS_WINDOWS or not content.real_currency)
					end,
				},
				{	pass_type = "text",
					text_id = "title_text",
					style_id = "title_text_write_mask",
					content_check_function = function(content)
						local button_hotspot = content.button_hotspot
						return not button_hotspot.disable_button and content.title_text and (IS_WINDOWS or not content.real_currency)
					end,
				},
				{	pass_type = "texture",
					style_id = "title_text_gradient",
					texture_id = "title_text_gradient",
					content_check_function = function(content)
						local button_hotspot = content.button_hotspot
						return not button_hotspot.disable_button and (IS_WINDOWS or not content.real_currency) 
					end,
				},
				{	pass_type = "texture",
					style_id = "glass",
					texture_id = "glass",
					content_check_function = function(content)
						return not content.owned
					end,
				},
				{	pass_type = "texture",
					style_id = "glass_top",
					texture_id = "glass_top",
					content_check_function = function(content)
						return not content.owned
					end,
				},
				{	pass_type = "texture",
					style_id = "currency_icon",
					texture_id = "currency_icon",
					content_check_function = function(content)
						local button_hotspot = content.button_hotspot
						return not content.owned and not button_hotspot.disable_button and content.present_currency
					end,
				},
				{	pass_type = "texture",
					style_id = "currency_icon_disabled",
					texture_id = "currency_icon",
					content_check_function = function(content)
						local button_hotspot = content.button_hotspot
						return not content.owned and content.present_currency and button_hotspot.disable_button 
					end,
				},
				{	pass_type = "texture",
					texture_id = "psplus_icon",
					style_id = "psplus_icon",
					content_check_function = function(content)
						return content.show_ps4_plus and IS_PS4 and content.real_currency
					end
				},
				{	pass_type = "texture",
					texture_id = "console_background_rect",
					style_id = "console_background_rect",
					content_check_function = function(content)
						return not IS_WINDOWS and content.real_currency
					end,
				},
				{	pass_type = "texture",
					style_id = "console_secondary_price_stroke",
					texture_id = "console_secondary_price_stroke",
					content_check_function = function(content)
						return content.show_secondary_stroke and not IS_WINDOWS and content.real_currency
					end,
				},
				{	pass_type = "texture",
					style_id = "console_third_price_stroke",
					texture_id = "console_third_price_stroke",
					content_check_function = function(content)
						return content.show_third_stroke and IS_PS4 and content.real_currency
					end,
				},
				{	pass_type = "text",
					text_id = "console_first_price_text",
					style_id = "console_first_price_text",
					content_check_function = function( content )
						return not IS_WINDOWS and content.real_currency
					end,
					content_change_function = function(content, style)
						style.text_color = content.show_ps4_plus and style.ps_plus_color or style.base_color
					end,
				},
				{	pass_type = "text",
					text_id = "console_secondary_price_text",
					style_id = "console_secondary_price_text",
					content_check_function = function( content )
						return content.console_secondary_price_text ~= "" and not IS_WINDOWS and content.real_currency
					end,
				},
				{	pass_type = "text",
					text_id = "console_third_price_text",
					style_id = "console_third_price_text",
					content_check_function = function( content )
						return content.console_third_price_text ~= "" and IS_PS4 and content.real_currency
					end,
				},
				{	pass_type = "texture",
					style_id = "lock",
					texture_id = "lock",
					content_check_function = function(content)
						return (not content.owns_required_dlc)
					end,

				}
			},
		},
		content = {
			owned = false,
			present_currency = false,
			button_hotspot = { disable_button = false },
			owned_overlay = {
				uvs = { {0,0}, {1,1} },
				texture_id = "store_button_bg_01",
			},
			side_detail = {
				uvs = { {1,0}, {0,1} },
				texture_id = side_detail_texture,
			},
			currency_icon = "store_icon_currency_ingame_big",
			glass = "game_options_fg",
			glass_top = "button_glass_02",
			title_text = text,
			currency_text = "",
			frame = frame_settings.texture,
			title_text_gradient = "text_gradient",
			owned_icon = "store_owned_sigil",
			owned_icon_bg = "store_owned_ribbon",
			
			owned_text = "menu_store_purchase_button_owned",
			owned_text_gradient = "store_button_bg_02",

			hover_glow = "button_state_default",
			background_fade = "button_bg_fade",
			background = {
				uvs = { 
					{ 0, 1 - (size[2]/background_size[2]) }, 
					{ size[1]/background_size[1], 1 } 
				},
				texture_id = background_texture,
			},
			disable_with_gamepad = disable_with_gamepad,
			frame_width = frame_width,
			console_first_price_text = "",
			console_secondary_price_text = "",
			console_third_price_text = "",
			show_ps4_plus = false,
			show_secondary_stroke = false,
			show_third_stroke = false,
			console_background_rect = "simple_rect_texture",
			console_secondary_price_stroke = "simple_rect_texture",
			console_third_price_stroke = "simple_rect_texture",
			real_currency = false,
			size = size,
			psplus_icon = "psplus_logo",
			lock = "hero_icon_locked_gold",
			owns_required_dlc = true,
		},
		style = {
			background = {
				color = {255,255,255,255},
				offset = {0,0,0},
			},
			background_fade = {
				color = {0,255,255,255},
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
			disabled_overlay = {
				color = {180,10,10,10},
				offset = {0,0,3},
			},
			currency_icon = {
				horizontal_alignment = "left",
				vertical_alignment = "center",
				texture_size = { 64, 64 },
				color = {255,255,255,255},
				offset = {0,0,4},
			},
			currency_icon_disabled = {
				horizontal_alignment = "left",
				vertical_alignment = "center",
				texture_size = { 64, 64 },
				color = {255,90,90,90},
				offset = {0,0,4},
			},
			currency_text = {
				dynamic_font_size = true,
				upper_case = true,
				word_wrap = true,
				font_size = font_size or 24,
				font_type = "hell_shark",
				vertical_alignment = "center",
				horizontal_alignment = "left",
				text_color = Colors.get_color_table_with_alpha("font_default", 255),
				default_text_color = Colors.get_color_table_with_alpha("font_button_normal", 255),
				select_text_color = Colors.get_color_table_with_alpha("white", 255),
				offset = {20,0,4},
			},
			currency_text_disabled = {
				dynamic_font_size = true,
				upper_case = true,
				word_wrap = true,
				font_size = font_size or 24,
				font_type = "hell_shark",
				vertical_alignment = "center",
				horizontal_alignment = "left",
				text_color = {255, 100, 0, 0},
				default_text_color = {255, 100, 0, 0},
				offset = {20,0,4},
			},
			currency_text_shadow = {
				dynamic_font_size = true,
				upper_case = true,
				word_wrap = true,
				font_size = font_size or 24,
				font_type = "hell_shark",
				vertical_alignment = "center",
				horizontal_alignment = "left",
				text_color = Colors.get_color_table_with_alpha("black", 255),
				default_text_color = Colors.get_color_table_with_alpha("black", 255),
				offset = {20,-2,3},
			},
			title_text = {
				dynamic_font_size = true,
				upper_case = true,
				word_wrap = true,
				font_size = font_size or 24,
				font_type = "hell_shark_header",
				vertical_alignment = "center",
				horizontal_alignment = "left",
				text_color = Colors.get_color_table_with_alpha("font_button_normal", 255),
				default_text_color = Colors.get_color_table_with_alpha("font_button_normal", 255),
				select_text_color = Colors.get_color_table_with_alpha("white", 255),
				offset = {20,0,4},
			},
			title_text_disabled = {
				dynamic_font_size = true,
				upper_case = true,
				word_wrap = true,
				font_size = font_size or 24,
				font_type = "hell_shark_header",
				vertical_alignment = "center",
				horizontal_alignment = "left",
				text_color = Colors.get_color_table_with_alpha("gray", 255),
				default_text_color = Colors.get_color_table_with_alpha("gray", 255),
				offset = {20,0,4},
			},
			title_text_shadow = {
				dynamic_font_size = true,
				upper_case = true,
				word_wrap = true,
				font_size = font_size or 24,
				font_type = "hell_shark_header",
				vertical_alignment = "center",
				horizontal_alignment = "left",
				text_color = Colors.get_color_table_with_alpha("black", 255),
				default_text_color = Colors.get_color_table_with_alpha("black", 255),
				offset = {22,-2,3},
			},
			title_text_write_mask = {
				dynamic_font_size = true,
				upper_case = true,
				word_wrap = true,
				font_size = font_size or 24,
				font_type = "hell_shark_header_write_mask",
				vertical_alignment = "center",
				horizontal_alignment = "left",
				text_color = Colors.get_color_table_with_alpha("font_button_normal", 255),
				offset = {20,0,6},
			},
			owned_text_write_mask = {
				localize = true,
				dynamic_font_size = true,
				upper_case = true,
				word_wrap = true,
				font_size = font_size or 24,
				font_type = "hell_shark_header_write_mask",
				vertical_alignment = "center",
				horizontal_alignment = "center",
				text_color = Colors.get_color_table_with_alpha("font_button_normal", 255),
				offset = {0,0,9},
			},
			title_text_gradient = {
				masked = true,
				color = { 255, 97, 180, 141 },
				offset = { 0, 0, 5 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				texture_size = { size[1], size[2]*0.5 },
			},
			owned_text_gradient = {
				masked = true,
				color = { 255, 255, 255, 255 },
				offset = { 0, 0, 8 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				texture_size = { size[1], 62 },
			},
			owned_icon = {
				horizontal_alignment = "center",
				vertical_alignment = "center",
				texture_size = {53, 53},
				color = {255,255,255,255},
				offset = {0,-4,11},
			},
			owned_icon_bg = {
				horizontal_alignment = "center",
				vertical_alignment = "center",
				texture_size = {34, 50},
				color = {255,255,255,255},
				offset = {0,-24,10},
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
			glass = {
				color = {255,255,255,255},
				offset = { 0, 0, 5 },
			},
			owned_overlay = {
				color = {255,255,255,255},
				offset = { 0, 0, 7 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
				texture_size = { size[1], 62 },
			},
			side_detail_left = {
				horizontal_alignment = "left",
				vertical_alignment = "center",
				color = {255,255,255,255},
				offset = { -55, 0, 9 },
				texture_size = { side_detail_texture_size[1], side_detail_texture_size[2] },
			},
			side_detail_right = {
				horizontal_alignment = "right",
				vertical_alignment = "center",
				color = {255,255,255,255},
				offset = { 55, 0, 9 },
				texture_size = { side_detail_texture_size[1], side_detail_texture_size[2] },
			},
			console_background_rect = {
				color = {255,0,0,0},
				offset = {0,0,1},
			},
			console_first_price_text = {
				localize = false,
				font_size = 28,
				dynamic_font_size = false,
				upper_case = false,
				font_type = "hell_shark_header",
				vertical_alignment = "bottom",
				horizontal_alignment = "right",
				text_color 	= Colors.get_color_table_with_alpha("white", 255),
				base_color 	= Colors.get_color_table_with_alpha("white", 255),
				ps_plus_color = { 255, 255, 205, 0 },
				offset = {-45,-(10 - 8),2},
			},
			console_secondary_price_text = {
				localize = false,
				font_size = 28,
				dynamic_font_size = false,
				upper_case = false,
				font_type = "hell_shark_header",
				horizontal_alignment = "right",
				vertical_alignment = "bottom",
				text_color 	= Colors.get_color_table_with_alpha("white", 255),
				offset = {-45,-(10 - 4 - 30),2},
			},
			console_third_price_text = {
				localize = false,
				font_size = 20,
				dynamic_font_size = false,
				upper_case = false,
				font_type = "hell_shark_header",
				vertical_alignment = "bottom",
				horizontal_alignment = "right",
				text_color 	= Colors.get_color_table_with_alpha("white", 255),
				offset = {0,-(10 - 4 - 35),2},
			},
			console_secondary_price_stroke = {
				horizontal_alignment = "right",
				vertical_alignment = "bottom",
				texture_size = { 0, 2 },
				color = Colors.get_color_table_with_alpha("white", 255),
				offset = {0,-(10 - 4 - 50),3},
			},
			console_third_price_stroke = {
				horizontal_alignment = "right",
				vertical_alignment = "bottom",
				texture_size = { 0, 2 },
				color = Colors.get_color_table_with_alpha("white", 255),
				offset = {0,-(10 - 4 - 50),3},
			},
			psplus_icon = {
				horizontal_alignment = "right",
				vertical_alignment = "bottom",
				texture_size = {20, 20},
				color = {255,255,255,255},
				offset = {0,-10 + 20,50},
			},
			lock = {
				horizontal_alignment = "center",
				vertical_alignment = "bottom",
				texture_size = {76 * 1.1, 87* 1.1},
				color = {255,255,255,255},
				offset = {0,-20,50},
			},
		},
		scenegraph_id = scenegraph_id,
		offset = {0,0,0},
	}
end

function UIWidgets.create_store_panel_button(scenegraph_id, size, text, font_size, optional_offset, optional_horizontal_alignment)
	local new_marker_offset = { -55, 2, 10 }
	local selection_offset = { 0, -8, 0 }
	local shadow_offset = { 2, 3, 3 }
	local marker_offset = { 0, 0, 2 }

	return {
		element = {
			passes = {
				{ 	pass_type = "hotspot",
					content_id = "button_hotspot",
					style_id = "button_hotspot",
				},
				{ 	pass_type = "text",
					style_id = "text_shadow",
					text_id = "text_field",
				},
				{ 	pass_type = "text",
					style_id = "text_hover",
					text_id = "text_field",
					content_check_function = function(content)
						return not content.button_hotspot.disable_button and (content.button_hotspot.is_hover or content.button_hotspot.is_selected)
					end,
				},
				{	pass_type = "text",
					style_id = "text",
					text_id = "text_field",
					content_check_function = function(content)
						return not content.button_hotspot.disable_button and not content.button_hotspot.is_hover and not content.button_hotspot.is_selected
					end,
				},
				{	pass_type = "text",
					style_id = "text_disabled",
					text_id = "text_field",
					content_check_function = function(content)
						return content.button_hotspot.disable_button
					end,
				},
				{	pass_type = "texture",
					style_id = "new_marker",
					texture_id = "new_marker",
					content_check_function = function( content )
						return content.new and not content.timer
					end,
				},
				{	pass_type = "texture",
					style_id = "timer_marker",
					texture_id = "timer_marker",
					content_check_function = function( content )
						return content.timer
					end,
					content_change_function = function( content, style )
						local s = 0.5 + math.sin( Managers.time:time("ui")*5 ) * 0.5
						style.color[1] = 100 + 155*s
					end,
				},
			},
		},
		content = {
			button_hotspot = {},
			text_field = text,
			default_font_size = font_size,
			new_marker = "list_item_tag_new",
			timer_marker = "icon_store_timer",
			size = size,

			
			timer = false,
		},
		style = {
			button_hotspot = {
				size = size,
			},
			text = {
				upper_case = true,
				localize = true,
				font_size = font_size,
				word_wrap = false,
				dynamic_font_size = true,
				font_type = "hell_shark_header",
				vertical_alignment = "center",
				horizontal_alignment = optional_horizontal_alignment or "left",
				text_color = Colors.get_color_table_with_alpha("font_button_normal", 255),
				default_offset = { 0, 10, 4 },
				offset = { 0, 5, 4 },
				size = size,
			},
			text_shadow = {
				upper_case = true,
				localize = true,
				font_size = font_size,
				word_wrap = false,
				dynamic_font_size = true,
				font_type = "hell_shark_header",
				vertical_alignment = "center",
				horizontal_alignment = optional_horizontal_alignment or "left",
				text_color = Colors.get_color_table_with_alpha("black", 255),
				default_offset = shadow_offset,
				offset = shadow_offset,
				size = size,
			},
			text_hover = {
				upper_case = true,
				localize = true,
				font_size = font_size,
				word_wrap = false,
				dynamic_font_size = true,
				font_type = "hell_shark_header",
				vertical_alignment = "center",
				horizontal_alignment = optional_horizontal_alignment or "left",
				text_color = Colors.get_color_table_with_alpha("white", 255),
				default_offset = { 0, 10, 4 },
				offset = { 0, 5, 4 },
				size = size,
			},
			text_disabled = {
				upper_case = true,
				localize = true,
				font_size = font_size,
				word_wrap = false,
				dynamic_font_size = true,
				font_type = "hell_shark_header",
				vertical_alignment = "center",
				horizontal_alignment = optional_horizontal_alignment or "left",
				text_color = Colors.get_color_table_with_alpha("gray", 50),
				default_offset = { 0, 10, 4 },
				offset = { 0, 5, 4 },
				size = size,
			},
			new_marker = {
				texture_size = { math.floor(126*0.7), math.floor(51*0.7) },
				vertical_alignment = "center",
				horizontal_alignment = "left",
				color = Colors.get_color_table_with_alpha("white", 255),
				offset = {
					new_marker_offset[1],
					new_marker_offset[2],
					new_marker_offset[3],
				},
				size = size,
			},
			timer_marker = {
				texture_size = {44,46},
				vertical_alignment = "center",
				horizontal_alignment = "left",
				color = Colors.get_color_table_with_alpha("white", 255),
				offset = {
					new_marker_offset[1]+42,
					new_marker_offset[2]-2,
					new_marker_offset[3],
				},
				size = size,
			},
		},
		offset = optional_offset or { 0, 0, 0 },
		scenegraph_id = scenegraph_id,
	}
end

function UIWidgets.create_store_panel_currency_widget(scenegraph_id, frame_texture, currency_icon, background_texture, background_tile_size)
	local unit_frame_settings = frame_texture and UIFrameSettings[frame_texture] or UIFrameSettings["button_frame_01_gold"]
	return {
		element = {
			passes = {
				{ pass_type = "texture_frame",		texture_id = "frame",				style_id = "frame", },
				{ pass_type = "tiled_texture",		texture_id = "background_texture",	style_id = "background_texture",},
				{ pass_type = "texture",			texture_id = "currency_icon", 		style_id = "currency_icon",},
				{ pass_type = "text",				text_id = "currency_text",			style_id = "currency_text",},
			}
		},
		content = {
			frame = unit_frame_settings.texture,
			background_texture = background_texture or "menu_frame_bg_07",
			currency_icon = currency_icon or "store_icon_currency_ingame_big",
			currency_text = "-",
		},
		style = {
			frame = {
				texture_size = unit_frame_settings.texture_size,
				texture_sizes = unit_frame_settings.texture_sizes,
				color = {255,255,255,255},
				offset = {0,0,5},
			},
			background_texture = {
				offset = {0, 0, 0},
				texture_tiling_size = background_tile_size or {512, 256},
				color = {255,255,255,255},
			},
			currency_icon = {
				color =  {255,255,255,255},
				offset = { 30, 0, 1 },
				texture_size = {64,64},
				horizontal_alignment = "left",
				vertical_alignment = "center",
			},
			currency_text = {
				localize = false,
				font_size = 32,
				word_wrap = false,
				dynamic_font_size = false,
				use_shadow = true,
				upper_case = false,
				font_type = "hell_shark_header",
				vertical_alignment = "center",
				horizontal_alignment = "left",
				text_color 	= Colors.get_color_table_with_alpha("white", 255),
				offset = {30+64+5,0,2},
			}
		},
		scenegraph_id = scenegraph_id,
		offset = {0,0,1},
	}
end
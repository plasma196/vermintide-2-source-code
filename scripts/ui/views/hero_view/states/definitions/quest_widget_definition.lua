
local function create_quest_entry(scenegraph_id, size)
	local frame_settings = UIFrameSettings.menu_frame_12
	local progress_frame_settings = UIFrameSettings.button_frame_01
	local hover_frame_settings = UIFrameSettings.frame_outer_glow_01
	local hover_frame_width = hover_frame_settings.texture_sizes.corner[1]

	local background_texture = "menu_frame_bg_01"
	local background_texture_settings = UIAtlasHelper.get_atlas_settings_by_texture_name(background_texture)

	local button_background_texture = "button_bg_01"
	local button_background_texture_settings = UIAtlasHelper.get_atlas_settings_by_texture_name(button_background_texture)

	local side_detail_texture = "button_detail_03"
	local side_detail_texture_settings = UIAtlasHelper.get_atlas_settings_by_texture_name(side_detail_texture)
	local side_detail_texture_size = side_detail_texture_settings.size


	local masked = true
	local texture_size = { 80, 80 }

	local progress_bar_size = { 500, 42 }
	local progress_bar_height_offset = 13
	local expand_size = { 800, 100 }
	local checklist_entry_size = { expand_size[1]/2, 30 }
	local expand_height_offset = -(size[2] - 10)

	local checklist_content = { allow_multi_hover = true }
	local checklist_item_styles = {}
	for i=1, 10 do

		
		checklist_content[i] = {
			button_hotspot = {allow_multi_hover = true, },
			text = "n/a",
			checkbox = "achievement_checkbox",
			checkbox_marker = "matchmaking_checkbox",
		}
		
		checklist_item_styles[i] = {
			list_member_offset = {0,-checklist_entry_size[2],0},
			size = checklist_entry_size,

			text = {
				upper_case = false,
				font_size = 22,
				word_wrap = true,
				font_type = masked and "hell_shark_masked" or "hell_shark",
				vertical_alignment = "center",
				horizontal_alignment = "left",
				text_color = Colors.get_color_table_with_alpha("black", 255),
				offset = {31, 0, 2},
			},
			text_shadow = {
				upper_case = false,
				font_size = 22,
				word_wrap = true,
				font_type = masked and "hell_shark_masked" or "hell_shark",
				vertical_alignment = "center",
				horizontal_alignment = "left",
				text_color = Colors.get_color_table_with_alpha("black", 0),
				offset = {31 + 2, -2, 1},
			},
			checkbox = {
				masked = true,
				texture_size = {25, 25},
				horizontal_alignment = "left",
				vertical_alignment = "center",
				color = {255, 0, 0, 0},
				offset = {0, -2, 1},
			},
			checkbox_marker = {
				masked = true,
				texture_size = {37, 31},
				horizontal_alignment = "left",
				vertical_alignment = "center",
				color = {255, 0, 0, 0},
				offset = {0, 1, 2},
			},
		}
	end

	local widget = { element = {} }
	local passes = {
		{	pass_type = "hotspot",
			content_id = "button_hotspot",
			style_id = "button_hotspot",
		},
		{	pass_type = "texture",
			style_id = "hover_glow",
			texture_id = "hover_glow",
			content_check_function = function(content)
				return content.button_hotspot.is_hover
			end,
		},
		{	pass_type = "texture_frame",
			texture_id = "frame",
			style_id = "frame",
		},
		{	pass_type = "texture",
			texture_id = "close_background",
			style_id = "close_background",
			content_check_function = function(content)
				return content.can_close
			end,
		},
		{	pass_type = "texture",
			texture_id = "close_icon_bg",
			style_id = "close_icon_bg",
			content_check_function = function(content)
				return content.can_close
			end,
		},
		{	pass_type = "texture",
			texture_id = "close_icon",
			style_id = "close_icon",
			content_check_function = function(content)
				return content.can_close and not content.close_button_hotspot.is_hover
			end,
		},
		{	pass_type = "texture",
			texture_id = "close_icon_hover",
			style_id = "close_icon_hover",
			content_check_function = function(content)
				return content.can_close and content.close_button_hotspot.is_hover
			end,
		},
		{	pass_type = "hotspot",
			content_id = "close_button_hotspot",
			style_id = "close_icon",
			content_check_function = function(content)
				return content.parent.can_close
			end,
		},
		{	pass_type = "tiled_texture",
			texture_id = "expand_background",
			style_id = "expand_background",
			content_check_function = function(content)
				return content.expanded
			end,
		},
		{	pass_type = "texture",
			texture_id = "expand_background_edge",
			style_id = "expand_background_edge",
			content_check_function = function(content)
				return content.expanded
			end,
		},
		{	pass_type = "rotated_texture",
			texture_id = "expand_background_shadow",
			style_id = "expand_background_shadow",
			content_check_function = function(content)
				return content.expanded
			end,
		},
		{	pass_type = "rotated_texture",
			texture_id = "arrow",
			style_id = "arrow",
			content_check_function = function(content)
				return content.expandable and (not content.button_hotspot.is_hover and not content.expanded)
			end,
		},
		{	pass_type = "rotated_texture",
			texture_id = "arrow_hover",
			style_id = "arrow",
			content_check_function = function(content)
				return content.expandable and (content.expanded or content.button_hotspot.is_hover)
			end,
		},
		{	pass_type = "texture_frame",
			texture_id = "progress_frame",
			style_id = "progress_frame",
			content_check_function = function(content)
				return content.draw_bar or (content.completed and not content.claimed)
			end,
		},
		{	pass_type = "texture",
			texture_id = "progress_bar",
			style_id = "progress_bar",
			content_check_function = function(content)
				return content.draw_bar
			end,
		},
		{	pass_type = "texture",
			texture_id = "rect_masked",
			style_id = "progress_bar_bg",
			content_check_function = function(content)
				return content.draw_bar
			end,
		},
		{	pass_type = "text",
			text_id = "progress_text",
			style_id = "progress_text",
			content_check_function = function(content)
				return content.draw_bar
			end,
		},
		{	pass_type = "text",
			text_id = "progress_text",
			style_id = "progress_text_shadow",
			content_check_function = function(content)
				return content.draw_bar
			end,
		},
		{	pass_type = "text",
			text_id = "progress_button_text",
			style_id = "progress_button_text_hover",
			content_check_function = function(content)
				return (content.completed and not content.claimed and not content.draw_bar) and content.progress_button_hotspot.is_hover
			end,
		},
		{	pass_type = "text",
			text_id = "progress_button_text",
			style_id = "progress_button_text",
			content_check_function = function(content)
				return (content.completed and not content.claimed and not content.draw_bar) and not content.progress_button_hotspot.is_hover
			end,
		},
		{	pass_type = "text",
			text_id = "progress_button_text",
			style_id = "progress_button_text_shadow",
			content_check_function = function(content)
				return content.completed and not content.claimed and not content.draw_bar
			end,
		},
		{	pass_type = "texture_uv",
			content_id = "progress_button_background",
			style_id = "progress_button_background",
			content_check_function = function(content)
				local parent = content.parent
				return parent.completed and not parent.claimed
			end,
		},
		{	pass_type = "texture",
			texture_id = "background_fade",
			style_id = "progress_button_background_fade",
			content_check_function = function(content)
				return content.completed and not content.claimed
			end,
		},
		{	pass_type = "hotspot",
			content_id = "progress_button_hotspot",
			style_id = "progress_button_hotspot",
			content_check_function = function(content)
				local parent = content.parent
				return parent.completed and not parent.claimed
			end,
		},
		{	pass_type = "texture",
			style_id = "progress_button_glass_top",
			texture_id = "glass",
			content_check_function = function(content)
				return content.draw_bar or (content.completed and not content.claimed)
			end,
		},
		{	pass_type = "texture",
			style_id = "progress_button_glass_bottom",
			texture_id = "glass",
			content_check_function = function(content)
				return content.draw_bar or (content.completed and not content.claimed)
			end,
		},
		{	pass_type = "texture",
			style_id = "progress_button_hover_glow",
			texture_id = "hover_glow",
			content_check_function = function(content)
				return (content.completed and not content.claimed) and content.progress_button_hotspot.is_hover
			end,
		},
		{	pass_type = "texture_frame",
			texture_id = "progress_button_claim_glow",
			style_id = "progress_button_claim_glow",
			content_check_function = function(content)
				return (content.completed and not content.claimed) and not content.claiming
			end,
			content_change_function = function(content, style)
				local progress = 0.5 + math.sin( Managers.time:time("ui")*5 ) * 0.5
				style.color[1] = 55 + (progress * 200)
			end,
		},
		{	pass_type = "texture_uv",
			style_id = "side_detail_right",
			content_id = "side_detail",
			content_check_function = function(content)
				local parent_content = content.parent
				return parent_content.draw_bar or (parent_content.completed and not parent_content.claimed)
			end,
		},
		{	pass_type = "texture",
			style_id = "side_detail_left",
			content_id = "side_detail",
			texture_id = "texture_id",
			content_check_function = function(content)
				local parent_content = content.parent
				return parent_content.draw_bar or (parent_content.completed and not parent_content.claimed)
			end,
		},
		{	pass_type = "tiled_texture",
			texture_id = "background",
			style_id = "background",
		},

		{	pass_type = "texture",
			texture_id = "background_fade",
			style_id = "background_fade",
		},
		{	pass_type = "texture",
			texture_id = "title_divider",
			style_id = "title_divider",
		},
		
		
		
		
		{	pass_type = "texture",
			texture_id = "icon_background_ribbon",
			style_id = "icon_background_ribbon",
		},
		{	pass_type = "texture",
			texture_id = "icon",
			style_id = "icon",
		},
		{	pass_type = "texture",
			texture_id = "reward_background",
			style_id = "reward_background",
		},
		{	pass_type = "texture",
			texture_id = "reward_icon",
			style_id = "reward_icon",
		},
		{	pass_type = "texture",
			texture_id = "reward_hover",
			style_id = "reward_hover",
			content_check_function = function(content)
				local reward_button_hotspot = content.reward_button_hotspot
				return reward_button_hotspot.is_hover and reward_button_hotspot.draw
			end,
		},
		{	pass_type = "item_tooltip",
			item_id = "reward_item",
			style_id = "reward_icon",
			content_check_function = function(content)
				local reward_button_hotspot = content.reward_button_hotspot
				return reward_button_hotspot.is_hover and reward_button_hotspot.draw
			end,
			content_change_function = function(content)
				content.reward_button_hotspot.draw = false
			end,
		},
		{	pass_type = "hotspot",
			content_id = "reward_button_hotspot",
			style_id = "reward_icon",
		},
		{	pass_type = "texture",
			texture_id = "reward_icon_claimed",
			style_id = "reward_icon_claimed",
			content_check_function = function(content)
				return content.claimed
			end,
		},
		{	pass_type = "text",
			text_id = "claimed_text",
			style_id = "claimed_text",
			content_check_function = function(content)
				return (content.completed and content.claimed)
			end,
		},
		{	pass_type = "text",
			text_id = "claimed_text",
			style_id = "claimed_text_shadow",
			content_check_function = function(content)
				return (content.completed and content.claimed)
			end,
		},
		{	pass_type = "text",
			text_id = "locked_text",
			style_id = "locked_text",
			content_check_function = function(content)
				return content.locked
			end,
		},
		{	pass_type = "text",
			text_id = "locked_text",
			style_id = "locked_text_shadow",
			content_check_function = function(content)
				return content.locked
			end,
		},
		{	pass_type = "text",
			text_id = "title",
			style_id = "title",
		},
		{	pass_type = "text",
			text_id = "title",
			style_id = "title_shadow",
		},
		{	pass_type = "text",
			text_id = "description",
			style_id = "description",
		},
		{	pass_type = "text",
			text_id = "description",
			style_id = "description_shadow",
		},


		
		{	pass_type = "list_pass",
			content_id = "checklist_1",
			style_id = "checklist_1",
			content_check_function = function(content)
				return content.parent.expanded
			end,
			passes = {
				{	pass_type = "text",
					text_id = "text",
					style_id = "text",
					content_check_function = function(content)
						return not content.button_hotspot.is_hover
					end,
				},
				{	pass_type = "text",
					text_id = "text",
					style_id = "text_shadow",
				},
				{	pass_type = "texture",
					texture_id = "checkbox",
					style_id = "checkbox",
				},
				{	pass_type = "texture",
					texture_id = "checkbox_marker",
					style_id = "checkbox_marker",
				},
			},
		},


		
		{	pass_type = "list_pass",
			content_id = "checklist_2",
			style_id = "checklist_2",
			content_check_function = function(content)
				return content.parent.expanded
			end,
			passes = {
				{	pass_type = "text",
					text_id = "text",
					style_id = "text",
					content_check_function = function(content)
						return not content.button_hotspot.is_hover
					end,
				},
				{	pass_type = "text",
					text_id = "text",
					style_id = "text_shadow",
				},
				{	pass_type = "texture",
					texture_id = "checkbox",
					style_id = "checkbox",
				},
				{	pass_type = "texture",
					texture_id = "checkbox_marker",
					style_id = "checkbox_marker",
				},
			},
		},
	}
	local content = {
		can_close = false,
		draw_bar = true,
		expandable = false,
		expanded = false,
		claimed = false,
		completed = false,
		claiming = false,

		button_hotspot = {allow_multi_hover = true, },
		progress_button_hotspot = {},
		reward_button_hotspot = {},
		rect_masked = "rect_masked",
		description = "n/a",
		title = "n/a",
		progress_text = "n/a",
		locked_text = "n/a",
		claimed_text = Localize("achv_menu_reward_claimed"),
		progress_button_text = Localize("loot_screen_claim_reward"),

		close_background = "quest_close",
		close_icon_bg = "achievement_refresh_off",
		close_icon = "achievement_refresh_white",
		close_icon_hover = "achievement_refresh_on",
		close_button_hotspot = {},

		arrow = "achievement_arrow",
		arrow_hover = "achievement_arrow_hover",
		
		icon = "quest_book_skull",
		icon_background = "quest_book_skull",
		icon_background_ribbon = "quest_book_ribbon",
		
		reward_icon_claimed = "achievement_banner",
		reward_icon = "icons_placeholder",
		reward_hover = "item_icon_hover",
		reward_background = "quest_right",
		reward_item = nil,

		progress_bar = "chest_upgrade_fill",
		expand_background = "achievement_paper_middle",
		expand_background_edge = "achievement_paper_bottom",
		expand_background_shadow = "edge_fade_small",
		frame = frame_settings.texture,
		progress_frame = progress_frame_settings.texture,
		progress_button_claim_glow = hover_frame_settings.texture,
		title_divider = "divider_01_bottom",
		background = "quests_background",

		side_detail = {
			uvs = { {1,0}, {0,1} },
			texture_id = side_detail_texture,
		},

		progress_button_background = {
			uvs = { { 0, 0 }, { math.min(progress_bar_size[1]/button_background_texture_settings.size[1], 1), math.min(progress_bar_size[2]/button_background_texture_settings.size[2], 1) } },
			texture_id = button_background_texture,
		},
		background_fade = "options_window_fade_01",
		hover_glow = "button_state_default",
		glass = "button_glass_02",

		checklist_1 = table.clone(checklist_content),
		checklist_2 = table.clone(checklist_content),
	}
	local style = {
		close_icon = {
			masked = true,
			size = { 25, 25 },
			offset = { (size[1] + 50) - 31, size[2] -25, 13 },
			color = {255,200,200,200},
		},
		close_icon_hover = {
			masked = true,
			size = { 25, 25 },
			offset = { (size[1] + 50) - 31, size[2] -25, 12 },
			color = {255,255,255,255},
		},
		close_icon_bg = {
			masked = true,
			size = { 25, 25 },
			offset = { (size[1] + 50) - 31, size[2] -25, 12 },
			color = Colors.get_color_table_with_alpha("white", 255),
		},
		close_background = {
			masked = true,
			horizontal_alignment = "right",
			vertical_alignment = "top",
			texture_size = { 42, 48 },
			offset = { 50, 10, 11 },
			color = {255, 255, 255, 255},
		},
		button_hotspot = {
			size = { size[1] + 100, size[2] },
			offset = { -50, 0, 0 },
		},
		checklist_1 = {
			list_member_offset = {0,0,0},
			size = expand_size,
			offset = {100,-size[2]/2,1},
			horizontal_alignment = "center",
			vertical_alignment = "center",

			start_index = 1,
			num_draws = 0,
			item_styles = table.clone(checklist_item_styles),
		},
		checklist_2 = {
			list_member_offset = {0,0,0},
			size = expand_size,
			offset = {500,-size[2]/2,1},
			horizontal_alignment = "center",
			vertical_alignment = "center",

			start_index = 1,
			num_draws = 0,
			item_styles = table.clone(checklist_item_styles),
		},
		expand_background = {
			horizontal_alignment = "center",
			vertical_alignment = "top",
			masked = true,
			color = {255,255,255,255},
			offset = {0,expand_height_offset,-1},
			texture_size = expand_size,
			texture_tiling_size = {800, 100},
		},
		expand_background_edge = {
			horizontal_alignment = "center",
			vertical_alignment = "bottom",
			masked = true,
			color = {255,255,255,255},
			offset = {0,0,-1},
			texture_size = {800, 100},
		},
		expand_background_shadow = {
			angle = math.pi,
			horizontal_alignment = "center",
			vertical_alignment = "bottom",
			masked = true,
			color = {255,255,255,255},
			offset = {0,-14,0},
			texture_size = {800, 20},
			pivot = { 400, 10 },
		},
		arrow = {
			angle = 0,
			horizontal_alignment = "center",
			vertical_alignment = "bottom",
			masked = true,
			color = {255,255,255,255},
			offset = {0,-22,1},
			texture_size = {59, 31},
			pivot = { 59/2, 31/2 },
		},
		progress_frame = {
			masked = true,
			
			area_size = progress_bar_size,
			horizontal_alignment = "center",
			vertical_alignment = "bottom",
			texture_size = progress_frame_settings.texture_size,
			texture_sizes = progress_frame_settings.texture_sizes,
			color = {255,255,255,255},
			offset = {0,progress_bar_height_offset,10},
		},
		progress_bar = {
			masked = true,
			default_size = progress_bar_size,
			texture_size = progress_bar_size,
			horizontal_alignment = "left",
			vertical_alignment = "bottom",
			color = {255,255,255,255},
			offset = { (size[1]/2) - (progress_bar_size[1]/2),progress_bar_height_offset,6},
		},
		progress_bar_bg = {
			default_size = progress_bar_size,
			texture_size = progress_bar_size,
			horizontal_alignment = "left",
			vertical_alignment = "bottom",
			color = {255,0,0,0},
			offset = { (size[1]/2) - (progress_bar_size[1]/2),progress_bar_height_offset,5},
		},
		progress_button_background = {
			masked = true,
			texture_size = {progress_bar_size[1], progress_bar_size[2]},
			horizontal_alignment = "center",
			vertical_alignment = "bottom",
			color = {255,255,255,255},
			offset = { 0,progress_bar_height_offset,6},
		},
		progress_button_background_fade = {
			masked = true,
			texture_size = {progress_bar_size[1] - 10, progress_bar_size[2] - 10},
			horizontal_alignment = "center",
			vertical_alignment = "bottom",
			color = {255,255,255,255},
			offset = { 0, progress_bar_height_offset + 5, 7 },
		},
		progress_button_glass_top = {
			masked = true,
			texture_size = { progress_bar_size[1] - 10, 11 },
			horizontal_alignment = "center",
			vertical_alignment = "bottom",

			color = {255,255,255,255},
			offset = { 0, (progress_bar_height_offset + progress_bar_size[2]) - 17, 8 },
		},
		progress_button_glass_bottom = {
			masked = true,
			texture_size = { progress_bar_size[1] - 10, 11 },
			horizontal_alignment = "center",
			vertical_alignment = "bottom",

			color = {100,255,255,255},
			offset = { 0, (progress_bar_height_offset - 3), 8 },
		},
		progress_button_hover_glow = {
			masked = true,
			texture_size = {progress_bar_size[1] - 10, progress_bar_size[2] - 10},
			horizontal_alignment = "center",
			vertical_alignment = "bottom",
			color = {255,255,255,255},
			offset = { 0, progress_bar_height_offset + 5, 9 },
		},
		progress_button_hotspot = {
			size = progress_bar_size,
			offset = { size[1]/2 - progress_bar_size[1]/2, progress_bar_height_offset, 1 },
		},
		progress_button_claim_glow = {
			horizontal_alignment = "center",
			vertical_alignment = "bottom",
			area_size = progress_bar_size,
			masked = true,
			texture_size = hover_frame_settings.texture_size,
			texture_sizes = hover_frame_settings.texture_sizes,
			color = {255,255,255,255},
			frame_margins = { -(hover_frame_width - 1), -(hover_frame_width - 1) },
			offset = {0,progress_bar_height_offset,14},
		},
		side_detail_left = {
			masked = true,
			horizontal_alignment = "center",
			vertical_alignment = "bottom",
			color = {255,255,255,255},
			offset = { -(progress_bar_size[1]/2 - side_detail_texture_size[1]/2) - 9, progress_bar_height_offset + (progress_bar_size[2]/2) - side_detail_texture_size[2]/2, 15 },
			texture_size = side_detail_texture_size,
		},
		side_detail_right = {
			masked = true,
			horizontal_alignment = "center",
			vertical_alignment = "bottom",
			color = {255,255,255,255},
			offset = { (progress_bar_size[1]/2 - side_detail_texture_size[1]/2) + 9, progress_bar_height_offset + (progress_bar_size[2]/2) - side_detail_texture_size[2]/2, 15 },
			texture_size = side_detail_texture_size,
		},
		hover_glow = {
			masked = true,
			color = {255,255,255,255},
			offset = {0,0,4},
		},
		frame = {
			masked = true,
			texture_size = frame_settings.texture_size,
			texture_sizes = frame_settings.texture_sizes,
			color = {255,255,255,255},
			offset = {0,0,8},
		},
		background = {
			horizontal_alignment = "center",
			vertical_alignment = "center",
			masked = true,
			color = {255,255,255,255},
			offset = {0,0,3},
			texture_size = size,
			texture_tiling_size = {50, 156},
		},
		background_fade = {
			horizontal_alignment = "center",
			vertical_alignment = "center",
			masked = true,
			color = {255,255,255,255},
			offset = {0,0,4},
			texture_size = size,
		},
		title_divider = {
			horizontal_alignment = "center",
			vertical_alignment = "top",
			masked = true,
			color = {255,255,255,255},
			offset = {0,-24,10},
			texture_size = { 264, 21 },
		},
		icon_background = {
			masked = true,
			texture_size = { 165, 163 },
			horizontal_alignment = "left",
			vertical_alignment = "center",
			color = {255,255,255,255},
			offset = {-50, 0, 10},
		},
		icon_background_ribbon = {
			masked = true,
			texture_size = { 154, 169 },
			horizontal_alignment = "left",
			vertical_alignment = "center",
			color = {255,255,255,255},
			offset = {110, 11, 9},
		},
		icon = {
			masked = true,
			texture_size = { 165, 163 },
			horizontal_alignment = "left",
			vertical_alignment = "center",
			color = {255,255,255,255},
			offset = {-50, 0, 11},
		},
		reward_background = {
			masked = true,
			texture_size = { 314, 178 },
			horizontal_alignment = "right",
			vertical_alignment = "center",
			color = {255,255,255,255},
			offset = {50, 8, 10},
		},
		reward_icon = {
			saturated = false,
			masked = true,
			size = texture_size,
			color = {255,255,255,255},
			offset = { (size[1] - 80) - 3, (size[2]/2 - 80/2) + 3, 11},
		},
		reward_hover = {
			masked = true,
			texture_size = { 128, 128 },
			horizontal_alignment = "right",
			vertical_alignment = "center",
			color = {255,255,255,255},
			offset = { 21, 3, 15},
		},
		reward_icon_claimed = {
			masked = true,
			texture_size = { 438, 54 },
			horizontal_alignment = "center",
			vertical_alignment = "bottom",
			color = Colors.get_color_table_with_alpha("white", 255),
			offset = {0, -13, 8},
		},
		progress_text = {
			font_size = 18,
			upper_case = false,
			font_type = masked and "hell_shark_masked" or "hell_shark",
			horizontal_alignment = "center",
			vertical_alignment = "center",
			text_color = Colors.get_color_table_with_alpha("font_default", 255),
			size = {progress_bar_size[1], progress_bar_size[2]},
			offset = { (size[1]/2) - (progress_bar_size[1]/2),progress_bar_height_offset,10},
		},
		progress_text_shadow = {
			font_size = 18,
			upper_case = false,
			font_type = masked and "hell_shark_masked" or "hell_shark",
			horizontal_alignment = "center",
			vertical_alignment = "center",
			text_color = Colors.get_color_table_with_alpha("black", 255),
			size = {progress_bar_size[1], progress_bar_size[2]},
			offset = { (size[1]/2) - (progress_bar_size[1]/2) + 2,progress_bar_height_offset - 2,9},
		},
		claimed_text = {
			font_size = 18,
			upper_case = true,
			font_type = masked and "hell_shark_masked" or "hell_shark",
			horizontal_alignment = "center",
			vertical_alignment = "bottom",
			text_color = Colors.get_color_table_with_alpha("font_default", 255),
			size = {progress_bar_size[1], progress_bar_size[2]},
			offset = { (size[1]/2) - (progress_bar_size[1]/2),4,10},
		},
		claimed_text_shadow = {
			font_size = 18,
			upper_case = true,
			font_type = masked and "hell_shark_masked" or "hell_shark",
			horizontal_alignment = "center",
			vertical_alignment = "bottom",
			text_color = Colors.get_color_table_with_alpha("black", 255),
			size = {progress_bar_size[1], progress_bar_size[2]},
			offset = { (size[1]/2) - (progress_bar_size[1]/2) + 2,2,9},
		},
		locked_text = {
			font_size = 18,
			upper_case = true,
			font_type = masked and "hell_shark_masked" or "hell_shark",
			horizontal_alignment = "center",
			vertical_alignment = "bottom",
			text_color = Colors.get_color_table_with_alpha("red", 255),
			size = {progress_bar_size[1], progress_bar_size[2]},
			offset = { (size[1]/2) - (progress_bar_size[1]/2),10,10},
		},
		locked_text_shadow = {
			font_size = 18,
			upper_case = true,
			font_type = masked and "hell_shark_masked" or "hell_shark",
			horizontal_alignment = "center",
			vertical_alignment = "bottom",
			text_color = Colors.get_color_table_with_alpha("black", 255),
			size = {progress_bar_size[1], progress_bar_size[2]},
			offset = { (size[1]/2) - (progress_bar_size[1]/2) + 2,8,9},
		},
		progress_button_text = {
			font_size = 18,
			upper_case = false,
			font_type = masked and "hell_shark_masked" or "hell_shark",
			horizontal_alignment = "center",
			vertical_alignment = "center",
			text_color = Colors.get_color_table_with_alpha("font_button_normal", 255),
			size = {progress_bar_size[1], progress_bar_size[2]},
			offset = { (size[1]/2) - (progress_bar_size[1]/2),progress_bar_height_offset,10},
		},
		progress_button_text_hover = {
			font_size = 18,
			upper_case = false,
			font_type = masked and "hell_shark_masked" or "hell_shark",
			horizontal_alignment = "center",
			vertical_alignment = "center",
			text_color = Colors.get_color_table_with_alpha("white", 255),
			size = {progress_bar_size[1], progress_bar_size[2]},
			offset = { (size[1]/2) - (progress_bar_size[1]/2),progress_bar_height_offset,10},
		},
		progress_button_text_shadow = {
			font_size = 18,
			upper_case = false,
			font_type = masked and "hell_shark_masked" or "hell_shark",
			horizontal_alignment = "center",
			vertical_alignment = "center",
			text_color = Colors.get_color_table_with_alpha("black", 255),
			size = {progress_bar_size[1], progress_bar_size[2]},
			offset = { (size[1]/2) - (progress_bar_size[1]/2) + 2,progress_bar_height_offset - 2,9},
		},
		description = {
			font_size = 18,
			upper_case = false,
			word_wrap = true,
			font_type = masked and "hell_shark_masked" or "hell_shark",
			horizontal_alignment = "center",
			vertical_alignment = "center",
			text_color = Colors.get_color_table_with_alpha("font_default", 255),
			size = { size[1] - 300, size[2] },
			offset = {150,5,9},
		},
		description_shadow = {
			font_size = 18,
			upper_case = false,
			word_wrap = true,
			font_type = masked and "hell_shark_masked" or "hell_shark",
			horizontal_alignment = "center",
			vertical_alignment = "center",
			text_color = Colors.get_color_table_with_alpha("black", 255),
			size = { size[1] - 300, size[2] },
			offset = {150 + 2,5-2,8},
		},
		title = {
			dynamic_font_size = true,
			font_size = 28,
			upper_case = true,
			font_type = masked and "hell_shark_header_masked" or "hell_shark_header",
			horizontal_alignment = "center",
			vertical_alignment = "top",
			text_color = Colors.get_color_table_with_alpha("font_title", 255),
			offset = {(size[1]/2 - 400/2),-7,9},
			size = { 400, size[2] },
		},
		title_shadow = {
			dynamic_font_size = true,
			font_size = 28,
			upper_case = true,
			font_type = masked and "hell_shark_header_masked" or "hell_shark_header",
			horizontal_alignment = "center",
			vertical_alignment = "top",
			text_color = Colors.get_color_table_with_alpha("black", 255),
			offset = {(size[1]/2 - 400/2)+2,-9,8},
			size = { 400, size[2] },
		},
	}

	UIWidgets.append_item_frame_pass("reward_frame", passes, content, style, texture_size, {-3, 3, 15}, masked, nil, {horizontal_alignment = "right",vertical_alignment = "center",}, nil, nil)

	widget.element.passes = passes
	widget.content = content
	widget.style = style
	widget.offset = {0,0,0}
	widget.scenegraph_id = scenegraph_id

	return  widget
end

return create_quest_entry
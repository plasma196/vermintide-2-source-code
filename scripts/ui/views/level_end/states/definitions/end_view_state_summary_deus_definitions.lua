local definitions = local_require("scripts/ui/views/level_end/states/definitions/end_view_state_summary_definitions")

definitions = table.clone(definitions)

local summary_total = definitions.scenegraph_definition.summary_entry_total_title
summary_total.position[2] = summary_total.position[2] + 60

definitions.scenegraph_definition.coins_retained = { parent = "background",	horizontal_alignment = "center", vertical_alignment = "center", size = { 820, 40 },	position = { 0, -240, 1 } }
definitions.scenegraph_definition.deus_progress_reset_text = { parent = "background",	horizontal_alignment = "center", vertical_alignment = "bottom", size = { 820, 40 },	position = { 0, 20, 2 } }

local coins_retained_title_text_style = {
	use_shadow = true,
	upper_case = true,
	word_wrap = true,
	font_size = 28,
	font_type = "hell_shark",
	vertical_alignment = "center",
	horizontal_alignment = "left",
	text_color = Colors.get_color_table_with_alpha("font_default", 255),
	offset = { 0, 0, 2 },
}

local coins_retained_title_description_style = {
	use_shadow = true,
	upper_case = true,
	word_wrap = true,
	font_size = 16,
	font_type = "hell_shark",
	vertical_alignment = "center",
	horizontal_alignment = "left",
	text_color = {255, 120, 120, 120},
	offset = { 0, -24, 2 },
}

local function create_coin_total_widget(scenegraph_id)
	
	return  {
		element = {
			passes = {
				{
					pass_type = "auto_layout",
					style_id = "coin_total_container",
					sub_passes = {
						{
							pass_type = "texture",
							texture_id = "deus_coin_icon_id",
							style_id = "deus_coin_icon",
						},
						{
							pass_type = "auto_layout",
							style_id = "coin_total_text_container",
							sub_passes = {
								{
									pass_type = "text",
									style_id = "coin_count_text",
									text_id = "coin_count_text",
								},
								{
									pass_type = "text",
									style_id = "coin_count_shadow",
									text_id = "coin_count_text",
								},
							}
						},
					}
				},
			},
		},
		content = {
			deus_coin_icon_id = "deus_icons_coin",
			coin_count_text = "999",
		},
		style = {
			coin_total_container = {
				layout_delta_x = 1,
				layout_delta_y = 0,
				vertical_alignment = "center",
				horizontal_alignment = "right",
				offset = {0, 0, 0},
				deus_coin_icon = {
					texture_size = {28, 28},
					color = {255,255,255,255},
					offset = {-5, -2, 10},
					vertical_alignment = "center",
					horizontal_alignment = "center",
					size = {32, 28},
				},

				coin_total_text_container = {
					layout_delta_x = 0,
					layout_delta_y = 0,
					vertical_alignment = "center",
					horizontal_alignment = "center",
					offset = {0, 0, 0},
					dynamic_size = true,
					coin_count_text = {
						localize = false,
						upper_case = false,
						font_size = 28,
						word_wrap = false,
						font_type = "hell_shark_header",
						vertical_alignment = "center",
						horizontal_alignment = "center",
						text_color 	= Colors.get_color_table_with_alpha("font_default", 255),
						offset = {0, 0, 1},
						dynamic_size = true,
					},
					coin_count_shadow = {
						localize = false,
						upper_case = false,
						font_size = 28,
						word_wrap = false,
						font_type = "hell_shark_header",
						vertical_alignment = "center",
						horizontal_alignment = "center",
						text_color 	= { 255, 0, 0, 0 },
						offset = { 2, 2, 0 },
						dynamic_size = true,
					},
				}
			}
		},
		scenegraph_id = scenegraph_id
	}
end

local deus_progress_reset_text_style = {
	upper_case = true,
	use_shadow = true,
	localize = false,
	font_size = 20,
	word_wrap = true,
	font_type = "hell_shark_header",
	vertical_alignment = "center",
	horizontal_alignment = "center",
	text_color 	= Colors.get_color_table_with_alpha("font_default", 255),
	offset = {0,0,10},
}

definitions.widgets.coins_retained_title_text = UIWidgets.create_simple_text(Localize("end_screen_deus_coins_retained"), "coins_retained", nil, nil, coins_retained_title_text_style)
definitions.widgets.coins_retained_description_text = UIWidgets.create_simple_text(Localize("end_screen_deus_coins_retained_description"), "coins_retained", nil, nil, coins_retained_title_description_style)
definitions.widgets.coins_retained_total_text = create_coin_total_widget("coins_retained")
definitions.widgets.deus_progress_reset_text = UIWidgets.create_simple_text(Localize("deus_progress_reset"), "deus_progress_reset_text", nil, nil, deus_progress_reset_text_style)

return definitions
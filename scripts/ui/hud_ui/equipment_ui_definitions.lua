local SIZE_X, SIZE_Y = 1920, 1080
local RETAINED_MODE_ENABLED = true

local slot_size = { 46, 46 }
local slot_icon_size = { 40, 40 }

local scenegraph_definition = {
	root_parent = {
		position = { 0, 0, UILayer.hud },
		size = { SIZE_X, SIZE_Y },
		scale = "hud_scale_fit",
	},
	screen = {
		scale = "fit",
		position = { 0, 0, UILayer.hud },
		size = { SIZE_X, SIZE_Y },
	},
	root = {
		parent = "root_parent",
		position = { 0, 0, 0 },
		size = { SIZE_X, SIZE_Y },
		horizontal_alignment = "center",
	},
	screen_bottom_pivot = {
		position = {0,0,1},
		size = {0, 0},
		parent = "root",
	},
	pivot = {
		parent = "root",
		position = { 0, 69, 4 },
		size = { 0, 0 },
		vertical_alignment = "bottom",
		horizontal_alignment = "center",
	},
	background_panel = {
		parent = "root",
		position = { 0, 0, 1 },
		size = { 624, 66 },
		vertical_alignment = "bottom",
		horizontal_alignment = "center",
	},
	background_panel_bg = {
		parent = "background_panel",
		position = { 0, 10, -5 },
		size = { 464, 29 },
		vertical_alignment = "bottom",
		horizontal_alignment = "center",
	},
	crosshair_pivot = {
		parent = "screen_bottom_pivot",
		position = { 0, 0, 1 },
		size = { 0, 0 },
		vertical_alignment = "center",
		horizontal_alignment = "center",
	},
	slot = {
		parent = "background_panel",
		position = { 149, 44 - 0, -8 },
		size = slot_size,
		vertical_alignment = "bottom",
		horizontal_alignment = "left",
	},
	ammo_background_parent = {
		parent = "root_parent",
		position = { -50, 100, 10 },
		size = { 383, 86 },
		vertical_alignment = "bottom",
		horizontal_alignment = "right",
	},
	ammo_background = {
		parent = "ammo_background_parent",
		position = { 0, 0, 0 },
		size = { 383, 86 },
		vertical_alignment = "bottom",
		horizontal_alignment = "left",
	},
	ammo_text_center = {
		parent = "ammo_background",
		position = { 0, 0, 5 },
		size = { 0, 20 },
		vertical_alignment = "bottom",
		horizontal_alignment = "center",
	},
	ammo_text_clip = {
		parent = "ammo_text_center",
		position = { -5, 0, 1 },
		size = { 20, 20 },
		vertical_alignment = "bottom",
		horizontal_alignment = "right",
	},
	ammo_text_remaining = {
		parent = "ammo_text_center",
		position = { 10, 0, 1 },
		size = { 20, 20 },
		vertical_alignment = "bottom",
		horizontal_alignment = "left",
	},
	overcharge_background = {
		parent = "ammo_background",
		position = { 15, 0, 1 },
		size = { 80, 26 },
		vertical_alignment = "center",
		horizontal_alignment = "center",
	},
	overcharge = {
		parent = "overcharge_background",
		position = { 0, 0, 1 },
		size = { 80, 26 },
		vertical_alignment = "center",
		horizontal_alignment = "left",
	},
	reload_ui = {
		parent = "screen",
		position = {0,-220,3},
		size = {0,0},
		vertical_alignment = "center",
		horizontal_alignment = "center",
	},
}

local function create_slot_widget(index, total_amount)
	local actual_index = index-1
	local spacing = 24
	local slot_width = slot_size[1]
	local total_slot_width = slot_width*total_amount
	local total_width = total_slot_width + (spacing*(total_amount-1))
	local frame_offset = { actual_index*(slot_width+spacing), 0, -30 }
	local bg_color = { 255, 36, 215, 231 }

	return {
		element = {
			passes = {
				{ pass_type = "texture",
					texture_id = "texture_icon",
					style_id = "texture_icon",
					retained_mode = RETAINED_MODE_ENABLED,
				},
				{ pass_type = "rotated_texture",
					texture_id = "secondary_texture_icon",
					style_id = "secondary_texture_icon",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content, style)
						return content.secondary_texture_icon
					end,
				},
				{ pass_type = "rotated_texture",
					texture_id = "secondary_texture_icon_glow",
					style_id = "secondary_texture_icon_glow",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content, style)
						return content.secondary_texture_icon
					end,
				},
				{ pass_type = "texture",
					texture_id = "secondary_texture_bg",
					style_id = "secondary_texture_bg",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content, style)
						return content.secondary_texture_icon
					end,
				},
				{ pass_type = "texture",
					texture_id = "texture_frame",
					style_id = "texture_frame",
					retained_mode = RETAINED_MODE_ENABLED,
				},
				{ pass_type = "texture",
					texture_id = "texture_background",
					style_id = "texture_background",
					retained_mode = RETAINED_MODE_ENABLED,
				},
				{ pass_type = "texture",
					texture_id = "texture_selected",
					style_id = "texture_selected",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content, style)
						return content.selected
					end,
				},
				{ pass_type = "rotated_texture",
					texture_id = "texture_highlight",
					style_id = "texture_highlight",
					retained_mode = RETAINED_MODE_ENABLED,
				},
				{ pass_type = "text",
					text_id = "input_text",
					style_id = "input_text",
					retained_mode = RETAINED_MODE_ENABLED,
				},
				{ pass_type = "text",
					text_id = "input_text",
					style_id = "input_text_shadow",
					retained_mode = RETAINED_MODE_ENABLED,
				},
				{ pass_type = "text",
					text_id = "use_count_text",
					style_id = "use_count_text",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content, style)
						return content.has_additional_slots
					end,
				},
				{ pass_type = "text",
					text_id = "use_count_text",
					style_id = "use_count_text_shadow",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content, style)
						return content.has_additional_slots
					end,
				},
				{ pass_type = "text",
					text_id = "can_swap_text",
					style_id = "can_swap_text",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content, style)
						return content.can_swap
					end,
				},
				{ pass_type = "text",
					text_id = "can_swap_text",
					style_id = "can_swap_text_shadow",
					retained_mode = RETAINED_MODE_ENABLED,
					content_check_function = function(content, style)
						return content.can_swap
					end,
				},
			},
		},
		content = {
			input_text = "-",
			use_count_text = "",
			use_count = 0,
			has_additional_slots = false,
			can_swap = false,
			can_swap_text = "+",
			hud_index = index,
			texture_selected = "hud_inventory_slot_selection",
			texture_highlight = "hud_inventory_slot_small_pickup",
			texture_icon = "journal_icon_02",
			secondary_texture_icon = nil,
			secondary_texture_icon_glow = nil,
			texture_frame = "hud_inventory_slot",
			texture_background = "hud_inventory_slot_bg_01",
			secondary_texture_bg = "hud_inventory_slot_circle",
			is_expired = false,
			selected = false,
			visible = false,
		},
		style = {
			input_text = {
				localize = false,
				font_size = 18,
				word_wrap = false,
				font_type = "hell_shark",
				vertical_alignment = "top",
				horizontal_alignment = "center",
				text_color = Colors.get_color_table_with_alpha("white", 255),
				offset = { -2, 24, 12 },
			},
			input_text_shadow = {
				localize = false,
				font_size = 18,
				word_wrap = false,
				font_type = "hell_shark",
				vertical_alignment = "top",
				horizontal_alignment = "center",
				text_color = Colors.get_color_table_with_alpha("black", 255),
				offset = { 0, 24-2, 11 },
			},
			use_count_text = {
				localize = false,
				font_size = 18,
				word_wrap = false,
				font_type = "hell_shark",
				vertical_alignment = "bottom",
				horizontal_alignment = "right",
				text_color = Colors.get_color_table_with_alpha("white", 255),
				offset = { -4, 0, 12 },
			},
			use_count_text_shadow = {
				localize = false,
				font_size = 18,
				word_wrap = false,
				font_type = "hell_shark",
				vertical_alignment = "bottom",
				horizontal_alignment = "right",
				text_color = Colors.get_color_table_with_alpha("black", 255),
				offset = { -2, -2, 11 },
			},
			can_swap_text = {
				localize = false,
				font_size = 18,
				word_wrap = false,
				font_type = "hell_shark",
				vertical_alignment = "top",
				horizontal_alignment = "left",
				text_color = Colors.get_color_table_with_alpha("white", 255),
				offset = { 5-4, 0, 12 },
			},
			can_swap_text_shadow = {
				localize = false,
				font_size = 18,
				word_wrap = false,
				font_type = "hell_shark",
				vertical_alignment = "top",
				horizontal_alignment = "left",
				text_color = Colors.get_color_table_with_alpha("black", 255),
				offset = { 5-2, -2, 11 },
			},
			texture_icon = {
				vertical_alignment = "center",
				horizontal_alignment = "center",
				texture_size = slot_icon_size,
				color = { 0, 255, 255, 255 },
				offset = { 0, 0, 5 },
			},
			secondary_texture_icon = {
				vertical_alignment = "top",
				horizontal_alignment = "right",
				texture_size = { slot_icon_size[1] * 0.75, slot_icon_size[2] * 0.75 },
				color = { 255, 0, 0, 0 },
				offset = { 10, 10, 5 + 200 },
				angle = math.degrees_to_radians(-45),
				pivot = {slot_icon_size[1] * 0.75 * 0.5, slot_icon_size[2] * 0.75 * 0.5},
			},
			secondary_texture_icon_glow = {
				vertical_alignment = "top",
				horizontal_alignment = "right",
				texture_size = { slot_icon_size[1] * 0.75, slot_icon_size[2] * 0.75 },
				color = { 255, 0, 0, 0 },
				offset = { 10, 10, 4 + 200 },
				angle = math.degrees_to_radians(-45),
				pivot = {slot_icon_size[1] * 0.75 * 0.5, slot_icon_size[2] * 0.75 * 0.5},
			},
			secondary_texture_bg = {
				vertical_alignment = "top",
				horizontal_alignment = "right",
				texture_size = { 30, 30},
				color = { 255, 255,255,255 },
				offset = { 10, 10, 4 + 198 },
			},
			texture_frame = {
				size = { slot_size[1], slot_size[2] },
				color = { 255, 255, 255, 255 },
				offset = { 0, 0, 3 },
			},
			texture_highlight = {
				angle = math.pi,
				pivot = { 36/2, 46/2 },
				vertical_alignment = "bottom",
				horizontal_alignment = "center",
				texture_size = { 36, 46 },
				color = { 0, 255, 255, 255 },
				offset = { 0, 0, 4 },
			},
			texture_selected = {
				offset = { 0, 4, 4 },
				texture_size = { 38, 22 },
				vertical_alignment = "bottom",
				horizontal_alignment = "center",
				color = { 0, 255, 255, 255 },
			},
			texture_background = {
				vertical_alignment = "center",
				horizontal_alignment = "center",
				texture_size = slot_icon_size,
				color = { 255, 255, 255, 255 },
				offset = { 0, 0, 0 },
			},
		},
		offset = frame_offset,
		scenegraph_id = "slot",
	}
end

local ammo_text_clip_style = {
	localize = false,
	font_size = 72,
	word_wrap = false,
	use_shadow = true,
	font_type = "hell_shark_header",
	vertical_alignment = "bottom",
	horizontal_alignment = "right",
	text_color = Colors.get_color_table_with_alpha("white", 255),
	default_text_color = Colors.get_color_table_with_alpha("white", 255),
	offset = {-5,-8,2},
}
local ammo_text_remaining_style = {
	localize = false,
	font_size = 40,
	word_wrap = false,
	use_shadow = true,
	font_type = "hell_shark_header",
	vertical_alignment = "bottom",
	horizontal_alignment = "left",
	text_color = Colors.get_color_table_with_alpha("white", 255),
	default_text_color = Colors.get_color_table_with_alpha("white", 255),
	offset = {3,0,2},
}
local ammo_text_center_style = {
	localize = false,
	font_size = 40,
	word_wrap = false,
	use_shadow = true,
	font_type = "hell_shark_header",
	vertical_alignment = "bottom",
	horizontal_alignment = "center",
	text_color = Colors.get_color_table_with_alpha("white", 255),
	default_text_color = Colors.get_color_table_with_alpha("white", 255),
	offset = {0,0,2},
}

local reload_tip_text_style = {
	localize = false,
	font_size = 30,
	word_wrap = false,
	font_type = "hell_shark_header",
	vertical_alignment = "center",
	horizontal_alignment = "center",
	text_color = Colors.get_color_table_with_alpha("white", 0),
	default_text_color = Colors.get_color_table_with_alpha("white", 0),
	offset = {0,0,2},
}

local extra_storage_x = (5 - 1) * (slot_size[1] + 24)


function create_inventory_panel(default_texture, scenegraph_id)
	local texture_size = scenegraph_definition[scenegraph_id].size
	local offset = {0,0,1}
	local masked = nil
	local retained = RETAINED_MODE_ENABLED

	return {
		element = {
			passes = {
				{	pass_type = "texture",
					style_id = "texture_id",
					texture_id = "texture_id",
					retained_mode = retained,
				},
			},
		},
		content = {
			texture_id = default_texture,
		},
		style = {
			texture_id = {
				color = {255,255,255,255},
				offset = {0,0,0},
				masked = masked,
				texture_size = texture_size,
			},
		},
		offset = offset,
		scenegraph_id = scenegraph_id
	}
end


local widget_definitions = {
	background_panel = create_inventory_panel("hud_inventory_panel" ,"background_panel"),
	background_panel_bg = UIWidgets.create_simple_texture("hud_inventory_panel_bg", "background_panel_bg", nil, RETAINED_MODE_ENABLED),
	extra_storage_bg = {
		scenegraph_id = "slot",
		offset = { extra_storage_x, 22, -31 },
		element = {
			passes = {
				{	pass_type = "rotated_texture",
					texture_id = "texture",
					style_id = "texture",
					retained_mode = RETAINED_MODE_ENABLED,
				},
			},
		},
		content = {
			texture = "loot_objective_bg",
		},
		style = {
			texture = {
				pivot = { 383*0.5, 63*0.5 },
				angle = math.pi/2,
				vertical_alignment = "center",
				horizontal_alignment = "center",
				texture_size = { 383, 63 },
				color = { 0, 255, 255, 255 },
			}
		}
	},
}

local ammo_widget_definitions = {
	
	ammo_text_clip = UIWidgets.create_simple_text("-", "ammo_text_clip", nil, nil, ammo_text_clip_style, nil, RETAINED_MODE_ENABLED),
	ammo_text_remaining = UIWidgets.create_simple_text("-", "ammo_text_remaining", nil, nil, ammo_text_remaining_style, nil, RETAINED_MODE_ENABLED),
	ammo_text_center = UIWidgets.create_simple_text("/", "ammo_text_center", nil, nil, ammo_text_center_style, nil, RETAINED_MODE_ENABLED),

	ammo_background = UIWidgets.create_simple_texture("loot_objective_bg", "ammo_background", nil, RETAINED_MODE_ENABLED, {200,255,255,255}),
	overcharge_background = UIWidgets.create_simple_texture("hud_inventory_charge_icon", "overcharge_background", nil, RETAINED_MODE_ENABLED),
	overcharge = UIWidgets.create_simple_uv_texture("hud_inventory_charge_icon", { {0,0}, {1,1} }, "overcharge", nil, RETAINED_MODE_ENABLED),
	reload_tip_text = UIWidgets.create_simple_text("","reload_ui", nil, Colors.get_color_table_with_alpha("white", 0), reload_tip_text_style, nil, false, true)
}

local slots = InventorySettings.slots
local slot_widget_definitions = {}

local career_skill_weapon_widget_definition = {
	offset = { 0, 0, 1 },
	scenegraph_id = "background_panel",
	element = {
		passes = {
			{ pass_type = "texture",
				texture_id = "texture_icon",
				style_id = "texture_icon",
				retained_mode = RETAINED_MODE_ENABLED,
			},
			{ pass_type = "texture",
				texture_id = "texture_selected",
				style_id = "texture_selected",
				retained_mode = RETAINED_MODE_ENABLED,
			},
			{ pass_type = "text",
				text_id = "input_text",
				style_id = "input_text",
				retained_mode = RETAINED_MODE_ENABLED,
				content_check_function = function(content)
					return content.can_reload
				end,
			},
			{ pass_type = "text",
				text_id = "input_text",
				style_id = "input_text_shadow",
				retained_mode = RETAINED_MODE_ENABLED,
				content_check_function = function(content)
					return content.can_reload
				end,
			},
			{ pass_type = "texture",
				texture_id = "reload_icon",
				style_id = "reload_icon",
				retained_mode = RETAINED_MODE_ENABLED,
				content_check_function = function(content)
					return content.can_reload or content.is_exhausted
				end,
			},
		},
	},
	content = {
		input_text = "-",
		hud_index = InventorySettings.slots_by_name.slot_career_skill_weapon.hud_index,
		texture_selected = "hud_ability_cog_selected",
		texture_icon = "hud_ability_cog_icon",
		reload_icon = "hud_ability_cog_reload",
		selected = false,
		visible = false,
		can_reload = false, 
	},
	style = {
		input_text = {
			localize = false,
			font_size = 18,
			word_wrap = false,
			font_type = "hell_shark",
			vertical_alignment = "top",
			horizontal_alignment = "center",
			text_color = Colors.get_color_table_with_alpha("white", 255),
			offset = { 630*0.5 - 37 - 29*0.5, 25, 12 },
		},
		input_text_shadow = {
			localize = false,
			font_size = 18,
			word_wrap = false,
			font_type = "hell_shark",
			vertical_alignment = "top",
			horizontal_alignment = "center",
			text_color = Colors.get_color_table_with_alpha("black", 255),
			offset = { 630*0.5 - 37 - 29*0.5, 25, 11 },
		},
		texture_icon = {
			offset = { 18 + 0.5*(53-33), 9 + 0.5*(53-32), 3 },
			texture_size = { 33, 32 },
			vertical_alignment = "bottom",
			horizontal_alignment = "left",
			color = { 0, 255, 255, 255 },
		},
		texture_selected = {
			offset = { 18, 9, 2 },
			texture_size = { 53, 53 },
			vertical_alignment = "bottom",
			horizontal_alignment = "left",
			color = { 0, 255, 255, 255 },
		},
		reload_icon = {
			offset = { -31, 21, 0 },
			texture_size = { 29, 29 },
			vertical_alignment = "bottom",
			horizontal_alignment = "right",
			color = { 255, 255, 255, 255 },
		},
	},
}

for i = 1, #slots do
	local slot = slots[i]
	local hud_index = slot.hud_index
	if hud_index then
		local widget_def
		if slot.name == "slot_career_skill_weapon" then
			widget_def = career_skill_weapon_widget_definition
		else
			widget_def = create_slot_widget(hud_index, 6)
		end
		slot_widget_definitions[#slot_widget_definitions+1] = widget_def
	end
end

local extra_storage_icons = 2
local extra_storage_icon_definitions = {}
for i=1, extra_storage_icons do
	extra_storage_icon_definitions[i] = {
		scenegraph_id = "slot",
		offset = { extra_storage_x, 30 + (i)*(slot_icon_size[2]+4), 5 },
		element = {
			passes = {
				{ pass_type = "texture",
					texture_id = "texture_icon",
					style_id = "texture_icon",
				},
				{ pass_type = "texture",
					texture_id = "texture_glow",
					style_id = "texture_glow",
				},
			},
		},
		content = {
			texture_icon = "hud_icon_bomb_01",
			texture_glow = "hud_icon_bomb_01_glow",
			t_until_fade = 0,
			visible = true,
		},
		style = {
			texture_icon = {
				offset = { 0, 0, 6 },
				vertical_alignment = "center",
				horizontal_alignment = "center",
				texture_size = slot_icon_size,
				color = { 0, 255, 255, 255 },
			},
			texture_glow = {
				offset = { 0, 0, 5 },
				texture_size = { 55, 55 },
				vertical_alignment = "center",
				horizontal_alignment = "center",
				color = { 0, 255, 255, 255 },
			},
		},
	}
end

animations_definitions = {
	show_reload_tip = 
	{
		{
			name = "fade_in",
			start_progress = 0.0,
			end_progress = 0.3,
			init = function(ui_scenegraph, scenegraph_definition, widget, params)
				widget.content.visible = true
			end,
			update = function(ui_scenegraph, scenegraph_definition, widget, progress, params)
				local anim_progress = (math.easeOutCubic(progress))
				local alpha = 255*anim_progress
				widget.style.text.text_color[1] = alpha
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widget, params)
			end,
		},
		{
			name = "fade_out",
			start_progress =2.3,
			end_progress =2.6,
			init = function(ui_scenegraph, scenegraph_definition, widget, params)
			end,
			update = function(ui_scenegraph, scenegraph_definition, widget, progress, params)
				local anim_progress = (math.easeOutCubic(progress))
				local alpha = 255 * (1 - anim_progress)
				widget.style.text.text_color[1] = alpha
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widget, params)
				widget.content.visible = false
			end,
		},
	}
}

return {
	slot_size = slot_size,
	NUM_SLOTS = #slot_widget_definitions,
	scenegraph_definition = scenegraph_definition,
	widget_definitions = widget_definitions,
	ammo_widget_definitions = ammo_widget_definitions,
	slot_widget_definitions = slot_widget_definitions,
	extra_storage_icon_definitions = extra_storage_icon_definitions,
	animations_definitions = animations_definitions,
}

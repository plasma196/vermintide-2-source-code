local MAX_SIZE = 228
local GAP = 2
local HIT_GAP = 3
local PI = math.pi
local scenegraph_definition = {
	screen = {
		position = {0,0,UILayer.crosshair},
		size = {1920, 1080},
		scale = "fit",
	},
	pivot = {
		position = {0,0,1},
		size = {0, 0},
		parent = "screen",
	},

	crosshair_root = {
		parent = "pivot",
		position = {0,0,1},
		size = { MAX_SIZE, MAX_SIZE },
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},

	crosshair_dot = {
		parent = "crosshair_root",
		position = { 0, 0, 1 },
		size = { 4, 4 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},

	crosshair_line = {
		parent = "crosshair_root",
		position = { 0, 0, 1 },
		size = { 10, 4 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},
	crosshair_arrow = {
		parent = "crosshair_root",
		position = { 0, 0, 1 },
		size = { 12, 11 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},
	crosshair_shotgun = {
		parent = "crosshair_root",
		position = { 0, 0, 1 },
		size = { 8, 25 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},
	crosshair_projectile = {
		parent = "crosshair_root",
		position = { 0, -24, 3 },
		size = { 14, 28 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},

	critical_hit_indication = {
		parent = "crosshair_root",
		position = { 0, 0, 1 },
		size = { 75, 75 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},
	
	crosshair_circle = {
		parent = "crosshair_root",
		position = { 0, 0, 1 },
		size = { 126, 126 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},

	crosshair_hit = {
		parent = "crosshair_root",
		position = { 0, 0, 1 },
		size = { 10, 4 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},
	crosshair_hit_2 = {
		parent = "crosshair_root",
		position = { -(4+HIT_GAP), 0, 1 },
		size = { 8, 8 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},
	crosshair_hit_3 = {
		parent = "crosshair_root",
		position = { 0, -(4+HIT_GAP), 1 },
		size = { 8, 8 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},
	crosshair_hit_4 = {
		parent = "crosshair_root",
		position = { 0, (4+HIT_GAP), 1 },
		size = { 8, 8 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},

	crosshair_hit_armored = {
		parent = "crosshair_root",
		size = { 0, 0},
		position = { 0, -30, 1 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},

	kill_confirm = {
		parent = "crosshair_root",
		position = { 0, 0, 1 },
		size = { 75, 75 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},
}

local widget_definitions = {
	crosshair_dot = {
		element = UIElements.SimpleTexture,
		content = {
			texture_id = "crosshair_01_center",
		},
		style = {
			offset = { 0, 0, 0 },
		},
		offset = {0,0,0},
		scenegraph_id = "crosshair_dot",
	},
	crosshair_projectile = {
		element = UIElements.SimpleTexture,
		content = {
			texture_id = "crosshair_05",
		},
		style = {
			offset = { 0, 0, 0 },
		},
		offset = {0,0,0},
		scenegraph_id = "crosshair_projectile",
	},
	crosshair_arrow = {
		element = UIElements.SimpleRotatedTexture,
		content = {
			texture_id = "crosshair_06",
		},
		style = {
			pivot = { scenegraph_definition.crosshair_arrow.size[1]/2, scenegraph_definition.crosshair_arrow.size[2]/2 },
			angle = 0,
			offset = { 0, 0, 0 },
		},
		offset = {0,0,0},
		scenegraph_id = "crosshair_arrow",
	},
	crosshair_line = {
		element = UIElements.SimpleRotatedTexture,
		content = {
			texture_id = "crosshair_01_horizontal",
		},
		style = {
			pivot = { scenegraph_definition.crosshair_line.size[1]/2, scenegraph_definition.crosshair_line.size[2]/2 },
			angle = 0,
			offset = { 0, 0, 0 },
		},
		offset = {0,0,0},
		scenegraph_id = "crosshair_line",
	},
	crosshair_shotgun = {
		element = UIElements.SimpleRotatedTexture,
		content = {
			texture_id = "crosshair_04",
		},
		style = {
			pivot = { scenegraph_definition.crosshair_shotgun.size[1]/2, scenegraph_definition.crosshair_shotgun.size[2]/2 },
			angle = 0,
			offset = { 0, 0, 0 },
		},
		offset = {0,0,0},
		scenegraph_id = "crosshair_shotgun",
	},
	critical_hit_indication = {
		element = UIElements.SimpleTexture,
		content = {
			texture_id = "crosshair_03",
		},
		style = {
			offset = { 0, 0, 0 },
		},
		offset = {0,0,0},
		scenegraph_id = "critical_hit_indication",
	},
	crosshair_hit_1 = {
		element = UIElements.RotatedTexture,
		content = {
			texture_id = "crosshair_01_horizontal",
		},
		style = {
			rotating_texture = {
				angle = 0,
				pivot = { 10/2, 4/2 },
				offset = { 6, 0, 0 },
				color = { 0, 255, 255, 255 },
				size = { 10, 4 },
			},
		},
		offset = {0,0,0},
		scenegraph_id = "crosshair_hit",
	},
	crosshair_hit_2 = {
		element = UIElements.RotatedTexture,
		content = {
			texture_id = "crosshair_01_horizontal",
		},
		style = {
			rotating_texture = {
				angle = 0,
				pivot = { 10/2, 4/2 },
				offset = { -6, 0, 0 },
				color = { 0, 255, 255, 255 },
				size = { 10, 4 },
			},
		},
		offset = {0,0,0},
		scenegraph_id = "crosshair_hit",
	},
	crosshair_hit_3 = {
		element = UIElements.RotatedTexture,
		content = {
			texture_id = "crosshair_01_horizontal",
		},
		style = {
			rotating_texture = {
				angle = 0.5*PI,
				pivot = { 10/2, 4/2 },
				offset = { 0, -6, 0 },
				color = { 0, 255, 255, 255 },
				size = { 10, 4 },
			},
		},
		offset = {0,0,0},
		scenegraph_id = "crosshair_hit",
	},
	crosshair_hit_4 = {
		element = UIElements.RotatedTexture,
		content = {
			texture_id = "crosshair_01_horizontal",
		},
		style = {
			rotating_texture = {
				angle = 0.5*PI,
				pivot = { 10/2, 4/2 },
				offset = { 0, 6, 0 },
				color = { 0, 255, 255, 255 },
				size = { 10, 4 },
			},
		},
		offset = {0,0,0},
		scenegraph_id = "crosshair_hit",
	},
	crosshair_hit_armored_no_damage = {
		element = {
			passes = {
				{	pass_type = "texture",
					texture_id = "texture_id",
				},
			}
		},
		content = {
			texture_id = "enemy_defense_indication_icon",
		},
		style = {
			color = { 0, 255, 255, 255 },
			texture_size = { 55, 50 },
			horizontal_alignment = "center",
			vertical_alignment = "center",
		},
		offset = {0,0,0},
		scenegraph_id = "crosshair_hit_armored",
	},
	crosshair_hit_armored_damage = {
		element = {
			passes = {
				{	pass_type = "texture",
					texture_id = "texture_id",
				},
			}
		},
		content = {
			texture_id = "enemy_defense_indication_icon_partial",
		},
		style = {
			color = { 0, 255, 255, 255 },
			texture_size = { 42, 46 },
			horizontal_alignment = "center",
			vertical_alignment = "center",
		},
		offset = {0,0,0},
		scenegraph_id = "crosshair_hit_armored",
	},
	crosshair_hit_armored_break = {
		element = {
			passes = {
				{	pass_type = "texture",
					texture_id = "texture_id",
				},
			}
		},
		content = {
			texture_id = "enemy_defense_indication_icon_broken",
		},
		style = {
			color = { 0, 255, 255, 255 },
			texture_size = { 75, 52 },
			horizontal_alignment = "center",
			vertical_alignment = "center",
		},
		offset = {0,0,0},
		scenegraph_id = "crosshair_hit_armored",
	},
	crosshair_hit_armored_open = {
		element = {
			passes = {
				{	pass_type = "texture",
					texture_id = "texture_id",
				},
			}
		},
		content = {
			texture_id = "enemy_defense_indication_icon_open",
		},
		style = {
			color = { 0, 255, 255, 255 },
			texture_size = { 42, 46 },
			horizontal_alignment = "center",
			vertical_alignment = "center",
		},
		offset = {0,0,0},
		scenegraph_id = "crosshair_hit_armored",
	},
	crosshair_circle = {
		element = UIElements.SimpleTexture,
		content = {
			texture_id = "crosshair_02",
		},
		style = {
			offset = { 0, 0, 0 },
		},
		offset = {0,0,0},
		scenegraph_id = "crosshair_circle",
	},

	crosshair_wh_priest = {
		element = {
			passes =  {
				{	
					pass_type = "rotated_texture",
					texture_id = "crosshair_component",
					style_id = "crosshair_component_1",
				},
				{	
					pass_type = "rotated_texture",
					texture_id = "crosshair_component",
					style_id = "crosshair_component_2",
				},
				{	
					pass_type = "rotated_texture",
					texture_id = "crosshair_component",
					style_id = "crosshair_component_3",
				},
				{	
					pass_type = "rotated_texture",
					texture_id = "crosshair_component",
					style_id = "crosshair_component_4",
				},
				{	
					pass_type = "texture",
					texture_id = "career_portrait",
					style_id = "career_portrait",
				},
				{	pass_type = "text",
					text_id = "text_id",
					style_id = "text",
				},
			},
		},
		content = {
			state = "wh_priest_self",
			crosshair_component = "crosshair_01_horizontal",
			career_portrait = "small_unit_frame_portrait_default",
			text_id = "-",
		},
		style = {
			crosshair_component_1 = {
				angle = PI/6,
				pivot = { 10/2, 4/2 },
				offset = {-87, 50, 0 },
				color = { 255, 255, 255, 255 },
				size = { 10, 4 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
			},
			crosshair_component_2 = {
				angle = 11*PI/6,
				pivot = { 10/2, 4/2 },
				offset = { -87, -50, 0 },
				color = { 255, 255, 255, 255 },
				size = { 10, 4 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
			},
			crosshair_component_3 = {
				angle = 7*PI/6,
				pivot = { 10/2, 4/2 },
				offset = { 87, -50, 0 },
				color = { 255, 255, 255, 255 },
				size = { 10, 4 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
			},
			crosshair_component_4 = {
				angle = 5*PI/6,
				pivot = { 10/2, 4/2 },
				offset = { 87, 50, 0 },
				color = { 255, 255, 255, 255 },
				size = { 10, 4 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
			},
			career_portrait ={
				texture_size = { 42, 54 },
				color = {0,255,255,255},
				offset = { 70, 0 , 0  },
				horizontal_alignment = "center",
				vertical_alignment = "center",
			},
			text = {
				use_shadow = true,
				font_size = 22,
				word_wrap = false,
				font_type = "hell_shark",
				vertical_alignment = "center",
				horizontal_alignment = "center",
				text_color = Colors.get_color_table_with_alpha("white", 0),
				size = { 50, 50 },
				offset = { 90, -40 , 3 },
			}
		},
		offset = {0,0,0},
		scenegraph_id = "crosshair_dot",
	},
	kill_confirm = {
		element = UIElements.SimpleTexture,
		content = {
			texture_id = "crosshair_02",
		},
		style = {
			color = { 0, 255, 255, 255 },
			offset = { 0, 0, 0 },
		},
		scenegraph_id = "kill_confirm",
	},
}

local hit_marker_configurations = {
	normal = {
		color = Colors.color_definitions.hit_marker_normal,
		size = {8, 8},
	},
	critical = {
		color = Colors.color_definitions.hit_marker_critical,
		size = {12, 12},
	},
	armored = {
		color = Colors.color_definitions.hit_marker_armored,
		size = {8, 8},
	},
	friendly = {
		color = Colors.color_definitions.hit_marker_friendly,
		size = {8, 8},
	},
}

local animations_definitions = {
	ally_to_self = {
		{
			name = "ally_to_self",
			start_progress = 0.0,
			end_progress = 0.3,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local style = widgets.style
				local anim_progress = math.easeOutCubic(progress)
				local move_progres = 100 * math.easeOutCubic(progress)
				for _, component in pairs(style) do
					if not component.angle then
						goto continue
					else
						local angle = component.angle
						local offset_x = -move_progres * math.cos(angle)
						local offset_y = move_progres * math.sin(angle)
						component.offset[1] = offset_x
						component.offset[2] = offset_y
					end
					::continue::
				end
				style.career_portrait.color[1] = 255 *(1-anim_progress)
				style.text.text_color[1] = 255 *(1-anim_progress)
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)
			end,
		}
	},
	self_to_ally = {
		{
			name = "self_to_ally",
			start_progress = 0.0,
			end_progress = 0.3,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local style = widgets.style
				local anim_progress = math.easeOutCubic(progress)
				local move_progres =10 + (90 *(1- math.easeOutCubic(progress)))
				for _, component in pairs(style) do
					if not component.angle then
						goto continue
					else
						local angle = component.angle
						local offset_x = -move_progres * math.cos(angle)
						local offset_y = move_progres * math.sin(angle)
						component.offset[1] = offset_x
						component.offset[2] = offset_y
					end
					::continue::
				end
				style.career_portrait.color[1] = 255 * anim_progress
				style.text.text_color[1] = 255 * anim_progress
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)
			end,
		}	
	},
}

return {
	scenegraph_definition = scenegraph_definition,
	animations_definitions = animations_definitions,
	widget_definitions = widget_definitions,
	hit_marker_configurations = hit_marker_configurations,
	max_spread_pitch = MAX_SIZE,
	max_spread_yaw = MAX_SIZE,
	MAX_SIZE = MAX_SIZE,
}
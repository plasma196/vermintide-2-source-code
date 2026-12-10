local console_menu_scenegraphs = UISettings.console_menu_scenegraphs

local scenegraph_definition = {
	screen = 		{ scale = "fit",																				size = { 1920, 1080 },	position = { 0, 0, UILayer.interaction } },
	pivot = 		{ parent = "screen", 		horizontal_alignment = "center", 	vertical_alignment = "center", 	size = {0,0}, 			position = { 0,0,0} },
	background = 	{ parent = "pivot",			horizontal_alignment = "left",		vertical_alignment = "bottom",	size = { 400, 218 },	position = { 50, 40 - 218, -1 }},
	item_tooltip =	{ parent = "pivot",			horizontal_alignment = "left",		vertical_alignment = "top",		size = { 400, 0 },		position = { 50, -180, 10 } },
	chest_content = { parent = "background", 	horizontal_alignment = "left", 		vertical_alignment = "top", 	size = {400, 100}, 		position = { 0, -80, 10} }
}

local tooltip_passes = {
	"equipped_item_title",
	"item_titles",
	"skin_applied",
	"fatigue",
	"item_power_level",
	"properties",
	"traits",
	"keywords",
}

local animation_definitions = { 
	on_enter = {
		{
			name = "fade_in",
			start_progress = 0.0,
			end_progress = 0.1,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
				params.render_settings.alpha_multiplier = 0
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_progress = math.easeInCubic(progress)				
				params.render_settings.alpha_multiplier = anim_progress
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)
			end,
		},
	},
	chest_unlock_failed = {
		{
			name = "bounce",
			start_progress = 0.0,
			end_progress = 0.5,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
				params.bounce_value = 1
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_progress = math.easeInCubic(progress)
				local time = Managers.time:time("main")				
				ui_scenegraph.pivot.local_position[1] = math.sin(time * 50) * 10 * (params.bounce_value - progress)
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)
			end,	
		}
	}
}

local function create_chest_content_widget()
	return  {
		element = {
			passes = {
				{	pass_type = "texture",
					style_id = "coin_icon",
					texture_id = "texture_id",
					content_check_function = function(content)
						return content.show_coin_icon
					end,
				},
				{	pass_type = "text",
					text_id = "cost_text",
					style_id = "cost_text",
					content_check_function = function(content)
						return content.cost_text
					end,
				},
				{	pass_type = "text",
					text_id = "rarity_text",
					style_id = "rarity",
					content_check_function = function(content)
						return content.rarity_text
					end
				},
				{	pass_type = "text",
					text_id = "reward_info_text",
					style_id = "reward_info",
					content_check_function = function(content)
						return content.reward_info_text
					end
				},
				{	pass_type = "text",
					text_id = "disabled_text",
					style_id = "disabled_text",
					content_check_function = function(content)
						return content.disabled_text
					end
				},
			},
		},
		content = {
			texture_id = "deus_icons_coin",
			show_coin_icon = true,
			cost_text = nil,
			rarity_text = nil,
			reward_info_text = nil,
			disabled_text = nil,
		},
		style = {
			coin_icon = {
				color = {255,255,255,255},
				vertical_alignment = "top",
				horizontal_alignment = "left",
				texture_size = {30,30},
				offset = {25,0,0},
			},
			cost_text = {
				localize = false,
				font_size = 28,
				word_wrap = false,
				font_type = "hell_shark",
				vertical_alignment = "top",
				horizontal_alignment = "left",
				text_color 	= {255,255,255,255},
				offset = {25 + 30 + 5,0,0},
			},
			rarity = {
				localize = true,
				font_size = 18,
				word_wrap = false,
				font_type = "hell_shark",
				vertical_alignment = "top",
				horizontal_alignment = "left",
				text_color 	= {255,255,255,255},
				offset = {25,-40,0},
			},
			reward_info = {
				localize = false,
				font_size = 28,
				word_wrap = false,
				font_type = "hell_shark",
				vertical_alignment = "top",
				horizontal_alignment = "left",
				text_color 	= {255,255,255,255},
				offset = {25,-60,0},
			},
			disabled_text = {
				localize = true,
				font_size = 28,
				word_wrap = true,
				area_size = {350, 200},
				font_type = "hell_shark",
				vertical_alignment = "bottom",
				horizontal_alignment = "left",
				text_color 	= {255,255,0,0},
				offset = {25,-20,0},
			},
		},
		offset = {0,0,0},
		scenegraph_id = "chest_content",
	}
end

local force_equipped = true
local widgets = {
	chest_content = create_chest_content_widget(),
	weapon_tooltip = UIWidgets.create_simple_item_presentation("item_tooltip", tooltip_passes, force_equipped),
	background = UIWidgets.create_simple_rect("background", { 255, 0, 0, 0}),
	frame = UIWidgets.create_frame("background", scenegraph_definition.background.size, "item_tooltip_frame_01"),
}

return {
	animation_definitions = animation_definitions,
	scenegraph_definition = scenegraph_definition,
	widgets = widgets,
}
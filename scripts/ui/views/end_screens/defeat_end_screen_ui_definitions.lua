local scenegraph = {
	screen = {
		position = {0,0, UILayer.end_screen_banner},
		size = {1920, 1080},
		scale = "fit",
	},
	end_screen_banner_defeat = {
		parent = "screen",
		position = { 0, 0, 2 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
		size = { 680, 240 },
	},
	defeat_effect_1 = {
		parent = "end_screen_banner_defeat",
		position = { 50, -100, -2 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
		size = { 1080, 600 },
	},
	defeat_effect_2 = {
		parent = "end_screen_banner_defeat",
		position = { -50, -200, -1 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
		size = { 230, 400 },
	},
	title_text_defeat = {
		parent = "end_screen_banner_defeat",
		position = { 0, 90, 3 },
		horizontal_alignment = "center",
		vertical_alignment = "top",
		size = { 1200, 100 },
	},	
}

local title_text_defeat_style = {
	use_shadow = true,
	word_wrap = true,
	localize = false,
	font_size = 100,
	upper_case = true,
	font_type = "hell_shark_header",
	vertical_alignment = "center",
	horizontal_alignment = "center",
	text_color 	= Colors.get_color_table_with_alpha("red", 255),
	offset = {0,0,2},
}

local widgets = {
	title_text = UIWidgets.create_simple_text( Localize("end_screen_loss"), "title_text_defeat", nil, nil, title_text_defeat_style),
	banner = UIWidgets.create_simple_texture("end_screen_banner_defeat", "end_screen_banner_defeat"),
	effect_1 = UIWidgets.create_simple_texture("end_screen_effect_defeat_1", "defeat_effect_1"),
	effect_2 = UIWidgets.create_simple_texture("end_screen_effect_defeat_2", "defeat_effect_2"),
}

local animations = {
	defeat = {
		{
			name = "entry",
			start_progress = 1.4,
			end_progress = 1.8,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
				widgets.banner.style.texture_id.color[1] = 0
				widgets.effect_1.style.texture_id.color[1] = 0
				widgets.effect_2.style.texture_id.color[1] = 0
				widgets.title_text.style.text.text_color[1] = 0
				widgets.title_text.style.text_shadow.text_color[1] = 0
				params.draw_flags.alpha_multiplier = 1
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_fraction = math.easeCubic(progress)
				local size_fraction = math.easeCubic(1 - progress)
				local anim_size_fraction = math.catmullrom(size_fraction, 1.8, 0, 1, -1)

				widgets.banner.style.texture_id.color[1] = 255*anim_fraction
 
				local banner_default_size = scenegraph_definition.end_screen_banner_defeat.size
				ui_scenegraph.end_screen_banner_defeat.size[1] = banner_default_size[1] + (banner_default_size[1]*3)*anim_size_fraction
				ui_scenegraph.end_screen_banner_defeat.size[2] = banner_default_size[2] + (banner_default_size[2]*3)*anim_size_fraction
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)

			end,
		},
		{
			name = "text",
			start_progress = 1.8,
			end_progress = 2.2,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_fraction = math.easeCubic(progress)
				local anim_font_size_fraction = math.ease_in_exp(1 - progress)

				local alpha = 255*anim_fraction

				local text_style = widgets.title_text.style.text
				local text_shadow_style = widgets.title_text.style.text_shadow

				text_style.text_color[1] = alpha
				text_shadow_style.text_color[1] = alpha

				local new_text_size = 100 + 100*anim_font_size_fraction
				text_style.font_size = new_text_size
				text_shadow_style.font_size = new_text_size
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)

			end,
		},
		{
			name = "effect_1",
			start_progress = 1.0,
			end_progress = 1.5,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_fraction = math.easeCubic(progress)

				local alpha = 255*anim_fraction
				widgets.effect_1.style.texture_id.color[1] = alpha
			end, 
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)

			end,
		},
		{
			name = "effect_2",
			start_progress = 1.7,
			end_progress = 3.0,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_fraction = math.ease_out_quad(progress)

				local alpha = 255*anim_fraction 
				widgets.effect_2.style.texture_id.color[1] = alpha
			end, 
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)

			end,
		},
		{
			name = "fade_out",
			start_progress = 6.0,
			end_progress = 6.5,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)

			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_fraction = math.easeInCubic(progress)
				params.draw_flags.alpha_multiplier = 1 - anim_fraction
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)

			end,
		},
	},
}

return {
	scenegraph_definition = scenegraph,
	widget_definitions = widgets,
	animation_definitions = animations,
}
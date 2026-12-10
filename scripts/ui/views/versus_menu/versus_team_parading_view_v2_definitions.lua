local player_name_box_size = {(1920*0.25)-6,46}

local scenegraph_position = {
    screen = 						{0,0,UILayer.default},
    bottom_bar = 					{0,0,10},
    bottom_bar_detail =             {0,0,1},
    top_bar_detail =             	{0,-20,1},
    center_pivot =                  {0,0,1},

    
    player_portrait_anchor_1 =		{(1920*0.40)-((1920*0.25)*0.5), 200,    20},
	player_portrait_anchor_2 =		{(1920*0.55)-((1920*0.25)*0.5), 200,    20},
	player_portrait_anchor_3 =		{(1920*0.70)-((1920*0.25)*0.5), 200,    20},
	player_portrait_anchor_4 =		{(1920*0.85)-((1920*0.25)*0.5), 200,    20},

	
    player_insignia_anchor_1 =		{-473 - 0  - 50, 80,    40},
	player_insignia_anchor_2 =		{-185 - 0  - 50, 80,    40},
	player_insignia_anchor_3 =		{ 185 - 80 - 50, 80,    40},
	player_insignia_anchor_4 =		{ 473 - 80 - 50, 80,    40},
}   

local scenegraph_size = {
    screen = 						{1920,1080},
    bottom_bar = 					{1920, 250},
	bottom_bar_detail = 			{1860, 14},
	top_bar_detail = 				{1860, 14},
    center_pivot =                  {0,0},

    
    player_portrait_anchor_1 =		player_portrait_anchor_size,
	player_portrait_anchor_2 =		player_portrait_anchor_size,
	player_portrait_anchor_3 =		player_portrait_anchor_size,
	player_portrait_anchor_4 =		player_portrait_anchor_size,

	
    player_insignia_anchor_1 =		player_portrait_anchor_size,
	player_insignia_anchor_2 =		player_portrait_anchor_size,
	player_insignia_anchor_3 =		player_portrait_anchor_size,
	player_insignia_anchor_4 =		player_portrait_anchor_size,
} 

local scenegraph_definition = {
    screen = 						{   			    size = scenegraph_size.screen,   					        position = scenegraph_position.screen , 						scale = "fit"},
    bottom_bar = 					{  			    size = scenegraph_size.bottom_bar, 					        position = scenegraph_position.bottom_bar , 				    horizontal_alignment = "center", 	vertical_alignment = "bottom", scale = "fit_width"  },
	bottom_bar_detail = 			{ parent = "bottom_bar",			    size = scenegraph_size.bottom_bar_detail, 			        position = scenegraph_position.bottom_bar_detail , 			    horizontal_alignment = "center", 	vertical_alignment = "top",                         },
	top_bar_detail = 			    { parent = "screen",				    size = scenegraph_size.top_bar_detail, 			        position = scenegraph_position.top_bar_detail , 				    horizontal_alignment = "center", 	vertical_alignment = "top",                         },
    center_pivot =                  { parent = "screen",                    size = scenegraph_size.center_pivot,                         position = scenegraph_position.center_pivot,                    horizontal_alignment = "center", 	vertical_alignment = "center"                       },
    
    player_portrait_anchor_1 = 		{ parent = "bottom_bar",				size = scenegraph_size.player_portrait_anchor_1, 			position = scenegraph_position.player_portrait_anchor_1,		horizontal_alignment = "center", 	vertical_alignment = "center",	                    },
	player_portrait_anchor_2 = 		{ parent = "bottom_bar",				size = scenegraph_size.player_portrait_anchor_2, 			position = scenegraph_position.player_portrait_anchor_2,		horizontal_alignment = "center", 	vertical_alignment = "center",	                    },
	player_portrait_anchor_3 = 		{ parent = "bottom_bar",				size = scenegraph_size.player_portrait_anchor_3, 			position = scenegraph_position.player_portrait_anchor_3,		horizontal_alignment = "center", 	vertical_alignment = "center",	                    },
	player_portrait_anchor_4 = 		{ parent = "bottom_bar",				size = scenegraph_size.player_portrait_anchor_4, 			position = scenegraph_position.player_portrait_anchor_4,		horizontal_alignment = "center", 	vertical_alignment = "center",	                    },

	
    player_insignia_anchor_1 = 		{ parent = "bottom_bar",				size = scenegraph_size.player_insignia_anchor_1, 			position = scenegraph_position.player_insignia_anchor_1,		horizontal_alignment = "center", 	vertical_alignment = "center",	                    },
	player_insignia_anchor_2 = 		{ parent = "bottom_bar",				size = scenegraph_size.player_insignia_anchor_2, 			position = scenegraph_position.player_insignia_anchor_2,		horizontal_alignment = "center", 	vertical_alignment = "center",	                    },
	player_insignia_anchor_3 = 		{ parent = "bottom_bar",				size = scenegraph_size.player_insignia_anchor_3, 			position = scenegraph_position.player_insignia_anchor_3,		horizontal_alignment = "center", 	vertical_alignment = "center",	                    },
	player_insignia_anchor_4 = 		{ parent = "bottom_bar",				size = scenegraph_size.player_insignia_anchor_4, 			position = scenegraph_position.player_insignia_anchor_4,		horizontal_alignment = "center", 	vertical_alignment = "center",	                    },
}

local team_text_style = {
    localize = false,
	font_size = 72, 
	word_wrap = true,
	upper_case = true,
	font_type = "hell_shark_header",
	vertical_alignment = "top",
	horizontal_alignment = "left",
	text_color 	= Colors.get_color_table_with_alpha("local_player_team", 0),
	use_shadow = true,
	offset = {0,-10,2},
}

function create_rotated_texture(texture, angle, size, pivot, scenegraph_id, color, layer, offset)
	return  {
		element = {
			passes = {
				{	pass_type = "rotated_texture",
					style_id = "texture_id",
					texture_id = "texture_id",
				},
			},
		},
		content = {
			texture_id = texture,
		},
		style = {
			texture_id = {
				angle = angle,
				pivot = pivot,
				color = color or {255,255,255,255},
				offset = {0,0, layer or 0 },
                texture_size = size,
			},
		},
		offset = offset or {0,0,0},
		scenegraph_id = scenegraph_id,
        alpha_multiplier = 0
	}
end

function create_player_name_career_text(scenegraph_id)
	return {
		element = {
			passes = {
				{
					pass_type = "text",
					text_id = "player_name",
					style_id = "player_name",
				},
				{
					pass_type = "text",
					text_id = "career_name",
					style_id = "career_name",
				},
			}
		},
		content = {
			player_name = "n/a",
			career_name = "n/a"
		},
		style = {
			player_name = {
				localize = false,
				font_size = 28,
				word_wrap = true,
				upper_case = true,
				font_type = "hell_shark_header",
				vertical_alignment = "center",
				horizontal_alignment = "center",
				text_color 	= Colors.get_color_table_with_alpha("local_player_team_lighter", 255),
				use_shadow = true,
				offset = {0,0,2},
			},
			career_name = {
				localize = true,
				font_size = 24,
				word_wrap = true,
				upper_case = false,
				font_type = "hell_shark_header",
				vertical_alignment = "center",
				horizontal_alignment = "center",
				text_color 	= Colors.get_color_table_with_alpha("font_default", 255),
				use_shadow = true,
				offset = {0,-30,2},
			}
		},
		scenegraph_id = scenegraph_id,
		offset = {-(1920*0.5),0,10},
	}
end

local bottom_widgets_definitions = {
    bottom_background = UIWidgets.create_simple_rect("bottom_bar", Colors.get_color_table_with_alpha("black", 100)),
    bottom_background_detail = UIWidgets.create_parading_screen_divider("bottom_bar_detail", scenegraph_definition["bottom_bar_detail"].size),
}

local top_widgets_definitions = {
    
    top_background_detail = UIWidgets.create_parading_screen_divider("top_bar_detail", scenegraph_definition["top_bar_detail"].size),
    team_flag = UIWidgets.create_simple_texture("banner_hammers_local_long", "top_bar_detail", nil, nil, {255,255,255,255}, {50,-252,0}, {232,484})
}
local vs_text_size = {256*2.0,256*2.0}
local vs_text_offset = {-vs_text_size[1]/2,-vs_text_size[1]/2, 0}
local slim_background_size = {2300, 50}
local thick_background_size = {2300, 500}
local slim_background_offset = {(-1920/2)-200,250,0}
local thick_background_offset = {(-1920/2)-200,-300,0}
local transition_widget_definitions = {
    background = UIWidgets.create_simple_rect("screen", Colors.get_color_table_with_alpha("black", 255)),  
    
    
    
} 

local view_settings = {
    level_name = "levels/carousel_podium/world"
}

local animation_definitions = {
    on_enter_local_player = {
		{
			name = "fade_in",
			start_progress = 0.0,
			end_progress = 0.5,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
				local self = params.self
                local bottom_widgets = self._bottom_widgets
                local portrait_widgets = self._team_portrait_frame_widgets
                local top_widgets = self._top_widgets
                local player_name_widgets = self._player_name_widgets
				local insignia_widgets = self._team_insignia_widgets
                for _, widget in ipairs(bottom_widgets) do
                   widget.alpha_multiplier = 0
                end
                for _, widget in ipairs(portrait_widgets) do
                    widget.alpha_multiplier = 0
                end
				for _, widget in ipairs(insignia_widgets) do
                    widget.alpha_multiplier = 0
                end
                for _, widget in ipairs(top_widgets) do
                    widget.alpha_multiplier = 0
                end
                for _, widget in ipairs(top_widgets) do
                    widget.alpha_multiplier = 0
                end
                
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_progress = math.easeOutCubic(progress)
                local self = params.self
                local bottom_widgets = self._bottom_widgets
                local portrait_widgets = self._team_portrait_frame_widgets
                local top_widgets = self._top_widgets
				local insignia_widgets = self._team_insignia_widgets
                for _, widget in ipairs(bottom_widgets) do
                   widget.alpha_multiplier = anim_progress
                end
                for _, widget in ipairs(portrait_widgets) do
                    widget.alpha_multiplier = anim_progress
                end
				for _, widget in ipairs(insignia_widgets) do
                    widget.alpha_multiplier = anim_progress
                end
                for _, widget in ipairs(top_widgets) do
                    widget.alpha_multiplier = anim_progress
                end
                for _, widget in ipairs(top_widgets) do
                    widget.alpha_multiplier = anim_progress
                end
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)
				local self = params.self
				local transition_widgets = self._transition_widgets
				for _, widget in ipairs(transition_widgets) do 
                    widget.alpha_multiplier = 0
                end
			end,
		},
        {
			name = "slide_up_bottom_widgets",
			start_progress = 0.0,
			end_progress = 0.8,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_progress = math.easeOutCubic(progress)
                local self = params.self
                local bottom_widgets = self._bottom_widgets
                local portrait_widgets = self._team_portrait_frame_widgets
				local insignia_widgets = self._team_insignia_widgets
                local player_name_widgets = self._player_name_widgets
                for _, widget in ipairs(bottom_widgets) do
                    local y = -250 + (250 *(anim_progress))
                    local offset = widget.offset
                    offset[2] = y
                end
                for _, widget in ipairs(portrait_widgets) do
                    local y = -200 + (200 * anim_progress)
                    local offset = widget.offset
                    offset[2] = y
                end
				for _, widget in ipairs(insignia_widgets) do
                    local y = -200 + (200 * anim_progress)
                    local offset = widget.offset
                    offset[2] = y
                end
                for _, widget in ipairs(player_name_widgets) do
                    local y = -270 + (50 * anim_progress)
                    local offset = widget.offset
                    offset[2] = y
                end
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)
			end,
		},
        {
			name = "slide_in_top_widgets",
			start_progress = 0.0,
			end_progress = 1.0,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_progress = math.easeOutCubic(progress)
				local anim_quad_progress = math.ease_out_quad(progress)
                local self = params.self
                
                local top_detail = self._widgets_by_name["top_background_detail"]
                local team_banner = self._widgets_by_name["team_flag"]
                
                
                
                

                local x_detail = 1920 - (1920 * anim_progress)
                local detail_offset = top_detail.offset
                detail_offset[1] = x_detail

                local y_banner = -480+ (480 *(1- anim_progress))
                local banner_offset = team_banner.offset
                banner_offset[2] = y_banner
            end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)
			end,
		},
	},
    team_transition_fade_in = {
		{
			name = "fade_in",
			start_progress = 0.0,
			end_progress = 0.25,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
				local self = params.self
                local bottom_widgets = self._bottom_widgets
				local transition_widgets = self._transition_widgets
                local top_widgets = self._top_widgets
                for _, widget in ipairs(bottom_widgets) do
                   widget.alpha_multiplier = 0
                end
				for _, widget in ipairs(transition_widgets) do
					widget.alpha_multiplier = 0
				end
                for _, widget in ipairs(top_widgets) do
					widget.alpha_multiplier = 0
				end
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_progress = math.easeOutCubic(progress)
				local self = params.self
				local transition_widgets = self._transition_widgets
				for _, widget in ipairs(transition_widgets) do
					widget.alpha_multiplier = anim_progress
				end
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)

			end,
		},
		{
			name = "slide_in",
			start_progress = 0.0,
			end_progress = 0.25,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				
				
				
				
				
				
				
				
				
				
				
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)
                local self = params.self
                local opponent_team_data = self._opponents_party_data
                self:_change_team_info(opponent_team_data)
			end,
		},
	},
    on_enter_opponent_team = {
		{
			name = "fade_in",
			start_progress = 0.0,
			end_progress = 0.5,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
				local self = params.self
                local bottom_widgets = self._bottom_widgets
                local portrait_widgets = self._team_portrait_frame_widgets
                local player_name_widgets = self._player_name_widgets
				local insignia_widgets = self._team_insignia_widgets
                for _, widget in ipairs(bottom_widgets) do
                   widget.alpha_multiplier = 0
                end
                for _, widget in ipairs(portrait_widgets) do
                    widget.alpha_multiplier = 0
                end
				for _, widget in ipairs(insignia_widgets) do
                    widget.alpha_multiplier = 0
                end
                for _, widget in ipairs(player_name_widgets) do
                    widget.alpha_multiplier = 0
                end
                
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)				
				local anim_progress = math.easeOutCubic(progress)
                local self = params.self
                local self = params.self
                local bottom_widgets = self._bottom_widgets
                local portrait_widgets = self._team_portrait_frame_widgets
                local top_widgets = self._top_widgets
                local player_name_widgets = self._player_name_widgets
				local insignia_widgets = self._team_insignia_widgets
                for _, widget in ipairs(bottom_widgets) do
                   widget.alpha_multiplier = anim_progress
                end
                for _, widget in ipairs(portrait_widgets) do
                    widget.alpha_multiplier = anim_progress
                end
				for _, widget in ipairs(insignia_widgets) do
                    widget.alpha_multiplier = anim_progress
                end
                for _, widget in ipairs(top_widgets) do
                    widget.alpha_multiplier = anim_progress
                end
                for _, widget in ipairs(player_name_widgets) do
                    widget.alpha_multiplier = anim_progress
                end
			end, 
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)
			end,
		},
        {
			name = "slide_up_bottom_widgets",
			start_progress = 0.0,
			end_progress = 0.8,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)				
				local anim_progress = math.easeOutCubic(progress)
                local self = params.self
                local bottom_widgets = self._bottom_widgets
                local portrait_widgets = self._team_portrait_frame_widgets
                local player_name_widgets = self._player_name_widgets
				local insignia_widgets = self._team_insignia_widgets
                for _, widget in ipairs(bottom_widgets) do
                    local y = -250 + (250 *(anim_progress))
                    local offset = widget.offset
                    offset[2] = y
                end
                for _, widget in ipairs(portrait_widgets) do
                    local y = -200 + (200 * anim_progress)
                    local offset = widget.offset
                    offset[2] = y
                end
				for _, widget in ipairs(insignia_widgets) do
                    local y = -200 + (200 * anim_progress)
                    local offset = widget.offset
                    offset[2] = y
                end
                for _, widget in ipairs(player_name_widgets) do
                    local y = -270 + (50 * anim_progress)
                    local offset = widget.offset
                    offset[2] = y
                end
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)
			end,
		},
        {
			name = "slide_in_top_widgets",
			start_progress = 0.0,
			end_progress = 1.0,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)				
				local anim_progress = math.easeOutCubic(progress)
				local anim_quad_progress = math.ease_out_quad(progress)
                local self = params.self
                
                local top_detail = self._widgets_by_name["top_background_detail"]
                local team_banner = self._widgets_by_name["team_flag"]
                local ui_renderer = self._ui_top_renderer
                
                
                
                
                
                

                local x_detail = 0 + (-(1920*2) * (1-anim_progress))
                local detail_offset = top_detail.offset
                detail_offset[1] = x_detail

                local y_banner = -480+ (480 *(1- anim_progress))
                local banner_offset = team_banner.offset
                banner_offset[2] = y_banner
            end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)
			end,
		},
	},
	team_transition_fade_out = {
		{
			name = "fade_out",
			start_progress = 0.0,
			end_progress = 0.25,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_progress = math.easeOutCubic(progress)
				local self = params.self
				local transition_widgets = self._transition_widgets
				for _, widget in ipairs(transition_widgets) do 
					widget.alpha_multiplier =(1- anim_progress)
				end
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)
			end,
		},
	},
	on_exit = {
		{
			name = "fade_out",
			start_progress = 0.0,
			end_progress = 1.0,
			init = function(ui_scenegraph, scenegraph_definition, widgets, params)
				params.render_settings.alpha_multiplier = 1
			end,
			update = function(ui_scenegraph, scenegraph_definition, widgets, progress, params)
				local anim_progress = math.easeOutCubic(progress)
				params.render_settings.alpha_multiplier = (1 - anim_progress)
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widgets, params)

			end,
		},
	},
}

return {
    scenegraph_definition = scenegraph_definition,
    bottom_widgets_definitions = bottom_widgets_definitions,
    top_widgets_definitions = top_widgets_definitions,
    animation_definitions = animation_definitions,
    transition_widget_definitions = transition_widget_definitions, 
	create_player_name_career_text = create_player_name_career_text,
    view_settings = view_settings,
}
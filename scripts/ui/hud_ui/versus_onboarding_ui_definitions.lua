require "scripts/ui/views/versus_menu/ui_widgets_vs"

local SIZE_X, SIZE_Y = 1920, 1080
local RETAINED_MODE_ENABLED = false

local scenegraph_definition = {
	screen = 				{ 							position = { 0, 0, UILayer.hud }, 	size = { SIZE_X, SIZE_Y }, 	scale = "hud_scale_fit", },
	side_pivot_dark_pact = 	{ parent = "screen",		position = { 0, 0, UILayer.hud },	size = {400,260}, 			horizontal_alignment = "right",	vertical_alignment = "center", },
	side_pivot_heroes = 	{ parent = "screen",		position = { 0, 0, UILayer.hud },	size = {400,360}, 			horizontal_alignment = "right",	vertical_alignment = "center", },
}

local widgets = {
	
}

local animations_definitions = {
	enter = {
		{
			name = "slide_and_fade_in",
			start_progress = 0.0,
			end_progress = 0.75,
			init = function(ui_scenegraph, scenegraph_definition, widget, params)
				local self = params.self
				self._render_settings.alpha_multiplier = 0
				self._should_draw = true
				
			end,
			update = function(ui_scenegraph, scenegraph_definition, widget, progress, params)
				if not widget then return end
				local anim_progress = math.easeOutCubic(progress)
				local self = params.self
				self._render_settings.alpha_multiplier = progress
				widget.offset[1] = 400*(1 - anim_progress)
				
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widget, params)
				
			end,
		},
	},
	exit = {
		{
			name = "slide_and_fade_out",
			start_progress = 0.0,
			end_progress = 0.5,
			init = function(ui_scenegraph, scenegraph_definition, widget, params)
				
				
			end,
			update = function(ui_scenegraph, scenegraph_definition, widget, progress, params)
				if not widget then return end
				local anim_progress = math.easeOutCubic(progress)
				local self = params.self
				self._render_settings.alpha_multiplier = 1-progress
				widget.offset[1] = 400*(anim_progress) 
				widget.element.dirty = true
			end,
			on_complete = function(ui_scenegraph, scenegraph_definition, widget, params)
				local self = params.self
				self._should_draw = false
			end,
		},
	}
}

return {
	animations_definitions = animations_definitions,
    scenegraph = scenegraph_definition,
    widgets = widgets,
} 
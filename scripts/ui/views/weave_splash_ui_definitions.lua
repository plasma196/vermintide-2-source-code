local_require("scripts/ui/ui_widgets")

local scenegraph_definition = {
	root = {
		position = { 0, 0, 1 },
		size = { 1920, 1080 },
		is_root = true,
	},
	dead_space_filler = {
		position = {0, 0, 0},
		size = {1920, 1080},
		scale = "fit",
	},
	background_image = {
		scale = "aspect_ratio",
		size = { 1920, 1080 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
		position = { 0, 0, 2 },
	},
}

local function create_weave_image( image, alpha )
	return
	{
		element = {
			passes = {
				{	
					pass_type = "texture",
					texture_id = "bg_texture",
					style_id = "bg_texture",
				},
			},
		},
		content = {
			bg_texture = image,
		},
		style = {
			bg_texture = {
				color = {alpha, 255, 255, 255},
			}
		},
		scenegraph_id = "background_image",
		offset = {0,0,5},
	}
end

local widgets = {
	dead_space_filler = UIWidgets.create_simple_rect("root", {255, 0, 0, 0}, -1),
}

return {
	scenegraph_definition = scenegraph_definition,
	widget_definitions = widgets,
	create_weave_image_func = create_weave_image,
}

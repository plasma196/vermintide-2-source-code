local scenegraph_definition = {
	root = {
		size = { 1920, 1080 },
		position = { 0, 0, UILayer.transition },
		is_root = true,
	},
	dead_space_filler = { 
		scale = "fit", 
		size = { 1920, 1080 },
		position = { 0, 0, 0 }
	},
	background = {
		parent = "root",
		size = { 1920, 1080 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
		position = { 0, 0, 1 },
	},
	splash_video = {
		parent = "background",
		size = { 1920, 1080 },
		position = { 0, 0, 50 },
	},
}

local demo_video = { 
	video_name = "video/demo_end_video_logo",
	material_name = "demo_end_video_logo",
	
	
	scenegraph_id = "splash_video",
	loop = false,
}

local background_widget_definitions = {
	dead_space_filler_widget = UIWidgets.create_simple_rect("dead_space_filler", {255,0,0,0}),
}

local widget_definitions = {
}

return {
	scenegraph_definition = scenegraph_definition,
	background_widget_definitions = background_widget_definitions,
	demo_video = demo_video,
	widget_definitions = widget_definitions,
}

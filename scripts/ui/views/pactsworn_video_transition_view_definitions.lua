local pactsworn_video_data = {
	{
		video_name = "video/pactsworn_tunnel_transition_1", material_name = "pactsworn_tunnel_transition_1",
		sound_start = "Play_versus_sfx_tunnel_warp", sound_stop = "Stop_versus_sfx_tunnel_warp",
		scenegraph_id = "pactsworn_video", loop = false,
	},
	{
		video_name = "video/pactsworn_tunnel_transition_2", material_name = "pactsworn_tunnel_transition_2",
		sound_start = "Play_versus_sfx_tunnel_warp", sound_stop = "Stop_versus_sfx_tunnel_warp",
		scenegraph_id = "pactsworn_video", loop = false,
	},
	{
		video_name = "video/pactsworn_tunnel_transition_3", material_name = "pactsworn_tunnel_transition_3",
		sound_start = "Play_versus_sfx_tunnel_warp", sound_stop = "Stop_versus_sfx_tunnel_warp",
		scenegraph_id = "pactsworn_video", loop = false,
	},
	{
		video_name = "video/pactsworn_tunnel_transition_4", material_name = "pactsworn_tunnel_transition_4",
		sound_start = "Play_versus_sfx_tunnel_warp", sound_stop = "Stop_versus_sfx_tunnel_warp",
		scenegraph_id = "pactsworn_video", loop = false,
	},
}

local scenegraph_definition = {
	root = {
		size = { 1920, 1080 },
		position = { 0, 0, 0 },
		is_root = true,
	},
	background = {
		scale = "fit",
		size = { 1920, 1080 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
		position = { 0, 0, 99 },
	},
    pactsworn_video = {
		parent = "root",
		size = { 1920, 1080 },
		position = { 0, 0, 700 },
	},
}

local VIDEO_REFERENCE_NAME = "PACTSWORN_VIDEO_PLAYER"


local definitions = {
	scenegraph_definition = scenegraph_definition,
	pactsworn_video_data = pactsworn_video_data,
	reference_name = VIDEO_REFERENCE_NAME,
}

return definitions
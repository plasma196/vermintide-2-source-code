TentacleTemplates = {
	portal = {
		portal_unit_name = "units/beings/enemies/chaos_tentacle_portal/chr_chaos_tentacle_portal",
		portal_camera_node = "a_camera_attach",

		switch_to_3p_dist_sq = 10*10,
		switch_to_portal_cam_dist_sq = 3*3,		
	},
	blob = {		
		portal_unit_name = "units/gameplay/portal_blob/portalblob",
		portal_camera_node = "a_surface_center",

		switch_to_3p_dist_sq = 100*100,
		switch_to_portal_cam_dist_sq = -1, 

		use_ik_chain = false,
	},
}
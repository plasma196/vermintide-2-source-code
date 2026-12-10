local settings = DLCSettings.versus_rewards

settings.ui_materials = {
	"materials/ui/ui_1080p_versus_rewards_atlas",
}

settings.ui_texture_settings = {
	filenames = {
		"scripts/ui/atlas_settings/gui_versus_rewards_atlas"
	},
	atlas_settings = {
		versus_rewards_atlas = {
			material_name = "gui_versus_rewards_atlas",
			masked_material_name = "gui_versus_rewards_atlas_masked",
			saturated_material_name = "gui_versus_rewards_atlas_saturated",
			masked_saturated_material_name = "gui_versus_rewards_atlas_masked_saturated",
			masked_point_sample_material_name = "gui_versus_rewards_atlas_point_sample_masked",
			point_sample_material_name = "gui_versus_rewards_atlas_point_sample",
			offscreen_material_name = "gui_versus_rewards_atlas_offscreen",
			masked_offscreen_material_name = "gui_versus_rewards_atlas_masked_offscreen",
			masked_point_sample_offscreen_material_name = "gui_versus_rewards_atlas_point_sample_masked_offscreen",
			point_sample_offscreen_material_name = "gui_versus_rewards_atlas_point_sample_offscreen",
			saturated_offscreen_material_name = "gui_versus_rewards_atlas_saturated",
		},
	},
}
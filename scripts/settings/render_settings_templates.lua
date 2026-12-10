
ApexClothQuality = {
	off = {
		disable_apex_cloth = true,
	},
	low = {
		disable_apex_cloth = false,
		apex_lod_resource_budget = 0.5,
	},
	medium = {
		disable_apex_cloth = false,
		apex_lod_resource_budget = 1.5,
	},
	high = {
		disable_apex_cloth = false,
		apex_lod_resource_budget = 3,
	},
	extreme = {
		disable_apex_cloth = false,
		apex_lod_resource_budget = 5,
	},
}

ParticlesQuality = {
	lowest = {
		particles_local_lighting		= false,
		particles_receive_shadows		= false,
		particles_tessellation			= false,
		particles_simulation_lod		= 1,
		particles_capacity_multiplier	= 0.0,
	},
	low = {
		particles_local_lighting		= false,
		particles_receive_shadows		= false,
		particles_tessellation			= false,
		particles_simulation_lod		= 1,
		particles_capacity_multiplier	= 0.25,

	},
	medium = {
		particles_local_lighting		= true,
		particles_receive_shadows		= false,
		particles_tessellation			= false,
		particles_simulation_lod		= 1,
		particles_capacity_multiplier	= 0.5,
	},
	high = {
		particles_local_lighting		= true,
		particles_receive_shadows		= false,
		particles_tessellation			= true,
		particles_simulation_lod		= 0,
		particles_capacity_multiplier	= 0.75,
	},
	extreme = {
		particles_local_lighting		= true,
		particles_receive_shadows		= true,
		particles_tessellation			= true,
		particles_simulation_lod		= 0,
		particles_capacity_multiplier	= 1.0,
	},
}

AmbientLightQuality = {
	low = {
		local_probes_enabled = false,
	},
	high = {
		local_probes_enabled = true,
	},
}

AmbientOcclusionQuality = {
	off = {
		ao_enabled = false,
		ao_high_quality = false,
		ao_secondary_enabled = false,
	},
	medium = {
		ao_enabled = true,
		ao_high_quality = false,
		ao_secondary_enabled = false,
	},
	high = {
		ao_enabled = true,
		ao_high_quality = false,
		ao_secondary_enabled = true,
	},
	extreme = {
		ao_enabled = true,
		ao_high_quality = true,
		ao_secondary_enabled = true,
	},
}

SunShadowQuality = {
	low = {
		sun_shadow_map_filter_quality = "low",
		sun_shadow_map_size = {1024,1024},
	},
	medium = {
		sun_shadow_map_filter_quality = "medium",
		sun_shadow_map_size = {1024,1024},
	},
	high = {
		sun_shadow_map_filter_quality = "high",
		sun_shadow_map_size = {2048,2048},
	},
	extreme = {
		sun_shadow_map_filter_quality = "high",
		sun_shadow_map_size = {2048,2048},
	},
}

LocalLightShadowQuality = {
	low = {
		local_lights_shadow_map_filter_quality = "low",
		local_lights_shadow_atlas_size = {2048,2048},
	},
	medium = {
		local_lights_shadow_map_filter_quality = "medium",
		local_lights_shadow_atlas_size = {2048,2048},
	},
	high = {
		local_lights_shadow_map_filter_quality = "high",
		local_lights_shadow_atlas_size = {2048,2048},
	},
	extreme = {
		local_lights_shadow_map_filter_quality = "high",
		local_lights_shadow_atlas_size = {2048,2048},
	},
}

VolumetricFogQuality = {
	lowest = {
		volumetric_lighting_local_lights 			= false,
		volumetric_lighting_local_shadows 			= false,
		volumetric_data_size 						= {64, 48, 96},
		volumetric_extrapolation_high_quality 		= false,
		volumetric_extrapolation_volumetric_shadows = false,
		volumetric_volumes_enabled 					= false,
		volumetric_reprojection_amount				= 1.0,
	},
	low = {
		volumetric_lighting_local_lights 			= false,
		volumetric_lighting_local_shadows 			= false,
		volumetric_data_size 						= {80, 64, 96},
		volumetric_extrapolation_high_quality 		= false,
		volumetric_extrapolation_volumetric_shadows = false,
		volumetric_volumes_enabled 					= true,
		volumetric_reprojection_amount				= 0.875,
	},
	medium = {
		volumetric_lighting_local_lights 			= true,
		volumetric_lighting_local_shadows 			= false,
		volumetric_data_size 						= {96, 80, 128},
		volumetric_extrapolation_high_quality 		= true,
		volumetric_extrapolation_volumetric_shadows = false,
		volumetric_volumes_enabled 					= true,
		volumetric_reprojection_amount				= 0.625,
	},
	high = {
		volumetric_lighting_local_lights 			= true,
		volumetric_lighting_local_shadows 			= true,
		volumetric_data_size 						= {128, 96, 160},
		volumetric_extrapolation_high_quality 		= true,
		volumetric_extrapolation_volumetric_shadows = false,
		volumetric_volumes_enabled 					= true,
		volumetric_reprojection_amount				= 0.0,
	},
	extreme = {
		volumetric_lighting_local_lights 			= true,
		volumetric_lighting_local_shadows 			= true,
		volumetric_data_size 						= {144, 112, 196},
		volumetric_extrapolation_high_quality 		= true,
		volumetric_extrapolation_volumetric_shadows = true,
		volumetric_volumes_enabled 					= true,
		volumetric_reprojection_amount				= -0.875, 
	},
}

TextureQuality = {
	default_characters = script_data.settings.default_characters_texture_quality or "high",
	default_environment = script_data.settings.default_environment_texture_quality or "high",

	characters = {
		low = {
			{ texture_setting = "texture_categories/character_df",		mip_level = 2 },
			{ texture_setting = "texture_categories/character_dfa",		mip_level = 2 },
			{ texture_setting = "texture_categories/character_ma",		mip_level = 2 },
			{ texture_setting = "texture_categories/character_nm",		mip_level = 2 },
			{ texture_setting = "texture_categories/character_df_1p",	mip_level = 2 },
			{ texture_setting = "texture_categories/character_ma_1p",	mip_level = 2 },
			{ texture_setting = "texture_categories/character_nm_1p",	mip_level = 2 },
			{ texture_setting = "texture_categories/weapon_df_3p",		mip_level = 2 },
			{ texture_setting = "texture_categories/weapon_ma_3p",		mip_level = 2 },
			{ texture_setting = "texture_categories/weapon_nm_3p",		mip_level = 2 },
			{ texture_setting = "texture_categories/weapon_df",			mip_level = 2 },
			{ texture_setting = "texture_categories/weapon_ma",			mip_level = 2 },
			{ texture_setting = "texture_categories/weapon_mae",		mip_level = 2 },
			{ texture_setting = "texture_categories/weapon_nm",			mip_level = 2 },
			{ texture_setting = "texture_categories/weapon_dfa",		mip_level = 2 },
		},

		medium = {
			{ texture_setting = "texture_categories/character_df",		mip_level = 1 },
			{ texture_setting = "texture_categories/character_dfa",		mip_level = 1 },
			{ texture_setting = "texture_categories/character_ma",		mip_level = 1 },
			{ texture_setting = "texture_categories/character_nm",		mip_level = 1 },
			{ texture_setting = "texture_categories/character_df_1p",	mip_level = 1 },
			{ texture_setting = "texture_categories/character_ma_1p",	mip_level = 1 },
			{ texture_setting = "texture_categories/character_nm_1p",	mip_level = 1 },
			{ texture_setting = "texture_categories/weapon_df_3p",		mip_level = 1 },
			{ texture_setting = "texture_categories/weapon_ma_3p",		mip_level = 1 },
			{ texture_setting = "texture_categories/weapon_nm_3p",		mip_level = 1 },
			{ texture_setting = "texture_categories/weapon_df",			mip_level = 1 },
			{ texture_setting = "texture_categories/weapon_ma",			mip_level = 1 },
			{ texture_setting = "texture_categories/weapon_mae",		mip_level = 1 },
			{ texture_setting = "texture_categories/weapon_nm",			mip_level = 1 },
			{ texture_setting = "texture_categories/weapon_dfa",		mip_level = 1 },
		},

		high = {
			{ texture_setting = "texture_categories/character_df",		mip_level = 0 },
			{ texture_setting = "texture_categories/character_dfa",		mip_level = 0 },
			{ texture_setting = "texture_categories/character_ma",		mip_level = 0 },
			{ texture_setting = "texture_categories/character_nm",		mip_level = 0 },
			{ texture_setting = "texture_categories/character_df_1p",	mip_level = 0 },
			{ texture_setting = "texture_categories/character_ma_1p",	mip_level = 0 },
			{ texture_setting = "texture_categories/character_nm_1p",	mip_level = 0 },
			{ texture_setting = "texture_categories/weapon_df_3p",		mip_level = 0 },
			{ texture_setting = "texture_categories/weapon_ma_3p",		mip_level = 0 },
			{ texture_setting = "texture_categories/weapon_nm_3p",		mip_level = 0 },
			{ texture_setting = "texture_categories/weapon_df",			mip_level = 0 },
			{ texture_setting = "texture_categories/weapon_ma",			mip_level = 0 },
			{ texture_setting = "texture_categories/weapon_mae",		mip_level = 0 },
			{ texture_setting = "texture_categories/weapon_nm",			mip_level = 0 },
			{ texture_setting = "texture_categories/weapon_dfa",		mip_level = 0 },
		},
	},

	environment = {
		low = {
			{ texture_setting = "texture_categories/environment_df",				mip_level = 2 },
			{ texture_setting = "texture_categories/environment_dfa",				mip_level = 2 },
			{ texture_setting = "texture_categories/environment_dfa1",				mip_level = 2 },
			{ texture_setting = "texture_categories/environment_gsm",				mip_level = 2 },
			{ texture_setting = "texture_categories/environment_nm",				mip_level = 2 },
			{ texture_setting = "texture_categories/environment_hm",				mip_level = 2 },
			{ texture_setting = "texture_categories/environment_hma",				mip_level = 2 },
			{ texture_setting = "texture_categories/environment_streamable_df",		mip_level = 2 },
			{ texture_setting = "texture_categories/environment_streamable_dfa",	mip_level = 2 },
			{ texture_setting = "texture_categories/environment_streamable_nm",		mip_level = 2 },
			{ texture_setting = "texture_categories/environment_streamable_ma",		mip_level = 2 },
		},

		medium = {
			{ texture_setting = "texture_categories/environment_df",				mip_level = 1 },
			{ texture_setting = "texture_categories/environment_dfa",				mip_level = 1 },
			{ texture_setting = "texture_categories/environment_dfa1",				mip_level = 1 },
			{ texture_setting = "texture_categories/environment_gsm",				mip_level = 1 },
			{ texture_setting = "texture_categories/environment_nm",				mip_level = 1 },
			{ texture_setting = "texture_categories/environment_hm",				mip_level = 1 },
			{ texture_setting = "texture_categories/environment_hma",				mip_level = 1 },
			{ texture_setting = "texture_categories/environment_streamable_df",		mip_level = 1 },
			{ texture_setting = "texture_categories/environment_streamable_dfa",	mip_level = 1 },
			{ texture_setting = "texture_categories/environment_streamable_nm",		mip_level = 1 },
			{ texture_setting = "texture_categories/environment_streamable_ma",		mip_level = 1 },
		},

		high = {
			{ texture_setting = "texture_categories/environment_df",				mip_level = 0 },
			{ texture_setting = "texture_categories/environment_dfa",				mip_level = 0 },
			{ texture_setting = "texture_categories/environment_dfa1",				mip_level = 0 },
			{ texture_setting = "texture_categories/environment_gsm",				mip_level = 0 },
			{ texture_setting = "texture_categories/environment_nm",				mip_level = 0 },
			{ texture_setting = "texture_categories/environment_hm",				mip_level = 0 },
			{ texture_setting = "texture_categories/environment_hma",				mip_level = 0 },
			{ texture_setting = "texture_categories/environment_streamable_df",		mip_level = 0 },
			{ texture_setting = "texture_categories/environment_streamable_dfa",	mip_level = 0 },
			{ texture_setting = "texture_categories/environment_streamable_nm",		mip_level = 0 },
			{ texture_setting = "texture_categories/environment_streamable_ma",		mip_level = 0 },
		},
	},
}


GraphicsQuality = {
	lowest = {
		user_settings = {
			char_texture_quality = "low",
			env_texture_quality = "low",
			particles_quality = "lowest",
			use_physic_debris = false,
			sun_shadow_quality = "low",
			local_light_shadow_quality = "low",
			num_blood_decals = 0.0,
			animation_lod_distance_multiplier = 0.0,
			use_high_quality_fur = false,
			volumetric_fog_quality = "lowest",
			ambient_light_quality = "low",
			ao_quality = "off",
		},
		render_settings = {
			sun_shadows = false,
			max_shadow_casting_lights = 0,
			deferred_local_lights_cast_shadows = false,
			forward_local_lights_cast_shadows = false,
			lod_scatter_density = 0,
			fxaa_enabled = false,
			taa_enabled = false,
			dof_enabled = false,
			bloom_enabled = false,
			light_shafts_enabled = false,
			skin_material_enabled = false,
			motion_blur_enabled = false,
			low_res_transparency = true,
			
			sun_flare_enabled = false,
			ssr_enabled = false,
			ssr_high_quality = false,
			lens_quality_enabled = false,
			sharpen_enabled = false,
		},
	},

	low = {
		user_settings = {
			char_texture_quality = "low",
			env_texture_quality = "low",
			particles_quality = "low",
			use_physic_debris = false,
			sun_shadow_quality = "low",
			local_light_shadow_quality = "low",
			num_blood_decals = 10,
			animation_lod_distance_multiplier = 0.0,
			use_high_quality_fur = false,
			volumetric_fog_quality = "low",
			ambient_light_quality = "low",
			ao_quality = "off",
		},
		render_settings = {
			sun_shadows = true,
			max_shadow_casting_lights = 0,
			deferred_local_lights_cast_shadows = false,
			forward_local_lights_cast_shadows = false,
			lod_scatter_density = 0.25,
			fxaa_enabled = false,
			taa_enabled = false,
			dof_enabled = false,
			bloom_enabled = true,
			light_shafts_enabled = false,
			skin_material_enabled = false,
			motion_blur_enabled = false,
			low_res_transparency = true,
			
			sun_flare_enabled = false,
			ssr_enabled = false,
			ssr_high_quality = false,
			lens_quality_enabled = false,
			sharpen_enabled = false,
		},
	},

	medium = {
		user_settings = {
			char_texture_quality = "medium",
			env_texture_quality = "medium",
			particles_quality = "medium",
			use_physic_debris = true,
			sun_shadow_quality = "medium",
			local_light_shadow_quality = "medium",
			num_blood_decals = 25,
			animation_lod_distance_multiplier = 0.5,
			use_high_quality_fur = false,
			volumetric_fog_quality = "medium",
			ambient_light_quality = "high",
			ao_quality = "medium",
		},
		render_settings = {
			sun_shadows = true,
			max_shadow_casting_lights = 1,
			deferred_local_lights_cast_shadows = true,
			forward_local_lights_cast_shadows = true,
			lod_scatter_density = 0.5,
			fxaa_enabled = true,
			taa_enabled = false,
			dof_enabled = false,
			bloom_enabled = true,
			light_shafts_enabled = true,
			skin_material_enabled = false,
			motion_blur_enabled = true,
			low_res_transparency = true,
			
			sun_flare_enabled = true,
			ssr_enabled = false,
			ssr_high_quality = false,
			lens_quality_enabled = false,
			sharpen_enabled = false,
		},
	},

	high = {
		user_settings = {
			char_texture_quality = "high",
			env_texture_quality = "high",
			particles_quality = "high",
			use_physic_debris = true,
			sun_shadow_quality = "high",
			local_light_shadow_quality = "high",
			num_blood_decals = 50,
			animation_lod_distance_multiplier = 1,
			use_high_quality_fur = true,
			volumetric_fog_quality = "high",
			ambient_light_quality = "high",
			ao_quality = "high",
		},
		render_settings = {
			sun_shadows = true,
			max_shadow_casting_lights = 2,
			deferred_local_lights_cast_shadows = true,
			forward_local_lights_cast_shadows = true,
			lod_scatter_density = 1,
			fxaa_enabled = false,
			taa_enabled = true,
			dof_enabled = true,
			bloom_enabled = true,
			light_shafts_enabled = true,
			skin_material_enabled = true,
			motion_blur_enabled = true,
			low_res_transparency = false,
			
			sun_flare_enabled = true,
			ssr_enabled = true,
			ssr_high_quality = false,
			lens_quality_enabled = true,
			sharpen_enabled = true,
		},
	},

	extreme = {
		user_settings = {
			char_texture_quality = "high",
			env_texture_quality = "high",
			particles_quality = "extreme",
			use_physic_debris = true,
			sun_shadow_quality = "extreme",
			local_light_shadow_quality = "extreme",
			num_blood_decals = 100,
			animation_lod_distance_multiplier = 1,
			use_high_quality_fur = true,
			volumetric_fog_quality = "extreme",
			ambient_light_quality = "high",
			ao_quality = "extreme",
		},
		render_settings = {
			sun_shadows = true,
			max_shadow_casting_lights = 6,
			deferred_local_lights_cast_shadows = true,
			forward_local_lights_cast_shadows = true,
			lod_scatter_density = 1,
			fxaa_enabled = false,
			taa_enabled = true,
			dof_enabled = true,
			bloom_enabled = true,
			light_shafts_enabled = true,
			skin_material_enabled = true,
			motion_blur_enabled = true,
			low_res_transparency = false,
			
			sun_flare_enabled = true,
			ssr_enabled = true,
			ssr_high_quality = false,
			lens_quality_enabled = true,
			sharpen_enabled = true,
		},
	},

	custom = {
		is_custom = true,
		user_settings = {},
		render_settings = {},
	},
}
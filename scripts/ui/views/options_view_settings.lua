







local video_settings_definition = {
	
	{ widget_type = "title", text = "settings_view_header_display"},
	
	{ widget_type = "drop_down", callback = "cb_fullscreen", setup = "cb_fullscreen_setup", saved_value = "cb_fullscreen_saved_value", tooltip_text="tooltip_screen_mode" },
	{ widget_type = "drop_down", callback = "cb_resolutions", setup = "cb_resolutions_setup", saved_value = "cb_resolutions_saved_value", tooltip_text="tooltip_resolutions", name = "resolutions", ignore_upper_case = true },
	{ widget_type = "stepper", callback = "cb_minimize_on_alt_tab", setup = "cb_minimize_on_alt_tab_setup", saved_value = "cb_minimize_on_alt_tab_saved_value", tooltip_text="tooltip_minimize_on_alt_tab", name = "minimize_on_alt_tab" },
	{ widget_type = "slider", callback = "cb_fov", setup = "cb_fov_setup", saved_value = "cb_fov_saved_value", tooltip_text="tooltip_fov"},
	{ widget_type = "stepper", callback = "cb_vsync", setup = "cb_vsync_setup", saved_value = "cb_vsync_saved_value", condition = "cb_vsync_condition", tooltip_text="tooltip_vsync" },
	{ widget_type = "stepper", callback = "cb_max_stacking_frames", setup = "cb_max_stacking_frames_setup", saved_value = "cb_max_stacking_frames_saved_value", tooltip_text="tooltip_max_stacking_frames" },
	
	{ widget_type = "slider", callback = "cb_gamma", setup = "cb_gamma_setup", saved_value = "cb_gamma_saved_value", tooltip_text="tooltip_gamma", slider_image = { slider_image="gamma_settings_image_02", size={420,50} } },

	{ widget_type = "empty", size_y = 30},
	{ widget_type = "title", text = "settings_view_header_overall_quality"},
	
	{ widget_type = "stepper", callback = "cb_graphics_quality", setup = "cb_graphics_quality_setup", saved_value = "cb_graphics_quality_saved_value", tooltip_text="tooltip_graphics_quality", name = "graphics_quality_settings" },

	{ widget_type = "empty", size_y = 30},
	{ widget_type = "title", text = "settings_view_header_textures"},
	{ widget_type = "stepper", callback = "cb_char_texture_quality", setup = "cb_char_texture_quality_setup", saved_value = "cb_char_texture_quality_saved_value", tooltip_text="tooltip_char_texture_quality" },
	{ widget_type = "stepper", callback = "cb_env_texture_quality", setup = "cb_env_texture_quality_setup", saved_value = "cb_env_texture_quality_saved_value", tooltip_text="tooltip_env_texture_quality" },

	{ widget_type = "empty", size_y = 30},
	{ widget_type = "title", text = "settings_view_header_particles"},
	{ widget_type = "stepper", callback = "cb_particles_quality", setup = "cb_particles_quality_setup", saved_value = "cb_particles_quality_saved_value", tooltip_text="tooltip_particle_quality"},
	{ widget_type = "stepper", callback = "cb_particles_resolution", setup = "cb_particles_resolution_setup", saved_value = "cb_particles_resolution_saved_value", tooltip_text="tooltip_low_resolution_transparency"},
	{ widget_type = "stepper", callback = "cb_scatter_density", setup = "cb_scatter_density_setup", saved_value = "cb_scatter_density_saved_value", tooltip_text="tooltip_scatter_density" },
	{ widget_type = "slider", callback = "cb_blood_decals", setup = "cb_blood_decals_setup", saved_value = "cb_blood_decals_saved_value", tooltip_text="tooltip_blood_decals" },

	{ widget_type = "empty", size_y = 30},
	{ widget_type = "title", text = "settings_view_header_lighting"},
	{ widget_type = "stepper", callback = "cb_local_light_shadow_quality", setup = "cb_local_light_shadow_quality_setup", saved_value = "cb_local_light_shadow_quality_saved_value", tooltip_text="tooltip_local_light_shadows" },
	{ widget_type = "stepper", callback = "cb_sun_shadows", setup = "cb_sun_shadows_setup", saved_value = "cb_sun_shadows_saved_value", tooltip_text="tooltip_sun_shadows"},
	{ widget_type = "slider", callback = "cb_maximum_shadow_casting_lights", setup = "cb_maximum_shadow_casting_lights_setup", saved_value = "cb_maximum_shadow_casting_lights_saved_value", tooltip_text="tooltip_max_local_light_shadows" },
	{ widget_type = "stepper", callback = "cb_volumetric_fog_quality", setup = "cb_volumetric_fog_quality_setup", saved_value = "cb_volumetric_fog_quality_saved_value", tooltip_text="tooltip_volumetric_fog_quality"},
	{ widget_type = "stepper", callback = "cb_ambient_light_quality", setup = "cb_ambient_light_quality_setup", saved_value = "cb_ambient_light_quality_saved_value", tooltip_text="tooltip_ambient_light_quality"},
	{ widget_type = "slider", callback = "cb_auto_exposure_speed", setup = "cb_auto_exposure_speed_setup", saved_value = "cb_auto_exposure_speed_saved_value", tooltip_text="tooltip_auto_exposure" },

	{ widget_type = "empty", size_y = 30},
	{ widget_type = "title", text = "menu_settings_performance"},
	{ widget_type = "stepper", callback = "cb_fsr_enabled", setup = "cb_fsr_enabled_setup", saved_value = "cb_fsr_enabled_saved_value", condition = "cb_fsr_enabled_condition", tooltip_text="tooltip_fsr_enabled", disabled_tooltip_text = "tooltip_fsr_disabled", name = "fsr_enabled_settings" },
	{ widget_type = "drop_down", callback = "cb_fsr_quality", setup = "cb_fsr_quality_setup", saved_value = "cb_fsr_quality_saved_value", condition = "cb_fsr_quality_condition", tooltip_text="tooltip_fsr_quality", disabled_tooltip_text = "tooltip_fsr_disabled", indent_level = 1 },
	{ widget_type = "stepper", callback = "cb_fsr2_enabled", setup = "cb_fsr2_enabled_setup", saved_value = "cb_fsr2_enabled_saved_value", condition = "cb_fsr2_enabled_condition", tooltip_text = "tooltip_fsr2_enabled" },
	{ widget_type = "drop_down", callback = "cb_fsr2_quality", setup = "cb_fsr2_quality_setup", saved_value = "cb_fsr2_quality_saved_value", condition = "cb_fsr2_quality_condition", tooltip_text = "tooltip_fsr2_quality", indent_level = 1 },
	{ widget_type = "stepper", callback = "cb_dlss_enabled", setup = "cb_dlss_enabled_setup", saved_value = "cb_dlss_enabled_saved_value", condition = "cb_dlss_enabled_condition", tooltip_text = "tooltip_dlss_enabled", required_render_caps = {dlss_supported=true} },
	{ widget_type = "stepper", callback = "cb_dlss_frame_generation", setup = "cb_dlss_frame_generation_setup", saved_value = "cb_dlss_frame_generation_saved_value", condition = "cb_dlss_frame_generation_condition", tooltip_text = "tooltip_dlss_frame_generation", required_render_caps = {dlss_supported=true}, indent_level = 1 },
	{ widget_type = "drop_down", callback = "cb_dlss_super_resolution", setup = "cb_dlss_super_resolution_setup", saved_value = "cb_dlss_super_resolution_saved_value", condition = "cb_dlss_super_resolution_condition", tooltip_text = "tooltip_dlss_super_resolution", required_render_caps = {dlss_supported=true}, indent_level = 1 },
	{ widget_type = "drop_down", callback = "cb_reflex_low_latency", setup = "cb_reflex_low_latency_setup", saved_value = "cb_reflex_low_latency_saved_value", condition = "cb_reflex_low_latency_condition", tooltip_text = "tooltip_reflex_low_latency", required_render_caps = {reflex_supported=true} },
	{ widget_type = "drop_down", callback = "cb_reflex_framerate_cap", setup = "cb_reflex_framerate_cap_setup", saved_value = "cb_reflex_framerate_cap_saved_value", tooltip_text = "tooltip_reflex_framerate_cap", required_render_caps = {reflex_supported=true} },
	{ widget_type = "drop_down", callback = "cb_lock_framerate", setup = "cb_lock_framerate_setup", saved_value = "cb_lock_framerate_saved_value", tooltip_text="tooltip_lock_framerate", required_render_caps = {reflex_supported=false} },

	{ widget_type = "empty", size_y = 30},
	{ widget_type = "title", text = "settings_view_header_post_processing"},
	{ widget_type = "drop_down", callback = "cb_anti_aliasing", setup = "cb_anti_aliasing_setup", saved_value = "cb_anti_aliasing_saved_value",  condition = "cb_anti_aliasing_condition", tooltip_text="tooltip_anti_aliasing" },
	{ widget_type = "stepper", callback = "cb_sharpen", setup = "cb_sharpen_setup", saved_value = "cb_sharpen_saved_value", condition = "cb_sharpen_condition", tooltip_text="tooltip_sharpen" },
	{ widget_type = "stepper", callback = "cb_ssao", setup = "cb_ssao_setup", saved_value = "cb_ssao_saved_value", tooltip_text="tooltip_ssao" },
	{ widget_type = "stepper", callback = "cb_bloom", setup = "cb_bloom_setup", saved_value = "cb_bloom_saved_value", tooltip_text="tooltip_bloom" },
	{ widget_type = "stepper", callback = "cb_skin_shading", setup = "cb_skin_shading_setup", saved_value = "cb_skin_shading_saved_value", tooltip_text="tooltip_skin_shading" },
	{ widget_type = "stepper", callback = "cb_dof", setup = "cb_dof_setup", saved_value = "cb_dof_saved_value", tooltip_text="tooltip_dof"},
	{ widget_type = "stepper", callback = "cb_ssr", setup = "cb_ssr_setup", saved_value = "cb_ssr_saved_value", tooltip_text="tooltip_ssr" },
	{ widget_type = "stepper", callback = "cb_light_shafts", setup = "cb_light_shafts_setup", saved_value = "cb_light_shafts_saved_value", tooltip_text="tooltip_light_shafts" },
	
	{ widget_type = "stepper", callback = "cb_sun_flare", setup = "cb_sun_flare_setup", saved_value = "cb_sun_flare_saved_value", tooltip_text="tooltip_sun_flare" },
	{ widget_type = "stepper", callback = "cb_lens_quality", setup = "cb_lens_quality_setup", saved_value = "cb_lens_quality_saved_value", tooltip_text="tooltip_lens_quality" },
	{ widget_type = "stepper", callback = "cb_motion_blur", setup = "cb_motion_blur_setup", saved_value = "cb_motion_blur_saved_value", tooltip_text="tooltip_motion_blur" },

	{ widget_type = "empty", size_y = 30},
	{ widget_type = "title", text = "settings_view_header_other"},
	{ widget_type = "stepper", callback = "cb_physic_debris", setup = "cb_physic_debris_setup", saved_value = "cb_physic_debris_saved_value", tooltip_text="tooltip_physics_debris" },
	{ widget_type = "slider", callback = "cb_animation_lod_distance", setup = "cb_animation_lod_distance_setup", saved_value = "cb_animation_lod_distance_saved_value", tooltip_text="tooltip_animation_lod_distance"},

	{ widget_type = "empty", size_y = 30},
	
	
	
	
	
	
	
	
	
	
	
	
	
}

local subtitles_background_color_preview = Colors.get_color_table_with_alpha("black", UISettings.subtitles_background_alpha)

local function _update_slider_image_size(content, style, options_view)
	local text_padding = 5

	content.slider_image_base_size_x = content.slider_image_base_size_x or style.slider_image.size[1]
	content.slider_image_base_offset_x = content.slider_image_base_offset_x or style.slider_image.offset[1]
	content.slider_image_text_base_offset_x = content.slider_image_text_base_offset_x or style.slider_image_text.offset[1]

	local text = content.slider_image_text
	local text_width = UIUtils.get_text_width(options_view.ui_renderer, style.slider_image_text, text)
	style.slider_image.size[1] = text_width + (text_padding*2)
	
	local offset_x = text_width - content.slider_image_base_size_x + (text_padding*2)
	style.slider_image.offset[1] = content.slider_image_base_offset_x - offset_x
	style.slider_image_text.offset[1] = content.slider_image_text_base_offset_x - offset_x
end







local audio_settings_definition = {
	{ widget_type = "title", text = "settings_view_header_game_sound"},
	{ widget_type = "slider", callback = "cb_master_volume", setup = "cb_master_volume_setup", saved_value = "cb_master_volume_saved_value", tooltip_text="tooltip_master_volume" },
	{ widget_type = "slider", callback = "cb_music_bus_volume", setup = "cb_music_bus_volume_setup", saved_value = "cb_music_bus_volume_saved_value", tooltip_text="tooltip_music_volume" },
	
	
	{ widget_type = "stepper", setting_name = "mute_in_background",
		options = {
			{text = Localize("menu_settings_on"), value=true},
			{text = Localize("menu_settings_off"), value=false}
		},
	},

	{ widget_type = "empty", size_y = 30, show_only_with_voip = true},
	{ widget_type = "title", text = "settings_view_header_voice_communication", show_only_with_voip = true},
	{ widget_type = "stepper", callback = "cb_voip_enabled", setup = "cb_voip_enabled_setup", saved_value = "cb_voip_enabled_saved_value", tooltip_text="tooltip_voip_enabled", show_only_with_voip = true },
	{ widget_type = "stepper", callback = "cb_voip_push_to_talk", setup = "cb_voip_push_to_talk_setup", saved_value = "cb_voip_push_to_talk_saved_value", tooltip_text="tooltip_voip_push_to_talk", show_only_with_voip = true },
	{ widget_type = "slider", callback = "cb_voip_bus_volume", setup = "cb_voip_bus_volume_setup", saved_value = "cb_voip_bus_volume_saved_value", tooltip_text="tooltip_voip_volume", show_only_with_voip = true },

	{ widget_type = "empty", size_y = 30},
	{ widget_type = "title", text = "settings_view_header_other"},
	{ widget_type = "stepper", callback = "cb_sound_panning_rule", setup = "cb_sound_panning_rule_setup", saved_value = "cb_sound_panning_rule_saved_value", tooltip_text="tooltip_panning_rule" },
	{ widget_type = "stepper", callback = "cb_sound_quality", setup = "cb_sound_quality_setup", saved_value = "cb_sound_quality_saved_value", tooltip_text="tooltip_sound_quality" },
	{ widget_type = "stepper", callback = "cb_dynamic_range_sound", setup = "cb_dynamic_range_sound_setup", saved_value = "cb_dynamic_range_sound_saved_value", tooltip_text="tooltip_dynamic_range_sound" },
	{ widget_type = "stepper", setting_name = "sound_channel_configuration",
		value_set_function = function(content, style, value) Wwise.set_bus_config("ingame_mastering_channel", value) end,
		options = {
			{text = Localize("menu_settings_auto"), value=Wwise.AK_SPEAKER_SETUP_AUTO},
			{text = Localize("menu_settings_mono"), value=Wwise.AK_SPEAKER_SETUP_MONO},
			{text = Localize("menu_settings_stereo"), value=Wwise.AK_SPEAKER_SETUP_STEREO},
			{text = Localize("menu_settings_surround_5_1"), value=Wwise.AK_SPEAKER_SETUP_5POINT1},
			{text = Localize("menu_settings_surround_7_1"), value=Wwise.AK_SPEAKER_SETUP_7POINT1},
		},
	},

	{ widget_type = "stepper", callback = "cb_subtitles", setup = "cb_subtitles_setup", saved_value = "cb_subtitles_saved_value", tooltip_text="tooltip_subtitles" },
	{ widget_type = "slider", setting_name = "subtitles_background_opacity",
		value_set_function = function(content, style, value) subtitles_background_color_preview[1] = 2.55*value end,
		value_saved_function = function(content, style, value) subtitles_background_color_preview[1] = 2.55*value end,
		options = {
			min = 0,
			max = 100,
			decimals = 0,
		}
	},
	{ widget_type = "slider", setting_name = "subtitles_font_size",
		value_set_function = function(content, style, value, options_view)
			style.slider_image_text.font_size = value
			_update_slider_image_size(content, style, options_view)
		end,
		value_saved_function = function(content, style, value, options_view)
			style.slider_image.color = subtitles_background_color_preview 	
																			
			style.slider_image_text.font_size = value
			_update_slider_image_size(content, style, options_view)
		end,
		slider_image = { slider_image="rect_masked", size={420,50}, color=subtitles_background_color_preview },
		slider_image_text = { text=string.format("%s: %s", Localize("subtitle_name_witch_hunter"), Localize("pwh_activate_ability_zealot_03")), font_size=UISettings.subtitles_font_size, color=Colors.get_table("white") },
		options = {
			min = 16,
			max = 32,
			decimals = 0,
		}
	},
}


local audio_settings_definition_without_voip = {}
for i=1, #audio_settings_definition do
	local definition = audio_settings_definition[i]
	if not definition.show_only_with_voip then
		audio_settings_definition_without_voip[#audio_settings_definition_without_voip+1] = definition
	end
end








local gameplay_settings_definition = {




	{ widget_type = "title", text = "settings_view_header_input"},
	{ widget_type = "slider", callback = "cb_mouse_look_sensitivity", setup = "cb_mouse_look_sensitivity_setup", saved_value = "cb_mouse_look_sensitivity_saved_value", tooltip_text="tooltip_mouselook_sensitivity" },
	{ widget_type = "stepper", callback = "cb_mouse_look_invert_y", setup = "cb_mouse_look_invert_y_setup", saved_value = "cb_mouse_look_invert_y_saved_value", tooltip_text="tooltip_mouselook_invert_y" },
	{ widget_type = "stepper", callback = "cb_weapon_scroll_type", setup = "cb_weapon_scroll_type_setup", saved_value = "cb_weapon_scroll_type_saved_value", tooltip_text="tooltip_weapon_scroll_type" },
	{ widget_type = "stepper", callback = "cb_double_tap_dodge", setup = "cb_double_tap_dodge_setup", saved_value = "cb_double_tap_dodge_saved_value", tooltip_text="tooltip_double_tap_dodge"},
	{ widget_type = "stepper", callback = "cb_toggle_crouch", setup = "cb_toggle_crouch_setup", saved_value = "cb_toggle_crouch_saved_value", tooltip_text="tooltip_toggle_crouch" },
	{ widget_type = "slider", setting_name = "input_buffer", callback = "cb_input_buffer", setup = "cb_input_buffer_setup", saved_value = "cb_input_buffer_saved_value", tooltip_text="tooltip_input_buffer" },
	{ widget_type = "slider", setting_name = "priority_input_buffer", callback = "cb_priority_input_buffer", setup = "cb_priority_input_buffer_setup", saved_value = "cb_priority_input_buffer_saved_value", tooltip_text="tooltip_priority_input_buffer" },
	{ widget_type = "stepper", setting_name = "give_on_defend",
		options = {
			{text = Localize("menu_settings_on"), value=true},
			{text = Localize("menu_settings_off"), value=false}
		}
	},
	{ widget_type = "slider", setting_name = "social_wheel_delay",
		options = {
			min = 0.01,
			max = 0.5,
			decimals = 2,
		}
	},
	{ widget_type = "stepper", setting_name = "social_wheel_gamepad_layout",
		options = {
			{text = Localize("menu_settings_auto"), value="auto"},
			{text = Localize("menu_settings_always"), value="always"},
			{text = Localize("menu_settings_never"), value="never"},
		}
	},


	{ widget_type = "empty", size_y = 30},
	{ widget_type = "title", text = "settings_view_header_visual_effects"},
	{ widget_type = "stepper", setting_name = "head_bob",
		options = {
			{text = Localize("menu_settings_on"), value=true},
			{text = Localize("menu_settings_off"), value=false}
		}
	},
	{ widget_type = "drop_down", setting_name = "motion_sickness_hit",
		options = {
			{ text = Localize("menu_settings_normal"), value = "normal" },
			{ text = Localize("menu_settings_low"), value = "low" },
			{ text = Localize("menu_settings_lower"), value = "lower" },
			{ text = Localize("menu_settings_lowest"), value = "lowest" },
			{ text = Localize("menu_settings_off"), value = "off" },
		},
	},
	{ widget_type = "drop_down", setting_name = "motion_sickness_swing",
		options = {
			{ text = Localize("menu_settings_normal"), value = "normal" },
			{ text = Localize("menu_settings_low"), value = "low" },
			{ text = Localize("menu_settings_lower"), value = "lower" },
			{ text = Localize("menu_settings_lowest"), value = "lowest" },
			{ text = Localize("menu_settings_off"), value = "off" },
		},
	},
	{ widget_type = "drop_down", setting_name = "motion_sickness_misc_cam",
		options = {
			{ text = Localize("menu_settings_normal"), value = "normal" },
			{ text = Localize("menu_settings_no_career"), value = "no_career_camera" },
			{ text = Localize("menu_settings_no_dodge"), value = "no_dodge_camera" },
			{ text = Localize("menu_settings_no_player_hit"), value = "no_player_hit_camera" },
			{ text = Localize("menu_settings_no_misc"), value = "no_misc_camera" },
		},
	},
	{ widget_type = "stepper", setting_name = "camera_shake",
		options = {
			{text = Localize("menu_settings_on"), value=true},
			{text = Localize("menu_settings_off"), value=false}
		}
	},
	{ widget_type = "stepper", setting_name = "weapon_trails",
		options = {
			{ text = Localize("menu_settings_normal"), value = "normal" },
			{ text = Localize("menu_settings_no_crits"), value = "no_crits" },
			{ text = Localize("menu_settings_no_misc"), value = "none" },
		},
	},
	{ widget_type = "stepper", callback = "cb_player_outlines", setup = "cb_player_outlines_setup", saved_value = "cb_player_outlines_saved_value", tooltip_text="tooltip_outlines" },
	{ widget_type = "stepper", callback = "cb_minion_outlines", setup = "cb_minion_outlines_setup", saved_value = "cb_minion_outlines_saved_value", tooltip_text="tooltip_minion_outlines" },
	{ widget_type = "stepper", callback = "cb_blood_enabled", setup = "cb_blood_enabled_setup", saved_value = "cb_blood_enabled_saved_value", tooltip_text="tooltip_blood_enabled" },
	{ widget_type = "stepper", callback = "cb_screen_blood_enabled", setup = "cb_screen_blood_enabled_setup", saved_value = "cb_screen_blood_enabled_saved_value", tooltip_text="tooltip_screen_blood_enabled" },
	{ widget_type = "stepper", callback = "cb_dismemberment_enabled", setup = "cb_dismemberment_enabled_setup", saved_value = "cb_dismemberment_enabled_saved_value", tooltip_text="tooltip_dismemberment_enabled" },
	{ widget_type = "stepper", callback = "cb_ragdoll_enabled", setup = "cb_ragdoll_enabled_setup", saved_value = "cb_ragdoll_enabled_saved_value", tooltip_text="tooltip_ragdoll_enabled" },

	{ widget_type = "empty", size_y = 30},
	{ widget_type = "title", text = "settings_view_header_interface"},
	{ widget_type = "stepper", callback = "cb_enabled_pc_menu_layout",	setup = "cb_enabled_pc_menu_layout_setup", saved_value = "cb_enabled_pc_menu_layout_saved_value", tooltip_text="tooltip_enabled_pc_menu_layout"},
	{ widget_type = "stepper", setting_name = "play_intro_cinematic",
		options = {
			{text = Localize("menu_settings_on"), value=true},
			{text = Localize("menu_settings_off"), value=false}
		}
	},
	{ widget_type = "stepper", callback = "cb_chat_enabled", setup = "cb_chat_enabled_setup", saved_value = "cb_chat_enabled_saved_value", tooltip_text="tooltip_chat_enabled" },
	{ widget_type = "drop_down", callback = "cb_chat_font_size",	setup = "cb_chat_font_size_setup", saved_value = "cb_chat_font_size_saved_value", tooltip_text="tooltip_chat_font_size"},
	{ widget_type = "stepper", callback = "cb_clan_tag", setup = "cb_clan_tag_setup", saved_value = "cb_clan_tag_saved_value", tooltip_text="tooltip_clan_tag"},
	{ widget_type = "stepper", setting_name = "playerlist_build_privacy",
		options = {
			{text = Localize("visibility_friends"), value=PrivacyLevels["friends"]},
			{text = Localize("visibility_private"), value=PrivacyLevels["private"]},
			{text = Localize("visibility_public"), value=PrivacyLevels["public"]},
		}
	},
	{ widget_type = "empty", size_y = 30},
	{ widget_type = "title", text = "settings_view_header_hud_customization"},
	{ widget_type = "stepper", callback = "cb_enabled_gamepad_hud_layout",	setup = "cb_enabled_gamepad_hud_layout_setup", saved_value = "cb_enabled_gamepad_hud_layout_saved_value", tooltip_text="tooltip_enabled_gamepad_hud_layout"},
	{ widget_type = "stepper", callback = "cb_hud_custom_scale", setup = "cb_hud_custom_scale_setup", saved_value = "cb_hud_custom_scale_saved_value", tooltip_text="tooltip_hud_custom_scale" },
	{ widget_type = "slider", callback = "cb_hud_scale", setup = "cb_hud_scale_setup", saved_value = "cb_hud_scale_saved_value", tooltip_text="tooltip_hud_scale", callback_on_release = true, name = "hud_scale" },
	{ widget_type = "stepper", callback = "cb_hud_clamp_ui_scaling", setup = "cb_hud_clamp_ui_scaling_setup", saved_value = "cb_hud_clamp_ui_scaling_saved_value", tooltip_text="tooltip_hud_clamp_ui_scaling" },	
	{ widget_type = "stepper", callback = "cb_enabled_crosshairs",	setup = "cb_enabled_crosshairs_setup", saved_value = "cb_enabled_crosshairs_saved_value", tooltip_text="tooltip_enabled_crosshairs"},
	{ widget_type = "slider", callback = "cb_overcharge_opacity", setup = "cb_overcharge_opacity_setup", saved_value = "cb_overcharge_opacity_saved_value", tooltip_text="tooltip_overcharge_opacity"},
	{ widget_type = "stepper", setting_name = "numeric_ui",
		options = {
			{text = Localize("menu_settings_on"), value=true},
			{text = Localize("menu_settings_off"), value=false}
		}
	},
	
	{ widget_type = "drop_down", setting_name = "timed_block_hud_preference",
		options = {
			{text = Localize("menu_settings_on"), value = "has"},
			{text = Localize("menu_settings_off"), value = "never"},
			{text = Localize("menu_settings_always_on"), value = "always"},
		},
		tooltip_text = "tooltip_timed_block_hud_preference",
		menu_setting_name = "menu_settings_timed_block_hud_preference",
	},

	{ widget_type = "drop_down", setting_name = "timed_block_hud_style",
		options = {
			{text = Localize("menu_settings_gold"), value = "gold"},
			{text = Localize("menu_settings_silver"), value = "silver"},
			{text = Localize("menu_settings_blue"), value = "blue"},
		},
		tooltip_text = "tooltip_timed_block_hud_style",
		menu_setting_name = "menu_settings_timed_block_hud_style",
	},
	
	{ widget_type = "stepper", setting_name = "persistent_ammo_counter",
		options = {
			{text = Localize("menu_settings_on"), value=true},
			{text = Localize("menu_settings_off"), value=false}
		}
	},
	{ widget_type = "drop_down", setting_name = "crosshair_kill_confirm",
		options = {
			{text = Localize("menu_settings_off"), value = CrosshairKillConfirmSettingsGroups.off},
			{text = Localize("crosshair_kill_confirm_all"), value = CrosshairKillConfirmSettingsGroups.all},
			{text = Localize("crosshair_kill_confirm_elites_above"), value = CrosshairKillConfirmSettingsGroups.elites_above},
			{text = Localize("crosshair_kill_confirm_bosses_specials"), value = CrosshairKillConfirmSettingsGroups.bosses_specials},
			{text = Localize("crosshair_kill_confirm_elites_specials"), value = CrosshairKillConfirmSettingsGroups.elites_specials},
			{text = Localize("crosshair_kill_confirm_specials_only"), value = CrosshairKillConfirmSettingsGroups.specials_only},
		}
	},
	{ widget_type = "stepper", setting_name = "friendly_fire_crosshair",
		options = {
			{text = Localize("menu_settings_on"), value=true},
			{text = Localize("menu_settings_off"), value=false}
		}
	},
	{ widget_type = "stepper", setting_name = "friendly_fire_hit_marker",
		options = {
			{text = Localize("menu_settings_on"), value=true},
			{text = Localize("menu_settings_off"), value=false}
		}
	},












	{ widget_type = "empty", size_y = 30},
	{ widget_type = "title", text = "settings_view_header_twitch"},
	{ widget_type = "drop_down", callback = "cb_twitch_vote_time",	setup = "cb_twitch_vote_time_setup", saved_value = "cb_twitch_vote_time_saved_value", tooltip_text="tooltip_twitch_vote_time"},
	{ widget_type = "drop_down", callback = "cb_twitch_time_between_votes",	setup = "cb_twitch_time_between_votes_setup", saved_value = "cb_twitch_time_between_votes_saved_value", tooltip_text="tooltip_twitch_time_between_votes"},
	{ widget_type = "slider", callback = "cb_twitch_spawn_amount", setup = "cb_twitch_spawn_amount_setup", saved_value = "cb_twitch_spawn_amount_saved_value", tooltip_text="tooltip_twitch_spawn_amount", callback_on_release = true },
	{ widget_type = "stepper", setting_name = "twitch_disable_positive_votes",
		options = {
			{text = Localize("twitch_enable_positive_votes"), value = TwitchSettings.positive_vote_options.enable_positive_votes},
			{text = Localize("twitch_disable_giving_items"), value = TwitchSettings.positive_vote_options.disable_giving_items},
			{text = Localize("twitch_disable_positive_votes"), value = TwitchSettings.positive_vote_options.disable_positive_votes},
		}
	},
	{ widget_type = "stepper", setting_name = "twitch_disable_mutators",
		options = {
			{text = Localize("menu_settings_on"), value=true},
			{text = Localize("menu_settings_off"), value=false}
		},
		options = { 
			{text = Localize("menu_settings_on"), value=false},
			{text = Localize("menu_settings_off"), value=true}
		},
		menu_setting_name = "menu_settings_twitch_enable_mutators",
		tooltip_text = "tooltip_twitch_enable_mutators",
	},
	{ widget_type = "stepper", setting_name = "twitch_mutator_duration",
		options = {
			{text = Localize("percent_100"), value = 1.0},
			{text = Localize("percent_150"), value = 1.5},
			{text = Localize("percent_200"), value = 2.0},
		}
	},

	{ widget_type = "empty", size_y = 30},
	

	
	
	
	
}

local function get_slider_value(min, max, value)
	local range = max-min
	local norm_value = math.clamp(value, min, max)-min
	return norm_value/range
end

local function set_function(self, user_setting_name, widget_type, content, style, value_set_function)
	local new_value

	if widget_type == "slider" then
		new_value = content.value
	else
		local options_values = content.options_values
		local current_selection = content.current_selection
		new_value = options_values[current_selection]
	end
	local setting_type = content.definition.setting_type or "user_settings"
	self:_set_setting(setting_type, user_setting_name, new_value)
	value_set_function(content, style, new_value, self)
end

local function setup_function(self, user_setting_name, widget_type, options, definition)
	local setting_type = definition.setting_type or "user_settings"
	local default_value = DefaultUserSettings.get(setting_type, user_setting_name)

	local current_value
	if setting_type == "user_settings" then 
		current_value = Application.user_setting(user_setting_name)
	else
		current_value = Application.user_setting(setting_type, user_setting_name)
	end

	local menu_setting_name = definition.menu_setting_name
	if not menu_setting_name then
		menu_setting_name = "menu_settings_" .. user_setting_name
	end

	if widget_type == "slider" then
		local min = options.min
		local max = options.max
		local decimals = options.decimals
		local value = get_slider_value(min, max, current_value)

		return value, min, max, decimals, menu_setting_name, default_value
	else
		local selection
		local default_option

		for index, option in ipairs(options) do
			local value = option.value
			if value == current_value then
				selection = index
			end

			if value == default_value then
				default_option = index
			end
		end

		fassert(default_option, "Default value %q for %q does not exist in passed options table", tostring(default_value), user_setting_name)

		selection = selection or default_option

		return selection, options, menu_setting_name, default_option
	end
end

local function saved_value_function(self, user_setting_name, widget_type, widget, saved_function)
	local setting_type = widget.content.definition.setting_type or "user_settings"
	local saved_value = self:_get_setting(setting_type, user_setting_name)
	local default_value = DefaultUserSettings.get(setting_type, user_setting_name)
	if saved_value == nil then
		saved_value = default_value
	end
	local content = widget.content
	local style = widget.style

	if widget_type == "slider" then
		local min, max = content.min, content.max

		saved_value = math.clamp(saved_value, min, max)
		content.internal_value = get_slider_value(min, max, saved_value)
		content.value = saved_value
	else
		content.current_selection = (
			table.find(content.options_values, saved_value) or
			table.find(content.options_values, default_value)
		)
	end
	saved_function(content, style, saved_value, self)
end


local function generate_settings( settings_definition )
	for _, definition in pairs(settings_definition) do
		local setting_name = definition.setting_name
		if setting_name then
			local prefix = "cb_" .. setting_name

			local callback_name = prefix
			definition.callback = prefix

			local widget_type = definition.widget_type

			OptionsView[callback_name] = function(self, content, style)
				return set_function(self, setting_name, widget_type, content, style, definition.value_set_function or NOP)
			end
			local setup_function_name = prefix .. "_setup"
			definition.setup = setup_function_name

			OptionsView[setup_function_name] = function(self)
				return setup_function(self, setting_name, widget_type, definition.options, definition)
			end

			local saved_value_function_name = prefix .. "_saved_value"
			definition.saved_value = saved_value_function_name
			OptionsView[saved_value_function_name] = function(self, widget)
				return saved_value_function(self, setting_name, widget_type, widget, definition.value_saved_function or NOP)
			end

			if not definition.tooltip_text then
				definition.tooltip_text = "tooltip_" .. setting_name
			end
		end
	end
end

generate_settings( audio_settings_definition )
generate_settings( gameplay_settings_definition )
generate_settings( video_settings_definition )

local LightFX = rawget(_G, "LightFX")
local razerchroma_defined = rawget(_G, "RazerChroma")

if LightFX or RazerChroma then
	gameplay_settings_definition[#gameplay_settings_definition+1] = { widget_type = "empty", size_y = 30}
	gameplay_settings_definition[#gameplay_settings_definition+1] = { widget_type = "title", text = "settings_view_header_misc"}
end

if LightFX then
	gameplay_settings_definition[#gameplay_settings_definition+1] = { widget_type = "stepper", callback = "cb_alien_fx", setup = "cb_alien_fx_setup", saved_value = "cb_alien_fx_saved_value", tooltip_text="tooltip_alien_fx" }
end

if RazerChroma then
	gameplay_settings_definition[#gameplay_settings_definition+1] = { widget_type = "stepper", callback = "cb_razer_chroma", setup = "cb_razer_chroma_setup", saved_value = "cb_razer_chroma_saved_value", tooltip_text="tooltip_razer_chroma" }
end

gameplay_settings_definition[#gameplay_settings_definition+1] = { widget_type = "empty", size_y = 110}







local display_settings_definition = {
	{ widget_type = "empty", size_y = 30},
	{ widget_type = "title", text = "Monitor"},
}








local keybind_settings_definition = {

	

	
	{ widget_type = "title", text = "settings_view_header_movement"},
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "move_forward", actions = { "move_forward", "move_forward_pressed" } },
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "move_left", actions = { "move_left", "move_left_pressed" } },
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "move_back", actions = { "move_back", "move_back_pressed" } },
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "move_right", actions = { "move_right", "move_right_pressed" } },
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "jump_1", actions = { "jump_1", "dodge_hold" } },
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "jump_only", actions = { "jump_only"} },
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "dodge", actions = { "dodge"} },
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "crouch", actions = { "crouch", "crouching"} },
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "walk", actions = { "walk"} },

	{ widget_type = "empty", size_y = 30},
	{ widget_type = "title", text = "settings_view_header_combat"},
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "action_one", actions = { "action_one", "action_one_hold", "action_one_release", "action_one_mouse" } },
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "action_two", actions = { "action_two", "action_two_hold", "action_two_release" } },
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "weapon_reload", actions = { "weapon_reload", "weapon_reload_hold" } },
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "action_three", actions = { "action_three", "action_three_hold", "action_three_release" } },

	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "input_active_ability", actions = { "action_career", "action_career_hold", "action_career_release" } },
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "ping", actions = { "ping", "ping_hold", "ping_release"} },
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "ping_only", actions = { "ping_only" } },
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "social_wheel_only", actions = { "social_wheel_only", "social_wheel_only_hold", "social_wheel_only_release"} },
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "weapon_poses_only", actions = { "weapon_poses_only", "weapon_poses_only_hold", "weapon_poses_only_release"} }, 
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "social_wheel_page", actions = { "social_wheel_page" }},
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "photomode_only", actions = { "photomode_only", "photomode_only_hold", "photomode_only_release"} },
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "interact", actions = { "interact", "interacting" } },
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "wield_1", actions = { "wield_1"} },
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "wield_2", actions = { "wield_2"} },
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "wield_3", actions = { "wield_3"} },
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "wield_4", actions = { "wield_4"} },
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "wield_4_alt", actions = { "wield_4_alt"}, required_dlc = "shovel" }, 
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "wield_5", actions = { "wield_5"} },
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "wield_switch_1", actions = { "wield_switch", "wield_switch_1" } },
	
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "wield_next", actions = { "wield_next" } },
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "wield_prev", actions = { "wield_prev" } },
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "character_inspecting", actions = { "character_inspecting" } },
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "action_inspect", actions = { "action_inspect", "action_inspect_hold", "action_inspect_release" } },


	{ widget_type = "empty", size_y = 30},
	{ widget_type = "title", text = "settings_view_header_menu_hotkeys"},
	{ widget_type = "keybind", keymappings_key = "IngamePlayerListKeymaps", keybind_description = "ingame_player_list_pressed", actions = { "ingame_player_list_pressed", "ingame_player_list_held", "ingame_player_list_exit_1" } },
	{ widget_type = "keybind", keymappings_key = "IngameMenuKeymaps", keybind_description = "hotkey_map", actions = { "hotkey_map" } },
	{ widget_type = "keybind", keymappings_key = "IngameMenuKeymaps", keybind_description = "hotkey_inventory", actions = { "hotkey_inventory" } },
	{ widget_type = "keybind", keymappings_key = "IngameMenuKeymaps", keybind_description = "hotkey_loot", actions = { "hotkey_loot" } },
	{ widget_type = "keybind", keymappings_key = "IngameMenuKeymaps", keybind_description = "hotkey_hero", actions = { "hotkey_hero" } },
	{ widget_type = "keybind", keymappings_key = "IngameMenuKeymaps", keybind_description = "hotkey_store", actions = { "hotkey_store" } },
	{ widget_type = "keybind", keymappings_key = "IngameMenuKeymaps", keybind_description = "hotkey_achievements", actions = { "hotkey_achievements" } },
	{ widget_type = "keybind", keymappings_key = "IngameMenuKeymaps", keybind_description = "hotkey_weave_forge", actions = { "hotkey_weave_forge" } },
	{ widget_type = "keybind", keymappings_key = "IngameMenuKeymaps", keybind_description = "hotkey_weave_play", actions = { "hotkey_weave_play" } },
	{ widget_type = "keybind", keymappings_key = "IngameMenuKeymaps", keybind_description = "hotkey_weave_leaderboard", actions = { "hotkey_weave_leaderboard" } },
	{ widget_type = "keybind", keymappings_key = "IngameMenuKeymaps", keybind_description = "hotkey_deus_inventory", actions = { "hotkey_deus_inventory" } },
	
	
	
	
	
	

	{ widget_type = "empty", size_y = 30},
	{ widget_type = "title", text = "settings_view_header_multiplayer"},
	{ widget_type = "keybind", keymappings_key = "ChatControllerSettings", keybind_description = "voip_push_to_talk", actions = { "voip_push_to_talk" } },
	{ widget_type = "keybind", keymappings_key = "ChatControllerSettings", keybind_description = "activate_chat_input", actions = { "activate_chat_input" } },
	{ widget_type = "keybind", keymappings_key = "ChatControllerSettings", keybind_description = "execute_chat_input_1", actions = { "execute_chat_input_1" } },
	{ widget_type = "keybind", keymappings_key = "IngameMenuKeymaps", keybind_description = "ingame_vote_yes", actions = { "ingame_vote_yes" } },
	{ widget_type = "keybind", keymappings_key = "IngameMenuKeymaps", keybind_description = "ingame_vote_no", actions = { "ingame_vote_no" } },
	
	
	

	








	
	{ widget_type = "empty", size_y = 30},
	{ widget_type = "title", text = "settings_view_versus"},

	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "action_dark_pact_action_one", actions = { "dark_pact_action_one", "dark_pact_action_one_hold", "dark_pact_action_one_release" } },
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "action_dark_pact_action_two", actions = { "dark_pact_action_two", "dark_pact_action_two_hold", "dark_pact_action_two_release" } },
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "action_dark_pact_reload", actions = { "dark_pact_reload", "dark_pact_reload_hold" } },
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "action_versus_horde_ability", actions = { "versus_horde_ability" } },
	
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "action_dark_pact_interact", actions = { "dark_pact_interact" } },
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "action_dark_pact_climb_point", actions = { "dark_pact_climb_point" } },
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "action_ghost_mode_exit", actions = { "ghost_mode_exit" } },
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "vs_ghost_catch_up", actions = { "ghost_mode_enter" } },
	{ widget_type = "keybind", keymappings_key = "PlayerControllerKeymaps", keybind_description = "ping_only_movement", actions = { "ping_only_movement" } },
	
	
	
	{ widget_type = "empty", size_y = 30},
}

for i, keybind_setting in ipairs(keybind_settings_definition) do
	if not keybind_setting.keymappings_table_key then
		keybind_setting.keymappings_table_key = "win32"
	end
end

local ignore_keybind = {
	cursor = true,
	wield_scroll = true,
	look_raw = true,
	scroll_axis = true,

	look_raw_controller = true,
	move_controller = true,
	gamepad_left_axis = true,
	gamepad_right_axis = true,
	analog_input = true,
}








local gamepad_settings_definition = {
	{ widget_type = "empty", size_y = 30},
	{ widget_type = "gamepad_layout", bg_image = "controller_image_xb1", bg_image_size = { 1260, 400 }, bg_image2 = "controller_image_ps4", bg_image_size2 = { 1260, 440 } },
	{ widget_type = "stepper", callback = "cb_gamepad_layout", setup = "cb_gamepad_layout_setup", saved_value = "cb_gamepad_layout_saved_value", tooltip_text="tooltip_gamepad_layout", name = "gamepad_layout" },
	{ widget_type = "stepper", callback = "cb_gamepad_left_handed_enabled", setup = "cb_gamepad_left_handed_enabled_setup", saved_value = "cb_gamepad_left_handed_enabled_saved_value", tooltip_text="tooltip_gamepad_left_handed_enabled" },
	{ widget_type = "stepper", callback = "cb_gamepad_look_invert_y", setup = "cb_gamepad_look_invert_y_setup", saved_value = "cb_gamepad_look_invert_y_saved_value", tooltip_text="tooltip_gamepad_invert_y" },
	{ widget_type = "empty", size_y = 30 },
	{ widget_type = "slider", callback = "cb_gamepad_look_sensitivity", setup = "cb_gamepad_look_sensitivity_setup", saved_value = "cb_gamepad_look_sensitivity_saved_value", tooltip_text="tooltip_gamepad_look_sensitivity" },
	{ widget_type = "empty", size_y = 10 },
	{ widget_type = "slider", callback = "cb_gamepad_look_sensitivity_y", setup = "cb_gamepad_look_sensitivity_y_setup", saved_value = "cb_gamepad_look_sensitivity_y_saved_value", tooltip_text="tooltip_gamepad_look_sensitivity" },
	{ widget_type = "empty", size_y = 30 },
	{ widget_type = "slider", callback = "cb_gamepad_zoom_sensitivity", setup = "cb_gamepad_zoom_sensitivity_setup", saved_value = "cb_gamepad_zoom_sensitivity_saved_value", tooltip_text="tooltip_gamepad_zoom_sensitivity" },
	{ widget_type = "empty", size_y = 10 },
	{ widget_type = "slider", callback = "cb_gamepad_zoom_sensitivity_y", setup = "cb_gamepad_zoom_sensitivity_y_setup", saved_value = "cb_gamepad_zoom_sensitivity_y_saved_value", tooltip_text="tooltip_gamepad_zoom_sensitivity" },
	{ widget_type = "empty", size_y = 30 },
	{ widget_type = "stepper", callback = "cb_gamepad_auto_aim_enabled", setup = "cb_gamepad_auto_aim_enabled_setup", saved_value = "cb_gamepad_auto_aim_enabled_saved_value", tooltip_text="tooltip_gamepad_auto_aim_enabled" },
	{ widget_type = "stepper", callback = "cb_gamepad_acceleration_enabled", 	setup = "cb_gamepad_acceleration_enabled_setup", saved_value = "cb_gamepad_acceleration_enabled_saved_value", tooltip_text="tooltip_gamepad_acceleration_enabled" },
	{ widget_type = "stepper", callback = "cb_gamepad_rumble_enabled", 			setup = "cb_gamepad_rumble_enabled_setup", saved_value = "cb_gamepad_rumble_enabled_saved_value", tooltip_text="tooltip_gamepad_rumble_enabled_pc" },
	{ widget_type = "stepper", callback = "cb_gamepad_use_ps4_style_input_icons", setup = "cb_gamepad_use_ps4_style_input_icons_setup", saved_value = "cb_gamepad_use_ps4_style_input_icons_saved_value", tooltip_text="tooltip_gamepad_use_ps4_style_input_icons" },
}









local tobii_settings_definition
if rawget(_G, "Tobii") then
	tobii_settings_definition = {}
	local function add_stepper(name, tooltip_text)
		tobii_settings_definition[#tobii_settings_definition+1] = { widget_type = "stepper", callback = "cb_" .. name, setup = "cb_" .. name .. "_setup", saved_value = "cb_" .. name .. "_saved_value",  tooltip_text = tooltip_text }
	end
	local function add_slider(name, tooltip_text)
		tobii_settings_definition[#tobii_settings_definition+1] = { widget_type = "slider", callback = "cb_" .. name, setup = "cb_" .. name .. "_setup", saved_value = "cb_" .. name .. "_saved_value",  tooltip_text = tooltip_text }
	end
	tobii_settings_definition[#tobii_settings_definition+1] = { widget_type = "title", text = "settings_view_header_eyetracker" }
	add_stepper("tobii_eyetracking", "tooltip_tobii_eyetracking")
	add_stepper("tobii_extended_view", "tooltip_tobii_extended_view")
	add_slider("tobii_extended_view_sensitivity", "tooltip_tobii_extended_view_sensitivity")
	add_stepper("tobii_extended_view_use_head_tracking", "tooltip_tobii_extended_view_use_head_tracking")
	add_stepper("tobii_aim_at_gaze", "tooltip_tobii_aim_at_gaze")
	add_stepper("tobii_fire_at_gaze", "tooltip_tobii_fire_at_gaze")
	add_stepper("tobii_clean_ui", "tooltip_tobii_clean_ui")
end







local network_settings_definition = {
	{ widget_type = "title", text = "settings_view_matchmaking_display"},
	{ widget_type = "stepper", setting_name = "allow_occupied_hero_lobbies",
		options = {
			{text = Localize("menu_settings_on"), value=true},
			{text = Localize("menu_settings_off"), value=false}
		}
	},
	{ widget_type = "stepper", setting_name = "always_ask_hero_when_joining",
		options = {
			{text = Localize("menu_settings_on"), value=true},
			{text = Localize("menu_settings_off"), value=false}
		}
	},
	{ widget_type = "stepper", setting_name = "friend_join_mode",
		options = {
			{text = Localize("menu_settings_friend_join_setting_lobby_friends"), value = "lobby_friends"},
			{text = Localize("menu_settings_friend_join_setting_host_friends_only"), value = "host_friends_only"},
			{text = Localize("menu_settings_friend_join_setting_disabled"), value = "disabled"},
		}
	},

	{ widget_type = "empty", size_y = 30},
	{ widget_type = "title", text = "settings_view_header_other"},
	{ widget_type = "drop_down", callback = "cb_max_upload_speed", setup = "cb_max_upload_speed_setup", saved_value = "cb_max_upload_speed_saved_value", tooltip_text="tooltip_max_upload_speed"},
	{ widget_type = "stepper", callback = "cb_small_network_packets", setup = "cb_small_network_packets_setup", saved_value = "cb_small_network_packets_saved_value", tooltip_text="tooltip_small_network_packets"},
	{ widget_type = "drop_down", callback = "cb_max_quick_play_search_range", setup = "cb_max_quick_play_search_range_setup", saved_value = "cb_max_quick_play_search_range_saved_value", tooltip_text="tooltip_max_quick_play_search_range"},
	{ widget_type = "stepper", setting_name = "show_numerical_latency",
		options = {
			{text = Localize("menu_settings_on"), value=true},
			{text = Localize("menu_settings_off"), value=false}
		}
	},
}

generate_settings( network_settings_definition )


























































                                                                                                                      

local versus_settings_definition = {	
	{ widget_type = "title", text = "settings_view_versus_damage_feedback"},
	{ widget_type = "stepper", callback = "cb_vs_floating_damage",	setup = "cb_vs_floating_damage_setup", saved_value = "cb_vs_floating_damage_saved_value", tooltip_text="tooltip_vs_floating_damage"},
	{ widget_type = "stepper", callback = "cb_vs_hud_damage_feedback_in_world",	setup = "cb_vs_hud_damage_feedback_in_world_setup", saved_value = "cb_vs_hud_damage_feedback_in_world_saved_value", tooltip_text="tooltip_vs_hud_damage_feedback_in_world"},
	{ widget_type = "stepper", callback = "cb_vs_hud_damage_feedback_on_yourself",	setup = "cb_vs_hud_damage_feedback_on_yourself_setup", saved_value = "cb_vs_hud_damage_feedback_on_yourself_saved_value", tooltip_text="tooltip_vs_hud_damage_feedback_on_yourself"},
	{ widget_type = "stepper", callback = "cb_vs_hud_damage_feedback_on_teammates",	setup = "cb_vs_hud_damage_feedback_on_teammates_setup", saved_value = "cb_vs_hud_damage_feedback_on_yourself_saved_value", tooltip_text="tooltip_vs_hud_damage_feedback_on_teammates"},

	{ widget_type = "empty", size_y = 30},
	{ widget_type = "title", text = "settings_view_header_hud_customization"},
	{ widget_type = "stepper", setting_name = "toggle_pactsworn_help_ui", options = {
			{text = Localize("menu_settings_on"), value=true},
			{text = Localize("menu_settings_off"), value=false}
		},
	},
	{ widget_type = "stepper", setting_name = "toggle_pactsworn_overhead_name_ui", options = {
			{text = Localize("menu_settings_on"), value=true},
			{text = Localize("menu_settings_off"), value=false}
		},
	},
	{ widget_type = "stepper", setting_name = "toggle_versus_level_in_all_game_modes",
		options = {
			{text = Localize("menu_settings_on"), value=true},
			{text = Localize("menu_settings_off"), value=false}
		},
	},

	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
}
generate_settings( versus_settings_definition )



local needs_reload_settings = {
	"screen_resolution",
	"fullscreen",
	"borderless_fullscreen",
	"vsync",
	"gamma",
	"skin_material_enabled",
	"char_texture_quality",
	"env_texture_quality",
	"sun_shadows",
	"sun_shadow_quality",
	"taa_enabled",
	"graphics_quality",
	"adapter_index",
	"use_physic_debris",
	"max_shadow_casting_lights",
	"local_light_shadow_quality",
	"lod_object_multiplier",
	"lod_scatter_density",
	"dof_enabled",
	"ssr_enabled",
	"ssr_high_quality",
	"low_res_transparency",
	"volumetric_lighting_local_lights",
	"volumetric_lighting_local_shadows",
	"volumetric_data_size",
	"volumetric_extrapolation_high_quality",
	"volumetric_extrapolation_volumetric_shadows",
	"ambient_light_quality",
	"particles_quality",
	"ao_quality",
	"local_probes_enabled",
	"volumetric_fog_quality",
}

local needs_restart_settings = {
	"char_texture_quality",
	"env_texture_quality",
	"use_physic_debris",
	"use_baked_enemy_meshes", 
}

SettingsMenuNavigation = {
	"gameplay_settings",
	
	"video_settings",
	"audio_settings",
	"keybind_settings",
	"gamepad_settings",
	"network_settings",

}

TutorialSettingsMenuNavigation = {
	true, 
	true, 
	true, 
	true, 
	true, 
	true, 
	true, 
}

local title_button_definitions = {}
title_button_definitions[#title_button_definitions + 1] = UIWidgets.create_text_button("settings_button_1", "settings_view_gameplay", 18)

title_button_definitions[#title_button_definitions + 1] = UIWidgets.create_text_button("settings_button_3", "settings_view_video", 18)
title_button_definitions[#title_button_definitions + 1] = UIWidgets.create_text_button("settings_button_4", "settings_view_sound", 18)
title_button_definitions[#title_button_definitions + 1] = UIWidgets.create_text_button("settings_button_5", "settings_view_keybind", 18)
title_button_definitions[#title_button_definitions + 1] = UIWidgets.create_text_button("settings_button_6", "settings_view_gamepad", 18)






title_button_definitions[#title_button_definitions + 1] = UIWidgets.create_text_button("settings_button_7", "settings_view_network", 18)


if rawget(_G, "Tobii") then
	title_button_definitions[#title_button_definitions+1] = UIWidgets.create_text_button("settings_button_8", "settings_view_eyetracking", 18)
	SettingsMenuNavigation[#SettingsMenuNavigation+1] = "tobii_eyetracking_settings"
end


	title_button_definitions[#title_button_definitions + 1] = UIWidgets.create_text_button("settings_button_10", "settings_view_versus", 18)
	SettingsMenuNavigation[#SettingsMenuNavigation+1] = "versus_settings"









return {
	video_settings_definition = video_settings_definition,
	audio_settings_definition = audio_settings_definition,
	audio_settings_definition_without_voip = audio_settings_definition_without_voip,
	gameplay_settings_definition = gameplay_settings_definition,
	display_settings_definition = display_settings_definition,
	keybind_settings_definition = keybind_settings_definition,
	gamepad_settings_definition = gamepad_settings_definition,
	tobii_settings_definition = tobii_settings_definition,
	network_settings_definition = network_settings_definition,

	versus_settings_definition = versus_settings_definition,	

	needs_restart_settings = needs_restart_settings,
	needs_reload_settings = needs_reload_settings,
	ignore_keybind = ignore_keybind,
	title_button_definitions = title_button_definitions,
}
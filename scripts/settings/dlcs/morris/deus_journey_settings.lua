AvailableJourneyOrder = {"journey_ruin", "journey_cave", "journey_ice", "journey_citadel"}

DeusJourneyCycleGods = DeusJourneyCycleGods or {
	"nurgle",
	"tzeentch",
	"khorne",
	"slaanesh"
}

DeusJourneySettings = DeusJourneySettings or {
	journey_ruin = {
		display_name = "journey_ruin_name",
		description = "journey_ruin_desc",

		
		level_image = "morris_level_icon_01",
		video_settings = {
			material_name = "video_default",
			resource = "video/area_videos/morris/area_video_morris",
		},
	},
	journey_cave = {
		display_name = "journey_cave_name",
		description = "journey_cave_desc",
		required_journeys = {
			"journey_ruin",
		},

		
		level_image = "morris_level_icon_03",
		video_settings = {
			material_name = "video_default",
			resource = "video/area_videos/morris/area_video_morris",
		},
	},
	journey_ice = {
		display_name = "journey_ice_name",
		description = "journey_ice_desc",
		required_journeys = {
			"journey_cave",
		},

		
		level_image = "morris_level_icon_02",
		video_settings = {
			material_name = "video_default",
			resource = "video/area_videos/morris/area_video_morris",
		},
	},
	journey_citadel = {
		display_name = "journey_citadel_name",
		description = "journey_citadel_desc",
		required_journeys = {
			"journey_ice",
		},

		
		level_image = "morris_level_icon_04",
		video_settings = {
			material_name = "video_default",
			resource = "video/area_videos/morris/area_video_morris",
		},
	},
}

DeusJourneySettings.default = table.clone(DeusJourneySettings.journey_ruin)
DeusJourneySettings.default.default = true

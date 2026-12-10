local settings = DLCSettings.steak

settings.pickups = {
	crater_painting = {
		crater_painting = {
			unit_name = "units/weapons/player/pup_crater_painting/pup_crater_painting",
			type = "crater_painting",
			spawn_weighting = 1,
			only_once = true,
			individual_pickup = true,
			hide_on_pickup = true,
			hud_description = "interaction_crater_painting",
			pickup_sound_event = "hud_pickup_painting_piece",
			local_pickup_sound = true,
			debug_pickup_category = "special",
			can_spawn_func = function(params, is_debug_spawn)
				return true
			end
		},
	},
	crater_pendant = {
		crater_pendant = {
			unit_name = "units/weapons/player/pup_cameo_pendant/pup_crater_cameo_pendant",
			type = "crater_pendant",
			spawn_weighting = 1,
			only_once = true,
			individual_pickup = true,
			hide_on_pickup = true,
			hud_description = "crater_pendant",
			pickup_sound_event = "hud_pickup_painting_piece",
			local_pickup_sound = true,
			debug_pickup_category = "special",
			can_spawn_func = function(params, is_debug_spawn)
				return true
			end
		},
	},
}


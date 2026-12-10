
OutlineSettingsVS = OutlineSettingsVS or {}

OutlineSettingsVS.colors = {
	ally = {
		color = {255, 72, 95, 143},
		pulsate = false,
		pulse_multiplier = 50,
	},
	hero_healthy = {
		color = {255, 33, 106, 34},
		pulsate = false,
		pulse_multiplier = 50,
	},
	hero_hurt = {
		color = {255, 177, 144, 31},
		pulsate = false,
		pulse_multiplier = 50,
	},
	hero_dying = {
		color = {255, 139, 0,	0},
		pulsate = false,
		pulse_multiplier = 15,
	},
}

OutlineSettingsVS.templates = {
	horde_ability = {
		priority = 15,
		method = "ai_alive",
		outline_color = OutlineSettingsVS.colors.ally,
		flag = OutlineSettings.flags.non_wall_occluded,
	},
}



for name, settings in pairs(OutlineSettingsVS.colors) do
	settings.name = name
end
local local_backend_available = false





local_backend_available = true 

BackendSettings = BackendSettings or {}
















BackendSettings.prod_steam_playfab = {
	environment = rawget(_G, "Backend") and Backend.ENV_STAGE,

	allow_local = local_backend_available, 
	allow_tutorial = true,
	enable_sessions = false,
	title_id = "5107",
	implementation = "playfab",
	is_prod = true,
}





BackendSettings.stage_steam_playfab = {
	environment = rawget(_G, "Backend") and Backend.ENV_STAGE,
	allow_local = local_backend_available,
	allow_tutorial = true,
	enable_sessions = false,
	title_id = "9928",
	implementation = "playfab",
}





BackendSettings.dev_steam_playfab = {
	environment = rawget(_G, "Backend") and Backend.ENV_STAGE,
	allow_local = local_backend_available,
	allow_tutorial = true,
	enable_sessions = false,
	title_id = "6599",
	implementation = "playfab",
}

BackendSettings.morris_dev_steam_playfab = {
	environment = rawget(_G, "Backend") and Backend.ENV_STAGE,
	allow_local = local_backend_available,
	allow_tutorial = true,
	enable_sessions = false,
	title_id = "9C780",
	implementation = "playfab",
}

BackendSettings.carousel_steam_playfab = {
	environment = rawget(_G, "Backend") and Backend.ENV_STAGE,
	allow_local = local_backend_available,
	allow_tutorial = true,
	enable_sessions = false,
	title_id = "D537D",
	implementation = "playfab",
}





BackendSettings.morris_beta_steam_playfab = {
    environment = rawget(_G, "Backend") and Backend.ENV_STAGE,
    allow_local = local_backend_available,
    allow_tutorial = false,
    enable_sessions = false,
    title_id = "834AF",
    implementation = "playfab",
}

BackendSettings.morris_casual_steam_playfab = {
	environment = rawget(_G, "Backend") and Backend.ENV_STAGE,
	allow_local = local_backend_available,
	allow_tutorial = false,
	enable_sessions = false,
	title_id = "9D268",
	implementation = "playfab",
}





BackendSettings.cat_steam_playfab = {
	environment = rawget(_G, "Backend") and Backend.ENV_STAGE,
	allow_local = local_backend_available,
	allow_tutorial = true,
	enable_sessions = false,
	title_id = "CF97B",
	implementation = "playfab",
}





BackendSettings.beta_steam_playfab = {
	environment = rawget(_G, "Backend") and Backend.ENV_STAGE,
	allow_local = false,
	allow_tutorial = true,
	enable_sessions = false,
	title_id = "471E2",
	implementation = "playfab",
}





BackendSettings.stage_xbone_playfab = {
	environment = rawget(_G, "Backend") and Backend.ENV_STAGE,
	allow_local = false,
	allow_tutorial = true,
	enable_sessions = false,
	title_id = "66427",
	implementation = "playfab",
}

BackendSettings.prod_xbone_playfab = {
	environment = rawget(_G, "Backend") and Backend.ENV_STAGE,
	allow_local = false,
	allow_tutorial = true,
	enable_sessions = false,
	title_id = "4d1e",
	implementation = "playfab",
	is_prod = true,
}

BackendSettings.dev_xbone_playfab = {
	environment = rawget(_G, "Backend") and Backend.ENV_STAGE,
	allow_local = false,
	allow_tutorial = true,
	enable_sessions = false,
	title_id = "f844",
	implementation = "playfab",
}

BackendSettings.morris_dev_xbone_playfab = {
	environment = rawget(_G, "Backend") and Backend.ENV_STAGE,
	allow_local = false,
	allow_tutorial = true,
	enable_sessions = false,
	title_id = "B8F9E",
	implementation = "playfab",
}





BackendSettings.dev_ps4_playfab = {
	environment = rawget(_G, "Backend") and Backend.ENV_STAGE,
	allow_local = false,
	allow_tutorial = true,
	enable_sessions = false,
	title_id = "9050",
	implementation = "playfab",
}

BackendSettings.stage_ps4_playfab = {
	environment = rawget(_G, "Backend") and Backend.ENV_STAGE,
	allow_local = false,
	allow_tutorial = true,
	enable_sessions = false,
	title_id = "36F45",
	implementation = "playfab",
}

BackendSettings.prod_ps4_playfab = {
	environment = rawget(_G, "Backend") and Backend.ENV_STAGE,
	allow_local = false,
	allow_tutorial = true,
	enable_sessions = false,
	title_id = "60f3",
	implementation = "playfab",
	is_prod = true,
}

BackendSettings.morris_dev_ps4_playfab = {
	environment = rawget(_G, "Backend") and Backend.ENV_STAGE,
	allow_local = false,
	allow_tutorial = true,
	enable_sessions = false,
	title_id = "D54E0",
	implementation = "playfab",
}
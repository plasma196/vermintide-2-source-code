local settings = DLCSettings.store

settings.interactions = {
	"store_access",
}

settings.interactions_filenames = {
	"scripts/settings/store_interactions",
}

settings.backend_interfaces = {
	peddler = {
		playfab_class = "BackendInterfacePeddlerPlayFab",
		playfab_file = "scripts/managers/backend_playfab/backend_interface_peddler_playfab",
		ignore_on_dedicated_server = true,
	}
}

settings.backend_localizations = {
	peddler = {
		["en"] = "store_localization_en",
		["fr"] = "store_localization_fr",
		["br-pt"] = "store_localization_br-pt",
		["de"] = "store_localization_de",
		["ja"] = "store_localization_ja",
		["es"] = "store_localization_es",
		["it"] = "store_localization_it",
		["pl"] = "store_localization_pl",
		["ru"] = "store_localization_ru",
		["zh"] = "store_localization_zh",
	}
}

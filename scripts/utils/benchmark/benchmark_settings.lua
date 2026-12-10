require "scripts/settings/level_settings"




 

BenchmarkSettings = {
	cycle_time = 90,
	initial_cycle_time = 30,
	bot_selection_timer = 3,
	auto_host_level = "military",
	is_story_based = true,
	cycle_views = true,
	cycle_view_time = 30,
	main_path_teleport_time = 2,
	destroy_close_enemies_timer = 90,
	destroy_close_enemies_radius = 20,
	initial_overview_time = math.huge, 
	overview_duration = 10,
	overview_downtime = 60,
	bot_power_level_override = nil, 
	bot_damage_multiplier = 5, 
	game_seed = 846387,
	debug = false,
	attract_benchmark = false,

	parameters = {
		player_invincible = true,
		infinite_ammo = true,
		
		disable_pack_master = true,
		disable_gutter_runner = true,
		
		
		screen_space_player_camera_reactions = false,
		hide_fps = true,
		disable_debug_draw = true,
      	disable_intro_trailer = true,
      	force_steam = true,
      	network_debug_connections = false,
      	network_log_messages = false,
      	network_debug = false,
      	spawn_empty_chest =  true,
      	debug_interactions = false,
      	hide_version_info = true,
      	honduras_demo = false,
      	disable_tutorial_at_start = true,
	},

	attract_mode_settings = {
		display_name = "intel_loading_screen_attract_mode",
		loading_screen_wwise_events = {},
	},

	benchmark_mode_settings = {
		display_name = "intel_loading_screen_benchmark_mode",
		loading_screen_wwise_events = {},
	},	
}

local function setup_parameters(parameters)
	for parameter, value in pairs( parameters ) do
		Development.set_parameter(parameter, value)
		script_data[parameter] = value
	end
end

local function override_display_name( mode_settings )
	local level_key = BenchmarkSettings.auto_host_level
	local level_settings = LevelSettings[level_key]
	level_settings.display_name = mode_settings.display_name
	level_settings.loading_screen_wwise_events = mode_settings.loading_screen_wwise_events
	script_data.no_loading_screen_tip_texts = true
end

local function override_development_parameter_func(parameters)
	local development_parameter = function(param)
		return parameters[param]
	end

	Development.parameter = development_parameter
end

local DEMO_MODE = false
local args = { Application.argv() }
for _, arg in pairs( args ) do

	if arg == "-attract-mode"  then
		LAUNCH_MODE = "attract"
		Development.set_parameter("attract_mode",  true)
		setup_parameters(BenchmarkSettings.parameters)
		override_display_name( BenchmarkSettings.attract_mode_settings )
		break
	end

	if arg == "-benchmark-mode" then
		LAUNCH_MODE = "attract_benchmark"
		BenchmarkSettings.attract_benchmark = true
		BenchmarkSettings.parameters.hide_fps = false
		BenchmarkSettings.parameters.show_fps = true
		BenchmarkSettings.parameters.attract_mode = true
		BenchmarkSettings.parameters.skip_start_screen = true
		override_display_name( BenchmarkSettings.benchmark_mode_settings )
		override_development_parameter_func(BenchmarkSettings.parameters)
		break
	end

	if arg == "-demo-mode" then
		DEMO_MODE = true
	end

end


function BenchmarkSettings.demo_mode_overrides()

	
	if DEMO_MODE then
		print("Entering demo mode")
		for setting_name, setting in pairs( PackSpawningSettings ) do
			setting.area_density_coefficient = setting.area_density_coefficient * 0.75		
		end

		for setting_name, setting in pairs( BreedPacks ) do
			if setting.patrol_overrides then
				setting.patrol_overrides.patrol_chance = 0
			end
		end		

		SpecialsSettings.chaos.breeds = { "skaven_pack_master", "skaven_gutter_runner", "skaven_warpfire_thrower" } 

	end	
end

local PlayFabClientApi = require("PlayFab.PlayFabClientApi")

BackendInterfaceStatisticsPlayFab = class(BackendInterfaceStatisticsPlayFab)

function BackendInterfaceStatisticsPlayFab:update(dt)
end

function BackendInterfaceStatisticsPlayFab:init(mirror)
	self._mirror = mirror
	self._request_queue = mirror:request_queue()

	local success_callback = function(result)
		print("Player statistics loaded!")
		local stats = result.FunctionResult
		self._mirror:set_stats(stats)

		self._ready = true
	end

	local request = {
		FunctionName = "loadPlayerStatistics"
	}

	
	self._request_queue:enqueue(request, success_callback)
end

function BackendInterfaceStatisticsPlayFab:ready()
	return self._ready
end

function BackendInterfaceStatisticsPlayFab:get_stats()
	return self._mirror:get_stats()
end



local function flatten_stats(stats)
	local flattened_stats = {}

	for _, stat in pairs(stats) do
		if stat.value == nil then
			table.append(flattened_stats, flatten_stats(stat))
		else
			flattened_stats[#flattened_stats + 1] = stat
		end
	end

	return flattened_stats
end





local function filter_stats(stats)
	local filtered_stats = {}

	for _, stat in pairs(stats) do
		local d_name = stat.database_name
		local p_value = stat.persistent_value
		
		if d_name and type(p_value) == "number" and stat.dirty then
			filtered_stats[#filtered_stats + 1] = stat
		end
	end

	return filtered_stats
end

function BackendInterfaceStatisticsPlayFab:clear_dirty_flags( stats )
	for _, stat in pairs(stats) do
		stat.dirty = false
	end
end

function BackendInterfaceStatisticsPlayFab:save()
	local player_manager = Managers.player
	print("---------------------- BackendInterfaceStatisticsPlayFab:save ----------------------")
	if not player_manager then
		print("[BackendInterfaceStatisticsPlayFab] No player manager, skipping saving statistics...")
		return false
	end

	local player = player_manager:local_player()

	if not player then
		print("[BackendInterfaceStatisticsPlayFab] No player found, skipping saving statistics...")
		return false
	end

	local player_stats_id = player:stats_id()
	local player_stats = Managers.player:statistics_db():get_all_stats(player_stats_id)
	local stats_to_save = filter_stats(flatten_stats(player_stats))

	player_manager:set_stats_backend(player)

	self._stats_to_save = stats_to_save
end

function BackendInterfaceStatisticsPlayFab:save_explicit(stats_id, statistics_db)
	print("---------------------- BackendInterfaceStatisticsPlayFab:save ----------------------")
	if not statistics_db then
		print("[BackendInterfaceStatisticsPlayFab] No statistics_db provided, skipping saving statistics...")
		return false
	end

	if not stats_id then
		print("[BackendInterfaceStatisticsPlayFab] No stats_id provided, skipping saving statistics...")
		return false
	end

	local player_stats = statistics_db:get_all_stats(stats_id)
	local stats_to_save = filter_stats(flatten_stats(player_stats))
	self._stats_to_save = stats_to_save

	local backend_stats = {}
	statistics_db:generate_backend_stats(stats_id, backend_stats)
	Managers.backend:set_stats(backend_stats)
end

function BackendInterfaceStatisticsPlayFab:save_state_completed_achievements(state_completed_achievements)
	self._state_completed_achievements = state_completed_achievements
end

function BackendInterfaceStatisticsPlayFab:clear_saved_stats()
	self._state_completed_achievements = nil
	self._stats_to_save = nil
	Managers.player:statistics_db():apply_persistant_stats()
end

function BackendInterfaceStatisticsPlayFab:get_stat_save_request()
	local stats_to_save = self._stats_to_save or {}
	local state_completed_achievements = self._state_completed_achievements
	
	if (not stats_to_save or table.is_empty(stats_to_save))
		and (not state_completed_achievements or table.is_empty(state_completed_achievements))
	then
		print("[BackendInterfaceStatisticsPlayFab] No modified player statistics or achievements to save...")
		return false
	end

	local request = {
		FunctionName = "savePlayerStatistics3",
		FunctionParameter = {
			stats = stats_to_save,
			completed_achievements = state_completed_achievements,
		}
	}

	return request, stats_to_save
end

function BackendInterfaceStatisticsPlayFab:get_achievement_reward_levels()
	local achievement_reward_levels = self._mirror:get_read_only_data("achievement_reward_levels")
	if achievement_reward_levels then
		achievement_reward_levels = cjson.decode(achievement_reward_levels)
		return achievement_reward_levels
	end
end

function BackendInterfaceStatisticsPlayFab:get_achievement_reward_level(achievement_id)
	local achievement_reward_levels = self._mirror:get_read_only_data("achievement_reward_levels")
	if achievement_reward_levels then
		achievement_reward_levels = cjson.decode(achievement_reward_levels)
		return achievement_reward_levels[achievement_id]
	end
end


function BackendInterfaceStatisticsPlayFab:reset()
	local player_manager = Managers.player

	if not player_manager then
		print("[BackendInterfaceStatisticsPlayFab] No player manager, skipping resetting statistics...")
		return false
	end

	local player = player_manager:local_player()

	if not player then
		print("[BackendInterfaceStatisticsPlayFab] No player found, skipping resetting statistics...")
		return false
	end

	local player_stats_id = player:stats_id()
	local stats_database = Managers.player:statistics_db()
	local player_stats = stats_database:get_all_stats(player_stats_id)
	local player_stats_flattened = flatten_stats(player_stats)
	local stats_to_reset = {}

	for name, properties in pairs(player_stats_flattened) do
		if properties.database_name and properties.source == nil then
			stats_to_reset[#stats_to_reset + 1] = properties.database_name
		end
	end

	local request = {
		FunctionName = "devResetPlayerStatistics",
		FunctionParameter = {
			stats = stats_to_reset
		}
	}

	local success_callback = function(result)
		print("[BackendInterfaceStatisticsPlayFab] Player statistics resetted!")
	end

	self._request_queue:enqueue(request, success_callback)
end

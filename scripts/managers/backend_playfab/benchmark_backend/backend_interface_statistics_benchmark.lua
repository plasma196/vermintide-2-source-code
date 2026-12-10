BackendInterfaceStatisticsBenchmark = class(BackendInterfaceStatisticsBenchmark)

function BackendInterfaceStatisticsBenchmark:update(dt)
end

function BackendInterfaceStatisticsBenchmark:init(mirror)
end

function BackendInterfaceStatisticsBenchmark:ready()
	return true
end

function BackendInterfaceStatisticsBenchmark:get_stats()
	return {}
end

function BackendInterfaceStatisticsBenchmark:clear_dirty_flags( stats )
end

function BackendInterfaceStatisticsBenchmark:save()
end

function BackendInterfaceStatisticsBenchmark:clear_saved_stats()
end

function BackendInterfaceStatisticsBenchmark:get_stat_save_request()
	return nil
end


function BackendInterfaceStatisticsBenchmark:reset()
end

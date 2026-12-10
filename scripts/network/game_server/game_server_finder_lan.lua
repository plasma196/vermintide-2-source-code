GameServerFinderLan = class(GameServerFinderLan)

function GameServerFinderLan:init()
end

function GameServerFinderLan:destroy()
end

function GameServerFinderLan:refresh()
end

function GameServerFinderLan:set_search_type(search_type)
end

function GameServerFinderLan:add_to_favorites(ip, connection_port, query_port)
end

function GameServerFinderLan:remove_from_favorites(ip, connection_port, query_port)
end

function GameServerFinderLan:add_filter_requirements(requirements, skip_verify_lobby_data)
end

function GameServerFinderLan:servers()
	return {}
end

function GameServerFinderLan:is_refreshing()
	return false
end

function GameServerFinderLan:update(dt)
end
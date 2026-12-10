




local TYPES_LOOKUP = {
	NUMBER = "number",
	JSON = "json",
	STRING = "string",
	BOOLEAN = "boolean",
}

local TYPE_PARSE_FUNC = {
	number = tonumber,
	json = cjson.decode,
	boolean = to_boolean
}

local function parseUserData(data, key, data_type)


	local value = data[key]
	if value == nil and key ~= "client_version" then

		return
	end

	
	if type(value) == "table" and value.Value ~= nil then
		value = value.Value
		if value == nil then

			return
		elseif type(value) == "table" then

			return
		end
	end

	
	if data_type == TYPES_LOOKUP.STRING then
		return value
	end

	
	if data_type == TYPES_LOOKUP.JSON and type(value) == "table" then
		return value
	end

	
	
	return TYPE_PARSE_FUNC[data_type](value)
end

local function parseTitleData(data, key, data_type)


	local value = data[key]
	if value == nil and key ~= "client_version" then

		return
	end

	
	if data_type == TYPES_LOOKUP.STRING then
		return value
	end

	
	if data_type == TYPES_LOOKUP.JSON and type(value) == "table" then
		return value
	end

	
	
	return TYPE_PARSE_FUNC[data_type](value)
end


local function parse_data_value(data, key, data_type)


	local value = data[key]
	if value == nil and key ~= "client_version" then

		return
	end

	
	if type(value) == "table" and value.Value ~= nil then
		value = value.Value
		if value == nil then

			return
		elseif type(value) == "table" then

			return
		end
	end

	
	if data_type == TYPES_LOOKUP.STRING then
		return value
	end

	
	if data_type == TYPES_LOOKUP.JSON and type(value) == "table" then
		return value
	end

	
	
	return TYPE_PARSE_FUNC[data_type](value)
end

return {
	TYPES_LOOKUP,
	parseUserData,
	parseTitleData,
	parse_data_value,
}
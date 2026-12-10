RestTransportManagerOffline = class(RestTransportManagerOffline)

local json = require("PlayFab.json")

local SIMULATE_RESPONSE_DELAY = 0.4

function RestTransportManagerOffline:init(endpoints)
	self._endpoints = endpoints
	self._requests = {}
end

function RestTransportManagerOffline:destroy()
	local requests = self._requests

	if requests then
		local time, dt = Managers.time:time_and_delta("main")
		while #requests > 0 do
			self:update( false, dt, time )
			time = time + SIMULATE_RESPONSE_DELAY
		end
		
		self._requests = nil
	end
end

function RestTransportManagerOffline:update( handle_callbacks, dt, t )
	local requests = self._requests

	if #requests == 0 then
		return
	end

	local request = requests[1]
	local response_time = request.response_time
	if not response_time then
		
		response_time = t + SIMULATE_RESPONSE_DELAY
		request.response_time = response_time
	end

	if t < response_time then
		return 
	end

	table.remove(requests, 1)

	local verb = request.verb
	local url = request.url
	local body = request.body

	
	local endpoints = self._endpoints[verb]
	local matching_endpoint = nil
	for key, func in pairs(endpoints) do
		if string.find(url, key) then
			matching_endpoint = func
			break
		end
	end

	if matching_endpoint then
		
		local params = body and json.decode(body)
		matching_endpoint(params, callback(self, "_request_cb", request, handle_callbacks))
	elseif handle_callbacks and request.cb then
		
		local error_message = string.format("[RestTransportManagerOffline] Couldn't find any endpoint matching %q", tostring(url))
		request.cb(false, 404, {}, error_message, request.userdata)
	end
end

function RestTransportManagerOffline:_request_cb(request, handle_callbacks, result)
	if handle_callbacks and request.cb then
		local response = json.encode({ data = result, code = 200 })
		request.cb(true, 200, {}, response, request.userdata)
	end
end

function RestTransportManagerOffline:post(url, body, headers, request_cb, userdata)
	local requests = self._requests

	requests[#requests+1] = {
		verb = "POST",
		url = url,
		body = body,
		cb = request_cb,
		userdata = userdata,
	}
end

function RestTransportManagerOffline:get(url, headers, request_cb, userdata)
	assert(false, "[RestTransportManagerOffline] GET not implemented")
end

function RestTransportManagerOffline:put(url, body, headers, request_cb, userdata)
	assert(false, "[RestTransportManagerOffline] PUT not implemented")
end

function RestTransportManagerOffline:delete(url, body, headers, request_cb, userdata)
	assert(false, "[RestTransportManagerOffline] DELETE not implemented")
end

function RestTransportManagerOffline:patch(url, body, headers, request_cb, userdata)
	assert(false, "[RestTransportManagerOffline] PATCH not implemented")
end

ScriptReceiveAppTicketToken = class(ScriptReceiveAppTicketToken)

function ScriptReceiveAppTicketToken:init()
	self._done = false
	self._error = true
end

function ScriptReceiveAppTicketToken:update()
	local encrypted_app_ticket_raw = Steam.poll_encrypted_app_ticket()
	if encrypted_app_ticket_raw then
		
		
		self._encrypted_app_ticket = string.tohex(encrypted_app_ticket_raw)
		self._done = true
		self._error = false
	end
end

function ScriptReceiveAppTicketToken:info()
	local info = {
		encrypted_app_ticket = self._encrypted_app_ticket,
		error = self._error,
	}
	return info
end

function ScriptReceiveAppTicketToken:done()
	return self._done
end

function ScriptReceiveAppTicketToken:close() end
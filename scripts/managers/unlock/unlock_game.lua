UnlockGame = class(UnlockGame)

function UnlockGame:init(name, app_id, backend_reward_id, always_unlocked_game_app_ids, cosmetic)
end

function UnlockGame:is_legacy_console_dlc()
	return false
end

function UnlockGame:cb_get_inventory_items_done(info)
end

function UnlockGame:ready()
	return true
end

function UnlockGame:has_error()
end

function UnlockGame:id()
end

function UnlockGame:backend_reward_id()
end

function UnlockGame:remove_backend_reward_id()
end

function UnlockGame:set_status_changed(value)
end

function UnlockGame:unlocked()
end

function UnlockGame:installed()
end

function UnlockGame:is_cosmetic()
	return false
end

function UnlockGame:requires_restart()
	return false
end
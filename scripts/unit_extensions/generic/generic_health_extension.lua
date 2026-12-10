do
	DamageDataIndex = {}
	local data_fields = {
		"DAMAGE_AMOUNT",
		"DAMAGE_TYPE",
		"ATTACKER",
		"HIT_ZONE",
		"POSITION",
		"DIRECTION",
		"DAMAGE_SOURCE_NAME",
		"HIT_RAGDOLL_ACTOR_NAME",
		"SOURCE_ATTACKER_UNIT",
		"HIT_REACT_TYPE",
		"CRITICAL_HIT",
		"FIRST_HIT",
		"TOTAL_HITS",
		"ATTACK_TYPE",
		"BACKSTAB_MULTIPLIER",
		"TARGET_INDEX",
	}

	for index, field_name in ipairs(data_fields) do
		DamageDataIndex[field_name] = index
	end
	DamageDataIndex.STRIDE = #data_fields
end
local DamageDataIndex = DamageDataIndex

local RECENT_ATTACKER_DAMAGE_WINDOW = 5

GenericHealthExtension = class(GenericHealthExtension)

function GenericHealthExtension:init(extension_init_context, unit, extension_init_data)
	self.unit = unit
	self.is_server = Managers.player.is_server
	self.system_data = extension_init_context.system_data
	self.statistics_db = extension_init_context.statistics_db
	self.damage_buffers = { pdArray.new(), pdArray.new() }
	self.network_transmit = extension_init_context.network_transmit
	self._breed = extension_init_data.breed

	local health = extension_init_data.health or Unit.get_data(unit, "health")
	if health == -1 then
		self.is_invincible = true
		health = math.huge





	else
		self.is_invincible = false
	end

	self.dead = false
	self.predicted_dead = false
	self.state = "alive"
	self.damage = extension_init_data.damage or 0
	self.predicted_damage = 0
	self.last_damage_data = {}

	self._health_system = extension_init_context.owning_system
	self._recent_attackers = {}
	
	health = self:set_max_health(health)
	self.unmodified_max_health = health

	self._min_health_percentage = nil
	self._recent_damage_type = nil
	self._recent_hit_react_type = nil
	self._last_damage_t = nil
	self._damage_cap = extension_init_data.damage_cap_per_hit or Unit.get_data(unit, "damage_cap_per_hit")
	self._damage_cap_per_hit = self._damage_cap or health
end

function GenericHealthExtension:destroy()
	
	if self._recent_attackers then
		for unique_id, data in pairs(self._recent_attackers) do
			self._health_system:return_recent_attacker(data)
			self._recent_attackers[unique_id] = nil
		end
	end
end

function GenericHealthExtension:freeze()
	self:set_dead()
end

function GenericHealthExtension:unfreeze()
	self:reset()
end

function GenericHealthExtension:reset()
	self.state = "alive"
	self.dead = false
	self.predicted_dead = false
	self.damage = 0
	self.predicted_damage = 0
	self._recent_damage_type = nil
	self._recent_hit_react_type = nil
	pdArray.set_empty(self.damage_buffers[1])
	pdArray.set_empty(self.damage_buffers[2])
	self:set_max_health(self.unmodified_max_health)
	table.clear(self.last_damage_data)
	HEALTH_ALIVE[self.unit] = true

	
	if self._recent_attackers then
		for unique_id, data in pairs(self._recent_attackers) do
			self._health_system:return_recent_attacker(data)
			self._recent_attackers[unique_id] = nil
		end
	end
end

function GenericHealthExtension:hot_join_sync(peer_id)
	local unit = self.unit
	local network_manager = Managers.state.network
	local go_id, is_level_unit = network_manager:game_object_or_level_id(unit)
	if go_id then
		local state_id = NetworkLookup.health_statuses[self.state]
		local damage_taken = self:get_damage_taken()
		local damage = NetworkUtils.get_network_safe_damage_hotjoin_sync(damage_taken)
		local network_transmit = self.network_transmit
		network_transmit:send_rpc("rpc_sync_damage_taken", peer_id, go_id, is_level_unit, false, damage, state_id)
	
		
		if self.dead then
			local damage_amount = 0
			local hit_zone_id = NetworkLookup.hit_zones["full"]
			local damage_type_id = NetworkLookup.damage_types["sync_health"]
			local hit_position = Unit.world_position(unit, 0)
			local damage_direction = Vector3.up()
			local source_attacker_unit_id = NetworkConstants.invalid_game_object_id
			local damage_source_id = NetworkLookup.damage_sources["n/a"]
			local hit_ragdoll_actor_id = NetworkLookup.hit_ragdoll_actors["n/a"]
			local hit_react_type_id = NetworkLookup.hit_react_types["light"]
			local attack_type_id = NetworkLookup.buff_attack_types["n/a"]
			local is_dead = true
			local is_critical_strike = false
			local added_dot = false
			local first_hit = false
			local total_hits = 0
			local backstab_multiplier = 1
			local target_index = 0
			target_index = target_index or 1
			network_transmit:send_rpc("rpc_add_damage", peer_id, go_id, is_level_unit, go_id, is_level_unit, source_attacker_unit_id, damage_amount, hit_zone_id, damage_type_id, hit_position, damage_direction, damage_source_id, hit_ragdoll_actor_id, hit_react_type_id, is_dead, is_critical_strike, added_dot, first_hit, total_hits, attack_type_id, backstab_multiplier, target_index)
		end
	end
end

function GenericHealthExtension:set_server_damage_taken(damage_taken)
	fassert(self.is_server, "[GenericHealthExtension] Only server is allowed to call this function")
	local unit = self.unit
	local network_manager = Managers.state.network
	local go_id, is_level_unit = network_manager:game_object_or_level_id(unit)
	if go_id then
		local state_id = NetworkLookup.health_statuses[self.state]
		local network_transmit = self.network_transmit
		network_transmit:send_rpc_clients("rpc_sync_damage_taken", go_id, is_level_unit, false, damage_taken, state_id)
	end

	self.damage = damage_taken
end

function GenericHealthExtension:is_alive()
	return not self.dead
end


function GenericHealthExtension:client_predicted_is_alive()
	return not self.dead and not self.predicted_dead
end

function GenericHealthExtension:current_health_percent()
	return 1 - self.damage / self.health
end

function GenericHealthExtension:current_health()
	return self.health - self.damage
end

function GenericHealthExtension:get_damage_taken()
	return self.damage
end

function GenericHealthExtension:set_current_damage(damage)
	self.damage = damage
end

function GenericHealthExtension:set_min_health_percentage(min_health_percentage)
	self._min_health_percentage = min_health_percentage
end

function GenericHealthExtension:get_max_health()
	return self.health
end

function GenericHealthExtension:is_dead()
	return self.dead
end

function GenericHealthExtension:current_max_health_percent()
	return 1
end

function GenericHealthExtension:set_max_health(health)
	
	local health_constant = NetworkConstants.health
	local network_health = math.clamp(health, health_constant.min, health_constant.max)
	local decimal = network_health % (1.0)
	local rounded_decimal = math.round((decimal*4))*0.25
	network_health = math.floor(network_health) + rounded_decimal

	
	



	network_health = network_health <= 0 and 1 or network_health

	self.health = network_health
	self._damage_cap_per_hit = self._damage_cap or self.health

	
	local network_manager = Managers.state.network
	local go_id, is_level_unit = network_manager:game_object_or_level_id(self.unit)
	if self.is_server and go_id then
		local state = NetworkLookup.health_statuses[self.state]
		self.network_transmit:send_rpc_clients("rpc_sync_damage_taken", go_id, is_level_unit, true, network_health, state)
	end

	return network_health
end

function GenericHealthExtension:_add_to_damage_history_buffer(unit, attacker_unit, damage_amount, hit_zone_name, damage_type, hit_position, damage_direction, damage_source_name, hit_ragdoll_actor, source_attacker_unit, hit_react_type, is_critical_strike, first_hit, total_hits, attack_type, backstab_multiplier, target_index)
	Profiler.start("GenericHealthExtension:_add_to_damage_history_buffer")
	local hit_position_table = hit_position and { hit_position.x, hit_position.y, hit_position.z } or nil
	local damage_direction_table = damage_direction and { damage_direction.x, damage_direction.y, damage_direction.z } or nil
	local damage_buffers = self.damage_buffers
	local system_data = self.system_data
	local active_damage_buffer_index = system_data.active_damage_buffer_index
	local damage_queue = damage_buffers[active_damage_buffer_index]
	
	Profiler.start("create_FrameTable")
	local temp_table = FrameTable.alloc_table()
	Profiler.stop("create_FrameTable")
	
	Profiler.start("fill_FrameTable")
	temp_table[DamageDataIndex.DAMAGE_AMOUNT] = damage_amount
	temp_table[DamageDataIndex.DAMAGE_TYPE] = damage_type
	temp_table[DamageDataIndex.ATTACKER] = attacker_unit
	temp_table[DamageDataIndex.HIT_ZONE] = hit_zone_name
	temp_table[DamageDataIndex.POSITION] = hit_position_table
	temp_table[DamageDataIndex.DIRECTION] = damage_direction_table
	temp_table[DamageDataIndex.DAMAGE_SOURCE_NAME] = damage_source_name or "n/a"
	temp_table[DamageDataIndex.HIT_RAGDOLL_ACTOR_NAME] = hit_ragdoll_actor or "n/a"
	temp_table[DamageDataIndex.SOURCE_ATTACKER_UNIT] = source_attacker_unit or attacker_unit
	temp_table[DamageDataIndex.HIT_REACT_TYPE] = hit_react_type or "light"
	temp_table[DamageDataIndex.CRITICAL_HIT] = is_critical_strike or false
	temp_table[DamageDataIndex.FIRST_HIT] = first_hit or false
	temp_table[DamageDataIndex.TOTAL_HITS] = total_hits or 0
	temp_table[DamageDataIndex.ATTACK_TYPE] = attack_type or "n/a"
	temp_table[DamageDataIndex.BACKSTAB_MULTIPLIER] = backstab_multiplier or false 
	temp_table[DamageDataIndex.TARGET_INDEX] = target_index or 1
	Profiler.stop("fill_FrameTable")
	
	Profiler.start("add_to_array")
	pdArray.push_back16(damage_queue, unpack(temp_table))
	Profiler.stop("add_to_array")
	









	Profiler.stop("GenericHealthExtension:_add_to_damage_history_buffer")
	
	return temp_table
end


function GenericHealthExtension:_should_die()
	return self.damage >= self.health
end

function GenericHealthExtension:apply_client_predicted_damage(predicted_damage)
	fassert(not self.is_server, "This should only be used for the clients!")
	if not self:get_is_invincible() then
		local damage_mod = math.min(predicted_damage, self._damage_cap_per_hit)
		self.predicted_damage = self.predicted_damage + damage_mod
		self.predicted_dead = (self.damage + self.predicted_damage) >= self.health
	else
		self.predicted_dead = false
	end
end

function GenericHealthExtension:add_damage(attacker_unit, damage_amount, hit_zone_name, damage_type, hit_position, damage_direction, damage_source_name, hit_ragdoll_actor, source_attacker_unit, hit_react_type, is_critical_strike, added_dot, first_hit, total_hits, attack_type, backstab_multiplier, target_index)
	Profiler.start("GenericHealthExtension:add_damage")
	
	local unit = self.unit
	local network_manager = Managers.state.network
	local unit_id, is_level_unit = network_manager:game_object_or_level_id(unit)

	if self._min_health_percentage then
		local health = self:current_health()
		local min_health = math.max(self._min_health_percentage * self.health, 0.25)
		local predicted_health = health - damage_amount
		local clamped_health = math.max(predicted_health, min_health)
		local raw_damage = math.max(health - clamped_health, 0)
		damage_amount = DamageUtils.networkify_damage(raw_damage)
	end

	
	local attacker_player = AiUtils.get_actual_attacker_player(attacker_unit, unit, damage_source_name)
	if not source_attacker_unit then
		if attacker_player and ALIVE[attacker_player.player_unit] then
			source_attacker_unit = attacker_player.player_unit
		end
	
		if not source_attacker_unit then
			local last_attacker_id = self.last_damage_data.attacker_unit_id
			source_attacker_unit = last_attacker_id and Managers.state.unit_storage:unit(last_attacker_id)
		end
		
		source_attacker_unit = AiUtils.get_actual_attacker_unit(source_attacker_unit or attacker_unit)
	end

	if attacker_player then
		local bb = BLACKBOARDS[source_attacker_unit]
		local attacker_breed = ALIVE[source_attacker_unit] and Unit.get_data(source_attacker_unit, "breed") or bb and bb.breed or ALIVE[attacker_unit] and Unit.get_data(attacker_unit, "breed")
		local attacker_player_unique_id = attacker_player:unique_id()
		local owner_player = Managers.player:owner(unit)
		local owner_player_unique_id = owner_player and owner_player:unique_id()
		if attacker_player_unique_id ~= owner_player_unique_id and attacker_breed and attacker_breed.is_player then
			local damage_t = Managers.time:time("game")
			self:_register_attacker(attacker_player_unique_id, attacker_breed, damage_t)
		end
	end

	local damage_table = self:_add_to_damage_history_buffer(unit, attacker_unit, damage_amount, hit_zone_name, damage_type, hit_position, damage_direction, damage_source_name, hit_ragdoll_actor, source_attacker_unit, hit_react_type, is_critical_strike, first_hit, total_hits, attack_type, backstab_multiplier, target_index)
	fassert(damage_type, "No damage_type!")
	self._recent_damage_type = damage_type
	self._recent_hit_react_type = hit_react_type
	self._recent_damage_source_name = damage_source_name
	local damage_t = Managers.time:time("game")
	self._last_damage_t = damage_t
	
	StatisticsUtil.register_damage(unit, damage_table, self.statistics_db)
	
	self:save_kill_feed_data(attacker_unit, damage_table, hit_zone_name, damage_type, damage_source_name, source_attacker_unit)

	
	DamageUtils.handle_hit_indication(attacker_unit, unit, damage_amount, hit_zone_name, added_dot)

	local min_health = 0
	local buff_extension = ScriptUnit.has_extension( unit, "buff_system" )
	if buff_extension then
		min_health = buff_extension:has_buff_perk( "ignore_death" ) and 1 or 0
	end

	
	if not self:get_is_invincible() and not self.dead then
		local damage_mod = math.min(damage_amount, self._damage_cap_per_hit)







		if min_health > 0 then
			local current_health = self:current_health()
			damage_mod = damage_mod >= current_health and current_health - min_health or damage_mod
		end

		self.damage = self.damage + damage_mod
		self.predicted_damage = math.max(self.predicted_damage - damage_mod, 0)
		if self:_should_die() and (self.is_server or not unit_id) then 
			
			local breed = Unit.get_data(unit, "breed")
			if breed and breed.name == "skaven_poison_wind_globadier" then
				printf("[HON-43348] Globadier (%s) died. damage_table:\n\t%s", Unit.get_data(unit, "globadier_43348"), table.tostring(damage_table))
			end

			local death_system = Managers.state.entity:system("death_system")
			death_system:kill_unit(unit, damage_table)
		end
	end

	local attacker_buff_extension = ScriptUnit.has_extension( source_attacker_unit, "buff_system" )
	if attacker_buff_extension and damage_source_name == "dot_debuff" then
		attacker_buff_extension:trigger_procs("on_dot_damage_dealt", unit, source_attacker_unit, damage_type, damage_source_name)
	end
	
	if buff_extension and damage_amount > 0 and damage_source_name ~= "temporary_health_degen" then
		buff_extension:trigger_procs("on_damage_taken", attacker_unit, damage_amount, damage_type, attack_type)
	end
	
	
	if buff_extension and damage_amount > 0 and damage_source_name ~= "temporary_health_degen" then
		local is_enemy = Managers.state.side:is_enemy(source_attacker_unit, unit)
		if is_enemy then
			buff_extension:trigger_procs("on_damage_taken_from_enemy", attacker_unit, damage_amount, damage_type, attack_type)
		end
	end
	
	
	self:_sync_out_damage(attacker_unit, unit_id, is_level_unit, source_attacker_unit, damage_amount, hit_zone_name, damage_type, hit_position, damage_direction, damage_source_name, hit_ragdoll_actor, hit_react_type, is_critical_strike, added_dot, first_hit, total_hits, attack_type, backstab_multiplier, target_index)
	























	Profiler.stop("GenericHealthExtension:add_damage")
end

function GenericHealthExtension:_sync_out_damage(attacker_unit, unit_id, is_level_unit, source_attacker_unit, damage_amount, hit_zone_name, damage_type, hit_position, damage_direction, damage_source_name, hit_ragdoll_actor, hit_react_type, is_critical_strike, added_dot, first_hit, total_hits, attack_type, backstab_multiplier, target_index)
	Profiler.start("GenericHealthExtension:_sync_out_damage")
	
	if self.is_server and unit_id then
		Profiler.start("send_to_clients")
		local network_manager = Managers.state.network
		local attacker_unit_id, attacker_is_level_unit = network_manager:game_object_or_level_id(attacker_unit)
		local source_attacker_unit_id = network_manager:unit_game_object_id(source_attacker_unit) or NetworkConstants.invalid_game_object_id
		local hit_zone_id = NetworkLookup.hit_zones[hit_zone_name]
		local damage_type_id = NetworkLookup.damage_types[damage_type]
		local damage_source_id = NetworkLookup.damage_sources[damage_source_name or "n/a"]
		local hit_ragdoll_actor_id = NetworkLookup.hit_ragdoll_actors[hit_ragdoll_actor or "n/a"]
		local hit_react_type_id = NetworkLookup.hit_react_types[hit_react_type or "light"]
		local attack_type_id = NetworkLookup.buff_attack_types[attack_type or "n/a"]
		local network_transmit = self.network_transmit
		local is_dead = self.dead or false
		is_critical_strike = is_critical_strike or false
		added_dot = added_dot or false
		first_hit = first_hit or false
		total_hits = total_hits or 0
		backstab_multiplier = backstab_multiplier or 1
		target_index = target_index or 1
		network_transmit:send_rpc_clients("rpc_add_damage", unit_id, is_level_unit, attacker_unit_id, attacker_is_level_unit, source_attacker_unit_id, damage_amount, hit_zone_id, damage_type_id, hit_position, damage_direction, damage_source_id, hit_ragdoll_actor_id, hit_react_type_id, is_dead, is_critical_strike, added_dot, first_hit, total_hits, attack_type_id, backstab_multiplier, target_index)
		Profiler.stop("send_to_clients")
	end
	Profiler.stop("GenericHealthExtension:_sync_out_damage")
end

function GenericHealthExtension:add_heal(healer_unit, heal_amount, heal_source_name, heal_type)
	local unit = self.unit
	local buff_extension = ScriptUnit.has_extension(unit, "buff_system")
	if buff_extension and buff_extension:has_buff_perk("healing_immune") then
		return
	end

	self:_add_to_damage_history_buffer(unit, healer_unit, -heal_amount, nil, "heal", nil, nil, heal_source_name, nil, nil, nil, nil, nil, nil, nil, nil, nil)
	
	if not self.dead then
		self.damage = math.max(0, self.damage - heal_amount)

		local unit_id, is_level_unit = Managers.state.network:game_object_or_level_id(unit)
		if unit_id and self.is_server then
			local network_manager = Managers.state.network
			local healer_unit_id, healer_is_level_unit = network_manager:game_object_or_level_id(healer_unit)
			local heal_type_id = NetworkLookup.heal_types[heal_type]
			local network_transmit = self.network_transmit
			network_transmit:send_rpc_clients("rpc_heal", unit_id, is_level_unit, healer_unit_id, healer_is_level_unit, heal_amount, heal_type_id)
		end
	end
end

function GenericHealthExtension:die(damage_type)
	if self.is_server then
		local unit = self.unit
		if ScriptUnit.has_extension(unit, "ai_system") then
			damage_type = damage_type or "undefined"
			AiUtils.kill_unit(unit, nil, nil, damage_type, nil)
		end
	end
end

function GenericHealthExtension:entered_kill_volume(t)
	self:die("volume_insta_kill")
end

function GenericHealthExtension:set_dead() 








	self.damage = self.health
	self.dead = true
	HEALTH_ALIVE[self.unit] = nil
end

function GenericHealthExtension:has_assist_shield()
	return false
end


function GenericHealthExtension:recent_damages()
	
	local previous_buffer_index = 3 - self.system_data.active_damage_buffer_index
	local damage_queue = self.damage_buffers[previous_buffer_index]
	return pdArray.data(damage_queue)
end

function GenericHealthExtension:recent_damage_source()
	return self._recent_damage_source_name
end

function GenericHealthExtension:recently_damaged()
	return self._recent_damage_type, self._recent_hit_react_type
end

function GenericHealthExtension:last_damage_t()
	return self._last_damage_t
end

function GenericHealthExtension:get_is_invincible()
	local unit = self.unit
	local has_invincibility_buff = false
	local buff_extension = ScriptUnit.has_extension( unit, "buff_system" )
	if buff_extension then
		has_invincibility_buff = buff_extension:has_buff_perk("invulnerable")
	end
	local dlc_is_invincible = false
	
	local ghost_mode_extension = ScriptUnit.has_extension( unit, "ghost_mode_system" )
	if ghost_mode_extension then
		dlc_is_invincible = ghost_mode_extension:is_in_ghost_mode()
	end
	
	return self.is_invincible or has_invincibility_buff or dlc_is_invincible
end

function GenericHealthExtension:save_kill_feed_data(attacker_unit, damage_table, hit_zone_name, damage_type, damage_source_name, source_attacker_unit)
	local unit = self.unit
	local last_damage_data = self.last_damage_data
	local registered_damage = false
	local current_health = self:current_health()
	if damage_type ~= "temporary_health_degen" and damage_type ~= "knockdown_bleed" and current_health > 0  then
		attacker_unit = source_attacker_unit or AiUtils.get_actual_attacker_unit(attacker_unit)
		if HEALTH_ALIVE[attacker_unit] then
			local breed = Unit.get_data(attacker_unit, "breed")
			local ai_suicide = attacker_unit == unit and breed and not breed.is_player
			if not ai_suicide and not (attacker_unit == unit and damage_type == "cutting") and breed then
				last_damage_data.breed = breed
				last_damage_data.damage_type = damage_type

				local network_manager = Managers.state.network
				last_damage_data.attacker_unit_id = network_manager:unit_game_object_id(attacker_unit)
				registered_damage = true
				local player = Managers.player:owner(attacker_unit)
				if player then
					last_damage_data.attacker_unique_id = player:unique_id()
					last_damage_data.attacker_side = Managers.state.side.side_by_unit[attacker_unit]
				else
					last_damage_data.attacker_unique_id = nil
					last_damage_data.attacker_side = nil
				end
			end
		end
	end

	if not registered_damage then 
		local area_damage_system = Managers.state.entity:system("area_damage_system")
		local source_attacker_unit_data = area_damage_system:has_source_attacker_unit_data(attacker_unit)
		if source_attacker_unit_data then
			last_damage_data.breed = source_attacker_unit_data.breed
			last_damage_data.attacker_unique_id = source_attacker_unit_data.attacker_unique_id
			last_damage_data.attacker_side = source_attacker_unit_data.attacker_side
		end
	end
end

function GenericHealthExtension:_register_attacker(attacker_player_unique_id, attacker_breed, damage_t)
	local recent_attackers = self._recent_attackers
	local recent = recent_attackers[attacker_player_unique_id]
	local last_until = damage_t + RECENT_ATTACKER_DAMAGE_WINDOW
	if recent then
		self._health_system:refresh_recent_attacker(recent, attacker_breed, last_until)
	else
		recent_attackers[attacker_player_unique_id] = self._health_system:rent_recent_attacker(attacker_breed, last_until)
	end
end

function GenericHealthExtension:was_attacked_by(player_unique_id)
	local t = Managers.time:time("game")
	local recent_data = self._recent_attackers[player_unique_id]
	if recent_data and t > recent_data.t then
		self._health_system:return_recent_attacker(recent_data)
		self._recent_attackers[player_unique_id] = nil
		return false
	end
	return recent_data
end

function GenericHealthExtension:recent_attackers()
	return self._recent_attackers
end
require "scripts/entity_system/systems/ghost_mode/ghost_mode_utils"
local stagger_types = require "scripts/utils/stagger_types"



DarkPactStatusExtension = class(DarkPactStatusExtension, GenericStatusExtension)

function DarkPactStatusExtension:init(extension_init_context, unit, extension_init_data)
	DarkPactStatusExtension.super.init(self, extension_init_context, unit, extension_init_data)

	self._profile_index = extension_init_data.profile_id
	self._player = extension_init_data.player

	self._is_pinning_enemy = nil
	self._pinned_enemy_unit = nil

	self._is_packmaster_grabbing = nil
	self._is_packmaster_dragging = nil
	self._unarmed = nil
	self._packmaster_dragged_unit = nil

	self._stagger_type = stagger_types.none
	self._accumulated_stagger = 0
	self._stagger_count = 0
	self._stagger_direction = Vector3Box(Vector3(0,0,0))
	self._stagger_animation_scale = 1
	self._stagger_animation_done = false
	self._stagger_length = 0
	self._stagger_time = 0
	self._stagger_immune_time = nil
	self._heavy_stagger_immune_time = nil
	self._always_stagger_suffered = false
	self._breed = extension_init_data.breed or Unit.get_data(unit, "breed")
	self._stagger_reset_time = 0
	self._breed_action = nil
	self._is_climbing = false
	self._is_tunneling = false
	self._is_spawning = false
end

function DarkPactStatusExtension:extensions_ready()
	DarkPactStatusExtension.super.extensions_ready(self)
end

function DarkPactStatusExtension:destroy()
	DarkPactStatusExtension.super.destroy(self)
end


function DarkPactStatusExtension:set_pinning_enemy(is_pinning, target_unit)
	if is_pinning then
		self._pinned_enemy_unit = target_unit
		self._is_pinning_enemy = true
	else
		self._pinned_enemy_unit = nil
		self._is_pinning_enemy = false
	end
end


function DarkPactStatusExtension:set_is_packmaster_grabbing(grabbing)
	self._is_packmaster_grabbing = grabbing
end

function DarkPactStatusExtension:get_is_packmaster_grabbing()
	return self._is_packmaster_grabbing
end

function DarkPactStatusExtension:get_is_packmaster_dragging()
	return self._is_packmaster_dragging
end


function DarkPactStatusExtension:set_is_packmaster_dragging(target_unit)
	self._is_packmaster_dragging = true
	self._packmaster_dragged_unit = target_unit
end


function DarkPactStatusExtension:set_packmaster_released()
	self._is_packmaster_dragging = false
	self._packmaster_dragged_unit = nil
end


function DarkPactStatusExtension:set_unarmed(unarmed)
	self._unarmed = unarmed
end

function DarkPactStatusExtension:get_unarmed()
	return self._unarmed
end


function DarkPactStatusExtension:get_packmaster_dragged_unit()
	return self._packmaster_dragged_unit
end

function DarkPactStatusExtension:set_ghost_mode( is_in_ghost_mode )
	self.in_ghost_mode = is_in_ghost_mode
end

function DarkPactStatusExtension:get_in_ghost_mode()
	return self.in_ghost_mode
end

function DarkPactStatusExtension:in_view_enemy_party_players( unit, player, physics_world )
	local peer_id = player:network_id()
	local local_player_id = player:local_player_id()
	local party = Managers.party:get_party_from_player_id(peer_id, local_player_id)
	local side = Managers.state.side.side_by_party[party]
	local enemy_positions = side.ENEMY_PLAYER_AND_BOT_POSITIONS

	local in_los = GhostModeUtils.in_line_of_sight_of_enemies(unit, enemy_positions, physics_world)

	return in_los
end

function DarkPactStatusExtension:update(unit, input, dt, context, t)
	DarkPactStatusExtension.super.update(self, unit, input, dt, context, t)
	self:update_stagger_count(t)
end

function DarkPactStatusExtension:is_staggered()
	return self._stagger_type > stagger_types.none
end

function DarkPactStatusExtension:accumulated_stagger()
	return self._accumulated_stagger
end

function DarkPactStatusExtension:stagger_count()
	return self._stagger_count
end

function DarkPactStatusExtension:stagger_direction()
	return self._stagger_direction
end

function DarkPactStatusExtension:stagger_animation_scale()
	return self._stagger_animation_scale
end

function DarkPactStatusExtension:stagger_time()
	return self._stagger_time
end

function DarkPactStatusExtension:stagger_immune_time()
	return self._stagger_immune_time
end

function DarkPactStatusExtension:stagger_type()
	return self._stagger_type
end

function DarkPactStatusExtension:set_stagger_immune_time(value)
	self._stagger_immune_time = value
end

function DarkPactStatusExtension:heavy_stagger_immune_time()
	return self._heavy_stagger_immune_time
end

function DarkPactStatusExtension:set_heavy_stagger_immune_time(value)
	self._heavy_stagger_immune_time = value
end

function DarkPactStatusExtension:set_always_stagger_suffered(value)
	self._always_stagger_suffered = value
end

function DarkPactStatusExtension:always_stagger_suffered()
	return self._always_stagger_suffered
end

function DarkPactStatusExtension:stagger_length()
	return self._stagger_length
end

function DarkPactStatusExtension:stagger_animation_done()
	return self._stagger_animation_done
end

function DarkPactStatusExtension:set_stagger_animation_done(value)
	self._stagger_animation_done = value
end

function DarkPactStatusExtension:set_stagger_values(stagger_type, stagger_direction, stagger_length, accumulated_stagger, stagger_time, stagger_animation_scale, always_stagger_suffered, send_rpc)
	local t = Managers.time:time( "game" )

	self._stagger_type = stagger_type
	self._stagger_direction:store(stagger_direction)
	self._stagger_length = stagger_length
	self._accumulated_stagger = accumulated_stagger
	self._stagger_time = stagger_time > 0 and stagger_time + t or 0
	self._stagger_animation_scale = stagger_animation_scale or 1
	self._always_stagger_suffered = always_stagger_suffered or false

	if not send_rpc or not Managers.state.network:game() then
		return
	end

	local stagger_time_network = stagger_time or 0
	local unit_go_id = Managers.state.unit_storage:go_id(self.unit)
	if self.is_server then
		local player = Managers.player:owner(self.unit)

		
		











 
		
		if player then
			local peer_id = player.peer_id
			Managers.state.network.network_transmit:send_rpc("rpc_set_stagger", peer_id, unit_go_id, stagger_type, stagger_direction, stagger_length, accumulated_stagger, stagger_time_network, self._stagger_animation_scale, self._always_stagger_suffered)
		end
	else
		Managers.state.network.network_transmit:send_rpc_server("rpc_set_stagger", unit_go_id, stagger_type, stagger_direction, stagger_length, accumulated_stagger, stagger_time_network, self._stagger_animation_scale, self._always_stagger_suffered)
	end
end

local DEFAULT_STAGGER_RESET_TIME = 10
function DarkPactStatusExtension:increase_stagger_count()
	local t = Managers.time:time("main")
	local breed = Unit.get_data(self.unit, "breed")
	local stagger_count = self._stagger_count

	local reset_time = breed.stagger_count_reset_time or DEFAULT_STAGGER_RESET_TIME
	self._stagger_count = stagger_count + 1
	self._stagger_reset_time = t + reset_time
end

function DarkPactStatusExtension:update_stagger_count(t)
	if t > self._stagger_reset_time and self._stagger_count > 0 then
		self._stagger_count = 0
	end
end

function DarkPactStatusExtension:set_breed_action(breed_name, breed_action_name)
	local breed_actions = BreedActions[breed_name]
	self._breed_action = breed_actions[breed_action_name]
end

function DarkPactStatusExtension:breed_action()
	return self._breed_action
end

function DarkPactStatusExtension:set_is_climbing(climbing)
	self._is_climbing = climbing
end

function DarkPactStatusExtension:is_climbing()
	return self._about_to_climb or self._is_climbing
end

function DarkPactStatusExtension:should_climb()
	return self._about_to_climb
end

function DarkPactStatusExtension:set_should_climb(climbing)
	self._about_to_climb = climbing
end

function DarkPactStatusExtension:should_tunnel()
	return self._is_tunneling
end

function DarkPactStatusExtension:set_should_tunnel(tunneling)
	self._is_tunneling = tunneling
end

function DarkPactStatusExtension:should_spawn()
	return self._is_spawning
end

function DarkPactStatusExtension:set_should_spawn(spawning)
	self._is_spawning = spawning
end

return "DarkPactStatusExtension"
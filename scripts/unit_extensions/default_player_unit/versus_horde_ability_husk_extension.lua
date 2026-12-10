VersusHordeAbilityHuskExtension = class(VersusHordeAbilityHuskExtension)

function VersusHordeAbilityHuskExtension:init(extension_init_context, unit, extension_init_data)
    self._horde_ability_system = Managers.state.entity:system("versus_horde_ability_system")
    self._unit = unit
    self.game = Managers.state.network:game()
end

function VersusHordeAbilityHuskExtension:update()
end

function VersusHordeAbilityHuskExtension:set_ability_game_object_id(go_id)
	self.ability_go_id = go_id
end

function VersusHordeAbilityHuskExtension:get_ability_charge()
	local game = self.game
	local game_object_id = self.ability_go_id
	
	if game and game_object_id then
		local ability_charge = GameSession.game_object_field(game, game_object_id, "ability_charge")
		return ability_charge
	end
	
	return 0
end

CareerAbilityPackmasterHoist = class(CareerAbilityPackmasterHoist, CareerAbilityDarkPactBase)

function CareerAbilityPackmasterHoist:_ability_available()
	local ability_available = self.super._ability_available(self)
	local status_extension = self._status_extension
	local locomotion_extension = self._locomotion_extension
	
	return ability_available and status_extension:get_is_packmaster_dragging() and locomotion_extension:is_on_ground()
end
CareerAbilityPackmasterGrab = class(CareerAbilityPackmasterGrab, CareerAbilityDarkPactBase)

function CareerAbilityPackmasterGrab:_ability_available()
	local ability_available = self.super._ability_available(self)
	local status_extension = self._status_extension

	return ability_available and not status_extension:get_unarmed()
end

function CareerAbilityPackmasterGrab:_start()
	self.super._start(self)

	local career_extension = self._career_extension
	career_extension:start_activated_ability_cooldown(self._ability_data.ability_id)
	career_extension:set_activated_ability_cooldown_paused(self._ability_data.ability_id)
end

function CareerAbilityPackmasterGrab:ability_ready()
	self.super.ability_ready(self)

	local first_person_extension = self._first_person_extension
	if first_person_extension then
		CharacterStateHelper.play_animation_event_first_person(first_person_extension, "cooldown_ready")
	end
end
CareerAbilityRatlingGunnerFire = class(CareerAbilityRatlingGunnerFire, CareerAbilityDarkPactBase)

function CareerAbilityRatlingGunnerFire:ability_ready() 
	self.super.ability_ready(self)
	
	local first_person_extension = self._first_person_extension
	if first_person_extension then
		local breed = Unit.get_data( self._unit, "breed" )

		local blackboard = BLACKBOARDS[ self._unit ]
		local data = blackboard.attack_pattern_data or {}
		

	end
end


CareerAbilityRatlingGunnerReload = class(CareerAbilityRatlingGunnerReload, CareerAbilityDarkPactBase)

function CareerAbilityRatlingGunnerReload:ability_ready() 
	self.super.ability_ready(self)

end
function CareerAbilityRatlingGunnerReload:_start() 
	self.super.ability_ready(self)
	local first_person_extension = self._first_person_extension
	local breed = Unit.get_data( self._unit, "breed" )
	local blackboard = BLACKBOARDS[ self._unit ]
	local data = blackboard.attack_pattern_data or {}
	if not self._career_extension:can_use_activated_ability(2) or (data.current_ammo or 120) >= 120 then
		return
	end
	
	self._career_extension:start_activated_ability_cooldown(1)
	self._career_extension:start_activated_ability_cooldown(2)
	
	
	

	
	
	
	

end

function CareerAbilityRatlingGunnerReload:force_trigger_ability()
	self:_start()
end
function CareerAbilityRatlingGunnerReload:_ability_available() 
	local career_extension = self._career_extension
	local status_extension = self._status_extension
	local locomotion_extension = self._locomotion_extension
	
	local can_use = career_extension:can_use_activated_ability(2)
	local is_disabled = status_extension:is_disabled()
	
	return can_use and not is_disabled 
end

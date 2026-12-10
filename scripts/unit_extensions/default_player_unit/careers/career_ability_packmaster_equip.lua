CareerAbilityPackmasterEquip = class(CareerAbilityPackmasterEquip, CareerAbilityDarkPactBase)

function CareerAbilityPackmasterEquip:init(extension_init_context, unit, extension_init_data, ability_data)
	self.super.init(self, extension_init_context, unit, extension_init_data, ability_data)

	self._ability_default_startup_delay_time = self._ability_data.startup_delay_time
	self:freeze()
end

function CareerAbilityPackmasterEquip:update(unit, input, dt, context, t)
	if self._freezed then
		return
	end

	if not self._equip_ready then
		if not self._equip_startup_delay_time then
			if self:_ability_available() then
				self._equip_startup_delay_time = t + self._ability_default_startup_delay_time
			end
		elseif not self._equip_ready and self._equip_startup_delay_time <= t then
			self._equip_ready = true
		end
	end

	local startup_delay_time = self._equip_startup_delay_time
	if startup_delay_time then
		local default_delay_time = self._ability_default_startup_delay_time
		local fraction = math.clamp( (startup_delay_time - t) / default_delay_time, 0, 1)
		self._startup_delay_fraction = fraction
	end
end



function CareerAbilityPackmasterEquip:was_triggered()
	if self:_ability_available() and self._equip_ready then
		self:_start()
		return true
	end

	return false
end

function CareerAbilityPackmasterEquip:startup_delay_fraction()
	return self._startup_delay_fraction
end

function CareerAbilityPackmasterEquip:startup_delay_time()
	return self._equip_startup_delay_time
end

function CareerAbilityPackmasterEquip:_start()
	self.super._start(self)

	self:freeze()
	self._equip_ready = nil
	self._startup_delay_fraction = nil
	self._equip_startup_delay_time = nil
end

function CareerAbilityPackmasterEquip:unfreeze()
	self._freezed = false
end

function CareerAbilityPackmasterEquip:freeze()
	self._freezed = true
end
require "scripts/unit_extensions/human/ai_player_unit/ai_shield_user_husk_extension"

BulwarkHuskShieldExtension = class(BulwarkHuskShieldExtension, AIShieldUserHuskExtension)

function BulwarkHuskShieldExtension:init(extension_init_context, unit, extension_init_data)
	self.super.init(self, extension_init_context, unit, extension_init_data)
end

function BulwarkHuskShieldExtension:destroy()
end

function BulwarkHuskShieldExtension:can_block_attack(attacker_unit, trueflight_blocking, hit_direction)
	return self.super.can_block_attack(self, attacker_unit, trueflight_blocking, hit_direction)

end

function BulwarkHuskShieldExtension:get_is_blocking()
	return self.super.get_is_blocking(self)
end

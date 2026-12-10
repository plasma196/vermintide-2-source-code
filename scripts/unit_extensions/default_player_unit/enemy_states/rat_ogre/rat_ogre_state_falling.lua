RatOgreStateFalling = class(RatOgreStateFalling, EnemyCharacterStateFalling)

function RatOgreStateFalling:init( character_state_init_context )
	RatOgreStateFalling.super.init( self, character_state_init_context )
end
function RatOgreStateFalling:on_exit(unit, input, dt, context, t, previous_state, params)
	RatOgreStateFalling.super.on_exit(self, unit, input, dt, context, t, previous_state, params)
end
function RatOgreStateFalling:on_enter(unit, input, dt, context, t, previous_state, params)
	RatOgreStateFalling.super.on_enter(self, unit, input, dt, context, t, previous_state, params)
end

function RatOgreStateFalling:update( unit, input, dt, context, t )
	local ghost_mode_extension = self._ghost_mode_extension
	local in_ghost_mode = ghost_mode_extension:is_in_ghost_mode()
	local handled = self:common_movement(in_ghost_mode, dt, unit)
	if not handled then
		CharacterStateHelper.update_weapon_actions( t, unit, self._input_extension, self._inventory_extension, self._health_extension )
	end
end
ChaosTrollStateStanding = class(ChaosTrollStateStanding, EnemyCharacterStateStanding)

function ChaosTrollStateStanding:init(character_state_init_context)
	ChaosTrollStateStanding.super.init(self, character_state_init_context)
	self._vomit_ability_id = self._career_extension:ability_id("vomit")

end


function ChaosTrollStateStanding:on_enter(unit, input, dt, context, t, previous_state, params)
	ChaosTrollStateStanding.super.on_enter(self, unit, input, dt, context, t, previous_state, params)
end
function ChaosTrollStateStanding:update(unit, input, dt, context, t)
	local handled = self:common_state_changes()
	if handled then
		return
	end

	local csm = self._csm
	local career_extension = self._career_extension

	if career_extension:ability_was_triggered(self._vomit_ability_id) then
		csm:change_state("troll_vomiting")
		return
	end


	local input_extension = self._input_extension
	local status_extension = self._status_extension
	local first_person_extension = self._first_person_extension
	local is_crouching = status_extension:is_crouching()

	local toggle_crouch = input_extension.toggle_crouch
	CharacterStateHelper.check_crouch(unit, input_extension, status_extension, toggle_crouch, first_person_extension, t)

	self:_update_taunt_dialogue(t)
	handled = self:common_movement(t)
	if not handled then
		CharacterStateHelper.update_weapon_actions( t, unit, self._input_extension, self._inventory_extension, self._health_extension )
	end
end

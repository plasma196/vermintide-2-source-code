RatlingGunnerStateStanding = class(RatlingGunnerStateStanding, EnemyCharacterStateStanding)

function RatlingGunnerStateStanding:init(character_state_init_context)
	RatlingGunnerStateStanding.super.init(self, character_state_init_context)
	self._fire_ability_id = self._career_extension:ability_id("fire")
	self._reload_ability_id = self._career_extension:ability_id("reload")
end

function RatlingGunnerStateStanding:on_enter(unit, input, dt, context, t, previous_state, params)
	RatlingGunnerStateStanding.super.on_enter(self, unit, input, dt, context, t, previous_state, params)

	self._left_wpn_particle_node_name = "g_ratlinggun"
	self._left_wpn_particle_name = "fx/wpnfx_gunner_enemy_in_range_1p"
	
end

function RatlingGunnerStateStanding:update(unit, input, dt, context, t)
	local handled = self:common_state_changes()
	if handled then
		return
	end

	local csm = self._csm
	local career_extension = self._career_extension

	

	if not handled then
		CharacterStateHelper.update_weapon_actions( t, unit, self._input_extension, self._inventory_extension, self._health_extension )
	end

	
	
	
	

	self:_update_taunt_dialogue(t)
	handled = self:common_movement(t)
end


function RatlingGunnerStateStanding:debug_display_ammo()
	local unit = self._unit
	local blackboard = BLACKBOARDS[ unit ]
	local data = blackboard.attack_pattern_data or {}
	local current_ammo = data.current_ammo or self._breed.max_ammo
	local screen_width = RESOLUTION_LOOKUP["res_w"]
	local screen_height = RESOLUTION_LOOKUP["res_h"]
	local pos_y = screen_height * 0.85
	local pos_x = screen_width * 0.87
	local color = Color(100,255,0)
	local text_pos = Vector3(pos_x, pos_y, 10)
	local font_size = 40
	local string_ammo = string.format("Ammo: %2d", current_ammo)
	Debug.draw_text(string_ammo, text_pos, font_size, color)
end
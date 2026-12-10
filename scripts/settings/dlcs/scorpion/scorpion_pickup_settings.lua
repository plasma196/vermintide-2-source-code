local settings = DLCSettings.scorpion

settings.pickups = {
	ammo = {
		ammo_throwing_axe_01_t2_magic_01 = {
			unit_name = "units/weapons/player/wpn_dw_thrown_axe_01_t2/pup_dw_thrown_axe_01_t2_magic_01",
			unit_template_name = "limited_owned_pickup_projectile_unit",
			type = "ammo",
			refill_amount = 1,
			spawn_weighting = 0.000001,
			hud_description = "interaction_ammunition_axe",
			only_once = true,
			pickup_sound_event = "pickup_ammo",
			
			local_pickup_sound = true,
			debug_pickup_category = "throwing_weapons",
			consumable_item = true,
			outline_distance = "small_pickup",
			can_interact_func = function(interactor_unit, interactable_unit, data)
				local inventory_extension = ScriptUnit.has_extension(interactor_unit, "inventory_system")
				return inventory_extension and inventory_extension:has_ammo_consuming_weapon_equipped("throwing_axe")
			end,
			outline_available_func = function(local_player_unit)
				local inventory_extension = ScriptUnit.has_extension(local_player_unit, "inventory_system")
				return inventory_extension and inventory_extension:has_ammo_consuming_weapon_equipped("throwing_axe")
			end,
		},
		link_ammo_throwing_axe_01_t2_magic_01 = {
			unit_name = "units/weapons/player/wpn_dw_thrown_axe_01_t2/pup_dw_thrown_axe_01_t2_magic_01",
			unit_template_name = "limited_owned_pickup_unit",
			type = "ammo",
			refill_amount = 1,
			spawn_weighting = 0.000001,
			hud_description = "interaction_ammunition_axe",
			only_once = true,
			pickup_sound_event = "pickup_ammo",
			
			local_pickup_sound = true,
			debug_pickup_category = "throwing_weapons",
			consumable_item = true,
			outline_distance = "small_pickup",
			can_interact_func = function(interactor_unit, interactable_unit, data)
				local inventory_extension = ScriptUnit.has_extension(interactor_unit, "inventory_system")
				return inventory_extension and inventory_extension:has_ammo_consuming_weapon_equipped("throwing_axe")
			end,
			outline_available_func = function(local_player_unit)
				local inventory_extension = ScriptUnit.has_extension(local_player_unit, "inventory_system")
				return inventory_extension and inventory_extension:has_ammo_consuming_weapon_equipped("throwing_axe")
			end,
		},
	}
}
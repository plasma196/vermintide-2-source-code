local settings = DLCSettings.mutators_batch_02

settings.pickups = {
	level_events = {
		mutator_statue_01 = {
			unit_name = "units/weapons/player/pup_mutator_statue_01/pup_mutator_statue_01",
			unit_template_name = "pickup_projectile_unit",
			type = "inventory_item",
			spawn_weighting = 0.000001,
			slot_name = "slot_level_event",
			item_name = "mutator_statue_01",
			item_description = "mutator_statue_01",
			wield_on_pickup = true,
			hud_description = "mutator_statue_01",
			only_once = true,
			debug_pickup_category = "level_event",
		}
	}
}
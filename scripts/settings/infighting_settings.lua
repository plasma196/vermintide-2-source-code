local DEFAULT_IGNORED_BREEDS = table.set({
	"chaos_dummy_exalted_sorcerer_drachenfels",
	"chaos_dummy_sorcerer",
	"chaos_greed_pinata",
	
	"critter_nurgling", 
	"critter_rat",
	"critter_pig",
})




InfightingSettings = {
	none = {
		crowded_slots = 0,
		max_slots = 0,
		distance = 1,
		boid_radius = 1,
		trigger_minion_target_search = 100,
		ignored_breed_filter = table.merge({}, DEFAULT_IGNORED_BREEDS),
	},
	small = {
		crowded_slots = 10,
		max_slots = 12,
		distance = 2,
		boid_radius = 0.3,
		trigger_minion_target_search = 100,
		ignored_breed_filter = table.merge({}, DEFAULT_IGNORED_BREEDS),
	},
	medium = {
		crowded_slots = 10,
		max_slots = 12,
		distance = 2,
		boid_radius = 0.4,
		trigger_minion_target_search = 100,
		ignored_breed_filter = table.merge({}, DEFAULT_IGNORED_BREEDS),
	},
	large = {
		crowded_slots = 10,
		max_slots = 12,
		distance = 2,
		boid_radius = 0.5,
		trigger_minion_target_search = 100,
		ignored_breed_filter = table.merge({}, DEFAULT_IGNORED_BREEDS),
	},
	boss = {
		crowded_slots = 18,
		max_slots = 16,
		distance = 2,
		boid_radius = 0.6,
		trigger_minion_target_search = 100,
		ignored_breed_filter = table.merge(table.set({
			"pet_skeleton", 
			"pet_skeleton_dual_wield",
			"pet_skeleton_armored",
			"pet_skeleton_with_shield",
		}), DEFAULT_IGNORED_BREEDS),
	},
	skeleton_pet = {
		crowded_slots = 4,
		max_slots = 4,
		distance = 2,
		boid_radius = 0.3,
		trigger_minion_target_search = 100,
		ignored_breed_filter = table.merge({}, DEFAULT_IGNORED_BREEDS),
	},
	skeleton_pet_shield = {
		crowded_slots = 7,
		max_slots = 7,
		distance = 2,
		boid_radius = 0.4,
		trigger_minion_target_search = 100,
		ignored_breed_filter = table.merge({}, DEFAULT_IGNORED_BREEDS),
	},
}
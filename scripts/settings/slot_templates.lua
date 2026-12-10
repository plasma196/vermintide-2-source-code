






SlotTypeSettings = {
	normal= {
		count = 9,
		distance = 1.85,
		queue_distance = 3.0,
		dialogue_surrounded_count = 4,
		use_wait_slots = true,
		priority = 2,
		radius = 0.5,
		debug_color = "lime",
	},

	medium = {
		count = 8,
		distance = 2.20,
		queue_distance = 3.5,
		dialogue_surrounded_count = 3,
		use_wait_slots = true,
		priority = 1.5,
		radius = 1,
		debug_color = "yellow",
	},
	
	large = {
		count = 4,
		distance = 2.25,
		queue_distance = 3.5,
		dialogue_surrounded_count = 2,
		use_wait_slots = false,
		priority = 1,
		radius = 1.5,
		debug_color = "red",
	},
}













local dummy_data = { disable_slot_search = true, } 

SlotTemplates = {
	
	normal = {
		
		skaven_horde = {
			slot_type = "normal",
			abandon_slot_when_blocked = false,
			abandon_slot_when_blocked_time = 0.3,
			abandon_slot_when_staggered = false,
			abandon_slot_when_staggered_time = 0.3,
			prioritize_queued_units_on_death = true,
			min_wait_queue_distance = 2,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = true,
		},
		skaven_roamer = {
			slot_type = "normal",
			abandon_slot_when_blocked = false,
			prioritize_queued_units_on_death = true,
			restricted_queue_distance = true,
			min_wait_queue_distance = 2,
		},
		skaven_elite = {
			slot_type = "normal",
			min_wait_queue_distance = 3,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = false,
		},
		
		chaos_horde = {
			slot_type = "normal",
			abandon_slot_when_blocked = false,
			abandon_slot_when_blocked_time = 0.3,
			abandon_slot_when_staggered = true,
			abandon_slot_when_staggered_time = 0.3,
			prioritize_queued_units_on_death = true,
			min_wait_queue_distance = 3.5,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = true,
		},
		chaos_roamer = {
			slot_type = "medium",
			prioritize_queued_units_on_death = true,
			min_wait_queue_distance = 3,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = false,
		},
		chaos_elite = {
			slot_type = "medium",
			min_wait_queue_distance = 3,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = false,
		},
		chaos_large_elite = {
			slot_type = "large",
			min_wait_queue_distance = 3,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = false,
		},
		boss = dummy_data,
	},
	
	hard = {
		
		skaven_horde = {
			slot_type = "normal",
			abandon_slot_when_blocked = false,
			abandon_slot_when_blocked_time = 0.3,
			abandon_slot_when_staggered = false,
			abandon_slot_when_staggered_time = 0.3,
			prioritize_queued_units_on_death = true,
			min_wait_queue_distance = 2,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = true,
		},
		skaven_roamer = {
			slot_type = "normal",
			abandon_slot_when_blocked = false,
			prioritize_queued_units_on_death = true,
			restricted_queue_distance = true,
			min_wait_queue_distance = 2,
		},
		skaven_elite = {
			slot_type = "normal",
			min_wait_queue_distance = 3,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = false,
		},
		
		chaos_horde = {
			slot_type = "normal",
			abandon_slot_when_blocked = false,
			abandon_slot_when_blocked_time = 0.3,
			abandon_slot_when_staggered = true,
			abandon_slot_when_staggered_time = 0.3,
			prioritize_queued_units_on_death = true,
			min_wait_queue_distance = 3.5,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = true,
		},
		chaos_roamer = {
			slot_type = "medium",
			prioritize_queued_units_on_death = true,
			min_wait_queue_distance = 3,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = false,
		},
		chaos_elite = {
			slot_type = "medium",
			min_wait_queue_distance = 3,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = false,
		},
		chaos_large_elite = {
			slot_type = "large",
			min_wait_queue_distance = 3,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = false,
		},
		boss = dummy_data,
	},
	
	harder = {
		
		skaven_horde = {
			slot_type = "normal",
			abandon_slot_when_blocked = false,
			abandon_slot_when_blocked_time = 0.3,
			abandon_slot_when_staggered = false,
			abandon_slot_when_staggered_time = 0.3,
			prioritize_queued_units_on_death = true,
			min_wait_queue_distance = 2,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = true,
		},
		skaven_roamer = {
			slot_type = "normal",
			abandon_slot_when_blocked = false,
			prioritize_queued_units_on_death = true,
			restricted_queue_distance = true,
			min_wait_queue_distance = 2,
		},
		skaven_elite = {
			slot_type = "normal",
			min_wait_queue_distance = 3,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = false,
		},
		
		chaos_horde = {
			slot_type = "normal",
			abandon_slot_when_blocked = false,
			abandon_slot_when_blocked_time = 0.3,
			abandon_slot_when_staggered = true,
			abandon_slot_when_staggered_time = 0.3,
			prioritize_queued_units_on_death = true,
			min_wait_queue_distance = 3.5,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = true,
		},
		chaos_roamer = {
			slot_type = "medium",
			prioritize_queued_units_on_death = true,
			min_wait_queue_distance = 3,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = false,
		},
		chaos_elite = {
			slot_type = "medium",
			min_wait_queue_distance = 3,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = false,
		},
		chaos_large_elite = {
			slot_type = "large",
			min_wait_queue_distance = 3,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = false,
		},
		boss = dummy_data,
	},
	
	hardest = {
		
		skaven_horde = {
			slot_type = "normal",
			abandon_slot_when_blocked = false,
			abandon_slot_when_blocked_time = 0.3,
			abandon_slot_when_staggered = false,
			abandon_slot_when_staggered_time = 0.3,
			prioritize_queued_units_on_death = true,
			min_wait_queue_distance = 2,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = true,
		},
		skaven_roamer = {
			slot_type = "normal",
			abandon_slot_when_blocked = false,
			prioritize_queued_units_on_death = true,
			restricted_queue_distance = true,
			min_wait_queue_distance = 2,
		},
		skaven_elite = {
			slot_type = "normal",
			min_wait_queue_distance = 3,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = false,
		},
		
		chaos_horde = {
			slot_type = "normal",
			abandon_slot_when_blocked = false,
			abandon_slot_when_blocked_time = 0.3,
			abandon_slot_when_staggered = true,
			abandon_slot_when_staggered_time = 0.3,
			prioritize_queued_units_on_death = true,
			min_wait_queue_distance = 3.5,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = true,
		},
		chaos_roamer = {
			slot_type = "medium",
			prioritize_queued_units_on_death = true,
			min_wait_queue_distance = 3,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = false,
		},
		chaos_elite = {
			slot_type = "medium",
			min_wait_queue_distance = 3,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = false,
		},
		chaos_large_elite = {
			slot_type = "large",
			min_wait_queue_distance = 3,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = false,
		},
		boss = dummy_data,
	},
	
	cataclysm = {
		
		skaven_horde = {
			slot_type = "normal",
			abandon_slot_when_blocked = false,
			abandon_slot_when_blocked_time = 0.3,
			abandon_slot_when_staggered = false,
			abandon_slot_when_staggered_time = 0.3,
			prioritize_queued_units_on_death = true,
			min_wait_queue_distance = 2,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = true,
		},
		skaven_roamer = {
			slot_type = "normal",
			abandon_slot_when_blocked = false,
			prioritize_queued_units_on_death = true,
			restricted_queue_distance = true,
			min_wait_queue_distance = 2,
		},
		skaven_elite = {
			slot_type = "normal",
			min_wait_queue_distance = 3,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = false,
		},
		skaven_boss = dummy_data,

		
		chaos_horde = {
			slot_type = "normal",
			abandon_slot_when_blocked = false,
			abandon_slot_when_blocked_time = 0.3,
			abandon_slot_when_staggered = true,
			abandon_slot_when_staggered_time = 0.3,
			prioritize_queued_units_on_death = true,
			min_wait_queue_distance = 3.5,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = true,
		},
		chaos_roamer = {
			slot_type = "medium",
			prioritize_queued_units_on_death = true,
			min_wait_queue_distance = 3,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = false,
		},
		chaos_elite = {
			slot_type = "medium",
			min_wait_queue_distance = 3,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = false,
		},
		chaos_large_elite = {
			slot_type = "large",
			min_wait_queue_distance = 3,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = false,
		},
		boss = dummy_data,
	},
	cataclysm_2 = {
		
		skaven_horde = {
			slot_type = "normal",
			abandon_slot_when_blocked = false,
			abandon_slot_when_blocked_time = 0.3,
			abandon_slot_when_staggered = false,
			abandon_slot_when_staggered_time = 0.3,
			prioritize_queued_units_on_death = true,
			min_wait_queue_distance = 2,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = true,
		},
		skaven_roamer = {
			slot_type = "normal",
			abandon_slot_when_blocked = false,
			prioritize_queued_units_on_death = true,
			restricted_queue_distance = true,
			min_wait_queue_distance = 2,
		},
		skaven_elite = {
			slot_type = "normal",
			min_wait_queue_distance = 3,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = false,
		},
		
		chaos_horde = {
			slot_type = "normal",
			abandon_slot_when_blocked = false,
			abandon_slot_when_blocked_time = 0.3,
			abandon_slot_when_staggered = true,
			abandon_slot_when_staggered_time = 0.3,
			prioritize_queued_units_on_death = true,
			min_wait_queue_distance = 3.5,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = true,
		},
		chaos_roamer = {
			slot_type = "medium",
			prioritize_queued_units_on_death = true,
			min_wait_queue_distance = 3,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = false,
		},
		chaos_elite = {
			slot_type = "medium",
			min_wait_queue_distance = 3,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = false,
		},
		chaos_large_elite = {
			slot_type = "large",
			min_wait_queue_distance = 3,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = false,
		},
		boss = dummy_data,
	},
	cataclysm_3 = {
		
		skaven_horde = {
			slot_type = "normal",
			abandon_slot_when_blocked = false,
			abandon_slot_when_blocked_time = 0.3,
			abandon_slot_when_staggered = false,
			abandon_slot_when_staggered_time = 0.3,
			prioritize_queued_units_on_death = true,
			min_wait_queue_distance = 2,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = true,
		},
		skaven_roamer = {
			slot_type = "normal",
			abandon_slot_when_blocked = false,
			prioritize_queued_units_on_death = true,
			restricted_queue_distance = true,
			min_wait_queue_distance = 2,
		},
		skaven_elite = {
			slot_type = "normal",
			min_wait_queue_distance = 3,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = false,
		},
		
		chaos_horde = {
			slot_type = "normal",
			abandon_slot_when_blocked = false,
			abandon_slot_when_blocked_time = 0.3,
			abandon_slot_when_staggered = true,
			abandon_slot_when_staggered_time = 0.3,
			prioritize_queued_units_on_death = true,
			min_wait_queue_distance = 3.5,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = true,
		},
		chaos_roamer = {
			slot_type = "medium",
			prioritize_queued_units_on_death = true,
			min_wait_queue_distance = 3,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = false,
		},
		chaos_elite = {
			slot_type = "medium",
			min_wait_queue_distance = 3,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = false,
		},
		chaos_large_elite = {
			slot_type = "large",
			min_wait_queue_distance = 3,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = false,
		},
		boss = dummy_data,
	},
	versus_base = {
		
		skaven_horde = {
			slot_type = "normal",
			abandon_slot_when_blocked = false,
			abandon_slot_when_blocked_time = 0.3,
			abandon_slot_when_staggered = false,
			abandon_slot_when_staggered_time = 0.3,
			prioritize_queued_units_on_death = true,
			min_wait_queue_distance = 2,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = true,
		},
		skaven_roamer = {
			slot_type = "normal",
			abandon_slot_when_blocked = false,
			prioritize_queued_units_on_death = true,
			restricted_queue_distance = true,
			min_wait_queue_distance = 2,
		},
		skaven_elite = {
			slot_type = "normal",
			min_wait_queue_distance = 3,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = false,
		},
		
		chaos_horde = {
			slot_type = "normal",
			abandon_slot_when_blocked = false,
			abandon_slot_when_blocked_time = 0.3,
			abandon_slot_when_staggered = true,
			abandon_slot_when_staggered_time = 0.3,
			prioritize_queued_units_on_death = true,
			min_wait_queue_distance = 3.5,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = true,
		},
		chaos_roamer = {
			slot_type = "medium",
			prioritize_queued_units_on_death = true,
			min_wait_queue_distance = 3,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = false,
		},
		chaos_elite = {
			slot_type = "medium",
			min_wait_queue_distance = 3,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = false,
		},
		chaos_large_elite = {
			slot_type = "large",
			min_wait_queue_distance = 3,
			restricted_queue_distance = true,
			avoid_slots_behind_overwhelmed_target = false,
		},
		boss = dummy_data,
	},
}

DLCUtils.map_list("slot_templates_file_names", function(file_name)
	return table.merge_recursive(SlotTemplates, require(file_name))
end)
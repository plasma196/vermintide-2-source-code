local local_is_unlocked_function = function(career, hero_name, hero_level)






	local unlocked, reason = career:override_available_for_mechanism()
	if not unlocked then
		return unlocked, reason
	end

	local dlc_name
	unlocked, reason, dlc_name = career:is_dlc_unlocked()
	if not unlocked then
		return false, reason, dlc_name
	end

	return true
end

local local_is_dlc_unlocked = function(career)
	if Managers.unlock:is_dlc_unlocked("carousel") then
		return true
	else
		return false, "dlc_not_owned", "carousel"
	end
end

local local_override_available_for_mechanism = function(career)
	local settings = Managers.mechanism:mechanism_setting_for_title("override_career_availability")
	local career_name = career.display_name
	if settings and settings[career_name] == false then
		return false, "disabled_for_mechanism"
	end

	return true
end

CareerActionNames.vs_gutter_runner = {
}

CareerActionNames.vs_poison_wind_globadier = {
}

CareerActionNames.vs_packmaster = {
}
















CareerActionNames.vs_ratling_gunner = {
}

CareerActionNames.vs_warpfire_thrower = {
}
CareerActionNames.vs_chaos_troll = {}

CareerActionNames.vs_rat_ogre = {}





CareerSettings.vs_undecided = {
	name = "vs_undecided",
	display_name = "vs_undecided",
	description = "vs_pactsworn_undecided_desc",
	icon = "icons_placeholder",

	portrait_image = "unit_frame_portrait_default",
	picking_image = "icons_placeholder",
	picking_image_square = "icons_placeholder",
	category_image = "icons_placeholder",

	profile_name = "vs_undecided",
	playfab_name = "vs_undecided",
	excluded_from_weave_loadouts = true,
	
	is_unlocked_function = local_is_unlocked_function,
	is_dlc_unlocked = local_is_dlc_unlocked,
	override_available_for_mechanism = local_override_available_for_mechanism,
}

CareerSettings.vs_gutter_runner = {
	name = "vs_gutter_runner",
	breed = PlayerBreeds.vs_gutter_runner,
	display_name = "vs_gutter_runner",
	description = "vs_pactsworn_special_gutter_runner_desc",
	icon = "icons_placeholder",
	portrait_image = "unit_frame_portrait_vs_gutter_runner",
	picking_image = "medium_unit_frame_portrait_gutter_runner",
	picking_image_square = "pactsworn_portrait_diamond_gutter_runner",
	store_tag_icon = "store_tag_icon_vs_pactsworn",
	category_image = "category_icon_vs_gutter_runner",
	sort_order = 1,
	sound_character = "witch_hunter_zealot",
	talent_tree_index = 1,
	item_types = {
		
	},
	activated_ability = ActivatedAbilitySettings.vs_gutter_runner,
	passive_ability = PassiveAbilitySettings.vs_gutter_runner,
	attributes = {
		base_critical_strike_chance = 0.05,
		max_hp = 30, 
	},
	video = {
		material_name = "wh_zealot",
		resource = "video/career_videos/victor/wh_zealot",
	},
	package_name = "resource_packages/careers/wh_zealot",
	base_skin = "skaven_gutter_runner_skin_0000",
	base_weapon = "vs_gutter_runner_claws",
	preview_animation = "career_idle_01",
	preview_idle_animation = "career_idle_01",
	preview_items = {
		{item_name="vs_gutter_runner_claws"},
	},
	preview_wield_slot = "melee",
	profile_name = "vs_gutter_runner",
	playfab_name = "vs_gutter_runner",
	excluded_from_weave_loadouts = true,
	career_info_settings = {
		{
			name = "pounce",
			icon = "gutter_runner_01",
			description = "vs_htp_gutter_pounce_description_line1",
			title = "vs_htp_gutter_pounce",
			input_action = "dark_pact_action_one",
			gamepad_input = "action_one",
		},
		{
			name = "foff",
			icon = "gutter_runner_02",
			description = "vs_htp_gutter_smoke_description_line1",
			title = "vs_htp_gutter_smoke",
			input_action = "dark_pact_reload",
			gamepad_input = "weapon_reload_input",
		}
	},

	is_unlocked_function = local_is_unlocked_function,
	is_dlc_unlocked = local_is_dlc_unlocked,
	override_available_for_mechanism = local_override_available_for_mechanism,


	loadout_equipment_slots = {
		"melee",
		"ranged",
		"necklace",
		"ring",
		"trinket",
		"weapon_pose",
	},

	item_slot_types_by_slot_name = {
		slot_melee = { "melee" },
		slot_necklace = { "necklace" },
		slot_ring = { "ring" },
		slot_trinket_1 = { "trinket" },
		slot_hat = { "hat" },
		slot_skin = { "skin" },
		slot_frame = { "frame" },
		slot_pose = { "weapon_pose" }, 
	},

	additional_character_states_list = {
		"GutterRunnerStateFoff",
		"GutterRunnerStateProwling",
		"GutterRunnerStatePinning",
		"GutterRunnerStatePouncing",
		"GutterRunnerStateStanding",
		"GutterRunnerStateWalking",
		"GutterRunnerStateJumping",
		"GutterRunnerStateFalling",
	},
}

CareerSettings.vs_poison_wind_globadier = {
	name = "vs_poison_wind_globadier",
	breed = PlayerBreeds.vs_poison_wind_globadier,
	display_name = "vs_poison_wind_globadier",
	description = "vs_pactsworn_special_globadier_desc",
	icon = "icons_placeholder",
	portrait_image = "unit_frame_portrait_vs_poison_wind_globadier",
	picking_image = "medium_unit_frame_portrait_globardier",
	picking_image_square = "pactsworn_portrait_diamond_globadier",
	store_tag_icon = "store_tag_icon_vs_pactsworn",
	category_image = "category_icon_vs_poison_wind_globadier",
	sort_order = 1,
	sound_character = "dwarf_slayer",
	talent_tree_index = 1,	
	item_types = {
		
	},
	activated_ability = ActivatedAbilitySettings.vs_poison_wind_globadier,
	passive_ability = PassiveAbilitySettings.vs_poison_wind_globadier,
	attributes = {
		base_critical_strike_chance = 0.05,
		max_hp = 30, 
	},
	video = {
		material_name = "dr_slayer",
		resource = "video/career_videos/bardin/dr_slayer",
	},
	package_name = "resource_packages/careers/dr_slayer",
	base_skin = "skaven_wind_globadier_skin_0000",
	base_weapon = "vs_poison_wind_globadier_orb",
	hide_weapons = true,
	preview_animation = "career_idle_01",
	preview_idle_animation = "career_idle_01",
	preview_items = {
		{item_name="vs_poison_wind_globadier_orb"},
	},
	preview_wield_slot = "melee",
	profile_name = "vs_poison_wind_globadier",
	playfab_name = "vs_poison_wind_globadier",
	excluded_from_weave_loadouts = true,
	career_info_settings = {
		{
			name = "gas",
			icon = "globadier_01",
			description = "vs_htp_globadier_globe_description_line2",
			title = "vs_htp_globadier_globe",
			input_action = "dark_pact_action_one",
			gamepad_input = "action_one",
		},










	},

	is_unlocked_function = local_is_unlocked_function,
	is_dlc_unlocked = local_is_dlc_unlocked,
	override_available_for_mechanism = local_override_available_for_mechanism,

	loadout_equipment_slots = {
		"melee",
		"melee",
		"necklace",
		"ring",
		"trinket",
		"weapon_pose",
	},

	item_slot_types_by_slot_name = {
		slot_melee = { "melee" },
		slot_necklace = { "necklace" },
		slot_ring = { "ring" },
		slot_trinket_1 = { "trinket" },
		slot_hat = { "hat" },
		slot_skin = { "skin" },
		slot_frame = { "frame" },
		slot_pose = { "weapon_pose" }, 
	},

	additional_character_states_list = {
		"PoisonWindGlobadierStateStanding",
		"PoisonWindGlobadierStateSuiciding",
		"PoisonWindGlobadierStateThrowing",
		"PoisonWindGlobadierStateWalking",
		"PoisonWindGlobadierStateJumping",
		"PoisonWindGlobadierStateFalling",
	},
}

CareerSettings.vs_packmaster = {
	name = "vs_packmaster",
	breed = PlayerBreeds.vs_packmaster,
	display_name = "vs_packmaster",
	description = "vs_pactsworn_special_packmaster_desc",
	icon = "icons_placeholder",
	portrait_image = "unit_frame_portrait_vs_packmaster",
	picking_image = "medium_unit_frame_portrait_packmaster",
	picking_image_square = "pactsworn_portrait_diamond_packmaster",
	store_tag_icon = "store_tag_icon_vs_pactsworn",
	category_image = "category_icon_vs_packmaster",
	sort_order = 1,
	sound_character = "dwarf_slayer",
	talent_tree_index = 1,	
	item_types = {
		
	},
	activated_ability = ActivatedAbilitySettings.vs_packmaster,
	passive_ability = PassiveAbilitySettings.vs_packmaster,
	attributes = {
		base_critical_strike_chance = 0.05,
		max_hp = 50, 
	},
	video = {
		material_name = "dr_slayer",
		resource = "video/career_videos/bardin/dr_slayer",
	},
	package_name = "resource_packages/careers/dr_slayer",
	base_skin = "skaven_pack_master_skin_0000",
	base_weapon = "vs_packmaster_claw",
	preview_animation = "career_idle_01",
	preview_idle_animation = "career_idle_01",
	preview_items = {
		{item_name = "vs_packmaster_claw" },
	},
	preview_wield_slot = "melee",
	profile_name = "vs_packmaster",
	playfab_name = "vs_packmaster",
	excluded_from_weave_loadouts = true,
	career_info_settings = {
		{
			name = "grab",
			icon = "packmaster_01",
			description = "vs_htp_packmaster_hook_description_line1",
			title = "vs_htp_packmaster_hook",
			input_action = "dark_pact_action_one",
			gamepad_input = "action_one",
			
			double_input = true,
		},
		
		
		
		
		
		
		
		
	},

	is_unlocked_function = local_is_unlocked_function, 	
	is_dlc_unlocked = local_is_dlc_unlocked,
	override_available_for_mechanism = local_override_available_for_mechanism,

	loadout_equipment_slots = {
		"melee",
		"melee",
		"necklace",
		"ring",
		"trinket",
		"weapon_pose",
	},

	item_slot_types_by_slot_name = {
		slot_melee = { "melee" },
		slot_necklace = { "necklace" },
		slot_ring = { "ring" },
		slot_trinket_1 = { "trinket" },
		slot_hat = { "hat" },
		slot_skin = { "skin" },
		slot_frame = { "frame" },
		slot_pose = { "weapon_pose" }, 
	},

	additional_character_states_list = {
		"PackmasterStateDragging",
		"PackmasterStateEquipping",
		"PackmasterStateGrabbing",
		"PackmasterStateHoisting",
		"PackmasterStateStanding",
		"PackmasterStateWalking",
		"PackmasterStateJumping",
		"PackmasterStateFalling",
	},
}






































































































































































































































CareerSettings.vs_ratling_gunner = {
	name = "vs_ratling_gunner",
	breed = PlayerBreeds.vs_ratling_gunner,
	display_name = "vs_ratling_gunner",
	description = "vs_pactsworn_special_rattling_gunner_desc",
	icon = "icons_placeholder",
	portrait_image = "unit_frame_portrait_vs_ratling_gunner",
	picking_image = "medium_unit_frame_portrait_ratling_gunner",
	picking_image_square = "pactsworn_portrait_diamond_ratling_gunner",
	store_tag_icon = "store_tag_icon_vs_pactsworn",
	category_image = "category_icon_vs_ratling_gunner",
	sort_order = 1,
	sound_character = "dwarf_slayer",
	talent_tree_index = 1,	
	item_types = {
		
	},
	activated_ability = ActivatedAbilitySettings.vs_ratling_gunner,
	passive_ability = PassiveAbilitySettings.vs_ratling_gunner,
	attributes = {
		base_critical_strike_chance = 0.05,
		max_hp = 50, 
	},
	video = {
		material_name = "dr_slayer",
		resource = "video/career_videos/bardin/dr_slayer",
	},
	package_name = "resource_packages/careers/dr_slayer",
	base_skin = "skaven_ratling_gunner_skin_0000",
	base_weapon = "vs_ratling_gunner_gun",
	preview_animation = "career_idle_01",
	preview_idle_animation = "career_idle_01",
	preview_items = {
		 {item_name = "vs_ratling_gunner_gun"},
	},
	preview_wield_slot = "melee",
	profile_name = "vs_ratling_gunner",
	playfab_name = "vs_ratling_gunner",
	excluded_from_weave_loadouts = true,
	career_info_settings = {
		{ 
			icon = "ratling_gunner_01",
			description = "vs_htp_ratling_gun_description_line1",
			title = "vs_htp_ratling_rapidfire",
			input_action = "dark_pact_action_one",
			gamepad_input = "action_one",
		},
		{ 
			name = "fire",	
			icon = "ratling_gunner_03",
			description = "vs_htp_ratling_reload_description_line1",
			title = "vs_htp_ratling_reload",
			input_action = "dark_pact_reload_hold",
			gamepad_input = "weapon_reload_input",
		},
	},

	is_unlocked_function = local_is_unlocked_function,
	is_dlc_unlocked = local_is_dlc_unlocked,
	override_available_for_mechanism = local_override_available_for_mechanism,

	loadout_equipment_slots = {
		"melee",
		"melee",
		"necklace",
		"ring",
		"trinket",
		"weapon_pose",
	},

	item_slot_types_by_slot_name = {
		slot_melee = { "melee" },
		slot_necklace = { "necklace" },
		slot_ring = { "ring" },
		slot_trinket_1 = { "trinket" },
		slot_hat = { "hat" },
		slot_skin = { "skin" },
		slot_frame = { "frame" },
		slot_pose = { "weapon_pose" }, 
	},

	additional_character_states_list = {
		"RatlingGunnerStateStanding",
		"RatlingGunnerStateWalking",
		"RatlingGunnerStateJumping",
		"RatlingGunnerStateFalling",
	},
}

CareerSettings.vs_warpfire_thrower = {
	name = "vs_warpfire_thrower",
	breed = PlayerBreeds.vs_warpfire_thrower,
	display_name = "vs_warpfire_thrower",
	description = "vs_pactsworn_special_warpfire_thrower_desc",
	icon = "icons_placeholder",
	portrait_image = "unit_frame_portrait_vs_warpfire_thrower",
	picking_image = "medium_unit_frame_portrait_warpfire",
	picking_image_square = "pactsworn_portrait_diamond_warpfire_thrower",
	store_tag_icon = "store_tag_icon_vs_pactsworn",
	category_image = "category_icon_vs_warpfire_thrower",
	sort_order = 1,
	sound_character = "dwarf_slayer",
	talent_tree_index = 1,
	item_types = {
		
	},
	activated_ability = ActivatedAbilitySettings.vs_warpfire_thrower,
	passive_ability = PassiveAbilitySettings.vs_warpfire_thrower,
	attributes = {
		base_critical_strike_chance = 0.05,
		max_hp = 50, 
	},
	video = {
		material_name = "dr_slayer",
		resource = "video/career_videos/bardin/dr_slayer",
	},
	package_name = "resource_packages/careers/dr_slayer",
	base_skin = "skaven_warpfire_thrower_skin_0000",
	base_weapon = "vs_warpfire_thrower_gun",
	preview_animation = "career_idle_01",
	preview_idle_animation = "career_idle_01",
	preview_items = {
		 {item_name = "vs_warpfire_thrower_gun"},
	},
	preview_wield_slot = "melee",
	profile_name = "vs_warpfire_thrower",
	playfab_name = "vs_warpfire_thrower",
	excluded_from_weave_loadouts = true,
	career_info_settings = {
		{
			name = "fire",
			icon = "warpfire_thrower_01",
			description = "vs_htp_warpfire_blast_description_line1",
			title = "vs_htp_wapfire_blast",
			input_action = "dark_pact_action_one",
			gamepad_input = "action_one",
		},
	},

	is_unlocked_function = local_is_unlocked_function,
	is_dlc_unlocked = local_is_dlc_unlocked,
	override_available_for_mechanism = local_override_available_for_mechanism,

	loadout_equipment_slots = {
		"melee",
		"melee",
		"necklace",
		"ring",
		"trinket",
		"weapon_pose",
	},

	item_slot_types_by_slot_name = {
		slot_melee = { "melee" },
		slot_necklace = { "necklace" },
		slot_ring = { "ring" },
		slot_trinket_1 = { "trinket" },
		slot_hat = { "hat" },
		slot_skin = { "skin" },
		slot_frame = { "frame" },
		slot_pose = { "weapon_pose" }, 
	},

	additional_character_states_list = {
		"WarpfireThrowerStateStanding",
		"WarpfireThrowerStateWalking",
		"WarpfireThrowerStateJumping",
		"WarpfireThrowerStateFalling",
	},
}
CareerSettings.vs_chaos_troll = {
	name = "vs_chaos_troll",
	breed = PlayerBreeds.vs_chaos_troll,
	display_name = "vs_chaos_troll",
	description = "vs_pactsworn_special_chaos_troll_desc",
	icon = "icons_placeholder",
	portrait_image = "unit_frame_portrait_vs_chaos_troll",
	picking_image = "medium_unit_frame_portrait_troll",
	picking_image_square = "pactsworn_portrait_diamond_troll",
	store_tag_icon = "store_tag_icon_vs_pactsworn",
	category_image = "icons_placeholder",
	sort_order = 1,
	sound_character = "dwarf_slayer",
	talent_tree_index = 1,
	item_types = {
		
	},
	activated_ability = ActivatedAbilitySettings.vs_chaos_troll,
	passive_ability = PassiveAbilitySettings.vs_chaos_troll,
	attributes = {
		base_critical_strike_chance = 0.05,
		max_hp = 800,
	},
	video = {
		material_name = "dr_slayer",
		resource = "video/career_videos/bardin/dr_slayer",
	},
	package_name = "resource_packages/careers/dr_slayer",
	base_skin = "chaos_troll_skin_0000",
	base_weapon = "vs_chaos_troll_axe",
	preview_animation = "career_idle_01",
	preview_idle_animation = "career_idle_01",
	preview_items = {
		 {item_name = "vs_chaos_troll_axe"},
	},
	preview_wield_slot = "melee",
	profile_name = "vs_chaos_troll",
	playfab_name = "vs_chaos_troll",
	excluded_from_weave_loadouts = true,

	career_info_settings = {
		{ 
			icon = "troll_01",
			description = "vs_htp_troll_melee_description_line1",
			title = "vs_htp_troll_melee",
			input_action = "dark_pact_action_one",
			gamepad_input = "action_one",
		},
		{ 
			name = "vomit",
			icon = "troll_02",
			description = "vs_htp_troll_vomit_description_line1",
			title = "vs_htp_troll_vomit",
			input_action = "dark_pact_action_two",
			gamepad_input = "action_two",
		},










	},

	is_unlocked_function = local_is_unlocked_function,
	is_dlc_unlocked = local_is_dlc_unlocked,
	override_available_for_mechanism = local_override_available_for_mechanism,

	loadout_equipment_slots = {
		"melee",
		"melee",
		"necklace",
		"ring",
		"trinket",
		"weapon_pose",
	},

	item_slot_types_by_slot_name = {
		slot_melee = { "melee" },
		slot_necklace = { "necklace" },
		slot_ring = { "ring" },
		slot_trinket_1 = { "trinket" },
		slot_hat = { "hat" },
		slot_skin = { "skin" },
		slot_frame = { "frame" },
		slot_pose = { "weapon_pose" }, 
	},

	additional_character_states_list = {
		"ChaosTrollStateStanding",
		"ChaosTrollStateVomiting",
		"ChaosTrollStateWalking",
		"ChaosTrollStateJumping",
		"ChaosTrollStateFalling",
	},
}












































































































































CareerSettings.vs_rat_ogre = {
	name = "vs_rat_ogre",
	breed = PlayerBreeds.vs_rat_ogre,
	display_name = "vs_rat_ogre",
	description = "vs_pactsworn_special_rat_ogre_desc",
	icon = "icons_placeholder",
	portrait_image = "unit_frame_portrait_vs_rat_ogre",
	picking_image = "medium_unit_frame_portrait_ratogre",
	picking_image_square = "pactsworn_portrait_diamond_rat_ogre",
	store_tag_icon = "store_tag_icon_vs_pactsworn",
	category_image = "icons_placeholder",
	sort_order = 1,
	sound_character = "dwarf_slayer",
	talent_tree_index = 1,	
	item_types = {
		
	},
	activated_ability = ActivatedAbilitySettings.vs_rat_ogre,
	passive_ability = PassiveAbilitySettings.vs_rat_ogre,
	attributes = {
		base_critical_strike_chance = 0.05,
		max_hp = 800,
	},
	video = {
		material_name = "dr_slayer",
		resource = "video/career_videos/bardin/dr_slayer",
	},
	package_name = "resource_packages/careers/dr_slayer",
	base_skin = "skaven_rat_ogre_skin_0000",
	base_weapon = "vs_rat_ogre_hands",
	preview_animation = "career_idle_01",
	preview_idle_animation = "career_idle_01",
	preview_items = {
		{item_name = "vs_rat_ogre_hands"},
   },
	preview_wield_slot = "melee",
	profile_name = "vs_rat_ogre",
	playfab_name = "vs_rat_ogre",
	excluded_from_weave_loadouts = true,

	is_unlocked_function = local_is_unlocked_function,
	is_dlc_unlocked = local_is_dlc_unlocked,
	override_available_for_mechanism = local_override_available_for_mechanism,

	career_info_settings = {
		{ 
			icon = "rat_ogre_01",
			description = "vs_htp_rat_ogre_melee_description_line1",
			title = "vs_htp_rat_ogre_melee",
			input_action = "dark_pact_action_one",
			gamepad_input = "action_one",
		},
		{ 
			name = "ogre_jump",
			icon = "rat_ogre_02",
			description = "vs_htp_rat_ogre_leap_description_line1",
			title = "vs_htp_rat_ogre_leap",
			input_action = "dark_pact_action_two",
			gamepad_input = "action_two",
		},
		
		
		
		
		
		
		
		
	},
	loadout_equipment_slots = {
		"melee",
		"melee",
		"necklace",
		"ring",
		"trinket",
		"weapon_pose",
	},
	item_slot_types_by_slot_name = {
		slot_melee = { "melee" },
		slot_necklace = { "necklace" },
		slot_ring = { "ring" },
		slot_trinket_1 = { "trinket" },
		slot_hat = { "hat" },
		slot_skin = { "skin" },
		slot_frame = { "frame" },
		slot_pose = { "weapon_pose" }, 
	},

	additional_character_states_list = {
		"RatOgreStateStanding",
		"RatOgreStateWalking",
		"RatOgreStateJumping",
		"RatOgreStateFalling",
	},
}

CareerSettings.spectator = {
	name = "spectator",
	display_name = "spectator",
	video = {
		material_name = "dr_slayer",
		resource = "video/career_videos/bardin/dr_slayer",
	},
	item_slot_types_by_slot_name = {},

	is_unlocked_function = function(career, hero_name, hero_level) return false end,
	is_dlc_unlocked = function(career) return false end,
	override_available_for_mechanism = function(career) return false end,
}

OverchargeData = OverchargeData or {}
OverchargeData.vs_warpfire_thrower = {
	no_explosion = true,
	no_forced_movement = true,
	explosion_template = "overcharge_explosion_brw",
	max_value = 40,
	overcharge_threshold = 39,
	overcharge_value_decrease_rate = 12.5, 
	time_until_overcharge_decreases = 0.5,

	overcharge_depleted_func = function(world, unit, first_person_extension)
		
		
		
		
		
		
	end,
	
	hit_overcharge_threshold_sound = "ui_special_attack_ready",
	
	
	
	
	
	overcharge_ui = {
		material = "dark_pact_overcharge_bar",
		color_normal = Colors.get_color_table_with_alpha("pactsworn_green", 255),
		color_medium = Colors.get_color_table_with_alpha("pactsworn_green", 255),
		color_high   = Colors.get_color_table_with_alpha("pactsworn_green", 255),
	},

}


PlayerUnitStatusSettings = PlayerUnitStatusSettings or {}
PlayerUnitStatusSettings.overcharge_values = table.merge(PlayerUnitStatusSettings.overcharge_values or {}, {
	vs_warpfire_thrower_normal = 5,
	
	
})
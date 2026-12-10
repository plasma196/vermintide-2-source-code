

local settings = DLCSettings.morris

local can_spawn_deus_pickup = function(params, is_debug_spawn)
	if Managers.mechanism:current_mechanism_name() ~= "deus" then
		return false
	end

	local level_transition_handler = Managers.level_transition_handler
	local level_key = level_transition_handler:get_current_level_keys()
	local level_settings = LevelSettings[level_key]
	local is_hub_level = level_settings and level_settings.hub_level
	if is_hub_level then
		return false
	end

	return true
end
















 

settings.pickups = {
	deus_weapon_chest = {
		deus_weapon_chest = {
			unit_name = "units/props/inn/deus/deus_chest_01",
			unit_template_name = "deus_weapon_chest",
			type = "deus_weapon_chest",
			spawn_weighting = 0.000001,
			item_name = "deus_weapon_chest",
			item_description = "deus_weapon_chest_item_desc",
			hud_description = "deus_weapon_chest_hud_desc",
			debug_pickup_category = "deus",
			can_spawn_func = can_spawn_deus_pickup
		},
	},
	deus_soft_currency = {
		deus_soft_currency = {
			unit_name = "units/props/deus_pickups/deus_loot_pyramide_01",
			unit_template_name = "pickup_unit",
			type = "deus_soft_currency",
			only_once = true,
			spawn_weighting = 1,
			slot_name = "infinite_slot",
			item_name = "deus_soft_currency",
			item_description = "deus_soft_currency_item_desc",
			hud_description = "deus_soft_currency_item_desc",
			debug_pickup_category = "deus",
			disallow_bot_pickup = true,
			on_pick_up_func = function(world, interactor_unit, is_server, interactable_unit)
				local game_mode = Managers.state.game_mode:game_mode()

				if game_mode.on_picked_up_soft_currency then
					game_mode:on_picked_up_soft_currency(interactable_unit, interactor_unit)
				end

				local player = Managers.player:local_player()
				Managers.state.event:trigger("player_pickup_deus_soft_currency", player)
			end,
			can_spawn_func = can_spawn_deus_pickup
		},
	},
	deus_cursed_chest = {
		deus_cursed_chest = {
			unit_name = "units/props/inn/deus/deus_cursed_chest",
			unit_template_name = "deus_cursed_chest",
			type = "deus_cursed_chest",
			spawn_weighting = 0.000001,
			item_name = "deus_cursed_chest",
			item_description = "deus_cursed_chest_item_desc",
			hud_description = "deus_cursed_chest_hud_desc",
			debug_pickup_category = "deus",
			can_spawn_func = can_spawn_deus_pickup
		},
	},
	level_events = {
		deus_relic_01 = {
			unit_name = "units/weapons/player/pup_deus_relic_01/pup_deus_relic_01",
			unit_template_name = "deus_relic",
			type = "inventory_item",
			spawn_weighting = 0.000001,
			slot_name = "slot_level_event",
			item_name = "wpn_deus_relic_01",
			item_description = "deus_relic_01_hud_desc",
			hud_description = "deus_relic_01_hud_desc",
			wield_on_pickup = true,
			only_once = true,
			individual_pickup = false,
			debug_pickup_category = "level_event",
			can_spawn_func = can_spawn_deus_pickup
		},
		deus_rally_flag = {
			unit_name = "units/weapons/player/pup_deus_folded_rally_flag_01/pup_deus_folded_rally_flag_01",
			type = "inventory_item",
			spawn_weighting = 0.2,
			slot_name = "slot_healthkit",
			item_name = "deus_rally_flag",
			hud_description = "deus_rally_flag_01_hud_desc",
			item_description = "deus_rally_flag_01_item_desc",
			only_once = true,
			individual_pickup = false,
			pickup_sound_event = "pickup_medkit",
			local_pickup_sound = true,
			dupable = true,
			bots_mule_pickup = true,
			consumable_item = false,
			debug_pickup_category = "level_event",
			can_spawn_func = can_spawn_deus_pickup
		},
		tiny_explosive_barrel = {
			unit_name = "units/weapons/player/pup_explosive_barrel/pup_tiny_explosive_barrel_01",
			unit_template_name = "explosive_pickup_projectile_unit",
			type = "explosive_inventory_item",
			spawn_weighting = 1,
			slot_name = "slot_level_event",
			item_name = "explosive_barrel",
			item_description = "explosive_barrel",
			wield_on_pickup = true,
			hud_description = "explosive_barrel",
			only_once = true,
			individual_pickup = false,
			additional_data_func = "explosive_barrel",
			debug_pickup_category = "level_event",
		}
	},
	deus_potions = {
		liquid_bravado_potion = {
			unit_name = "units/weapons/player/pup_deus_potion_01/pup_deus_potion_01",
			type = "inventory_item",
			spawn_weighting = 0.2,
			slot_name = "slot_potion",
			item_name = "potion_liquid_bravado_01",
			hud_description = "potion_liquid_bravado_01_hud_desc",
			item_description = "potion_liquid_bravado_01_item_desc",
			only_once = true,
			individual_pickup = false,
			pickup_sound_event = "pickup_potion",
			local_pickup_sound = true,
			dupable = true,
			bots_mule_pickup = true,
			consumable_item = true,
			debug_pickup_category = "consumables",
			can_spawn_func = can_spawn_deus_pickup,
			material_settings_name = "liquid_bravado_potion"
		},
		vampiric_draught_potion = {
			unit_name = "units/weapons/player/pup_deus_potion_01/pup_deus_potion_01",
			type = "inventory_item",
			spawn_weighting = 0.2,
			slot_name = "slot_potion",
			item_name = "potion_vampiric_draught_01",
			hud_description = "potion_vampiric_draught_01_hud_desc",
			item_description = "potion_vampiric_draught_01_item_desc",
			only_once = true,
			individual_pickup = false,
			pickup_sound_event = "pickup_potion",
			local_pickup_sound = true,
			dupable = true,
			bots_mule_pickup = true,
			consumable_item = true,
			debug_pickup_category = "consumables",
			can_spawn_func = can_spawn_deus_pickup,
			material_settings_name = "vampiric_draught_potion"
		},
		moot_milk_potion = {
			unit_name = "units/weapons/player/pup_deus_potion_01/pup_deus_potion_01",
			type = "inventory_item",
			spawn_weighting = 0.2,
			slot_name = "slot_potion",
			item_name = "potion_moot_milk_01",
			hud_description = "potion_moot_milk_01_hud_desc",
			item_description = "potion_moot_milk_01_item_desc",
			only_once = true,
			individual_pickup = false,
			pickup_sound_event = "pickup_potion",
			local_pickup_sound = true,
			dupable = true,
			bots_mule_pickup = true,
			consumable_item = true,
			debug_pickup_category = "consumables",
			can_spawn_func = can_spawn_deus_pickup,
			material_settings_name = "moot_milk_potion"
		},
		friendly_murderer_potion = {
			unit_name = "units/weapons/player/pup_deus_potion_01/pup_deus_potion_01",
			type = "inventory_item",
			spawn_weighting = 0.2,
			slot_name = "slot_potion",
			item_name = "potion_friendly_murderer_01",
			hud_description = "potion_friendly_murderer_01_hud_desc",
			item_description = "potion_friendly_murderer_01_item_desc",
			only_once = true,
			individual_pickup = false,
			pickup_sound_event = "pickup_potion",
			local_pickup_sound = true,
			dupable = true,
			bots_mule_pickup = true,
			consumable_item = true,
			debug_pickup_category = "consumables",
			can_spawn_func = can_spawn_deus_pickup,
			material_settings_name = "friendly_murderer_potion"
		},
		killer_in_the_shadows_potion = {
			unit_name = "units/weapons/player/pup_deus_potion_01/pup_deus_potion_01",
			type = "inventory_item",
			spawn_weighting = 0.2,
			slot_name = "slot_potion",
			item_name = "potion_killer_in_the_shadows_01",
			hud_description = "potion_killer_in_the_shadows_01_hud_desc",
			item_description = "potion_killer_in_the_shadows_01_item_desc",
			only_once = true,
			individual_pickup = false,
			pickup_sound_event = "pickup_potion",
			local_pickup_sound = true,
			dupable = true,
			bots_mule_pickup = true,
			consumable_item = true,
			debug_pickup_category = "consumables",
			can_spawn_func = can_spawn_deus_pickup,
			material_settings_name = "killer_in_the_shadows_potion"
		},
		pockets_full_of_bombs_potion = {
			unit_name = "units/weapons/player/pup_deus_potion_01/pup_deus_potion_01",
			type = "inventory_item",
			spawn_weighting = 0.1,
			slot_name = "slot_potion",
			item_name = "potion_pockets_full_of_bombs_01",
			hud_description = "potion_pockets_full_of_bombs_01_hud_desc",
			item_description = "potion_pockets_full_of_bombs_01_item_desc",
			only_once = true,
			individual_pickup = false,
			pickup_sound_event = "pickup_potion",
			local_pickup_sound = true,
			dupable = true,
			bots_mule_pickup = true,
			consumable_item = true,
			debug_pickup_category = "consumables",
			can_spawn_func = can_spawn_deus_pickup,
			material_settings_name = "pockets_full_of_bombs_potion"
		},
		hold_my_beer_potion = {
			unit_name = "units/weapons/player/pup_deus_potion_01/pup_deus_potion_01",
			type = "inventory_item",
			spawn_weighting = 0.2,
			slot_name = "slot_potion",
			item_name = "potion_hold_my_beer_01",
			hud_description = "potion_hold_my_beer_01_hud_desc",
			item_description = "potion_hold_my_beer_01_item_desc",
			only_once = true,
			individual_pickup = false,
			pickup_sound_event = "pickup_potion",
			local_pickup_sound = true,
			dupable = true,
			bots_mule_pickup = true,
			consumable_item = true,
			debug_pickup_category = "consumables",
			can_spawn_func = can_spawn_deus_pickup,
			material_settings_name = "hold_my_beer_potion"
		},
		poison_proof_potion = {
			unit_name = "units/weapons/player/pup_deus_potion_01/pup_deus_potion_01",
			type = "inventory_item",
			spawn_weighting = 0.2,
			slot_name = "slot_potion",
			item_name = "potion_poison_proof_01",
			hud_description = "potion_poison_proof_01_hud_desc",
			item_description = "potion_poison_proof_01_item_desc",
			only_once = true,
			individual_pickup = false,
			pickup_sound_event = "pickup_potion",
			local_pickup_sound = true,
			dupable = true,
			bots_mule_pickup = true,
			consumable_item = true,
			debug_pickup_category = "consumables",
			can_spawn_func = can_spawn_deus_pickup,
			material_settings_name = "poison_proof_potion"
		},
	},
	grenades = {
		holy_hand_grenade = {
			unit_name = "units/weapons/player/pup_grenades/pup_holy_hand_grenade_01_t1",
			type = "inventory_item",
			spawn_weighting = 0.8,
			slot_name = "slot_grenade",
			item_name = "holy_hand_grenade",
			item_description = "holy_hand_grenade_desc",
			hud_description = "holy_hand_grenade_desc",
			only_once = true,
			individual_pickup = false,
			pickup_sound_event = "pickup_grenade",
			local_pickup_sound = true,
			dupable = true,
			bots_mule_pickup = true,
			consumable_item = true,
			debug_pickup_category = "grenades",
		},
	},
}













settings.pickup_system_extension_update = {
	"DeusChestExtension"
}

settings.loot_rat_pickups = {
	deus = {
		first_aid_kit = 6,
		healing_draught = 6,
		frag_grenade_t2 = 2,
		fire_grenade_t2 = 2,
		all_ammo_small = 6,
		deus_soft_currency = 6,
	}
}

settings.bardin_scavenger_custom_potions = {
	deus = {}
}


local loot_rat_deus_potion_amount = 1
local deus_loot_rat_pickups = settings.loot_rat_pickups.deus
local bardin_scavenger_custom_potions = settings.bardin_scavenger_custom_potions.deus
for deus_potion_name, _ in pairs(settings.pickups.deus_potions) do
	deus_loot_rat_pickups[deus_potion_name] = loot_rat_deus_potion_amount
	bardin_scavenger_custom_potions[#bardin_scavenger_custom_potions + 1] = deus_potion_name
end
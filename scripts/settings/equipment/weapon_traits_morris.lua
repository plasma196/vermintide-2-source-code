local buff_perks = require("scripts/unit_extensions/default_player_unit/buffs/settings/buff_perk_names")
require("scripts/settings/dlcs/morris/tweak_data/buff_tweak_data")


local morris_weapon_traits = {}

local buff_tweak_data = {
	armor_breaker_on_armored_kill = {
		trigger_on_breed = { 
			skaven_storm_vermin = true,
			skaven_storm_vermin_commander = true,
			skaven_storm_vermin_champion = true,
			skaven_storm_vermin_with_shield = true,

			skaven_ratling_gunner = true,
			skaven_warpfire_thrower = true,
			
			chaos_bulwark = true,
			chaos_warrior = true,

			beastmen_bestigor = true,
			beastmen_standard_bearer = true,
		},
	},
	armor_breaker = {
		duration = 16,
		default_power_level = 40,
		max_stacks = 1,
	},
	shield_of_isha = {
		value = 20,
	},
	bloodthirst = {
		reset_after_time = 30,
		kills_needed = 5,
		buff_name_to_add = "bloodthirst_attack_speed",
	},
	bloodthirst_attack_speed = {
		max_stacks = 5,
		multiplier = 0.02,
	},
	headhunter = {
		buff_name_to_add = "headhunter_damage",
		
		remove_amount = 1,
		
		valid_hit_zones = {
			head = true,
			weakspot = true,
		},
		
		ignore_hit_zones = {
			afro = true,
		},
	},
	headhunter_damage = {
		max_stacks = 20,
		multiplier = 0.1,
	},
}

morris_weapon_traits.buff_templates = {
	stagger_aoe_on_crit = {
		buffs = {
			{
				name = "stagger_aoe_on_crit",
				event = "on_critical_hit",
				buff_func = "stagger_aoe_on_hit",
				explosion_template = "stagger_aoe_on_crit",
			},
		}
	},
	armor_breaker_on_armored_kill = {
		buffs = {
			{
				name = "armor_breaker_on_armored_kill",
				event = "on_kill",
				buff_func = "armor_breaker_on_armored_kill",
			},
		}
	},
	armor_breaker = {
		buffs = {
			{
				name = "armor_breaker",
				activation_effect = "fx/screenspace_potion_01",
				apply_buff_func = "start_armor_breaker",
				update_func = "update_armor_breaker",
				remove_buff_func = "remove_armor_breaker",
				icon = "teammate_consumable_icon_defence",
				refresh_durations = true,
			},
		}
	},
	shield_of_isha = {
		buffs = {
			{
				name = "shield_of_isha",
				stat_buff = "max_damage_taken",
				value = buff_tweak_data.shield_of_isha.value,
			}
		}
	},
	bloodthirst = {
		buffs = {
			{
				name = "bloodthirst",
				apply_buff_func = "start_bloodthirst",
				update_func = "update_bloodthirst",
				remove_buff_func = "remove_bloodthirst",
				event = "on_kill",
				buff_func = "bloodthirst_on_kill",
			},
		}
	},
	bloodthirst_attack_speed = {
		buffs = {
			{
				name = "bloodthirst_attack_speed",
				stat_buff = "attack_speed",
			},
		}
	},
	headhunter = {
		buffs = {
			{
				name = "headhunter",
				apply_buff_func = "start_headhunter",
				remove_buff_func = "remove_headhunter",
				event = "on_damage_dealt",
				buff_func = "headhunter_on_damage_dealt",
			},
		}
	},
	headhunter_damage = {
		buffs = {
			{
				name = "headhunter_damage",
				stat_buff = "damage_dealt",
			},
		}
	},
}

morris_weapon_traits.traits = {
	stagger_aoe_on_crit = {
		display_name = "traits_stagger_aoe_on_crit",
		buff_name = "stagger_aoe_on_crit",
		advanced_description = "description_stagger_aoe_on_crit",
		icon = "deus_icon_trait_shockwave",
		description_values = {
			{ value = ExplosionTemplates["stagger_aoe_on_crit"].radius },
		},
		buffer = "server",
	},
	armor_breaker = {
		display_name = "traits_armor_breaker",
		buff_name = "armor_breaker_on_armored_kill",
		advanced_description = "description_armor_breaker",
		icon = "deus_icon_trait_armorbreaker",
		description_values = {
			{ value = ExplosionTemplates["armor_breaker"].radius },
		},
		buffer = "server",
	},
	shield_of_isha = {
		display_name = "traits_shield_of_isha",
		buff_name = "shield_of_isha",
		advanced_description = "description_shield_of_isha",
		icon = "deus_icon_trait_shield_of_isha",
		description_values = {
			{ value = buff_tweak_data.shield_of_isha.value },
		},
	},
	bloodthirst = {
		display_name = "traits_bloodthirst",
		buff_name = "bloodthirst",
		advanced_description = "description_bloodthirst",
		icon = "deus_icon_trait_bloodthirst",
		description_values = {
			{ value = buff_tweak_data.bloodthirst_attack_speed.multiplier, value_type = "percent" },
			{ value = buff_tweak_data.bloodthirst.kills_needed, value_type = "bonus" },
			{ value = buff_tweak_data.bloodthirst_attack_speed.max_stacks, value_type = "bonus" },
			{ value = buff_tweak_data.bloodthirst.reset_after_time, value_type = "duration" },
		},
	},
	headhunter = {
		display_name = "traits_headhunter",
		buff_name = "headhunter",
		advanced_description = "description_headhunter",
		icon = "deus_icon_trait_headhunter",
		description_values = {
			{ value = buff_tweak_data.headhunter_damage.multiplier, value_type = "percent" },
			{ value = buff_tweak_data.headhunter_damage.max_stacks, value_type = "bonus" },
			{ value = buff_tweak_data.headhunter.remove_amount, value_type = "bonus" },
		},
		buffer = "server",
	},
	home_run = {
		display_name = "traits_home_run",
		buff_name = "home_run",
		advanced_description = "description_home_run",
		icon = "deus_icon_trait_homerun",
		description_values = {
		},
		compatible_weapon_list = { 
			es_2h_hammer = true,
			dr_2h_hammer = true,
			dr_2h_cog_hammer = true,
			wh_2h_hammer = true,
		},
		buffer = "both",
		crafting_disabled = true,
	},
	shield_splinters = {
		display_name = "traits_shield_splinters",
		buff_name = "shield_splinters",
		advanced_description = "description_shield_splinters",
		icon = "deus_icon_trait_shield_of_splinters",
		description_values = {
		},
		compatible_weapon_list = { 
			dr_shield_axe = true,
			we_2h_axe = true,
			es_2h_hammer = true,
			es_blunderbuss = true,
			dr_2h_axe = true,
			es_sword_shield = true,
			wh_1h_axe = true,
			bw_1h_mace = true,
			dr_shield_hammer = true,
			dr_2h_hammer = true,
			dr_2h_pick = true,
			dr_1h_throwing_axes = true,
			es_2h_sword_executioner = true,
			es_mace_shield = true,
			es_bastard_sword = true,
			es_sword_shield_breton = true,
			wh_deus_01 = true,
			dr_2h_cog_hammer = true,
			wh_2h_hammer = true,
			wh_hammer_shield = true,
		},
		buffer = "server",
		crafting_disabled = true,
	},
	refilling_shot = {
		display_name = "traits_refilling_shot",
		buff_name = "refilling_shot",
		advanced_description = "description_refilling_shot",
		icon = "deus_icon_trait_refilling_shot",
		description_values = {
		},
		compatible_weapon_list = { 
			wh_brace_of_pistols = true,
			wh_repeating_pistols = true,
			dr_drake_pistol = true,
			es_handgun = true,
			dr_drakegun = true,
			dr_rakegun = true,
			dr_handgun = true,
			es_repeating_handgun = true,
			wh_deus_01 = true,
			dr_steam_pistol = true,
			es_blunderbuss = true,

		},
		buffer = "client",
		crafting_disabled = true,
	},
	piercing_projectiles = {
		display_name = "traits_piercing_projectile",
		buff_name = "piercing_projectiles",
		advanced_description = "description_piercing_projectiles",
		icon = "deus_icon_trait_piercing_projectile",
		description_values = {
			{ value = MorrisBuffTweakData.piercing_projectiles.bonus, value_type = "amount" },
		},
		compatible_weapon_list = { 
			wh_brace_of_pistols = true,
			bw_skullstaff_fireball = true,
			we_shortbow = true,
			bw_skullstaff_geiser = true,
			wh_repeating_pistols = true,
			bw_skullstaff_spear = true,
			dr_drake_pistol = true,
			we_longbow = true,
			we_shortbow_hagbane = true,
			es_handgun = true,
			dr_handgun = true,
			dr_1h_throwing_axes = true,
			es_longbow = true,
			es_repeating_handgun = true,
			bw_skullstaff_beam = true,
			bw_deus_01 = true,
			we_deus_01 = true,
			dr_steam_pistol = true,
		},
		crafting_disabled = true,
	},
	serrated_blade = {
		display_name = "traits_serrated_blade",
		buff_name = "serrated_blade",
		advanced_description = "description_serrated_blade",
		icon = "deus_icon_trait_serrated_blade",
		description_values = {
		},
		rectangular_icon = true,
		compatible_weapon_list = { 
			wh_fencing_sword = true,
			we_1h_sword = true,
			wh_1h_axe = true,
			dr_dual_wield_axes = true,
			dr_1h_axe = true,
			we_dual_wield_sword_dagger = true,
			wh_1h_falchion = true,
			wh_dual_wield_axe_falchion = true,
			we_dual_wield_swords = true,
			we_1h_axe = true,
			es_1h_sword = true,
			bw_sword = true,
			wh_2h_billhook = true,
		},
		buffer = "server",
		crafting_disabled = true,
	},
	crescendo_strike = {
		display_name = "traits_crescendo_strike",
		buff_name = "crescendo_strike",
		advanced_description = "description_crescendo_strike",
		icon = "deus_icon_trait_crescendo_strike",
		description_values = {
			{ value = MorrisBuffTweakData.crescendo_strike_buff.bonus, value_type = "percent" },
			{ value = MorrisBuffTweakData.crescendo_strike_buff.duration, value_type = "amount" },
			{ value = MorrisBuffTweakData.crescendo_strike_buff.max_stacks, value_type = "amount" },
		},
		rectangular_icon = true,
		compatible_weapon_list = { 
			bw_sword = true,
			we_2h_axe = true,
			we_1h_sword = true,
			bw_1h_mace = true,
			dr_1h_axe = true,
			we_dual_wield_daggers = true,
			es_1h_mace = true,
			wh_1h_falchion = true,
			wh_dual_wield_axe_falchion = true,
			dr_1h_hammer = true,
			dr_dual_wield_hammers = true,
			we_dual_wield_swords = true,
			we_1h_axe = true,
			es_1h_sword = true,
			es_dual_wield_hammer_sword = true,
			bw_dagger = true,
			bw_1h_flail_flaming = true,
			wh_1h_hammer = true,
			wh_dual_hammer = true,		
		},
		crafting_disabled = true,
	},
	follow_up = {
		display_name = "traits_follow_up",
		buff_name = "follow_up",
		advanced_description = "description_follow_up",
		icon = "deus_icon_trait_follow_up",
		description_values = {
			{ value = MorrisBuffTweakData.follow_up_cooldown.duration, value_type = "duration" },
		},
		rectangular_icon = true,
		compatible_weapon_list = { 
			bw_sword = true,
			dr_shield_axe = true,
			es_2h_hammer = true,
			dr_2h_axe = true,
			we_1h_sword = true,
			es_1h_flail = true,
			wh_1h_axe = true,
			bw_1h_mace = true,
			dr_1h_axe = true,
			es_1h_mace = true,
			es_halberd = true,
			wh_1h_falchion = true,
			wh_dual_wield_axe_falchion = true,
			dr_1h_hammer = true,
			dr_2h_hammer = true,
			dr_2h_pick = true,
			we_1h_axe = true,
			es_2h_sword_executioner = true,
			es_1h_sword = true,
			es_bastard_sword = true,
			es_sword_shield_breton = true,
			bw_1h_crowbill = true,
			bw_1h_flail_flaming = true,
			dr_2h_cog_hammer = true,
			wh_1h_hammer = true,
			wh_flail_shield = true,
			wh_dual_hammer = true,
			wh_hammer_book = true,
			wh_2h_hammer = true,
		},
		crafting_disabled = true,
	},
	deus_extra_shot = {
		display_name = "traits_extra_shot",
		buff_name = "deus_extra_shot",
		advanced_description = "description_deus_extra_shot",
		icon = "deus_icon_trait_extra_shot",
		description_values = {
			{ value = MorrisBuffTweakData.deus_extra_shot.bonus, value_type = "bonus" },
		},
		rectangular_icon = true,
		compatible_weapon_list = { 
			wh_brace_of_pistols = true,
			dr_crossbow = true,
			we_shortbow = true,
			wh_repeating_pistols = true,
			wh_crossbow = true,
			dr_drake_pistol = true,
			we_longbow = true,
			we_shortbow_hagbane = true,
			es_handgun = true,
			wh_crossbow_repeater = true,
			dr_handgun = true,
			dr_1h_throwing_axes = true,
			we_crossbow_repeater = true,
			es_longbow = true,
			es_repeating_handgun = true,
			dr_deus_01 = true,
			we_deus_01 = true,
			dr_steam_pistol = true,
			we_javelin = true,

		},
		crafting_disabled = true,
	},
	always_blocking = {
		display_name = "traits_always_blocking",
		buff_name = "always_blocking",
		advanced_description = "description_always_blocking",
		icon = "deus_icon_trait_always_blocking",
		description_values = {
			{ value = MorrisBuffTweakData.deus_always_blocking.duration, value_type = "duration" },
		},
		rectangular_icon = true,
		compatible_weapon_list = { 
			dr_shield_axe = true,
			es_sword_shield = true,
			dr_shield_hammer = true,
			we_1h_spears_shield = true,
			es_mace_shield = true,
			es_deus_01 = true,
			es_sword_shield_breton = true,
			wh_hammer_shield = true,
			wh_flail_shield = true,
		},
		crafting_disabled = true,
	},
	deus_big_swing_stagger = {
		display_name = "traits_big_swing_stagger",
		buff_name = "deus_big_swing_stagger",
		advanced_description = "description_deus_big_swing_stagger",
		icon = "deus_icon_trait_big_swing_stagger",
		description_values = {
			{ value = MorrisBuffTweakData.deus_big_swing_stagger_buff.targets_to_hit, value_type = "amount" },
			{ value = MorrisBuffTweakData.deus_big_swing_stagger_buff.multiplier, value_type = "percent" },
			{ value = MorrisBuffTweakData.deus_big_swing_stagger_buff.duration, value_type = "duration" },
		},
		rectangular_icon = true,
		compatible_weapon_list = { 
			es_2h_hammer = true,
			dr_2h_hammer = true,
			dr_2h_cog_hammer = true,
			wh_2h_hammer = true,
			es_2h_sword_executioner = true,
			es_bastard_sword = true,
			es_2h_hammer = true,
			es_2h_sword = true,
			dr_2h_hammer = true,
			dr_2h_axe = true,
			we_2h_axe = true,
			wh_2h_sword = true,
			wh_2h_hammer = true,
		},
		crafting_disabled = true,
	},
	deus_ammo_pickup_reload_speed = { 
		display_name = "traits_ammo_pickup_reload_speed",
		buff_name = "deus_ammo_pickup_reload_speed",
		advanced_description = "description_deus_ammo_pickup_reload_speed",
		icon = "deus_icon_trait_ammo_pickup_reload_speed",
		description_values = {
			{ value = MorrisBuffTweakData.deus_ammo_pickup_reload_speed_buff.multiplier, value_type = "percent" },
			{ value = MorrisBuffTweakData.deus_ammo_pickup_reload_speed_buff.duration, value_type = "range" },
		},
		rectangular_icon = true,
		compatible_weapon_list = { 
			wh_brace_of_pistols = true,
			dr_crossbow = true,
			es_blunderbuss = true,
			wh_repeating_pistols = true,
			wh_crossbow = true,
			dr_drake_pistol = true,
			es_handgun = true,
			wh_crossbow_repeater = true,
			dr_handgun = true,
			we_crossbow_repeater = true,
			es_repeating_handgun = true,
			dr_deus_01 = true,
			wh_deus_01 = true,
			dr_steam_pistol = true,

		},
		crafting_disabled = true,
	},
	deus_crit_chain_lightning = {
		display_name = "traits_crit_chain_lightning",
		buff_name = "deus_crit_chain_lightning",
		advanced_description = "description_deus_crit_chain_lightning",
		icon = "deus_icon_trait_crit_chain_lightning",
		description_values = {
			{ value = MorrisBuffTweakData.deus_crit_chain_lightning.max_targets, value_type = "targets" },
		},
		rectangular_icon = true,
		compatible_weapon_list = { 
			bw_sword = true,
			we_1h_sword = true,
			bw_1h_mace = true,
			dr_1h_axe = true,
			es_1h_mace = true,
			wh_1h_falchion = true,
			dr_1h_hammer = true,
			we_1h_axe = true,
			es_1h_sword = true,
			bw_dagger = true,
			bw_1h_flail_flaming = true,
			wh_1h_hammer = true,
		},
		buffer = "server",
		crafting_disabled = true,
	},
	deus_ranged_crit_explosion = {
		display_name = "traits_ranged_crit_explosion",
		buff_name = "deus_ranged_crit_explosion",
		advanced_description = "description_deus_ranged_crit_explosion_trait",
		icon = "deus_icon_trait_ranged_crit_explosion",
		description_values = {
			{ value = MorrisBuffTweakData.deus_ranged_crit_explosion.multiplier, value_type = "percent" },
			{ value = MorrisBuffTweakData.deus_ranged_crit_explosion.cooldown_duration, value_type = "amount" },
		},
		buffer = "server",
		rectangular_icon = true,
		compatible_weapon_list = { 
			wh_brace_of_pistols = true,
			bw_skullstaff_fireball = true,
			dr_crossbow = true,
			we_shortbow = true,
			wh_repeating_pistols = true,
			wh_crossbow = true,
			bw_skullstaff_spear = true,
			dr_drake_pistol = true,
			we_longbow = true,
			we_shortbow_hagbane = true,
			es_handgun = true,
			wh_crossbow_repeater = true,
			dr_handgun = true,
			dr_1h_throwing_axes = true,
			we_crossbow_repeater = true,
			es_longbow = true,
			es_repeating_handgun = true,
			we_deus_01 = true,
			dr_steam_pistol = true,
			we_javelin = true,
			we_life_staff = true,
		},
		crafting_disabled = true,
	},
	deus_collateral_damage_on_melee_killing_blow = {
		display_name = "traits_collateral_damage_on_melee_killing_blow",
		buff_name = "deus_collateral_damage_on_melee_killing_blow",
		advanced_description = "description_deus_collateral_damage_on_melee_killing_blow",
		icon = "deus_icon_trait_collateral_damage_on_melee_killing_blow",
		description_values = {
			{ value = MorrisBuffTweakData.deus_collateral_damage_on_melee_killing_blow.proc_chance, value_type = "percent" },
		},
		rectangular_icon = true,
		buffer = "server"
	},
}

for name, data in pairs( morris_weapon_traits.traits ) do
	data.name = name
end

morris_weapon_traits.combinations = {
	deus_melee = {
		{ "melee_timed_block_cost" },
		{ "melee_shield_on_assist" }, 
		{ "melee_heal_on_crit" },
		{ "armor_breaker" },
		{ "bloodthirst" },
		{ "headhunter" },
		{ "home_run" },
		{ "shield_splinters" },
		{ "serrated_blade" },
		{ "crescendo_strike" },
		{ "follow_up" },
		{ "deus_crit_chain_lightning" },
		{ "deus_collateral_damage_on_melee_killing_blow" },
	},
	deus_shield_melee = {
		{ "melee_timed_block_cost" },
		{ "melee_counter_push_power" },
		{ "melee_heal_on_crit" },
		{ "armor_breaker" },
		{ "bloodthirst" },
		{ "headhunter" },
		{ "shield_of_isha" },
		{ "melee_increase_damage_on_block" },
		{ "melee_timed_block_cost" },
		{ "home_run" },
		{ "shield_splinters" },
		{ "serrated_blade" },
		{ "crescendo_strike" },
		{ "follow_up" },
		{ "always_blocking" },
		{ "deus_crit_chain_lightning" },
		{ "deus_collateral_damage_on_melee_killing_blow" },
	},
	deus_heavy_melee = {
		{ "melee_attack_speed_on_crit" },
		{ "melee_timed_block_cost" },
		{ "melee_heal_on_crit" },
		{ "armor_breaker" },
		{ "bloodthirst" },
		{ "headhunter" },
		{ "stagger_aoe_on_crit" },
		{ "home_run" },
		{ "shield_splinters" },
		{ "serrated_blade" },
		{ "crescendo_strike" },
		{ "follow_up" },
		{ "deus_crit_chain_lightning" },
		{ "deus_collateral_damage_on_melee_killing_blow" },
		{ "deus_big_swing_stagger" },
	},
	deus_ranged = {
		{ "ranged_restore_stamina_headshot" },
		{ "ranged_reduce_cooldown_on_crit" },
		{ "headhunter" },
		{ "stagger_aoe_on_crit" },
		{ "shield_splinters" },
		{ "piercing_projectiles" },
		{ "deus_crit_chain_lightning" },
		{ "deus_ranged_crit_explosion" },
	},
	deus_ranged_ammo = {
		{ "ranged_restore_stamina_headshot" },
		{ "ranged_reduce_cooldown_on_crit" },
		{ "headhunter" },
		{ "stagger_aoe_on_crit" },
		{ "shield_splinters" },
		{ "refilling_shot" },
		{ "piercing_projectiles" },
		{ "deus_extra_shot" },
		{ "deus_crit_chain_lightning" },
		{ "deus_ranged_crit_explosion" },
		{ "deus_ammo_pickup_reload_speed" },
	},
	deus_ranged_heat = {
		{ "ranged_reduced_overcharge" },
		{ "ranged_remove_overcharge_on_crit" },
		{ "headhunter" },
		{ "stagger_aoe_on_crit" },
		{ "shield_splinters" },
		{ "piercing_projectiles" },
		{ "deus_extra_shot" },
		{ "deus_crit_chain_lightning" },
		{ "deus_ranged_crit_explosion" },
	},
	ranged_energy = {
		{ "ranged_restore_stamina_headshot" },
		{ "ranged_reduce_cooldown_on_crit" },
		{ "ranged_increase_power_level_vs_armour_crit" },
		{ "ranged_consecutive_hits_increase_power" },
		{ "shield_splinters" },
		{ "piercing_projectiles" },
		{ "deus_extra_shot" },
		{ "deus_crit_chain_lightning" },
		{ "deus_ranged_crit_explosion" },
	},
	deus_ranged_energy = {
		{ "ranged_restore_stamina_headshot" },
		{ "ranged_reduce_cooldown_on_crit" },
		{ "ranged_increase_power_level_vs_armour_crit" },
		{ "ranged_consecutive_hits_increase_power" },
		{ "shield_splinters" },
		{ "piercing_projectiles" },
		{ "deus_extra_shot" },
		{ "deus_crit_chain_lightning" },
		{ "deus_ranged_crit_explosion" },
	},
	deus_trollhammer_torpedo = {
		{ "ranged_restore_stamina_headshot" },
		{ "ranged_reduce_cooldown_on_crit" },
		{ "headhunter" },
		{ "stagger_aoe_on_crit" },
		{ "shield_splinters" },
		{ "refilling_shot" },
		{ "piercing_projectiles" },
		{ "deus_extra_shot" },
		{ "deus_crit_chain_lightning" },
		{ "deus_ranged_crit_explosion" },
		{ "deus_ammo_pickup_reload_speed" },
	},
}

BuffUtils.apply_buff_tweak_data( morris_weapon_traits.buff_templates, buff_tweak_data )

for key, value in pairs(morris_weapon_traits.buff_templates) do
    fassert(not WeaponTraits.buff_templates[key], "duplicate buff_template found between WeaponTraits.buff_templates and buff_templates added by morris dlc")
    WeaponTraits.buff_templates[key] = value
end

for key, value in pairs(morris_weapon_traits.traits) do
    fassert(not WeaponTraits.traits[key], "duplicate traits found between WeaponTraits.traits and traits added by morris dlc")
    WeaponTraits.traits[key] = value
end

for key, value in pairs(morris_weapon_traits.combinations) do
    fassert(not WeaponTraits.combinations[key], "duplicate combinations found between WeaponTraits.combinations and combinations added by morris dlc")
    WeaponTraits.combinations[key] = value
end

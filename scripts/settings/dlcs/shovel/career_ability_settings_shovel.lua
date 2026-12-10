require "scripts/unit_extensions/default_player_unit/careers/career_ability_bw_necromancer_wave"
require "scripts/settings/dlcs/shovel/passive_ability_necromancer_charges"
require "scripts/unit_extensions/default_player_unit/careers/career_ability_bw_necromancer_command"
require "scripts/settings/profiles/career_constants"












ActivatedAbilitySettings.bw_necromancer = {
	{
		name = "bw_necromancer",
		icon = "sienna_necromancer_passive",
		display_name = "career_active_name_bw_necromancer_2",
		description = "career_active_desc_bw_necromancer_2",
		description_values = {
			
		},

		
		cooldown = 110,
		action_name = "action_career_bw_necromancer",
		weapon_name = "bw_necromancer_career_skill_weapon",
	}
}

PassiveAbilitySettings.bw_necromancer = {
	icon = "sienna_necromancer_activated_ability",
	display_name = "career_passive_name_bw_necromancer",
	description = "career_passive_desc_bw_necromancer",
	description_values = {
		{ value = 20 },
	},
	buffs = {
		
		"sienna_necromancer_passive_balefire",
		"sienna_necromancer_perk_dot_duration",
		
		"sienna_necromancer_perk_3",
		"sienna_necromancer_career_skill_damage_proc_aura",
		"sienna_necromancer_ability_cooldown_on_hit",
		"sienna_necromancer_ability_cooldown_on_damage_taken",
	},
	perks = {
		{display_name = "career_passive_name_bw_necromancer_a", description = "career_passive_desc_bw_necromancer_a", description_values = {
			
		}},
		{display_name = "career_passive_name_bw_necromancer_b", description = "career_passive_desc_bw_necromancer_b", description_values = {
			{ value = CareerConstants.bw_necromancer.passive_dot_duration, value_type = "percent" },
		}},
		{display_name = "career_passive_name_bw_necromancer_c", description = "career_passive_desc_bw_necromancer_c", description_values = {
			{ value = CareerConstants.bw_necromancer.lifetaker_bonus, value_type = "percent" },
			{ value = CareerConstants.bw_necromancer.lifetaker_duration },
			{ value = CareerConstants.bw_necromancer.lifetaker_max_stacks },
		}},
	},
	passive_ability_classes = {
		{
			name = "bw_necromancer",
			ability_class = PassiveAbilityNecromancerCharges, 
		},
		{
			name = "bw_necromancer_command",
			ability_class = CareerAbilityBWNecromancerCommand,
		},
	}
}
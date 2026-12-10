AttackTemplates = AttackTemplates or { }

AttackTemplates.pull_smiter = {
	damage_type = "pull_smiter",
	sound_type = "medium",
	stagger_angle = "pull",
	stagger_value = 2,
	always_stagger = true,
}

AttackTemplates.projectile_axe = {
	damage_type = "projectile_axe",
	sound_type = "heavy",
	shield_break = true,
	stagger_value = 2,
	ranged_stagger = true,
	stagger_angle = "stab",
}
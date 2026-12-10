require "scripts/settings/equipment/projectile_units"
require "scripts/settings/explosion_templates"

ProjectileGravitySettings = {
	default = -9.82,
	arrows = -9.82,
	sniper_arrows = -12.82,
	bolts = -5.0,
	drakegun = -9.82,
	drake_pistols = 0,
	bounty_hunter_shot = -0.01,
	staff = -9.82,
	fireball = -9.82,
	spark = -0.5,
	gaze_fireball = -0.01,
}

DLCUtils.merge("projectile_gravity_settings", ProjectileGravitySettings)

Projectiles = {}
Projectiles.normal_arrow = {
	projectile_units_template = "we_arrow",
	projectile_unit_template_name = "player_projectile_unit",
	trajectory_template_name = "throw_trajectory",
	impact_type = "raycast",
	gravity_settings = "arrows",
}

Projectiles.default = table.create_copy(Projectiles.normal_arrow, Projectiles.normal_arrow) or table.clone( Projectiles.normal_arrow )


Projectiles.normal_arrow = table.create_copy(Projectiles.normal_arrow, Projectiles.normal_arrow) or table.clone( Projectiles.default )

Projectiles.machinegun_arrow = {
	projectile_units_template = "we_arrow",
	projectile_unit_template_name = "player_projectile_unit",
	trajectory_template_name = "throw_trajectory",
	
	impact_type = "sphere_sweep",
	static_impact_type = "raycast",
	radius = 0.05,
	gravity_settings = "arrows",
}
Projectiles.machinegun_arrow = table.clone( Projectiles.machinegun_arrow ) or table.clone( Projectiles.default )

Projectiles.carbine_arrow = {
	projectile_units_template = "we_arrow",
	projectile_unit_template_name = "player_projectile_unit",
	trajectory_template_name = "throw_trajectory",
	gravity_settings = "arrows",
	impact_type = "sphere_sweep",
	static_impact_type = "raycast",
	radius = 0.075,
}
Projectiles.carbine_arrow = table.clone( Projectiles.carbine_arrow ) or table.clone( Projectiles.default )

Projectiles.sniper_arrow = {
	projectile_units_template = "we_arrow",
	projectile_unit_template_name = "player_projectile_unit",
	trajectory_template_name = "throw_trajectory",
	gravity_settings = "sniper_arrows",
	impact_type = "sphere_sweep",
	static_impact_type = "raycast",
	radius = 0.05,
}
Projectiles.sniper_arrow = table.clone( Projectiles.sniper_arrow ) or table.clone( Projectiles.default )


Projectiles.machinegun_poison_arrow = {
	projectile_units_template = "we_poison_arrow",
	projectile_unit_template_name = "player_projectile_unit",
	trajectory_template_name = "throw_trajectory",
	impact_type = "sphere_sweep",
	gravity_settings = "arrows",
	radius = 0.1,
}
Projectiles.machinegun_poison_arrow = table.clone( Projectiles.machinegun_poison_arrow ) or table.clone( Projectiles.default )

Projectiles.carbine_poison_arrow = {
	projectile_units_template = "we_poison_arrow",
	projectile_unit_template_name = "player_projectile_unit",
	trajectory_template_name = "throw_trajectory",
	impact_type = "sphere_sweep",
	gravity_settings = "arrows",
	radius = 0.1,
}
Projectiles.carbine_poison_arrow = table.clone( Projectiles.carbine_poison_arrow ) or table.clone( Projectiles.default )


Projectiles.crossbow_bolt = {
	projectile_units_template = "bolt",
	projectile_unit_template_name = "player_projectile_unit",
	trajectory_template_name = "throw_trajectory",
	gravity_settings = "bolts",

	impact_type = "sphere_sweep",
	static_impact_type = "raycast",

	radius = 0.05,
}
Projectiles.crossbow_bolt = table.clone( Projectiles.crossbow_bolt ) or table.clone( Projectiles.default )
Projectiles.repeating_crossbow_bolt = table.clone( Projectiles.crossbow_bolt ) or table.clone( Projectiles.default )


Projectiles.brace_of_drake_pistols_shot = {
	projectile_units_template = "drake_pistol_shot",
	projectile_unit_template_name = "player_projectile_unit",
	trajectory_template_name = "throw_trajectory",
	impact_type = "sphere_sweep",
	gravity_settings = "drakegun",

	radius = 0.15,
}
Projectiles.brace_of_drake_pistols_shot = table.clone( Projectiles.brace_of_drake_pistols_shot ) or table.clone( Projectiles.default )

Projectiles.fireball = {
	projectile_units_template = "fireball",
	projectile_unit_template_name = "player_projectile_unit",
	trajectory_template_name = "throw_trajectory",
	gravity_settings = "drakegun",
	gaze_override_gravity_settings = "gaze_fireball",
	impact_type = "sphere_sweep",
	static_impact_type = "raycast",
	fire_from_muzzle = false,
	muzzle_name = "fx_01",

	radius = 0.15,
}
Projectiles.fireball = table.clone( Projectiles.fireball ) or table.clone( Projectiles.default )

Projectiles.fireball_charged = {
	projectile_units_template = "fireball_charged",
	projectile_unit_template_name = "player_projectile_unit",
	trajectory_template_name = "throw_trajectory",
	gravity_settings = "drakegun",
	impact_type = "sphere_sweep",
	static_impact_type = "sphere_sweep",
	fire_from_muzzle = false,
	muzzle_name = "fx_01",

	times_bigger = 4,
	radius_min = 0.2,
	radius_max = 0.75,
	forced_hitzone = "torso",
}
Projectiles.fireball_charged = table.clone( Projectiles.fireball_charged ) or table.clone( Projectiles.default )

Projectiles.spark = {
	projectile_units_template = "spark",
	projectile_unit_template_name = "player_projectile_unit",
	trajectory_template_name = "throw_trajectory",
	impact_type = "sphere_sweep",
	gravity_settings = "spark",

	radius = 0.075,
}
Projectiles.spark = table.clone( Projectiles.spark ) or table.clone( Projectiles.default )

Projectiles.spear = {
	projectile_units_template = "spear",
	projectile_unit_template_name = "player_projectile_unit",
	trajectory_template_name = "throw_trajectory",
	impact_type = "sphere_sweep",
	gravity_settings = "spark",

	radius_min = 0.1,
	radius_max = 0.1,
}
Projectiles.spear = table.clone( Projectiles.spear ) or table.clone( Projectiles.default )



















Projectiles.burning_head = {
	projectile_units_template = "burning_head",
	projectile_unit_template_name = "player_projectile_unit",
	trajectory_template_name = "throw_trajectory",
	impact_type = "sphere_sweep",
	gravity_settings = "spark",

	radius_min = 0.1,
	radius_max = 0.1,
}
Projectiles.burning_head = table.clone( Projectiles.burning_head ) or table.clone( Projectiles.default )

Projectiles.kerillian_ability_true_flight = {
	projectile_units_template = "we_trueflight_arrow",
	projectile_unit_template_name = "player_projectile_unit",
	trajectory_template_name = "throw_trajectory",
	gravity_settings = "arrows",
	impact_type = "sphere_sweep",
	static_impact_type = "raycast",
	radius = 0.075,
}
Projectiles.kerillian_ability_true_flight = table.clone( Projectiles.kerillian_ability_true_flight ) or table.clone( Projectiles.default )

Projectiles.kerillian_ability_true_flight_piercing = {
	projectile_units_template = "we_trueflight_arrow",
	projectile_unit_template_name = "player_projectile_unit",
	trajectory_template_name = "throw_trajectory",
	gravity_settings = "bounty_hunter_shot",
	impact_type = "sphere_sweep",
	static_impact_type = "raycast",
	radius = 0.1,
}
Projectiles.kerillian_ability_true_flight_piercing = table.clone( Projectiles.kerillian_ability_true_flight_piercing ) or table.clone( Projectiles.default )

Projectiles.victor_bounty_hunter = {
	projectile_units_template = "bullet_temp",
	projectile_unit_template_name = "player_projectile_unit",
	trajectory_template_name = "throw_trajectory",
	gravity_settings = "bounty_hunter_shot",

	impact_type = "sphere_sweep",
	static_impact_type = "raycast",

	radius = 0.05,
}
Projectiles.victor_bounty_hunter = table.clone( Projectiles.victor_bounty_hunter ) or table.clone( Projectiles.default )


Projectiles.necromancer_trapped_soul = {
	projectile_units_template = "necromancer_trapped_soul",
	projectile_unit_template_name = "ai_true_flight_projectile_unit",
	trajectory_template_name = "throw_trajectory",
	gravity_settings = "drake_pistols",

	impact_type = "sphere_sweep",
	static_impact_type = "raycast",

	radius = 0.05,
}

Projectiles.bw_necromancy_staff = {
	projectile_units_template = "necromancer_curse_spirit",
	projectile_unit_template_name = "player_projectile_unit",
	trajectory_template_name = "throw_trajectory",
	gravity_settings = "bounty_hunter_shot",
	gaze_override_gravity_settings = "gaze_fireball",
	impact_type = "sphere_sweep",
	static_impact_type = "raycast",
	fire_from_muzzle = false,
	muzzle_name = "fx_01",

	radius = 0.15,
	friendly_fire_grace_period = 0.05,
}


Projectiles.pistol_shot = table.clone(Projectiles.victor_bounty_hunter) or table.clone(Projectiles.default)
Projectiles.pistol_shot.radius = 0.05


Projectiles.grenade = {
	pickup_name = "grenade",
	projectile_units_template = "grenade",
	projectile_unit_template_name = "player_projectile_unit",
	trajectory_template_name = "throw_trajectory",
	rotation_speed = 10,
	gravity_settings = "drakegun",
	impact_type = "sphere_sweep",
	show_warning_icon = true,
	life_time = 3,
	radius = 0.1,
}

Projectiles.grenade_fire = {
	pickup_name = "grenade",
	projectile_units_template = "grenade_fire",
	projectile_unit_template_name = "player_projectile_unit",
	trajectory_template_name = "throw_trajectory",
	rotation_speed = 10,
	gravity_settings = "drakegun",
	impact_type = "sphere_sweep",
	show_warning_icon = true,
	life_time = 3,
	radius = 0.1,
}

for _, dlc in pairs(DLCSettings) do
	local projectiles = dlc.projectiles
	if projectiles then
		for name, data in pairs(projectiles) do
			Projectiles[name] = table.clone(data)
		end
	end
end

for name, data in pairs(Projectiles) do
	data.name = name
end












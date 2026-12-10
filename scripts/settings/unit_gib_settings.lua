require 'foundation/scripts/util/table'





































UnitGibSettings = {}






UnitGibSettings.skaven_clan_rat = {
	parts = {
		head = {
			gib_unit = "units/beings/enemies/skaven_clan_rat/gibs/skaven_clanrat_gib_head",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_neck_1",
			gib_push_actor = "c_gib_head",
			gib_push_force = 1,
			stump_unit = "units/beings/enemies/skaven_clan_rat/gibs/skaven_clanrat_stump_head",
			stump_parent_align_node = "j_neck",
			stump_link_nodes = {"j_spine1", "j_neck"},
			parent_link_nodes = {"j_spine1", "j_neck"},
			parent_destroy_actors = {"c_neck", "c_head",},
			parent_scale_nodes = {"j_neck_1"},
			parent_scale = 0.01,
			vfx = "fx/impact_blood_maim",
			ragdoll_destroy_actors = {"j_head", "j_neck_1", "j_neck",},
			parent_hide_group = "head_hood",
			stop_death_sound = true,
			disable_gibs = {"upperbody"},
		},
		left_arm = {
			gib_unit = "units/beings/enemies/skaven_clan_rat/gibs/skaven_clanrat_gib_left_arm",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_leftarm",
			gib_push_actor = "j_leftarm",
			gib_push_force = 1.5,
			stump_unit = "units/beings/enemies/skaven_clan_rat/gibs/skaven_clanrat_stump_left_arm",
			stump_parent_align_node = "j_leftshoulder",
			stump_link_nodes = {"j_spine", "j_spine1", "j_leftshoulder", "j_leftarm"},
			parent_link_nodes = {"j_spine", "j_spine1", "j_leftshoulder", "j_leftarm"},
			parent_destroy_actors = {"c_leftarm", "c_leftforearm", "c_lefthand",},
			parent_scale_nodes = {"j_leftarm_scale"},
			parent_scale = 0.01,
			vfx = "fx/impact_blood_maim",
			ragdoll_destroy_actors = {"j_leftarm", "j_leftforearm", "j_lefthand",},
			disable_gibs = {"upperbody"},
		},
		left_leg = {
			gib_unit = "units/beings/enemies/skaven_clan_rat/gibs/skaven_clanrat_gib_left_leg",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_leftupleg",
			gib_push_actor = "j_leftupleg",
			gib_push_force = 1.5,
			stump_unit = "units/beings/enemies/skaven_clan_rat/gibs/skaven_clanrat_stump_left_leg",
			stump_parent_align_node = "j_hips",
			stump_link_nodes = {"j_hips", "j_spine", "j_tail1", "j_rightupleg", "j_leftupleg"},
			parent_link_nodes = {"j_hips", "j_spine", "j_tail1", "j_rightupleg", "j_leftupleg"},
			parent_destroy_actors = {"c_leftupleg", "c_leftleg", "c_leftfoot", "c_lefttoebase"},
			parent_scale_nodes = {"j_leftupleg_scale"},
			parent_scale = 0.01,
			vfx = "fx/impact_blood_maim",
			ragdoll_destroy_actors = {"j_leftupleg", "j_leftleg", "j_leftfoot", "j_lefttoebase"},
		},
		right_arm = {
			gib_unit = "units/beings/enemies/skaven_clan_rat/gibs/skaven_clanrat_gib_right_arm",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_rightarm",
			gib_push_actor = "j_rightarm",
			gib_push_force = 1.5,
			stump_unit = "units/beings/enemies/skaven_clan_rat/gibs/skaven_clanrat_stump_right_arm",
			stump_parent_align_node = "j_rightshoulder",
			stump_link_nodes = {"j_spine", "j_spine1", "j_rightshoulder", "j_rightarm"},
			parent_link_nodes = {"j_spine", "j_spine1", "j_rightshoulder", "j_rightarm"},
			parent_destroy_actors = {"c_rightarm", "c_rightforearm", "c_righthand",},
			parent_scale_nodes = {"j_rightarm_scale"},
			parent_scale = 0.01,
			vfx = "fx/impact_blood_maim",
			ragdoll_destroy_actors = {"j_rightarm", "j_rightforearm", "j_righthand",},
			disable_gibs = {"upperbody"},
		},
		right_leg = {
			gib_unit = "units/beings/enemies/skaven_clan_rat/gibs/skaven_clanrat_gib_right_leg",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_rightupleg",
			gib_push_actor = "j_rightupleg",
			gib_push_force = 1.5,
			stump_unit = "units/beings/enemies/skaven_clan_rat/gibs/skaven_clanrat_stump_right_leg",
			stump_parent_align_node = "j_hips",
			stump_link_nodes = {"j_hips", "j_spine", "j_leftupleg", "j_tail1", "j_rightupleg"},
			parent_link_nodes = {"j_hips", "j_spine", "j_leftupleg", "j_tail1", "j_rightupleg"},
			parent_destroy_actors = {"c_rightupleg", "c_rightleg", "c_rightfoot", "c_righttoebase"},
			parent_scale_nodes = {"j_rightupleg_scale"},
			parent_scale = 0.01,
			vfx = "fx/impact_blood_maim",
			ragdoll_destroy_actors = {"j_rightupleg", "j_rightleg", "j_rightfoot", "j_righttoebase"},
		},
		tail = {
			gib_unit = "units/beings/enemies/skaven_clan_rat/gibs/skaven_clanrat_gib_tail",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_tail1",
			gib_push_actor = "j_tail1",
			gib_push_force = 2,
			stump_unit = "units/beings/enemies/skaven_clan_rat/gibs/skaven_clanrat_stump_tail",
			stump_parent_align_node = "j_hips",
			stump_link_nodes = {"j_hips", "j_spine", "j_leftupleg", "j_rightupleg"},
			parent_link_nodes = {"j_hips", "j_spine", "j_leftupleg", "j_rightupleg"},
			parent_destroy_actors = {"c_tail1", "c_tail2", "c_tail3", "c_tail4", "c_tail5", "c_tail6",},
			parent_scale_nodes = {"j_tail1_scale"},
			parent_scale = 0.01,
			vfx = "fx/impact_blood_wound_02",
			ragdoll_destroy_actors = {"j_tail1", "j_tail2", "j_tail3", "j_tail4", "j_tail5", "j_tail6",},
		},
		upperbody = {
			gib_unit = "units/beings/enemies/skaven_clan_rat/gibs/skaven_clanrat_gib_upperbody",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_spine",
			gib_push_actor = "j_spine",
			gib_push_force = 4,
			stump_unit = "units/beings/enemies/skaven_clan_rat/gibs/skaven_clanrat_stump_upperbody",
			stump_parent_align_node = "j_hips",
			stump_link_nodes = {"j_hips", "j_leftupleg", "j_tail1", "j_rightupleg"},
			parent_link_nodes = {"j_hips", "j_leftupleg", "j_tail1", "j_rightupleg"},
			parent_destroy_actors = {"c_leftarm", "c_leftforearm", "c_lefthand", "c_rightarm", "c_rightforearm", "c_righthand", "c_spine", "c_spine2", "c_neck", "c_head",},
			parent_scale_nodes = {"j_spine_scale"},
			parent_scale = 0.01,
			vfx = "fx/impact_blood_maim",
			ragdoll_destroy_actors = {"j_leftshoulder", "j_leftarm", "j_leftforearm", "j_lefthand", "j_rightshoulder", "j_rightarm", "j_rightforearm", "j_righthand", "j_spine", "j_spine1", "j_neck", "j_neck_1", "j_head",},
			disable_gibs = {"head", "left_arm", "right_arm"},
		},
	},
	explode = {
		part_combos = {
			{"head", "left_leg", "right_leg"},
			{"upperbody", "right_leg"},
			{"left_arm", "right_arm", "left_leg"},
			{"upperbody", "left_leg"},
			{"head", "left_arm", "right_leg" },
			{"head", "right_arm", "left_leg", "tail"},
			{"upperbody"},
			{"right_arm", "left_arm", "right_leg", "left_leg" },
		},
		vfx = "fx/chr_skaven_dismembered",
		vfx_align_node = "root_point",
		push_force_multiplier = 3,
	},
}


UnitGibSettings.skaven_clan_rat_with_shield = table.create_copy(UnitGibSettings.skaven_clan_rat_with_shield, UnitGibSettings.skaven_clan_rat)


UnitGibSettings.skaven_loot_rat = table.create_copy(UnitGibSettings.skaven_loot_rat, UnitGibSettings.skaven_clan_rat)


UnitGibSettings.skaven_clan_rat_baked = table.create_copy(UnitGibSettings.skaven_clan_rat_baked, UnitGibSettings.skaven_clan_rat)


UnitGibSettings.skaven_clan_rat_with_shield_baked = table.create_copy(UnitGibSettings.skaven_clan_rat_with_shield_baked, UnitGibSettings.skaven_clan_rat_baked)


UnitGibSettings.skaven_slave = {
	parts = {
		head = {
			gib_unit = "units/beings/enemies/skaven_clan_rat/gibs/skaven_slave_gib_head",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_neck_1",
			gib_push_actor = "c_gib_head",
			gib_push_force = 0.75,
			stump_unit = "units/beings/enemies/skaven_clan_rat/gibs/skaven_slave_stump_head",
			stump_parent_align_node = "j_neck",
			stump_link_nodes = {"j_spine1", "j_neck"},
			parent_link_nodes = {"j_spine1", "j_neck"},
			parent_destroy_actors = {"c_neck", "c_head",},
			parent_scale_nodes = {"j_neck_1"},
			parent_scale = 0.01,
			vfx = "fx/impact_blood_maim",
			ragdoll_destroy_actors = {"j_head", "j_neck_1", "j_neck",},
			stop_death_sound = true,
			disable_gibs = {"upperbody", "upperbody_right", "upperbody_left"},
		},
		left_arm = {
			gib_unit = "units/beings/enemies/skaven_clan_rat/gibs/skaven_slave_gib_left_arm",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_leftarm",
			gib_push_actor = "j_leftarm",
			gib_push_force = 1.5,
			stump_unit = "units/beings/enemies/skaven_clan_rat/gibs/skaven_slave_stump_left_arm",
			stump_parent_align_node = "j_leftshoulder",
			stump_link_nodes = {"j_spine", "j_spine1", "j_leftshoulder", "j_leftarm"},
			parent_link_nodes = {"j_spine", "j_spine1", "j_leftshoulder", "j_leftarm"},
			parent_destroy_actors = {"c_leftarm", "c_leftforearm", "c_lefthand",},
			parent_scale_nodes = {"j_leftarm_scale"},
			parent_scale = 0.01,
			vfx = "fx/impact_blood_maim",
			ragdoll_destroy_actors = {"j_leftarm", "j_leftforearm", "j_lefthand",},
			disable_gibs = {"upperbody", "upperbody_right", "upperbody_left"},
		},
		left_leg = {
			gib_unit = "units/beings/enemies/skaven_clan_rat/gibs/skaven_slave_gib_left_leg",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_leftupleg",
			gib_push_actor = "j_leftupleg",
			gib_push_force = 1.5,
			stump_unit = "units/beings/enemies/skaven_clan_rat/gibs/skaven_slave_stump_left_leg",
			stump_parent_align_node = "j_hips",
			stump_link_nodes = {"j_hips", "j_spine", "j_tail1", "j_rightupleg", "j_leftupleg"},
			parent_link_nodes = {"j_hips", "j_spine", "j_tail1", "j_rightupleg", "j_leftupleg"},
			parent_destroy_actors = {"c_leftupleg", "c_leftleg", "c_leftfoot", "c_lefttoebase"},
			parent_scale_nodes = {"j_leftupleg_scale"},
			parent_scale = 0.01,
			vfx = "fx/impact_blood_maim",
			ragdoll_destroy_actors = {"j_leftupleg", "j_leftleg", "j_leftfoot", "j_lefttoebase"},
		},
		right_arm = {
			gib_unit = "units/beings/enemies/skaven_clan_rat/gibs/skaven_slave_gib_right_arm",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_rightarm",
			gib_push_actor = "j_rightarm",
			gib_push_force = 1.5,
			stump_unit = "units/beings/enemies/skaven_clan_rat/gibs/skaven_slave_stump_right_arm",
			stump_parent_align_node = "j_rightshoulder",
			stump_link_nodes = {"j_spine", "j_spine1", "j_rightshoulder", "j_rightarm"},
			parent_link_nodes = {"j_spine", "j_spine1", "j_rightshoulder", "j_rightarm"},
			parent_destroy_actors = {"c_rightarm", "c_rightforearm", "c_righthand",},
			parent_scale_nodes = {"j_rightarm_scale"},
			parent_scale = 0.01,
			vfx = "fx/impact_blood_maim",
			ragdoll_destroy_actors = {"j_rightarm", "j_rightforearm", "j_righthand",},
			disable_gibs = {"upperbody", "upperbody_right", "upperbody_left"},
		},
		right_leg = {
			gib_unit = "units/beings/enemies/skaven_clan_rat/gibs/skaven_slave_gib_right_leg",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_rightupleg",
			gib_push_actor = "j_rightupleg",
			gib_push_force = 1.5,
			stump_unit = "units/beings/enemies/skaven_clan_rat/gibs/skaven_slave_stump_right_leg",
			stump_parent_align_node = "j_hips",
			stump_link_nodes = {"j_hips", "j_spine", "j_leftupleg", "j_tail1", "j_rightupleg"},
			parent_link_nodes = {"j_hips", "j_spine", "j_leftupleg", "j_tail1", "j_rightupleg"},
			parent_destroy_actors = {"c_rightupleg", "c_rightleg", "c_rightfoot", "c_righttoebase"},
			parent_scale_nodes = {"j_rightupleg_scale"},
			parent_scale = 0.01,
			vfx = "fx/impact_blood_maim",
			ragdoll_destroy_actors = {"j_rightupleg", "j_rightleg", "j_rightfoot", "j_righttoebase"},
		},
		tail = {
			gib_unit = "units/beings/enemies/skaven_clan_rat/gibs/skaven_slave_gib_tail",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_tail1",
			gib_push_actor = "j_tail1",
			gib_push_force = 2,
			stump_unit = "units/beings/enemies/skaven_clan_rat/gibs/skaven_slave_stump_tail",
			stump_parent_align_node = "j_hips",
			stump_link_nodes = {"j_hips", "j_spine", "j_leftupleg", "j_rightupleg"},
			parent_link_nodes = {"j_hips", "j_spine", "j_leftupleg", "j_rightupleg"},
			parent_destroy_actors = {"c_tail1", "c_tail2", "c_tail3", "c_tail4", "c_tail5", "c_tail6",},
			parent_scale_nodes = {"j_tail1_scale"},
			parent_scale = 0.01,
			vfx = "fx/impact_blood_wound_02",
			ragdoll_destroy_actors = {"j_tail1", "j_tail2", "j_tail3", "j_tail4", "j_tail5", "j_tail6",},
		},
		upperbody = {
			gib_unit = "units/beings/enemies/skaven_clan_rat/gibs/skaven_slave_gib_upperbody",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_spine",
			gib_push_actor = "j_spine",
			gib_push_force = 3,
			stump_unit = "units/beings/enemies/skaven_clan_rat/gibs/skaven_slave_stump_upperbody",
			stump_parent_align_node = "j_hips",
			stump_link_nodes = {"j_hips", "j_leftupleg", "j_tail1", "j_rightupleg"},
			parent_link_nodes = {"j_hips", "j_leftupleg", "j_tail1", "j_rightupleg"},
			parent_destroy_actors = {"c_leftarm", "c_leftforearm", "c_lefthand", "c_rightarm", "c_rightforearm", "c_righthand", "c_spine", "c_spine2", "c_neck", "c_head",},
			parent_scale_nodes = {"j_spine_scale"},
			parent_scale = 0.01,
			vfx = "fx/impact_blood_maim",
			ragdoll_destroy_actors = {"j_leftshoulder", "j_leftarm", "j_leftforearm", "j_lefthand", "j_rightshoulder", "j_rightarm", "j_rightforearm", "j_righthand", "j_spine", "j_spine1", "j_neck", "j_neck_1", "j_head",},
			parent_hide_group = "dismember_torso",
			disable_gibs = {"head", "left_arm", "right_arm"},
		},
		upperbody_right = {
			gib_unit = "units/beings/enemies/skaven_clan_rat/gibs/skaven_slave_gib_upperbody_right",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_spine1",
			gib_push_actor = "j_spine1",
			gib_push_force = 1.5,
			stump_unit = "units/beings/enemies/skaven_clan_rat/gibs/skaven_slave_stump_upperbody_right",
			stump_parent_align_node = "j_hips",
			stump_link_nodes = {"j_hips", "j_spine", "j_spine1", "j_leftshoulder", "j_leftarm", "j_leftforearm", "j_lefthand"},
			parent_link_nodes = {"j_hips", "j_spine", "j_spine1", "j_leftshoulder", "j_leftarm", "j_leftforearm", "j_lefthand"},
			parent_destroy_actors = {"c_rightarm", "c_rightforearm", "c_righthand", "c_neck", "c_head",},
			parent_scale_nodes = {"j_neck", "j_rightshoulder"},
			parent_scale = 0.01,
			vfx = "fx/impact_blood_maim",
			ragdoll_destroy_actors = {"j_rightshoulder", "j_rightarm", "j_rightforearm", "j_righthand", "j_neck", "j_neck_1", "j_head",},
			parent_hide_group = "dismember_torso",
			disable_gibs = {"head", "left_arm", "right_arm"},
		},
		upperbody_left = {
			gib_unit = "units/beings/enemies/skaven_clan_rat/gibs/skaven_slave_gib_upperbody_left",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_spine1",
			gib_push_actor = "j_spine1",
			gib_push_force = 1.5,
			stump_unit = "units/beings/enemies/skaven_clan_rat/gibs/skaven_slave_stump_upperbody_left",
			stump_parent_align_node = "j_hips",
			stump_link_nodes = {"j_hips", "j_spine", "j_spine1", "j_rightshoulder", "j_rightarm", "j_rightforearm", "j_righthand"},
			parent_link_nodes = {"j_hips", "j_spine", "j_spine1", "j_rightshoulder", "j_rightarm", "j_rightforearm", "j_righthand"},
			parent_destroy_actors = {"c_leftarm", "c_leftforearm", "c_lefthand", "c_neck", "c_head",},
			parent_scale_nodes = {"j_neck", "j_leftshoulder"},
			parent_scale = 0.01,
			vfx = "fx/impact_blood_maim",
			ragdoll_destroy_actors = {"j_leftshoulder", "j_leftarm", "j_leftforearm", "j_lefthand", "j_neck", "j_neck_1", "j_head",},
			parent_hide_group = "dismember_torso",
			disable_gibs = {"head", "left_arm", "right_arm"},
		},
	},
	explode = {
		part_combos = {
			{"head", "left_leg", "right_leg"},
			{"upperbody", "right_leg"},
			{"left_arm", "right_arm", "left_leg"},
			{"upperbody", "left_leg"},
			{"head", "left_arm", "right_leg" },
			{"head", "right_arm", "left_leg", "tail"},
			{"upperbody"},
			{"head", "right_arm", "left_arm", "right_leg", "left_leg" },
			{"upperbody_left", "right_leg"},
			{"upperbody_left", "right_arm"},
			{"upperbody_right", "left_leg"},
			{"upperbody_right", "left_arm"},
		},
		vfx = "fx/chr_skaven_dismembered",
		vfx_align_node = "root_point",
		push_force_multiplier = 4,
	},
}


UnitGibSettings.skaven_slave_baked = table.create_copy(UnitGibSettings.skaven_slave_baked, UnitGibSettings.skaven_slave)


UnitGibSettings.skaven_storm_vermin = {
	parts = {
		head = {
			gib_unit = "units/beings/enemies/skaven_stormvermin/gibs/skaven_stormvermin_gib_head",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_neck_1",
			gib_push_actor = "c_gib_head",
			gib_push_force = 1,
			stump_unit = "units/beings/enemies/skaven_stormvermin/gibs/skaven_stormvermin_stump_head",
			stump_parent_align_node = "j_neck",
			stump_link_nodes = {"j_spine1", "j_neck"},
			parent_link_nodes = {"j_spine1", "j_neck"},
			parent_destroy_actors = {"c_neck", "c_head",},
			parent_scale_nodes = {"j_neck_1"},
			parent_scale = 0.01,
			vfx = "fx/impact_blood_maim",
			ragdoll_destroy_actors = {"j_head", "j_neck_1", "j_neck",},
			stop_death_sound = true,
			disable_gibs = {"upperbody"},
		},
		left_arm = {
			gib_unit = "units/beings/enemies/skaven_stormvermin/gibs/skaven_stormvermin_gib_left_arm",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_leftarm",
			gib_push_actor = "j_leftarm",
			gib_push_force = 1.5,
			stump_unit = "units/beings/enemies/skaven_stormvermin/gibs/skaven_stormvermin_stump_left_arm",
			stump_parent_align_node = "j_leftshoulder",
			stump_link_nodes = {"j_spine", "j_spine1", "j_leftshoulder"},
			parent_link_nodes = {"j_spine", "j_spine1", "j_leftshoulder"},
			parent_destroy_actors = {"c_leftarm", "c_leftforearm", "c_lefthand",},
			parent_scale_nodes = {"j_leftarm"},
			parent_scale = 0.01,
			vfx = "fx/impact_blood_maim",
			ragdoll_destroy_actors = {"j_leftarm", "j_leftforearm", "j_lefthand",},
			disable_gibs = {"upperbody"},
		},
		left_leg = {
			gib_unit = "units/beings/enemies/skaven_stormvermin/gibs/skaven_stormvermin_gib_left_leg",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_leftupleg",
			gib_push_actor = "j_leftleg",
			gib_push_force = 1.5,
			stump_unit = "units/beings/enemies/skaven_stormvermin/gibs/skaven_stormvermin_stump_left_leg",
			stump_parent_align_node = "j_hips",
			stump_link_nodes = {"j_leftupleg"},
			parent_link_nodes = {"j_leftupleg"},
			parent_destroy_actors = {"c_leftleg", "c_leftfoot", "c_lefttoebase"},
			parent_scale_nodes = {"j_leftleg"},
			parent_scale = 0.01,
			vfx = "fx/impact_blood_maim",
			ragdoll_destroy_actors = {"j_leftleg", "j_leftfoot", "j_lefttoebase"},
		},
		right_arm = {
			gib_unit = "units/beings/enemies/skaven_stormvermin/gibs/skaven_stormvermin_gib_right_arm",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_rightarm",
			gib_push_actor = "j_rightarm",
			gib_push_force = 1.5,
			stump_unit = "units/beings/enemies/skaven_stormvermin/gibs/skaven_stormvermin_stump_right_arm",
			stump_parent_align_node = "j_rightshoulder",
			stump_link_nodes = {"j_spine", "j_spine1", "j_rightshoulder"},
			parent_link_nodes = {"j_spine", "j_spine1", "j_rightshoulder"},
			parent_destroy_actors = {"c_rightarm", "c_rightforearm", "c_righthand",},
			parent_scale_nodes = {"j_rightarm"},
			parent_scale = 0.01,
			vfx = "fx/impact_blood_maim",
			ragdoll_destroy_actors = {"j_rightarm", "j_rightforearm", "j_righthand",},
			disable_gibs = {"upperbody"},
		},
		right_leg = {
			gib_unit = "units/beings/enemies/skaven_stormvermin/gibs/skaven_stormvermin_gib_right_leg",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_rightupleg",
			gib_push_actor = "j_rightleg",
			gib_push_force = 1.5,
			stump_unit = "units/beings/enemies/skaven_stormvermin/gibs/skaven_stormvermin_stump_right_leg",
			stump_parent_align_node = "j_hips",
			stump_link_nodes = {"j_rightupleg"},
			parent_link_nodes = {"j_rightupleg"},
			parent_destroy_actors = {"c_rightleg", "c_rightfoot", "c_righttoebase"},
			parent_scale_nodes = {"j_rightleg"},
			parent_scale = 0.01,
			vfx = "fx/impact_blood_maim",
			ragdoll_destroy_actors = {"j_rightleg", "j_rightfoot", "j_righttoebase"},
		},
		tail = {
			gib_unit = "units/beings/enemies/skaven_stormvermin/gibs/skaven_stormvermin_gib_tail",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_tail2",
			gib_push_actor = "j_tail2",
			gib_push_force = 2,
			stump_unit = "units/beings/enemies/skaven_stormvermin/gibs/skaven_stormvermin_stump_tail",
			stump_parent_align_node = "j_hips",
			stump_link_nodes = {"j_hips", "j_tail1"},
			parent_link_nodes = {"j_hips", "j_tail1"},
			parent_destroy_actors = {"c_tail2", "c_tail3", "c_tail4", "c_tail5", "c_tail6",},
			parent_scale_nodes = {"j_tail2"},
			parent_scale = 0.01,
			vfx = "fx/impact_blood_wound_02",
			ragdoll_destroy_actors = {"j_tail2", "j_tail3", "j_tail4", "j_tail5", "j_tail6",},
		},
		upperbody = {
			gib_unit = "units/beings/enemies/skaven_stormvermin/gibs/skaven_stormvermin_gib_upperbody",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_spine",
			gib_push_actor = "j_spine",
			gib_push_force = 4,
			stump_unit = "units/beings/enemies/skaven_stormvermin/gibs/skaven_stormvermin_stump_upperbody",
			stump_parent_align_node = "j_hips",
			stump_link_nodes = {"j_hips", "j_leftupleg", "j_tail1", "j_rightupleg"},
			parent_link_nodes = {"j_hips", "j_leftupleg", "j_tail1", "j_rightupleg"},
			parent_destroy_actors = {"c_leftarm", "c_leftforearm", "c_lefthand", "c_rightarm", "c_rightforearm", "c_righthand", "c_spine", "c_spine2", "c_neck", "c_head",},
			parent_scale_nodes = {"j_spine"},
			parent_scale = 0.01,
			vfx = "fx/impact_blood_maim",
			ragdoll_destroy_actors = {"j_leftshoulder", "j_leftarm", "j_leftforearm", "j_lefthand", "j_rightshoulder", "j_rightarm", "j_rightforearm", "j_righthand", "j_spine", "j_spine1", "j_neck", "j_neck_1", "j_head",},
			disable_gibs = {"head", "left_arm", "right_arm"},
		},
	},
	explode = {
		part_combos = {
			{"head", "left_leg", "right_leg"},
			{"upperbody", "right_leg"},
			{"upperbody", "left_leg"},
			{"head", "left_arm", "right_leg" },
			{"upperbody"},
			{"upperbody", "right_leg", "left_leg"},
			{"head", "right_arm", "left_arm", "right_leg", "left_leg" },
		},
		vfx = "fx/chr_skaven_dismembered",
		vfx_align_node = "root_point",
		push_force_multiplier = 3,
	},
}


UnitGibSettings.skaven_storm_vermin_baked = table.create_copy(UnitGibSettings.skaven_storm_vermin_baked, UnitGibSettings.skaven_storm_vermin)


UnitGibSettings.skaven_storm_vermin_commander = table.create_copy(UnitGibSettings.skaven_storm_vermin_commander, UnitGibSettings.skaven_storm_vermin)


UnitGibSettings.skaven_storm_vermin_commander_baked = table.create_copy(UnitGibSettings.skaven_storm_vermin_commander_baked, UnitGibSettings.skaven_storm_vermin)


UnitGibSettings.skaven_storm_vermin_with_shield = table.create_copy(UnitGibSettings.skaven_storm_vermin_with_shield, UnitGibSettings.skaven_storm_vermin)


UnitGibSettings.skaven_storm_vermin_with_shield_baked = table.create_copy(UnitGibSettings.skaven_storm_vermin_with_shield_baked, UnitGibSettings.skaven_storm_vermin)







UnitGibSettings.chaos_marauder = {
	parts = {
		head = {
			gib_unit = "units/beings/enemies/chaos_marauder/gibs/chaos_marauder_gib_head",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_neck",
			gib_helmet_link_node = "a_helmet",
			gib_push_actor = "c_ragdoll",
			gib_push_force = 1,
			stump_unit = "units/beings/enemies/chaos_marauder/gibs/chaos_marauder_stump_head",
			pulp_stump_unit = "units/beings/enemies/chaos_marauder/gibs/chaos_marauder_stump_head",
			stump_parent_align_node = "j_spine1",
			stump_link_nodes = {"j_spine1", "j_leftshoulder", "j_rightshoulder", "j_neck"},
			parent_link_nodes = {"j_spine1", "j_leftshoulder", "j_rightshoulder", "j_neck"},
			parent_destroy_actors = {"c_neck", "c_head",},
			parent_scale_nodes = {"j_neck_scale"},
			parent_scale = 0,
			vfx = "fx/impact_blood_maim_chaos",
			ragdoll_destroy_actors = {"j_head", "j_neck",},
			stop_death_sound = true,
			disable_gibs = {"upperbody"},
		},
		left_arm = {
			gib_unit = "units/beings/enemies/chaos_marauder/gibs/chaos_marauder_gib_left_arm",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_leftarm",
			gib_push_actor = "c_ragdoll",
			gib_push_force = 1,
			stump_unit = "units/beings/enemies/chaos_marauder/gibs/chaos_marauder_stump_left_arm",
			stump_parent_align_node = "j_leftshoulder",
			stump_link_nodes = {"j_hips", "j_spine", "j_spine1", "j_neck", "j_leftshoulder", "j_leftarm"},
			parent_link_nodes = {"j_hips", "j_spine", "j_spine1", "j_neck", "j_leftshoulder", "j_leftarm"},
			parent_destroy_actors = {"c_lefthand", "c_leftforearm", "c_leftarm"},
			parent_scale_nodes = {"j_leftarm_scale"},
			parent_scale = 0,
			vfx = "fx/impact_blood_maim_chaos",
			ragdoll_destroy_actors = {"j_lefthand", "j_leftforearm", "j_leftarm"},
			parent_hide_group = "vg_arm_left_1",
			disable_gibs = {"upperbody", "left_hand"},
		},
		left_hand = {
			gib_unit = "units/beings/enemies/chaos_marauder/gibs/chaos_marauder_gib_left_hand",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_lefthand",
			gib_push_actor = "c_ragdoll",
			gib_push_force = 0.5,
			stump_unit = "units/beings/enemies/chaos_marauder/gibs/chaos_marauder_stump_left_hand",
			stump_parent_align_node = "j_leftforearm",
			stump_link_nodes = {"j_leftforearm"},
			parent_link_nodes = {"j_leftforearm"},
			parent_destroy_actors = {"c_lefthand"},
			parent_scale_nodes = {"j_lefthand"},
			parent_scale = 0,
			vfx = "fx/impact_blood_maim_chaos",
			ragdoll_destroy_actors = {"j_lefthand"},
			disable_gibs = {"upperbody", "left_arm"},
		},
		left_lowerleg = {
			gib_unit = "units/beings/enemies/chaos_marauder/gibs/chaos_marauder_gib_left_lowerleg",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_leftleg",
			gib_push_actor = "c_ragdoll",
			gib_push_force = 0.75,
			stump_unit = "units/beings/enemies/chaos_marauder/gibs/chaos_marauder_stump_left_lowerleg",
			stump_parent_align_node = "j_leftupleg",
			stump_link_nodes = {"j_leftupleg"},
			parent_link_nodes = {"j_leftupleg"},
			parent_destroy_actors = {"c_leftfoot", "c_leftleg"},
			parent_scale_nodes = {"j_leftleg"},
			parent_scale = 0,
			vfx = "fx/impact_blood_maim_chaos",
			ragdoll_destroy_actors = {"j_leftfoot", "j_leftleg"},
		},
		right_arm = {
			gib_unit = "units/beings/enemies/chaos_marauder/gibs/chaos_marauder_gib_right_arm",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_rightarm",
			gib_push_actor = "c_ragdoll",
			gib_push_force = 1,
			stump_unit = "units/beings/enemies/chaos_marauder/gibs/chaos_marauder_stump_right_arm",
			stump_parent_align_node = "j_rightshoulder",
			stump_link_nodes = {"j_hips", "j_spine", "j_spine1", "j_neck", "j_rightshoulder", "j_rightarm"},
			parent_link_nodes = {"j_hips", "j_spine", "j_spine1", "j_neck", "j_rightshoulder", "j_rightarm"},
			parent_destroy_actors = {"c_righthand", "c_rightforearm", "c_rightarm"},
			parent_scale_nodes = {"j_rightarm_scale"},
			parent_scale = 0,
			vfx = "fx/impact_blood_maim_chaos",
			ragdoll_destroy_actors = {"j_righthand", "j_rightforearm", "j_rightarm"},
			parent_hide_group = "vg_arm_right_1",
			disable_gibs = {"upperbody", "right_hand"},
		},
		right_hand = {
			gib_unit = "units/beings/enemies/chaos_marauder/gibs/chaos_marauder_gib_right_hand",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_righthand",
			gib_push_actor = "c_ragdoll",
			gib_push_force = 0.5,
			stump_unit = "units/beings/enemies/chaos_marauder/gibs/chaos_marauder_stump_right_hand",
			stump_parent_align_node = "j_rightforearm",
			stump_link_nodes = {"j_rightforearm"},
			parent_link_nodes = {"j_rightforearm"},
			parent_destroy_actors = {"c_righthand"},
			parent_scale_nodes = {"j_righthand"},
			parent_scale = 0,
			vfx = "fx/impact_blood_maim_chaos",
			ragdoll_destroy_actors = {"j_righthand"},
			disable_gibs = {"upperbody", "right_arm"},
		},
		right_lowerleg = {
			gib_unit = "units/beings/enemies/chaos_marauder/gibs/chaos_marauder_gib_right_lowerleg",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_rightleg",
			gib_push_actor = "c_ragdoll",
			gib_push_force = 0.75,
			stump_unit = "units/beings/enemies/chaos_marauder/gibs/chaos_marauder_stump_right_lowerleg",
			stump_parent_align_node = "j_rightupleg",
			stump_link_nodes = {"j_rightupleg"},
			parent_link_nodes = {"j_rightupleg"},
			parent_destroy_actors = {"c_rightfoot", "c_rightleg"},
			parent_scale_nodes = {"j_rightleg"},
			parent_scale = 0,
			vfx = "fx/impact_blood_maim_chaos",
			ragdoll_destroy_actors = {"j_rightfoot", "j_rightleg"},
		},
		upperbody = {
			gib_unit = "units/beings/enemies/chaos_marauder/gibs/chaos_marauder_gib_upperbody",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_spine",
			gib_helmet_link_node = "a_helmet",
			gib_push_actor = "j_spine1",
			gib_push_force = 2.5,
			stump_unit = "units/beings/enemies/chaos_marauder/gibs/chaos_marauder_stump_upperbody",
			stump_parent_align_node = "j_hips",
			stump_link_nodes = {"j_hips"},
			parent_link_nodes = {"j_hips"},
			parent_destroy_actors = {"c_leftshoulder", "c_leftarm", "c_leftforearm", "c_lefthand", "c_rightshoulder", "c_rightarm", "c_rightforearm", "c_righthand", "c_spine1", "c_neck", "c_head"},
			parent_scale_nodes = {"j_spine_scale"},
			parent_scale = 0,
			vfx = "fx/impact_blood_maim_chaos",
			ragdoll_destroy_actors = {"j_leftshoulder", "j_leftarm", "j_leftforearm", "j_lefthand", "j_rightshoulder", "j_rightarm", "j_rightforearm", "j_righthand", "j_spine1", "j_neck", "j_head"},
			parent_hide_group = "vg_torso",
			disable_gibs = {"head", "left_arm", "right_arm", "left_hand", "right_hand"},
		},
	},
	explode = {
		part_combos = {
			{"upperbody", "right_lowerleg", "left_lowerleg"},
			{"upperbody", "left_lowerleg"},
			{"head", "left_arm", "right_lowerleg" },
			{"head", "right_arm", "left_lowerleg"},
			{"upperbody"},
			{"head", "right_arm", "left_arm", "right_lowerleg", "left_lowerleg" },
		},
		vfx = "fx/chr_chaos_dismembered",
		vfx_align_node = "root_point",
		push_force_multiplier = 3,
	},
}


UnitGibSettings.chaos_marauder_baked = table.create_copy(UnitGibSettings.chaos_marauder_baked, UnitGibSettings.chaos_marauder)
UnitGibSettings.chaos_marauder_baked.parts.upperbody.gib_unit = "units/beings/enemies/chaos_marauder/gibs/chaos_marauder_gib_upperbody_baked"


UnitGibSettings.chaos_marauder_with_shield = table.create_copy(UnitGibSettings.chaos_marauder_with_shield, UnitGibSettings.chaos_marauder)


UnitGibSettings.chaos_marauder_with_shield_baked = table.create_copy(UnitGibSettings.chaos_marauder_with_shield_baked, UnitGibSettings.chaos_marauder_with_shield)
UnitGibSettings.chaos_marauder_with_shield_baked.parts.upperbody.gib_unit = "units/beings/enemies/chaos_marauder/gibs/chaos_marauder_gib_upperbody_baked"


UnitGibSettings.chaos_marauder_tutorial = table.create_copy(UnitGibSettings.chaos_marauder_tutorial, UnitGibSettings.chaos_marauder)


UnitGibSettings.chaos_berzerker = table.create_copy(UnitGibSettings.chaos_berzerker, UnitGibSettings.chaos_marauder)
UnitGibSettings.chaos_berzerker.parts.upperbody.gib_unit = "units/beings/enemies/chaos_berzerker/gibs/chaos_berzerker_gib_upperbody"


UnitGibSettings.chaos_berzerker_baked = table.create_copy(UnitGibSettings.chaos_berzerker_baked, UnitGibSettings.chaos_berzerker)


UnitGibSettings.chaos_raider = {
	parts = {
		left_arm = {
			gib_unit = "units/beings/enemies/chaos_marauder/gibs/chaos_marauder_gib_left_arm",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_leftarm",
			gib_push_actor = "c_ragdoll",
			gib_push_force = 1,
			stump_unit = "units/beings/enemies/chaos_marauder/gibs/chaos_marauder_stump_left_arm",
			stump_parent_align_node = "j_leftshoulder",
			stump_link_nodes = {"j_hips", "j_spine", "j_spine1", "j_neck", "j_leftshoulder", "j_leftarm"},
			parent_link_nodes = {"j_hips", "j_spine", "j_spine1", "j_neck", "j_leftshoulder", "j_leftarm"},
			parent_destroy_actors = {"c_lefthand", "c_leftforearm", "c_leftarm"},
			parent_scale_nodes = {"j_leftarm_scale"},
			parent_scale = 0,
			vfx = "fx/impact_blood_maim_chaos",
			ragdoll_destroy_actors = {"j_lefthand", "j_leftforearm", "j_leftarm"},
			parent_hide_group = "vg_arm_left_1",
		},
		left_hand = {
			gib_unit = "units/beings/enemies/chaos_marauder/gibs/chaos_marauder_gib_left_hand",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_lefthand",
			gib_push_actor = "c_ragdoll",
			gib_push_force = 0.5,
			stump_unit = "units/beings/enemies/chaos_marauder/gibs/chaos_marauder_stump_left_hand",
			stump_parent_align_node = "j_leftforearm",
			stump_link_nodes = {"j_leftforearm"},
			parent_link_nodes = {"j_leftforearm"},
			parent_destroy_actors = {"c_lefthand"},
			parent_scale_nodes = {"j_lefthand"},
			parent_scale = 0,
			vfx = "fx/impact_blood_maim_chaos",
			ragdoll_destroy_actors = {"j_lefthand"},
		},
		left_lowerleg = {
			gib_unit = "units/beings/enemies/chaos_marauder/gibs/chaos_marauder_gib_left_lowerleg",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_leftleg",
			gib_push_actor = "c_ragdoll",
			gib_push_force = 0.75,
			stump_unit = "units/beings/enemies/chaos_marauder/gibs/chaos_marauder_stump_left_lowerleg",
			stump_parent_align_node = "j_leftupleg",
			stump_link_nodes = {"j_leftupleg"},
			parent_link_nodes = {"j_leftupleg"},
			parent_destroy_actors = {"c_leftfoot", "c_leftleg"},
			parent_scale_nodes = {"j_leftleg"},
			parent_scale = 0,
			vfx = "fx/impact_blood_maim_chaos",
			ragdoll_destroy_actors = {"j_leftfoot", "j_leftleg"},
		},
		right_arm = {
			gib_unit = "units/beings/enemies/chaos_marauder/gibs/chaos_marauder_gib_right_arm",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_rightarm",
			gib_push_actor = "c_ragdoll",
			gib_push_force = 1,
			stump_unit = "units/beings/enemies/chaos_marauder/gibs/chaos_marauder_stump_right_arm",
			stump_parent_align_node = "j_rightshoulder",
			stump_link_nodes = {"j_hips", "j_spine", "j_spine1", "j_neck", "j_rightshoulder", "j_rightarm"},
			parent_link_nodes = {"j_hips", "j_spine", "j_spine1", "j_neck", "j_rightshoulder", "j_rightarm"},
			parent_destroy_actors = {"c_righthand", "c_rightforearm", "c_rightarm"},
			parent_scale_nodes = {"j_rightarm_scale"},
			parent_scale = 0,
			vfx = "fx/impact_blood_maim_chaos",
			ragdoll_destroy_actors = {"j_righthand", "j_rightforearm", "j_rightarm"},
			parent_hide_group = "vg_arm_right_1",
		},
		right_hand = {
			gib_unit = "units/beings/enemies/chaos_marauder/gibs/chaos_marauder_gib_right_hand",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_righthand",
			gib_push_actor = "c_ragdoll",
			gib_push_force = 0.5,
			stump_unit = "units/beings/enemies/chaos_marauder/gibs/chaos_marauder_stump_right_hand",
			stump_parent_align_node = "j_rightforearm",
			stump_link_nodes = {"j_rightforearm"},
			parent_link_nodes = {"j_rightforearm"},
			parent_destroy_actors = {"c_righthand"},
			parent_scale_nodes = {"j_righthand"},
			parent_scale = 0,
			vfx = "fx/impact_blood_maim_chaos",
			ragdoll_destroy_actors = {"j_righthand"},
		},
		right_lowerleg = {
			gib_unit = "units/beings/enemies/chaos_marauder/gibs/chaos_marauder_gib_right_lowerleg",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_rightleg",
			gib_push_actor = "c_ragdoll",
			gib_push_force = 0.75,
			stump_unit = "units/beings/enemies/chaos_marauder/gibs/chaos_marauder_stump_right_lowerleg",
			stump_parent_align_node = "j_rightupleg",
			stump_link_nodes = {"j_rightupleg"},
			parent_link_nodes = {"j_rightupleg"},
			parent_destroy_actors = {"c_rightfoot", "c_rightleg"},
			parent_scale_nodes = {"j_rightleg"},
			parent_scale = 0,
			vfx = "fx/impact_blood_maim_chaos",
			ragdoll_destroy_actors = {"j_rightfoot", "j_rightleg"},
		},
	},
	explode = {
		part_combos = {
			{"left_arm", "right_arm", "left_lowerleg"},
			{"right_arm", "right_lowerleg"},
			{"right_arm", "left_arm", "right_lowerleg", "left_lowerleg"},
		},
		vfx = "fx/chr_chaos_dismembered",
		vfx_align_node = "root_point",
		push_force_multiplier = 3,
	},
}


UnitGibSettings.chaos_raider_baked = table.create_copy(UnitGibSettings.chaos_raider_baked, UnitGibSettings.chaos_raider)


UnitGibSettings.chaos_raider_tutorial = table.create_copy(UnitGibSettings.chaos_raider_tutorial, UnitGibSettings.chaos_raider)


UnitGibSettings.chaos_fanatic = {
	parts = {
		head = {
			gib_unit = "units/beings/enemies/chaos_fanatic/gibs/chaos_fanatic_gib_head",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_neck",
			gib_push_actor = "c_ragdoll",
			gib_push_force = 1,
			stump_unit = "units/beings/enemies/chaos_fanatic/gibs/chaos_fanatic_stump_head",
			stump_parent_align_node = "j_spine1",
			stump_link_nodes = {"j_spine1", "j_leftshoulder", "j_leftarm", "j_rightshoulder", "j_rightarm", "j_neck"},
			parent_link_nodes = {"j_spine1", "j_leftshoulder", "j_leftarm_scale", "j_rightshoulder", "j_rightarm_scale", "j_neck"},
			parent_destroy_actors = {"c_neck", "c_head",},
			parent_scale_nodes = {"j_neck_scale"},
			parent_scale = 0,
			parent_hide_group = "vg_gib_head",
			vfx = "fx/impact_blood_maim_chaos",
			ragdoll_destroy_actors = {"j_head", "j_neck",},
			stop_death_sound = true,
			disable_gibs = {"upperbody"},
		},
		left_arm = {
			gib_unit = "units/beings/enemies/chaos_fanatic/gibs/chaos_fanatic_gib_left_arm",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_leftarm",
			gib_push_actor = "c_ragdoll",
			gib_push_force = 1,
			stump_unit = "units/beings/enemies/chaos_fanatic/gibs/chaos_fanatic_stump_left_arm",
			stump_parent_align_node = "j_leftshoulder",
			stump_link_nodes = {"j_hips", "j_spine", "j_spine1", "j_neck", "j_leftshoulder", "j_leftarm"},
			parent_link_nodes = {"j_hips", "j_spine", "j_spine1", "j_neck", "j_leftshoulder", "j_leftarm"},
			parent_destroy_actors = {"c_lefthand", "c_leftforearm", "c_leftarm"},
			parent_scale_nodes = {"j_leftarm_scale"},
			parent_scale = 0,
			parent_hide_group = "vg_gib_arm_left",
			vfx = "fx/impact_blood_maim_chaos",
			ragdoll_destroy_actors = {"j_lefthand", "j_leftforearm", "j_leftarm"},
			disable_gibs = {"upperbody"},
		},
		left_lowerleg = {
			gib_unit = "units/beings/enemies/chaos_fanatic/gibs/chaos_fanatic_gib_left_lowerleg",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_leftleg",
			gib_push_actor = "c_ragdoll",
			gib_push_force = 0.75,
			stump_unit = "units/beings/enemies/chaos_fanatic/gibs/chaos_fanatic_stump_left_lowerleg",
			stump_parent_align_node = "j_leftupleg",
			stump_link_nodes = {"j_leftupleg"},
			parent_link_nodes = {"j_leftupleg"},
			parent_destroy_actors = {"c_leftfoot", "c_leftleg"},
			parent_scale_nodes = {"j_leftleg"},
			parent_scale = 0,
			vfx = "fx/impact_blood_maim_chaos",
			ragdoll_destroy_actors = {"j_leftfoot", "j_leftleg"},
		},
		right_arm = {
			gib_unit = "units/beings/enemies/chaos_fanatic/gibs/chaos_fanatic_gib_right_arm",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_rightarm",
			gib_push_actor = "c_ragdoll",
			gib_push_force = 1,
			stump_unit = "units/beings/enemies/chaos_fanatic/gibs/chaos_fanatic_stump_right_arm",
			stump_parent_align_node = "j_rightshoulder",
			stump_link_nodes = {"j_hips", "j_spine", "j_spine1", "j_neck", "j_rightshoulder", "j_rightarm"},
			parent_link_nodes = {"j_hips", "j_spine", "j_spine1", "j_neck", "j_rightshoulder", "j_rightarm"},
			parent_destroy_actors = {"c_righthand", "c_rightforearm", "c_rightarm"},
			parent_scale_nodes = {"j_rightarm_scale"},
			parent_scale = 0,
			parent_hide_group = "vg_gib_arm_right",
			vfx = "fx/impact_blood_maim_chaos",
			ragdoll_destroy_actors = {"j_righthand", "j_rightforearm", "j_rightarm"},
			disable_gibs = {"upperbody"},
		},
		right_lowerleg = {
			gib_unit = "units/beings/enemies/chaos_fanatic/gibs/chaos_fanatic_gib_right_lowerleg",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_rightleg",
			gib_push_actor = "c_ragdoll",
			gib_push_force = 0.75,
			stump_unit = "units/beings/enemies/chaos_fanatic/gibs/chaos_fanatic_stump_right_lowerleg",
			stump_parent_align_node = "j_rightupleg",
			stump_link_nodes = {"j_rightupleg"},
			parent_link_nodes = {"j_rightupleg"},
			parent_destroy_actors = {"c_rightfoot", "c_rightleg"},
			parent_scale_nodes = {"j_rightleg"},
			parent_scale = 0,
			vfx = "fx/impact_blood_maim_chaos",
			ragdoll_destroy_actors = {"j_rightfoot", "j_rightleg"},
		},
		upperbody = {
			gib_unit = "units/beings/enemies/chaos_fanatic/gibs/chaos_fanatic_gib_upperbody",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_spine",
			gib_helmet_link_node = "a_helmet",
			gib_push_actor = "j_spine1",
			gib_push_force = 2,
			stump_unit = "units/beings/enemies/chaos_fanatic/gibs/chaos_fanatic_stump_upperbody",
			stump_parent_align_node = "j_hips",
			stump_link_nodes = {"j_hips"},
			parent_link_nodes = {"j_hips"},
			parent_destroy_actors = {"c_leftshoulder", "c_leftarm", "c_leftforearm", "c_lefthand", "c_rightshoulder", "c_rightarm", "c_rightforearm", "c_righthand", "c_spine1", "c_neck", "c_head"},
			parent_scale_nodes = {"j_spine_scale"},
			parent_scale = 0,
			parent_hide_group = "vg_gib_torso",
			vfx = "fx/impact_blood_maim_chaos",
			ragdoll_destroy_actors = {"j_leftshoulder", "j_leftarm", "j_leftforearm", "j_lefthand", "j_rightshoulder", "j_rightarm", "j_rightforearm", "j_righthand", "j_spine1", "j_neck", "j_head"},
			disable_gibs = {"head", "left_arm", "right_arm"},
		},
	},
	explode = {
		part_combos = {
			{"head", "left_lowerleg", "right_lowerleg"},
			{"upperbody", "right_lowerleg"},
			{"left_arm", "right_arm", "left_lowerleg"},
			{"upperbody", "left_lowerleg"},
			{"head", "left_arm", "right_lowerleg" },
			{"head", "right_arm", "left_lowerleg", "tail"},
			{"upperbody"},
			{"right_arm", "left_arm", "right_lowerleg", "left_lowerleg" },
		},
		vfx = "fx/chr_chaos_dismembered",
		vfx_align_node = "root_point",
		push_force_multiplier = 3,
	},
}


UnitGibSettings.chaos_fanatic_baked = table.create_copy(UnitGibSettings.chaos_fanatic_baked, UnitGibSettings.chaos_fanatic)


UnitGibSettings.chaos_zombie = {
	parts = {
		gib_01 = {
			gib_unit = "units/beings/enemies/chaos_nurgle_corpses/gibs/chr_nurgle_corpse_gib_01",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_leftleg",
			gib_push_actor = "c_ragdoll",
			gib_push_force = 2,
		},
		gib_02 = {
			gib_unit = "units/beings/enemies/chaos_nurgle_corpses/gibs/chr_nurgle_corpse_gib_02",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_rightleg",
			gib_push_actor = "c_ragdoll",
			gib_push_force = 2,
		},
		gib_03 = {
			gib_unit = "units/beings/enemies/chaos_nurgle_corpses/gibs/chr_nurgle_corpse_gib_03",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_spine1",
			gib_push_actor = "c_ragdoll",
			gib_push_force = 2,
		},
		gib_04 = {
			gib_unit = "units/beings/enemies/chaos_nurgle_corpses/gibs/chr_nurgle_corpse_gib_04",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_spine1",
			gib_push_actor = "c_ragdoll",
			gib_push_force = 2,
		},
		gib_05 = {
			gib_unit = "units/beings/enemies/chaos_nurgle_corpses/gibs/chr_nurgle_corpse_gib_05",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_leftupleg",
			gib_push_actor = "c_ragdoll",
			gib_push_force = 2,
		},
		gib_06 = {
			gib_unit = "units/beings/enemies/chaos_nurgle_corpses/gibs/chr_nurgle_corpse_gib_06",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_rightupleg",
			gib_push_actor = "c_ragdoll",
			gib_push_force = 2,
		},
		gib_07 = {
			gib_unit = "units/beings/enemies/chaos_nurgle_corpses/gibs/chr_nurgle_corpse_gib_07",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_spine1",
			gib_push_actor = "c_ragdoll",
			gib_push_force = 2,
		},
		gib_08 = {
			gib_unit = "units/beings/enemies/chaos_nurgle_corpses/gibs/chr_nurgle_corpse_gib_08",
			gib_unit_template = "dynamic_gib_unit",
			gib_parent_align_node = "j_spine1",
			gib_push_actor = "c_ragdoll",
			gib_push_force = 2,
		},
	},
	explode = {
		part_combos = {
			{"gib_07", "gib_02", "gib_04"},
			{"gib_07", "gib_02", "gib_06"},
			{"gib_07", "gib_04", "gib_05"},
			{"gib_08", "gib_01", "gib_03"},
			{"gib_08", "gib_03", "gib_06"},
			{"gib_08", "gib_07", "gib_05"},
			{"gib_01", "gib_04", "gib_05", "gib_08"},
			{"gib_02", "gib_03", "gib_06", "gib_07"},
			{"gib_01", "gib_03", "gib_06"},
			{"gib_02", "gib_04", "gib_05"},
		},
		push_force_multiplier = 3,
	},
}

for _, dlc in pairs(DLCSettings) do
	local unit_gib_settings = dlc.unit_gib_settings
	if unit_gib_settings then
		table.merge_recursive(UnitGibSettings, unit_gib_settings)
	end
end
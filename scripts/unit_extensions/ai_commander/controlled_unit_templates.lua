ControlledUnitDisbandType = table.enum("kill", "remove", "none")

ControlledUnitTemplates = {}

ControlledUnitTemplates.necromancer_pet = {
    duration = 20,
    disband_type = ControlledUnitDisbandType.kill,
    pet_ui_type = "buff",
}

ControlledUnitTemplates.necromancer_pet_charges = {
    disband_type = ControlledUnitDisbandType.kill,
    pet_ui_type = "health",

    buff_on_command = {
        [CommandStates.Attacking] = {
            {
                name = "skeleton_command_attack_boost",
                remove_on_command = false,
            },
        },
        [CommandStates.StandingGround] = {
            {
                name = "skeleton_command_defend_boost",
                remove_on_command = true,
            },
        },
    },
}

ControlledUnitTemplates.necromancer_pet_ability = {
    duration = 20,
    disband_type = ControlledUnitDisbandType.kill,
    pet_ui_type = "buff",
}

ControlledUnitTemplates.necromancer_pet_army = {
    duration = 20,
    disband_type = ControlledUnitDisbandType.kill,
    pet_ui_type = "buff",

    client_version = "necromancer_pet_army_client",
}

ControlledUnitTemplates.necromancer_pet_army_client = table.clone(ControlledUnitTemplates.necromancer_pet_army)
ControlledUnitTemplates.necromancer_pet_army_client.disband_type = ControlledUnitDisbandType.none
ControlledUnitTemplates.necromancer_pet_army_client.pet_ui_type = "server_controlled"

for name, template in pairs(ControlledUnitTemplates) do
    template.name = name
end
require "scripts/settings/profiles/sp_profiles"
require "scripts/managers/game_mode/mechanisms/mechanism_overrides"

CareerUtils = {}

function CareerUtils.get_abilities(profile_index, career_index)
    local profile = SPProfiles[profile_index]
    local career_settings = profile.careers[career_index]
    local activated_ability = career_settings.activated_ability

    return MechanismOverrides.get(activated_ability)
end

function CareerUtils.get_abilities_by_career(career_settings)
    local activated_ability = career_settings.activated_ability
    return MechanismOverrides.get(activated_ability)
end

function CareerUtils.num_abilities(profile_index, career_index)
    local abilities = CareerUtils.get_abilities(profile_index, career_index)
    return #abilities
end

function CareerUtils.get_ability_data(profile_index, career_index, ability_index)
    local abilities = CareerUtils.get_abilities(profile_index, career_index)
    return abilities[ability_index]
end

function CareerUtils.get_ability_data_by_career(career_settings, ability_index)
    local abilities = CareerUtils.get_abilities_by_career(career_settings)
    return abilities[ability_index]
end

function CareerUtils.get_passive_ability_by_career(career_settings)
    local passive_ability = career_settings.passive_ability
    return MechanismOverrides.get(passive_ability)
end
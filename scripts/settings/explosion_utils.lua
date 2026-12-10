ExplosionUtils = ExplosionUtils or {}

function ExplosionUtils.get_template(template_name)
    if not template_name then
        
        return
    end

    return MechanismOverrides.get(ExplosionTemplates[template_name])
end
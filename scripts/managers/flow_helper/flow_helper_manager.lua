FlowHelperManager = class(FlowHelperManager)

function FlowHelperManager:init(world)
    self._line_of_sight_checks = {}

    self._physics_world = World.physics_world(world)
end

function FlowHelperManager:update(t)
    self:_update_line_of_sight_checks(t)
end


local INDEX_POSITION = 1
local INDEX_ACTOR = 4
function FlowHelperManager:_update_line_of_sight_checks(t)
    for owner_unit, check_units in pairs(self._line_of_sight_checks) do
        for check_unit, data in pairs(check_units) do
            local source_unit = data.source_unit
            local should_update = t > data.last_t + data.time_between_checks
            if should_update then
                data.last_t = t

                if not (Unit.alive(source_unit) and Unit.alive(check_unit)) then
                    self:unregister_line_of_sight_check(source_unit, check_unit)
                else
                    local from = Unit.world_position(source_unit, data.source_node)
                    local to = Unit.world_position(check_unit, data.target_node)
                    local direction = to - from
                    local length = Vector3.length(direction)
                    direction = Vector3.normalize(direction)

                    local hit_pos = to
                    local result = true 
                    local is_in_los = data.is_in_los

                    local status_extension = data.ignore_if_invisible and ScriptUnit.has_extension(check_unit, "status_system")
                    if status_extension and status_extension:is_invisible() then
                        result = false 
                    else
                        local hits = PhysicsWorld.immediate_raycast(self._physics_world, from, direction, length, "all", "collision_filter", data.collision_filter)
                        
                        if hits then
                            for i=1, #hits do
                                local hit = hits[i]
                                local hit_actor = hit[INDEX_ACTOR]
                                local hit_unit = Actor.unit(hit_actor)
                                if hit_unit ~= source_unit then
                                    result = hit_unit == check_unit
                                    hit_pos = hit[INDEX_POSITION]
                                    break
                                end
                            end
                        end
                    end

                    if is_in_los ~= result then
                        data.is_in_los = result
                        Unit.flow_event(owner_unit, result and data.flow_cb_enter or data.flow_cb_leave)
                    end









                end
            end
                









        end
    end
end

function FlowHelperManager:register_line_of_sight_check(owner_unit, source_unit, source_node, unit_to_check, ignore_if_invisible, flow_cb_enter, flow_cb_leave, collision_filter, debug_draw)
    local los_checks = self._line_of_sight_checks
    local source_checks = los_checks[owner_unit] or {}
    los_checks[owner_unit] = source_checks

    
    

    source_checks[unit_to_check] = {
        flow_cb_enter = flow_cb_enter,
        flow_cb_leave = flow_cb_leave,
        ignore_if_invisible = ignore_if_invisible,
        source_unit = source_unit,
        source_node = source_node,
        collision_filter = collision_filter,
        last_t = 0,
        time_between_checks = 0.3,
        is_in_los = false,
        target_node = Unit.has_node(unit_to_check, "j_spine") and Unit.node(unit_to_check, "j_spine") or 0,
        debug_draw = debug_draw and {
            from = Vector3Box(),
            to = Vector3Box(),
        },
    }
end


function FlowHelperManager:unregister_line_of_sight_check(owner_unit, unit_to_check)
    local los_checks = self._line_of_sight_checks
    local source_checks = los_checks[owner_unit]
    if source_checks then
        source_checks[unit_to_check] = nil

        if table.is_empty(source_checks) then
            los_checks[owner_unit] = nil
        end
    end
end
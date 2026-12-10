PuzzleExtensionBase = class(PuzzleExtensionBase)

function PuzzleExtensionBase:init(extension_init_context, unit, extension_init_data)
    self._unit = unit
    self._puzzle_group = Unit.get_data(unit, "puzzle_group")
    self._optional_order_id = tonumber(Unit.get_data(unit, "puzzle_order_id"))
    
    fassert(self._puzzle_group, "Unit '%s' is missing puzzle group", unit)
    fassert(self:puzzle_value(), "Unit '%s' does not expose 'puzzle_value' as an External Output or script_data", unit)
end

function PuzzleExtensionBase:puzzle_group_id()
    return self._puzzle_group
end

function PuzzleExtensionBase:puzzle_value()
    return tostring(Unit.get_data(self._unit, "puzzle_value"))
end

function PuzzleExtensionBase:order_id()
    return self._optional_order_id
end

function PuzzleExtensionBase:on_puzzle_completed(puzzle_id)
    Unit.set_flow_variable(self._unit, "completed_puzzle_name", puzzle_id)
    Unit.flow_event(self._unit, "on_puzzle_completed")
end

function PuzzleExtensionBase:destroy()
end
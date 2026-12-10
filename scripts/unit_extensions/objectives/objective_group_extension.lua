ObjectiveGroupExtension = class(ObjectiveGroupExtension, BaseObjectiveExtension)
ObjectiveGroupExtension.NAME = "ObjectiveGroupExtension"

function ObjectiveGroupExtension:init(extension_init_context, unit, extension_init_data)
	ObjectiveGroupExtension.super.init(self, extension_init_context, unit, extension_init_data)
	self._children = {}
end

function ObjectiveGroupExtension:_set_objective_data(objective_data)
	self._time_for_completion = objective_data.time_for_completion or 0
end

function ObjectiveGroupExtension:_activate()
end

function ObjectiveGroupExtension:register_child(child_extension)
	self._children[child_extension] = true
end

function ObjectiveGroupExtension:get_percentage_done()
	local percentage_done = 0
	local num_children = 0

	for child_extension in pairs(self._children) do
		percentage_done = percentage_done + child_extension:get_percentage_done()
		num_children = num_children + 1
	end

	if num_children == 0 then
		return 1
	end

	return percentage_done / num_children
end

function ObjectiveGroupExtension:get_total_sections()
	local total_sections = 0

	for child_extension in pairs(self._children) do
		total_sections = total_sections + child_extension:get_total_sections()
	end

	return total_sections
end

function ObjectiveGroupExtension:description()
	for child_extension in pairs(self._children) do
		local description = child_extension:description()
		if description then
			return description
		end
	end
end

function ObjectiveGroupExtension:objective_icon()
	for child_extension in pairs(self._children) do
		local objective_icon = child_extension:objective_icon()
		if objective_icon then
			return objective_icon
		end
	end
end

function ObjectiveGroupExtension:objective_type()
	for child_extension in pairs(self._children) do
		local objective_type = child_extension:objective_type()
		if objective_type then
			return objective_type
		end
	end
end

function ObjectiveGroupExtension:is_done()






	return self:get_percentage_done() >= 1
end

function ObjectiveGroupExtension:is_active()
	return self._activated
end

function ObjectiveGroupExtension:_client_update()
end

function ObjectiveGroupExtension:_server_update()
end

function ObjectiveGroupExtension:_deactivate()
end





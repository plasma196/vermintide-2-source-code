local scenegraph_definition = {
	root = {
		size = { 1920, 1080 },
		position = { 0, 0, UILayer.hover },
		is_root = true,
	},
	hover_root = {
		parent = "root",
		size = { 1, 1 },
		horizontal_alignment = "left",
		vertical_alignment = "bottom",
		position = { 0, 0, 1 },
	},
	default_hover_widget = {
		parent = "hover_root",
		size = { 1, 1 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
		position = { 10, 10, 1 },
	},
}

local widget_definitions = {
	default_hover_widget = {
		element = {
			passes = {
				{	pass_type = "rounded_background",
					style_id = "background",
					texture_id = "background",
				},
				{	pass_type = "text",
					style_id = "text",
					text_id = "text",
				},
			},
		},
		content = {
			text = "description",
		},
		style = {
			text = {
				word_wrap = true,
				dynamic_font = true,
				pixel_perfect = true,
				font_type = "hell_shark",
				font_size = 28,
				text_color = Colors.get_color_table_with_alpha("white", 255),
				offset = { 0, 0, 1 },
				horizontal_alignment = "center",
				vertical_alignment = "center",
			},
			background = {
				corner_radius = 2,
				color = Colors.get_color_table_with_alpha("black", 200),
			},
		},
		scenegraph_id = "default_hover_widget",
	},
}

HoverUI = class(HoverUI)

local TEXT_SIZE_MULTIPLIER = 1.1

function HoverUI:init(ingame_ui_context, input_service)
	self.ui_renderer = ingame_ui_context.ui_top_renderer
	self.ingame_ui = ingame_ui_context.ingame_ui
	self.input_service = input_service

	self.ui_animations = {}
	self:create_ui_elements()
end

function HoverUI:create_ui_elements()
	self.ui_scenegraph = UISceneGraph.init_scenegraph(scenegraph_definition)
	self.default_widget = UIWidget.init(widget_definitions.default_hover_widget)
	UIRenderer.clear_scenegraph_queue(self.ui_renderer)
end

function HoverUI:update_animations(dt)
	local ui_scenegraph = self.ui_scenegraph
	for name, ui_animation in pairs(self.ui_animations) do
		UIAnimation.update(ui_animation, dt)
		if UIAnimation.completed(ui_animation) then
			self.ui_animations[name] = nil
		end
	end
end

function HoverUI:update(dt)
	if not self.show_ui then return end
	local input_service = self.input_service or FAKE_INPUT_SERVICE
	local ui_scenegraph = self.ui_scenegraph

	self:update_widget_pivot_position(ui_scenegraph, input_service)
	self:draw(dt, ui_scenegraph, input_service)
end

function HoverUI:draw(dt, ui_scenegraph, input_service)
	local ui_renderer = self.ui_renderer
	UIRenderer.begin_pass(ui_renderer, ui_scenegraph, input_service, dt)
	local active_widget = self.active_tooltip_widget
	if active_widget then
		UIRenderer.draw_widget(ui_renderer, active_widget)
	end
	UIRenderer.end_pass(ui_renderer)
end

function HoverUI:update_objects()
	for index, data in ipairs(self._registered_hover_object) do
		local hover_content = data.hover_content
		if hover_content then
			if hover_content.disabled then
				return
			end

			if hover_content.is_hover then
				local tooltip_name = data.name
				local tooltip_type = data.type
				local content = data.content
				local style = data.style
				self:display_object(tooltip_name ,tooltip_type, content, style)
			end
		end
	end
end

function HoverUI:display_object(name ,type, content, style)
	if self.display_object_name == name then
		return
	end
	self.display_object_name = name
	self.active_tooltip_widget = self.default_widget
end

function HoverUI:stop_display_object()

end

function HoverUI:destroy(dt)

end

function HoverUI:register_widget(name, tooltip_type, hover_content, content, style)
	local hover_object_data = {
		name = name,
		type = tooltip_type,
		style = style,
		content = display_data,
		hover_content = hover_content,
	}
	local index = #self._registered_hover_object+1
	self._registered_hover_index_by_name[name] = index
	self._registered_hover_object[index] = hover_object_data
end

function HoverUI:unregister_widget(name)
	local index = self._registered_hover_index_by_name[name]
	if index then
		self._registered_hover_object[index] = nil
		self._registered_hover_index_by_name[name] = nil
	end
end

function HoverUI:get_text_size(localized_text, text_style)
	local font_size = text_style.font_size
	local font, scaled_font_size = UIFontByResolution(text_style)
	local text_width, text_height, min = UIRenderer.text_size(self.ui_renderer, localized_text, font[1], scaled_font_size)
	return text_width, text_height
end

function HoverUI:animate_default_widget()
	






 
end

function HoverUI:set_default_widget_text(text)
	local ui_scenegraph = self.ui_scenegraph
	local default_widget = self.default_widget
	local text_style = default_widget.style.text

	text = Localize(text)
	self.default_widget.content.text = text
end

function HoverUI:update_widget_pivot_position(ui_scenegraph, input_service)
	local active_widget = self.active_tooltip_widget
	if active_widget then
		local hover_position = ui_scenegraph.hover_root.position
		local cursor_position = UIRenderer.scaled_cursor_position_by_scenegraph(input_service, ui_scenegraph, "root")

		hover_position[1] = cursor_position.x
		hover_position[2] = cursor_position.y

		local text_style = active_widget.style.text

		local text = active_widget.content.text
		local text_width, text_height = self:get_text_size(text, text_style)

		local widget_scenegraph_definition = ui_scenegraph.default_hover_widget
		widget_scenegraph_definition.size[1] = text_width*TEXT_SIZE_MULTIPLIER
		widget_scenegraph_definition.size[2] = text_height*TEXT_SIZE_MULTIPLIER
	end
end
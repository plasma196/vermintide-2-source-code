
local RETICULE_SIZE = 48
local RETICULE_THICKNESS = 4
local scenegraph_definition = {
	root = {
		position = {0,0,900},
		size = {1920, 1080},
		is_root = true,
	},
	screen = {
		position = {0,0,900},
		size = {1920, 1080},
		scale = "fit",
	},
	top_left_reticule = {
		parent = "root",
		position = {-RETICULE_SIZE/2,RETICULE_SIZE/2,1},
		size = {RETICULE_SIZE, RETICULE_SIZE},
		vertical_alignment = "top",
		horizontal_alignment = "left",
	},
	bottom_right_reticule = {
		parent = "root",
		position = {RETICULE_SIZE/2,-RETICULE_SIZE/2,1},
		size = {RETICULE_SIZE, RETICULE_SIZE},
		vertical_alignment = "bottom",
		horizontal_alignment = "right",
	},
	reset_button = {
		parent = "root",
		position = {0, 0, 1},
		size = {220,62},
		vertical_alignment = "center",
		horizontal_alignment = "center",
	},
}

local widget_definitions = {
	top_left_reticule = {
		element = {
			passes = {
				{	pass_type = "hotspot",
				},
				{	pass_type = "rect",
					style_id = "horizontal",
				},
				{	pass_type = "rect",
					style_id = "vertical",
				},
			},
		},
		content = {},
		style = {
			horizontal = {
				color = {255, 0, 255, 0},
				size = {RETICULE_SIZE, RETICULE_THICKNESS},
				offset = {0, RETICULE_SIZE/2-RETICULE_THICKNESS/2}
			},
			vertical = {
				color = {255, 0, 255, 0},
				size = {RETICULE_THICKNESS, RETICULE_SIZE},
				offset = {RETICULE_SIZE/2-RETICULE_THICKNESS/2, 0}
			},
		},
		scenegraph_id = "top_left_reticule",
	},
	bottom_right_reticule = {
		element = {
			passes = {
				{	pass_type = "hotspot",
				},
				{	pass_type = "rect",
					style_id = "horizontal",
				},
				{	pass_type = "rect",
					style_id = "vertical",
				},
			},
		},
		content = {},
		style = {
			horizontal = {
				color = {255, 255, 0, 0},
				size = {RETICULE_SIZE, RETICULE_THICKNESS},
				offset = {0, RETICULE_SIZE/2-RETICULE_THICKNESS/2}
			},
			vertical = {
				color = {255, 255, 0, 0},
				size = {RETICULE_THICKNESS, RETICULE_SIZE},
				offset = {RETICULE_SIZE/2-RETICULE_THICKNESS/2, 0}
			},
		},
		scenegraph_id = "bottom_right_reticule",
	},
	background = {
		element = {
			passes = {
				{	pass_type = "rect",
				},
			},
		},
		content = {},
		style = {
			color = {255,0,0,0},
		},
		scenegraph_id = "screen",
	},
}

local button_navigation = {
	"reset",
}

local button_definitions = {
	{
		element = UIElements.Button3States,
		content = {
			texture_id = "small_button_normal",
			texture_hover_id = "small_button_hover",
			texture_click_id = "small_button_selected",
			text_field = Localize("menu_settings_reset_to_default"),
			button_hotspot = {},
		},
		style = {
			text = {
				text_color = Colors.get_color_table_with_alpha("cheeseburger", 255),
				font_type = "hell_shark",
				font_size = 24,
				horizontal_alignment = "center",
				vertical_alignment = "center",
				offset = { 0, 0, 2 },
			},
		},
		scenegraph_id = "reset_button",
	},
}


UICalibrationView = class(UICalibrationView)

function UICalibrationView:init()
	self.ui_scenegraph = UISceneGraph.init_scenegraph(scenegraph_definition)

	self.background = UIWidget.init(widget_definitions.background)

	self.top_left_reticule = UIWidget.init(widget_definitions.top_left_reticule)
	self.bottom_right_reticule = UIWidget.init(widget_definitions.bottom_right_reticule)

	local buttons = {}
	for i=1, #button_definitions do
		buttons[i] = UIWidget.init(button_definitions[i])
	end
	self.buttons = buttons
end

function UICalibrationView:destroy()

end

function UICalibrationView:update(ui_renderer, input_service, dt)
	local ui_scenegraph = self.ui_scenegraph

	local top_left_reticule = self.top_left_reticule
	local bottom_right_reticule = self.bottom_right_reticule

	UIRenderer.begin_pass(ui_renderer, ui_scenegraph, input_service, dt)
	
	UIRenderer.draw_widget(ui_renderer, self.background)

	UIRenderer.draw_widget(ui_renderer, top_left_reticule)
	UIRenderer.draw_widget(ui_renderer, bottom_right_reticule)

	for i, button in ipairs(self.buttons) do
		button.content.button_hotspot.disable_button = self.cursor_start_pos ~= nil
		UIRenderer.draw_widget(ui_renderer, button)
	end

	UIRenderer.end_pass(ui_renderer)

	local top_left_reticule_content = top_left_reticule.content
	if top_left_reticule_content.on_pressed then
		local cursor = input_service:get("cursor")
		self.cursor_start_pos = {cursor.x, cursor.y}
		self.start_root = table.clone(UISettings.root_scale)
		self.modifying_retucile = "top_left"
	end

	local bottom_right_reticule_content = bottom_right_reticule.content
	if bottom_right_reticule_content.on_pressed then
		local cursor = input_service:get("cursor")
		self.cursor_start_pos = {cursor.x, cursor.y}
		self.start_root = table.clone(UISettings.root_scale)
		self.modifying_retucile = "bottom_right"
	end

	if self.cursor_start_pos and not input_service:get("left_hold") then
		self:evaluate_new_root_scale(UISettings.root_scale)
		self:save_new_root_scale(UISettings.root_scale)
		self.cursor_start_pos = nil
		self.start_root = nil
		self.modifying_retucile = nil
	end

	if self.cursor_start_pos then
		local cursor_start = self.cursor_start_pos
		local cursor = input_service:get("cursor")

		local start_x = cursor_start[1]
		local cursor_x = cursor[1]

		local w, h = RESOLUTION_LOOKUP["res_w"], RESOLUTION_LOOKUP["res_h"]

		local diff_x = cursor_x - start_x
		local norm_x = (diff_x/1920)*2

		local start_y = cursor_start[2]
		local cursor_y = cursor[2]

		local diff_y = cursor_y - start_y
		local norm_y = (diff_y/h)*2

		if self.modifying_retucile == "bottom_right" then
			norm_x = -1*norm_x
			norm_y = -1*norm_y
		end

		local new_scale_x = self.start_root[1]-norm_x
		local new_scale_y = self.start_root[2]+norm_y

		

		UISettings.root_scale[1] = self.start_root[1]-norm_x
		UISettings.root_scale[2] = self.start_root[2]+norm_y
	end

	for i, button in ipairs(self.buttons) do
		if button.content.button_hotspot.on_release then
			if button_navigation[i] == "reset" then
				self:reset_root_scale()
			end
		end
	end
end

function UICalibrationView:reset_root_scale()
	UISettings.root_scale[1] = 1.000
	UISettings.root_scale[2] = 1.000
	self:save_new_root_scale(UISettings.root_scale)
end

function UICalibrationView:evaluate_new_root_scale(root_scale)
	local w, h = Application.resolution()

	local scale_x = root_scale[1]
	if scale_x > 1.0000 then
		local new_root_screen_x = 1920*scale_x
		if new_root_screen_x > w then
			local diff = (new_root_screen_x-w)/w
			scale_x = scale_x-diff
		end
	elseif scale_x < 0.2 then
		scale_x = 0.2
	end

	local scale_y = root_scale[2]
	if scale_y > 1.00000 then
		scale_y = 1.00000 
	elseif scale_y < 0.2 then
		scale_y = 0.2
	end

	root_scale[1] = scale_x
	root_scale[2] = scale_y
end

function UICalibrationView:save_new_root_scale(root_scale)
	Application.set_user_setting("root_scale_x", root_scale[1])
	Application.set_user_setting("root_scale_y", root_scale[2])
	Application.save_user_settings()
end

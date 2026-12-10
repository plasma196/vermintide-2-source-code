local SIZE_X, SIZE_Y = 1920, 1080
local ICON_SIZE = {64,64}
local BACKGROUND_SIZE = {819,60}

local scenegraph_definition = {
	root = {
		position = { 0, 0, UILayer.hud },
		size = { SIZE_X, SIZE_Y },
		is_root = true,
	},
	background_parent = {
		parent = "root",
		position = { -200, -100, 1 },
		size = { 383, 86 },
		horizontal_alignment = "right",
		vertical_alignment = "center",
	},
	background = {
		parent = "background_parent",
		position = { 0, 0, 0 },
		size = { 383, 86 },
		horizontal_alignment = "left",
		vertical_alignment = "bottom",
	},
	pivot = {
		parent = "background",
		position = { 0, 0, 1 },
		size = { 0, 0 },
		horizontal_alignment = "center",
		vertical_alignment = "center",
	},
}

local color = table.clone(Colors.color_definitions.white)
color[1] = 0

local function create_loot_widget( texture, amount )
	local spacing = {20,20}
	local texture_settings = UIAtlasHelper.get_atlas_settings_by_texture_name(texture)
	local texture_size = texture_settings.size
	local texture_total_width = texture_size[1]*amount
	local total_spacing = spacing[1]*(amount-1)

	local size = { texture_total_width + total_spacing , texture_size[2] + spacing[2] }
	local frame_settings = UIFrameSettings.item_hover_01
	local frame_corner_size = frame_settings.texture_sizes.corner

	local icon_textures = {}
	local glow_icon_textures = {}
	local background_icon_textures = {}
	local icon_texture_sizes = {}
	local icon_texture_colors = {}
	for i = 1, amount do
		icon_textures[i] = texture
		glow_icon_textures[i] = texture .. "_glow"
		background_icon_textures[i] = texture .. "_bg"
		icon_texture_sizes[i] = texture_size
		icon_texture_colors[i] = { 0, 255, 255, 255 }
	end

	return {
		element = { 
			passes = {
				
				
				
				
				{	pass_type = "texture",
					texture_id = "background",
					style_id = "background",
				},
				{	pass_type = "multi_texture",
					texture_id = "icon_textures",
					style_id = "icon_textures",
				},
				{	pass_type = "multi_texture",
					texture_id = "background_icon_textures",
					style_id = "background_icon_textures",
				},
				{	pass_type = "multi_texture",
					texture_id = "glow_icon_textures",
					style_id = "glow_icon_textures",
				},
			},
		},
		content = {
			amount = amount,
			draw_count = 0,
			frame = frame_settings.texture,
			icon_textures = icon_textures,
			glow_icon_textures = glow_icon_textures,
			background_icon_textures = background_icon_textures,
			background = "loot_objective_bg",
		},
		style = {
			frame = {
				texture_size = frame_settings.texture_size,
				texture_sizes = frame_settings.texture_sizes,
				color = {150,255,255,255},
				default_color = {150,255,255,255},
				size = { size[1] + frame_corner_size[1]*2, size[2] + frame_corner_size[2]*2 },
				offset = {-frame_corner_size[1],-frame_corner_size[2],2},
			},
			background = {
				
				color = {255, 255, 255, 255},
				default_color = {255, 255, 255, 255},
				offset = { 0, 0, 0 },
			},
			icon_textures = {
				
				axis = 1,
				spacing = {spacing[1],0},
				direction = 1,
				texture_sizes = icon_texture_sizes,
				texture_colors = icon_texture_colors,
				color = {0,255,255,255},
				default_color = {0,255,255,255},
				offset = {-size[1]/2,-texture_size[2]/2,2},
				draw_count = amount,
				scenegraph_id = "pivot",
			},
			background_icon_textures = {
				
				axis = 1,
				spacing = {spacing[1],0},
				direction = 1,
				texture_sizes = icon_texture_sizes,
				color = {255,255,255,255},
				default_color = {255,255,255,255},
				offset = {-size[1]/2,-texture_size[2]/2,1},
				draw_count = amount,
				scenegraph_id = "pivot",
			},
			glow_icon_textures = {
				
				axis = 1,
				spacing = {spacing[1],0},
				direction = 1,
				texture_sizes = icon_texture_sizes,
				color = {255,255,255,255},
				default_color = {255,255,255,255},
				offset = {-size[1]/2,-texture_size[2]/2,3},
				draw_count = amount,
				scenegraph_id = "pivot",
			},
		},
		scenegraph_id = "background",
		offset = { 0, 0, 0 },
	}
end


local widget_definitions = {
}

return {
	scenegraph_definition = scenegraph_definition,
	widget_definitions = widget_definitions,
	create_loot_widget = create_loot_widget,
}
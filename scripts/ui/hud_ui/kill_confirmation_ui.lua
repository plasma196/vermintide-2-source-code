




local definitions = local_require("scripts/ui/hud_ui/kill_confirmation_ui_definitions")

local badge_widget_definition = definitions.badge_widget_definition
local scenegraph_definition = definitions.scenegraph_definition
local animation_definitions = definitions.animation_definitions


KillConfirmationUI = class(KillConfirmationUI)


function KillConfirmationUI:init(parent, ingame_ui_context)
	self._parent = parent
	self._ui_renderer = ingame_ui_context.ui_renderer
	self._input_manager = ingame_ui_context.input_manager
	self._player_manager = ingame_ui_context.player_manager
	self._local_unique_id = ingame_ui_context.player:unique_id()
	self._world = ingame_ui_context.world_manager:world("level_world")
	self._wwise_world = ingame_ui_context.world_manager:wwise_world(self._world)
	self._render_settings = { snap_pixel_positions = true, alpha_multiplier = 1 }
	self._ingame_ui_context = ingame_ui_context

	self._ui_scenegraph = UISceneGraph.init_scenegraph(scenegraph_definition)
	self._ui_animator = UIAnimator:new(self._ui_scenegraph, animation_definitions)

	self._has_active_kill_confirm = false
	self._animations = {}
	self._badges_queue = {}

	self:_create_ui_elements()

	Managers.state.event:register(self, "add_player_kill_confirmation", "event_add_player_kill_confirmation")
	Managers.state.event:register(self, "add_player_knock_confirmation", "event_add_player_knock_confirmation")
end



function KillConfirmationUI:destroy()
	GarbageLeakDetector.register_object(self, "kill_confiramtion")

	local event_manager = Managers.state.event
	event_manager:unregister("add_player_kill_confirmation", self)
	event_manager:unregister("add_player_knock_confirmation", self)
	self.ui_animator = nil
end



function KillConfirmationUI:_create_ui_elements()
	UIRenderer.clear_scenegraph_queue(self._ui_renderer)
	self._ui_scenegraph = UISceneGraph.init_scenegraph(scenegraph_definition)
	self._kill_confirm_widget = UIWidget.init(badge_widget_definition)
end


function KillConfirmationUI:update(dt, t)
	local animations = self._animations
	local ui_animator = self._ui_animator

	ui_animator:update(dt)
	for event_id, animation_data in pairs(animations) do
		local animation_id = animation_data.id
		if ui_animator:is_animation_completed(animation_id) then
			ui_animator:stop_animation(animation_id)
			self:_remove_active_badge(event_id)
			self:_add_badge_from_queue()
		end
	end

	self:_draw(dt)
end


function KillConfirmationUI:_draw(dt)
	if not self._has_active_kill_confirm then return end

	local ui_renderer = self._ui_renderer
	local ui_scenegraph = self._ui_scenegraph
	local input_service = self._input_manager:get_service("ingame_menu")
	local render_settings = self._render_settings

	UIRenderer.begin_pass(ui_renderer, ui_scenegraph, input_service, dt, nil, render_settings)
		UIRenderer.draw_widget(ui_renderer, self._kill_confirm_widget)
	UIRenderer.end_pass(ui_renderer)
end


function KillConfirmationUI:_get_badge(badge_id)
	local badge_name = NetworkLookup.badges[badge_id]
	local badge = BadgeDefinitions[badge_name] 
	fassert(badge, "Unknown badge_id '%s'", badge_id)

	return badge
end


function KillConfirmationUI:event_add_player_kill_confirmation(side, victim_player)
	local badge_id = side == "dark_pact" and NetworkLookup.badges["kill_hero"] or NetworkLookup.badges["kill_pactsworn"]
	local badge = self:_get_badge(badge_id)
	badge.victim_player = victim_player
	self:add_badge(
		self._local_unique_id .. "_" .. badge_id, 
		badge
	)
end


function KillConfirmationUI:event_add_player_knock_confirmation(attacker_player, victim_player)
	if not Managers.state.side:is_enemy_by_player(attacker_player, victim_player) then
		return
	end

	local badge_id = NetworkLookup.badges["knock_down_hero"]
	local badge = self:_get_badge(badge_id)
	badge.victim_player = victim_player
	self:add_badge(
		self._local_unique_id .. "_" .. badge_id, 
		badge
	)
end

function KillConfirmationUI:_add_to_queue(hash, badge)
	

	local badges_queue = self._badges_queue
	for _, badge_in_queue in ipairs(badges_queue) do
		if badge_in_queue.hash == hash then
			badge_in_queue.amount = badge_in_queue.amount + 1
			return
		end
	end

	badges_queue[#badges_queue+1] = {
		hash = hash,
		badge = badge,
		amount = 1
	}
end

function KillConfirmationUI:add_badge(hash, badge, add_to_queue, num_badges)
	add_to_queue = add_to_queue == nil and true or add_to_queue
	num_badges = num_badges == nil and 1 or num_badges
	
	if add_to_queue and self._has_active_kill_confirm then
		self:_add_to_queue(hash, badge)
		return
	end
	self._has_active_kill_confirm = true

	local widget = self._kill_confirm_widget
	local content = widget.content

	local gui = self._ui_renderer.gui 
	Material.set_texture(
		Gui.material(gui, "versus_badge_icon"),
		"diffuse_map",
		"gui/1080p/single_textures/carousel/badge_icons/"..badge.texture_id.."_icon"
	)
	Material.set_texture(
		Gui.material(gui, "versus_badge_glow"),
		"diffuse_map",
		"gui/1080p/single_textures/carousel/badge_icons/"..badge.texture_id.."_glow"
	)
	local badge_color = badge.bg_color
	local victim_text_color = badge.victim_text_color
	widget.style.frame_glow.color = badge_color
	widget.style.icon_glow.color  = badge_color
	widget.content.badge = badge
	local victim_name = badge.victim_player:name()

	content.text_name = string.format(Localize(badge.text), victim_text_color[2], victim_text_color[3], victim_text_color[4], victim_text_color[1], victim_name)

	
	self:_start_animation("on_enter", 1, widget)
end

function KillConfirmationUI:_start_animation(animation_name, event_id, widget)
	local params = {
		wwise_world = self._wwise_world,
		render_settings = self._render_settings,
		ui_scenegraph = self._ui_scenegraph,
	}

	local animation_id = self._ui_animator:start_animation(animation_name, widget, scenegraph_definition, params)
	self._animations[event_id] = {
		id = animation_id,
		name = animation_name
	}
end

function KillConfirmationUI:_remove_active_badge(event_id)
	self._animations[event_id] = nil
	self._has_active_kill_confirm = false
end

function KillConfirmationUI:_add_badge_from_queue()
	if self._has_active_kill_confirm then return end

	local badge_in_queue = table.remove(self._badges_queue, 1)
	if not badge_in_queue then return end

	local badge = badge_in_queue.badge
	local hash = badge_in_queue.hash

	self:add_badge(hash, badge, false, badge_in_queue.amount)
end

function KillConfirmationUI:_play_sound(event)
	return WwiseWorld.trigger_event(self._wwise_world, event)
end
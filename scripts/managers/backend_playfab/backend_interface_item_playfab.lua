BackendInterfaceItemPlayfab = class( BackendInterfaceItemPlayfab )

local PlayFabClientApi = require("PlayFab.PlayFabClientApi")

function BackendInterfaceItemPlayfab:init( backend_mirror )		
	self._loadouts = {}
	self._items = {}
	self._game_mode_specific_items = {}
	self._backend_mirror = backend_mirror

	self._career_loadouts = {} 
	self._default_loadouts = {}
	self._default_loadout_overrides = {}
	self._selected_career_custom_loadouts = {}
	self._bot_loadouts = {}

	self._dirty_weapon_pose_skins = {} 

	self._last_id = 0
	self._delete_deeds_request = {}
	self._is_deleting_deeds = false
	self:_refresh()
end

local loadout_slots = {
	"slot_ranged",
	"slot_melee",
	"slot_skin",
	"slot_hat",
	"slot_necklace",
	"slot_ring",
	"slot_trinket_1",
	"slot_frame",
	"slot_pose", 
}

function BackendInterfaceItemPlayfab:_refresh()
	if not DEDICATED_SERVER then
		self:_refresh_career_loadouts() 
		self:_refresh_default_loadouts()
		self:_setup_default_overrides()
	end

	self:_refresh_items()
	self:_refresh_loadouts()
	
	if not DEDICATED_SERVER then
		self:refresh_bot_loadouts()
	end
	
	self._dirty = false
	self:_unmark_favorites()

	
end

function BackendInterfaceItemPlayfab:_refresh_items()
	local backend_mirror = self._backend_mirror
	local items = backend_mirror:get_all_inventory_items()
	local unlocked_weapon_skins = backend_mirror:get_unlocked_weapon_skins()
	local unlocked_cosmetics = backend_mirror:get_unlocked_cosmetics()

	
	for _, item in pairs(items) do
		if not item.bypass_skin_ownership_check and item.skin and not unlocked_weapon_skins[item.skin] then
			item.skin = nil
		end
	end

	if self._active_game_mode_specific_items then
		self._items = table.clone(items)

		for key, item in pairs(self._active_game_mode_specific_items) do
			self._items[key] = item
		end
	else
		self._items = items
	end

	local fake_items = backend_mirror:get_all_fake_inventory_items()
	self._fake_items = fake_items
	
	local new_backend_ids = ItemHelper.get_new_backend_ids()
	if new_backend_ids then
		for backend_id, _ in pairs( new_backend_ids ) do
			if not items[backend_id] then
				ItemHelper.unmark_backend_id_as_new(backend_id, true)
			end
		end
		Managers.save:auto_save( SaveFileName, SaveData, nil )
	end
end

function BackendInterfaceItemPlayfab:_unmark_favorites()
	local favorite_backend_ids = ItemHelper.get_favorite_backend_ids()
	if favorite_backend_ids then
		local items = self._items

		for backend_id, _ in pairs( favorite_backend_ids ) do
			if not items[backend_id] and not self:get_backend_id_from_cosmetic_item(backend_id) then
				ItemHelper.unmark_backend_id_as_favorite(backend_id)
			end
		end
	end
end

function BackendInterfaceItemPlayfab:_refresh_loadouts()
	local loadouts = self._loadouts
	local backend_mirror = self._backend_mirror
	
	for career_name, settings in pairs( CareerSettings ) do
		if settings.playfab_name then
			for i = 1, #loadout_slots do
				local slot_name = loadout_slots[ i ]
				local item_id = backend_mirror:get_character_data( career_name, slot_name )
			
				loadouts[ career_name ] = loadouts[ career_name ] or {}
				loadouts[ career_name ][ slot_name ] = item_id
			end
		end
	end
end

local EMPTY_TABLE = {}
function BackendInterfaceItemPlayfab:refresh_bot_loadouts()
	self._bot_loadouts = table.clone(self._loadouts)
	local loadouts = self._bot_loadouts
	local backend_mirror = self._backend_mirror
	local loadout_selection = PlayerData.loadout_selection or EMPTY_TABLE
	local bot_equipment = loadout_selection["bot_equipment"] or EMPTY_TABLE
	local mechanism_name = Managers.mechanism:current_mechanism_name()
	local bot_loadout_allowed = InventorySettings.bot_loadout_allowed_mechanisms[mechanism_name]
	
	for career_name, settings in pairs( CareerSettings ) do
		if settings.playfab_name then
			local bot_loadout_index = bot_loadout_allowed and bot_equipment[career_name]
			if bot_loadout_index then
				if not backend_mirror:has_loadout(career_name, bot_loadout_index) then
					bot_equipment[career_name] = nil
					bot_loadout_index = nil
				end
				for i = 1, #loadout_slots do
					local slot_name = loadout_slots[ i ]
					local item_id = backend_mirror:get_character_data( career_name, slot_name, bot_loadout_index )
				
					loadouts[ career_name ] = loadouts[ career_name ] or {}
					loadouts[ career_name ][ slot_name ] = item_id
				end
			end
		end
	end

	print("[BackendInterfaceItemPlayfab] Refreshing bot loadout")
end

function BackendInterfaceItemPlayfab:_refresh_career_loadouts()
	local all_career_loadouts = self._career_loadouts
	local backend_mirror = self._backend_mirror

	table.clear(all_career_loadouts)
	
	for career_name, settings in pairs( CareerSettings ) do
		if settings.playfab_name then
			all_career_loadouts[career_name] = all_career_loadouts[career_name] or {}
			local current_career_loadouts = all_career_loadouts[career_name]
			local selected_loadout, career_loadouts = backend_mirror:get_career_loadouts(career_name)
			self._selected_career_custom_loadouts[career_name] = selected_loadout
			if career_loadouts then
				for i=1, #career_loadouts do
					current_career_loadouts[i] = current_career_loadouts[i] or {}
					local current_career_loadout = current_career_loadouts[i]
					local career_loadout = career_loadouts[i]
					for j = 1, #loadout_slots do
						local slot_name = loadout_slots[ j ]
						local item_id = career_loadout[slot_name]
						
						current_career_loadout[ slot_name ] = item_id
					end
				end
			end
		end
	end
end

function BackendInterfaceItemPlayfab:_refresh_default_loadouts()
	local all_career_default_loadouts = self._default_loadouts
	local backend_mirror = self._backend_mirror

	table.clear(all_career_default_loadouts)
	
	for career_name, settings in pairs( CareerSettings ) do
		if settings.playfab_name then
			all_career_default_loadouts[career_name] = all_career_default_loadouts[career_name] or {}
			local current_career_loadouts = all_career_default_loadouts[career_name]
			local career_loadouts = backend_mirror:get_default_loadouts(career_name)
			if career_loadouts then
				for i=1, #career_loadouts do
					current_career_loadouts[i] = current_career_loadouts[i] or {}
					local current_career_loadout = current_career_loadouts[i]
					local career_loadout = career_loadouts[i]
					for j = 1, #loadout_slots do
						local slot_name = loadout_slots[ j ]
						local item_id = career_loadout[slot_name]
						
						current_career_loadout[ slot_name ] = item_id
					end
				end
			end
		end
	end
end

function BackendInterfaceItemPlayfab:_setup_default_overrides()
	local mechanism_name = Managers.mechanism:current_mechanism_name()
	local loadout_selection = PlayerData.loadout_selection and PlayerData.loadout_selection[mechanism_name] or {}

	table.clear(self._default_loadout_overrides)

	if not loadout_selection then
		return
	end

	local game_mode_key = Managers.state.game_mode and Managers.state.game_mode:game_mode_key()
	if not game_mode_key or not InventorySettings.default_loadout_allowed_game_modes[game_mode_key] then
		return
	end

	for career_name, settings in pairs( CareerSettings ) do
		local loadout_index = loadout_selection[career_name] or 1
		if loadout_index then
			local loadout_settings = InventorySettings.loadouts[loadout_index]
			if loadout_settings.loadout_type == "default" then
				self:set_default_override(career_name, loadout_index)
			end
		end
	end
end

function BackendInterfaceItemPlayfab:set_loadout_index(career_name, loadout_index)
	self._backend_mirror:set_loadout_index(career_name, loadout_index)

	Managers.telemetry_events:loadout_equipped()
end

function BackendInterfaceItemPlayfab:add_loadout(career_name)
	self._backend_mirror:add_loadout(career_name)

	local career_loadouts = self:get_career_loadouts(career_name)
	Managers.telemetry_events:loadout_created(#career_loadouts, InventorySettings.MAX_NUM_CUSTOM_LOADOUTS)
end

function BackendInterfaceItemPlayfab:delete_loadout(career_name, loadout_index)
	self._backend_mirror:delete_loadout(career_name, loadout_index)

	local career_loadouts = self:get_career_loadouts(career_name)
	Managers.telemetry_events:loadout_deleted(#career_loadouts, InventorySettings.MAX_NUM_CUSTOM_LOADOUTS)
end

function BackendInterfaceItemPlayfab:set_default_override(career_name, loadout_index)
	local default_career_default_loadouts = self._default_loadouts[career_name]
	self._default_loadout_overrides[career_name] = default_career_default_loadouts and default_career_default_loadouts[loadout_index]
end

function BackendInterfaceItemPlayfab:get_default_override(career_name)
	return self._default_loadout_overrides[career_name]
end

function BackendInterfaceItemPlayfab:ready()
	if self._items then
		return true
	end

	return false
end

function BackendInterfaceItemPlayfab:type()
	return "backend"
end

function BackendInterfaceItemPlayfab:update()
end

function BackendInterfaceItemPlayfab:refresh_entities()
end

function BackendInterfaceItemPlayfab:check_for_errors()
end

function BackendInterfaceItemPlayfab:num_current_item_server_requests()
	return 0
end

function BackendInterfaceItemPlayfab:set_properties_serialized( backend_id, properties )
end

function BackendInterfaceItemPlayfab:get_traits(backend_id)
	local item = self:get_item_from_id( backend_id )
	
	if item then
		local traits = item.traits
		
		return traits
	end
	
	return nil
end

function BackendInterfaceItemPlayfab:set_runes(backend_id, runes)
end

function BackendInterfaceItemPlayfab:get_runes(backend_id)
end

function BackendInterfaceItemPlayfab:socket_rune(backend_id, rune_to_insert, rune_index)
end

function BackendInterfaceItemPlayfab:get_skin( backend_id )
	local item = self:get_item_from_id( backend_id )

	return item.skin
end

function BackendInterfaceItemPlayfab:get_item_masterlist_data( backend_id )
	local item = self:get_item_from_id( backend_id )
	
	if item then
		return item.data
	end
end

function BackendInterfaceItemPlayfab:get_item_amount( backend_id )
	local item = self:get_item_from_id( backend_id )
	
	return item.RemainingUses or 1
end

function BackendInterfaceItemPlayfab:get_item_power_level( backend_id )
	local item = self:get_item_from_id( backend_id )
	local power_level = item.power_level
		
	return power_level
end

function BackendInterfaceItemPlayfab:get_item_rarity( backend_id )
	local item = self:get_item_from_id( backend_id )
	local rarity = item.rarity
		
	return rarity
end

function BackendInterfaceItemPlayfab:get_key( backend_id )	
	local item = self:get_item_from_id( backend_id )
	
	return item.key
end

function BackendInterfaceItemPlayfab:get_item_from_id(backend_id)
	local items = self:get_all_backend_items()
	local item = items[ backend_id ]
	
	return item
end

function BackendInterfaceItemPlayfab:get_backend_id_from_cosmetic_item(item_name)
	local unlocked_cosmetics = self._backend_mirror:get_unlocked_cosmetics()
	return unlocked_cosmetics[item_name]
end

function BackendInterfaceItemPlayfab:get_item_from_key(item_key)
	local items = self:get_all_backend_items()
	for _, item in pairs(items) do
		if item.key == item_key then
			return item
		end
	end
end

function BackendInterfaceItemPlayfab:get_weapon_skin_from_skin_key(skin_key)
	local items = self:get_all_fake_backend_items()
	for id, item in pairs(items) do
		if item.skin == skin_key then
			return id, item
		end
	end
end

function BackendInterfaceItemPlayfab:free_inventory_slots()
	local items = self:get_all_backend_items()
	local item_count = 0
	local is_fake_item = ItemHelper.is_fake_item
	for _, item in pairs(items) do
		if not is_fake_item(item.data.item_type) then
			item_count = item_count + 1
		end
	end
	return UISettings.max_inventory_items - item_count
end

function BackendInterfaceItemPlayfab:get_all_backend_items()
	if self._dirty then
		self:_refresh()
	end

	return self._items
end

function BackendInterfaceItemPlayfab:get_all_fake_backend_items()
	if self._dirty then
		self:_refresh()
	end

	return self._fake_items
end

function BackendInterfaceItemPlayfab:get_loadout()
	if self._dirty then
		self:_refresh()
	end

	local loadouts = table.clone(self._loadouts)
	for career_name, career_loadout in pairs( self._default_loadout_overrides) do 
		loadouts[career_name] = career_loadout
	end

	return loadouts
end

function BackendInterfaceItemPlayfab:get_bot_loadout()
	if self._dirty then
		self:_refresh()
	end

	return self._bot_loadouts
end

function BackendInterfaceItemPlayfab:get_career_loadouts(career_name)
	if self._dirty then
		self:_refresh()
	end

	return self._career_loadouts[career_name]
end

function BackendInterfaceItemPlayfab:get_selected_career_loadout(career_name)
	if self._dirty then
		self:_refresh()
	end

	return self._selected_career_custom_loadouts[career_name]
end

function BackendInterfaceItemPlayfab:get_default_loadouts(career_name)
	if self._dirty then
		self:_refresh()
	end

	return self._default_loadouts[career_name]
end

function BackendInterfaceItemPlayfab:get_loadout_by_career_name(career_name, is_bot)
	if self._dirty then
		self:_refresh()
	end

	local game_mode_key = Managers.state.game_mode and Managers.state.game_mode:game_mode_key()
	local bot_loadout_allowed = InventorySettings.bot_loadout_allowed_game_modes[game_mode_key]
	local default_loadouts_allowed = InventorySettings.default_loadout_allowed_game_modes[game_mode_key]
	
	local bot_loadouts = bot_loadout_allowed and self:get_bot_loadout()
	local bot_loadout = bot_loadout_allowed and bot_loadouts[career_name]

	local default_loadouts = default_loadouts_allowed and self:get_default_loadouts(career_name)
	local default_loadout = default_loadouts_allowed and default_loadouts and default_loadouts[1]

	local base_loadouts = self:get_loadout()
	local base_loadout = base_loadouts[career_name]
	local loadout = (bot_loadout_allowed and is_bot and bot_loadout) or (is_bot and default_loadouts_allowed and default_loadout) or base_loadout

	return loadout
end

function BackendInterfaceItemPlayfab:get_loadout_item_id( career_name, slot_name, is_bot )
	local game_mode_key = Managers.state.game_mode and Managers.state.game_mode:game_mode_key()
	local bot_loadout_allowed = InventorySettings.bot_loadout_allowed_game_modes[game_mode_key]
	local default_loadouts_allowed = InventorySettings.default_loadout_allowed_game_modes[game_mode_key]
	
	local bot_loadouts = bot_loadout_allowed and self:get_bot_loadout()
	local bot_loadout = bot_loadout_allowed and bot_loadouts[career_name]

	local default_loadouts = default_loadouts_allowed and self:get_default_loadouts(career_name)
	local default_loadout = default_loadouts_allowed and default_loadouts and default_loadouts[1]

	local base_loadouts = self:get_loadout()
	local base_loadout = base_loadouts[career_name]
	local loadout = (bot_loadout_allowed and is_bot and not table.is_empty(bot_loadout) and bot_loadout) or (is_bot and default_loadouts_allowed and default_loadout) or base_loadout

	local item_id = loadout and loadout[slot_name]
	if CosmeticUtils.is_cosmetic_slot(slot_name) and item_id then
		local cosmetics = self._backend_mirror:get_unlocked_cosmetics()
		return cosmetics[item_id]
	
	elseif slot_name == "slot_pose" and item_id then
		local item = ItemMasterList[item_id]
		local parent = item.parent
		local unlocked_weapon_poses = self:get_unlocked_weapon_poses()
		return unlocked_weapon_poses[parent] and unlocked_weapon_poses[parent][item_id]
		
	end

	return loadout and loadout[slot_name]
end


function BackendInterfaceItemPlayfab:get_unlocked_weapon_poses()
	local mirror = self._backend_mirror
	return mirror:get_unlocked_weapon_poses()
end

function BackendInterfaceItemPlayfab:get_dirty_weapon_pose_data()
	return { equipped_weapon_pose_skin = self._dirty_weapon_pose_skins }
end

function BackendInterfaceItemPlayfab:clear_dirty_weapon_pose_data()
	table.clear(self._dirty_weapon_pose_skins)
end

function BackendInterfaceItemPlayfab:get_equipped_weapon_pose_skins()
	local mirror = self._backend_mirror
	return mirror:get_equipped_weapon_pose_skins()
end

function BackendInterfaceItemPlayfab:get_equipped_weapon_pose_skin(parent_item_name)
	local mirror = self._backend_mirror
	return mirror:get_equipped_weapon_pose_skin(parent_item_name)
end

function BackendInterfaceItemPlayfab:get_weapon_pose_from_pose_key(pose_key)
	local items = self:get_all_fake_backend_items()
	for id, item in pairs(items) do
		if item.item_type == "weapon_pose" then
			return id, item
		end
	end
end

function BackendInterfaceItemPlayfab:get_backend_id_from_unlocked_weapon_poses(item_id)
	local base_item = ItemMasterList[item_id]
	local parent_name = base_item.parent
	local unlocked_weapon_poses = self:get_unlocked_weapon_poses()
	local parent_unlocked_poses = unlocked_weapon_poses[parent_name]
	return parent_unlocked_poses and parent_unlocked_poses[item_id]
end

function BackendInterfaceItemPlayfab:set_weapon_pose_skin(parent_item_name, weapon_skin_backend_id, result_callback)
	if weapon_skin_backend_id then
		local equipped_weapon_pose_skins = self._backend_mirror:get_equipped_weapon_pose_skins()
		local current_weapon_pose_skin = equipped_weapon_pose_skins[parent_item_name]
		local current_weapon_pose_skin_backend_id = self:get_weapon_skin_from_skin_key(current_weapon_pose_skin)
		if current_weapon_pose_skin_backend_id ~= weapon_skin_backend_id then
			local weapon_skin_item = self:get_item_from_id(weapon_skin_backend_id)
			local skin_key = weapon_skin_item.skin
			self._dirty_weapon_pose_skins[parent_item_name] = skin_key
			self._backend_mirror:set_weapon_pose_skin(parent_item_name, skin_key)
		end
	end
end


function BackendInterfaceItemPlayfab:get_cosmetic_loadout(career_name, is_bot)
	local game_mode_key = Managers.state.game_mode and Managers.state.game_mode:game_mode_key()
	local bot_loadout_allowed = InventorySettings.bot_loadout_allowed_game_modes[game_mode_key]
	local default_loadouts_allowed = InventorySettings.default_loadout_allowed_game_modes[game_mode_key]
	
	local bot_loadouts = bot_loadout_allowed and self:get_bot_loadout()
	local bot_loadout = bot_loadout_allowed and bot_loadouts[career_name]

	local default_loadouts = default_loadouts_allowed and self:get_default_loadouts(career_name)
	local default_loadout = default_loadouts_allowed and default_loadouts and default_loadouts[1]

	local base_loadouts = self:get_loadout()
	local base_loadout = base_loadouts[career_name]
	local career_loadout = (bot_loadout_allowed and is_bot and bot_loadout) or (is_bot and default_loadouts_allowed and default_loadout) or base_loadout

	return career_loadout["slot_hat"], career_loadout["slot_skin"], career_loadout["slot_frame"]
end

function BackendInterfaceItemPlayfab:get_item_name(item_id)
	local items = self:get_all_backend_items()
	return items[item_id].key
end

local empty_params = {}

function BackendInterfaceItemPlayfab:get_filtered_items(filter, params)
	local all_items = self:get_all_backend_items()
	local backend_common = Managers.backend:get_interface("common")
	local items = backend_common:filter_items(all_items, filter, params or empty_params)

	return items
end

function BackendInterfaceItemPlayfab:set_loadout_item( item_id, career_name, slot_name, optional_loadout_index )
	local all_items = self:get_all_backend_items()
	local item
	if item_id then
		item = all_items[item_id]
		fassert( item, "Trying to equip item that doesn't exist %d", item_id or "nil" )
	end

	
	
	if not item then
		print("[BackendInterfaceItemPlayfab] Attempted to equip weapon that doesn't exist:", item_id, career_name, slot_name)
		return false
	end
	if item.rarity == "magic" then
		print("[BackendInterfaceItemPlayfab] Attempted to equip magic weapon in adventure:", item_id, career_name, slot_name)
		return false
	end

	if CosmeticUtils.is_cosmetic_slot(slot_name) then
		item_id = item.override_id or item.ItemId
	end

	
	if slot_name == "slot_pose" then
		item_id = item.override_id or item.ItemId
	end
	
	
	self._backend_mirror:set_character_data( career_name, slot_name, item_id, nil, optional_loadout_index )
	
	self._dirty = true
	return true
end

function BackendInterfaceItemPlayfab:add_steam_items( item_list )
	self._backend_mirror:add_steam_items( item_list )
	self:_refresh_items()
end

local unseen_item_reward_types = {
	item = true,
	loot_chest = true,
	keep_decoration_painting = true,
	weapon_skin = true,
	weapon_pose = true,
}
function BackendInterfaceItemPlayfab:get_unseen_item_rewards()
	local unseen_rewards_json = self._backend_mirror:get_user_data("unseen_rewards")

	if not unseen_rewards_json 

	then 
		return nil
	end

	local unseen_rewards = cjson.decode( unseen_rewards_json )
	local unseen_items = nil
	local index = 1

	while( index <= #unseen_rewards ) do
		local reward = unseen_rewards[index]
		local reward_type = reward.reward_type

		if unseen_item_reward_types[reward_type] or CosmeticUtils.is_cosmetic_item(reward_type) then
			if not unseen_items then
				unseen_items = {}
			end

			unseen_items[ #unseen_items + 1 ] = reward
			table.remove( unseen_rewards, index )
		else
			index = index + 1
		end
	end

	if unseen_items then 






			self._backend_mirror:set_user_data( "unseen_rewards", cjson.encode(unseen_rewards) )

	end

	return unseen_items
end
	
function BackendInterfaceItemPlayfab:remove_item(backend_id, ignore_equipped)
end

function BackendInterfaceItemPlayfab:award_item(item_key)
end


























































function BackendInterfaceItemPlayfab:data_server_script(script_name, ...)
end

function BackendInterfaceItemPlayfab:upgrades_failed_game(level_start, level_end)
end

function BackendInterfaceItemPlayfab:poll_upgrades_failed_game()
end

function BackendInterfaceItemPlayfab:generate_item_server_loot(dice, difficulty, start_level, end_level, hero_name, dlc_name)
end

function BackendInterfaceItemPlayfab:check_for_loot()
end


function BackendInterfaceItemPlayfab:equipped_by( backend_id )
	local loadouts = self:get_loadout()
	local equipped_careers = {}
	
	for career_name, items_by_slot in pairs( loadouts ) do
		for slot_name, item_id in pairs( items_by_slot ) do
			if backend_id == item_id then
				table.insert(equipped_careers, career_name)
			end
		end
	end

	return equipped_careers
end

local EQUIPPED_BY_LOADOUT = {}
function BackendInterfaceItemPlayfab:equipped_by_loadout( backend_id )
	local career_loadouts = self._career_loadouts
	table.clear(EQUIPPED_BY_LOADOUT)
	
	for career_name, loadouts in pairs( career_loadouts ) do
		for index, loadout in ipairs( loadouts ) do
			for slot_name, item_id in pairs( loadout ) do
				if backend_id == item_id then
					EQUIPPED_BY_LOADOUT[career_name] = EQUIPPED_BY_LOADOUT[career_name] or {}
					EQUIPPED_BY_LOADOUT[career_name][#EQUIPPED_BY_LOADOUT[career_name]+1] = index
				end
			end
		end

		if EQUIPPED_BY_LOADOUT[career_name] then
			EQUIPPED_BY_LOADOUT[career_name].num_loadouts = #loadouts
		end
	end

	return EQUIPPED_BY_LOADOUT
end

function BackendInterfaceItemPlayfab:is_equipped_by_any_loadout( backend_id )
	local career_loadouts = self._career_loadouts
	local equipped_loadouts = {}

	for career_name, loadouts in pairs( career_loadouts ) do
		for index, loadout in ipairs( loadouts ) do
			for slot_name, item_id in pairs( loadout) do
				if backend_id == item_id then
					table.insert(equipped_loadouts, career_name .. "_" .. index)
				end
			end
		end
	end

	return equipped_loadouts
end

function BackendInterfaceItemPlayfab:is_equipped(backend_id, profile_name)
end

function BackendInterfaceItemPlayfab:set_data_server_queue(queue)
end

function BackendInterfaceItemPlayfab:make_dirty()
	self._dirty = true
end

function BackendInterfaceItemPlayfab:has_item(item_key)
	local items = self:get_all_backend_items()
	
	for backend_id, item in pairs( items ) do
		if item_key == item.key then
			return true
		end
	end
	
	return false
end

function BackendInterfaceItemPlayfab:has_weapon_illusion(item_key)
	local items = self:get_all_fake_backend_items()
	
	for backend_id, item in pairs( items ) do
		if item_key == item.skin then
			return true
		end
	end
	
	return false
end


function BackendInterfaceItemPlayfab:has_bundle_contents(bundle_contains)
	
 	if not bundle_contains then
		return false, false, nil
	end

	local all_owned = true  
	local any_owned = false 
	local required_dlcs = {}
	for i=1,#bundle_contains do
		local steam_itemdefid = bundle_contains[i]
		local item_key = SteamitemdefidToMasterList[ steam_itemdefid ]
		local item_data = ItemMasterList[item_key]
		local required_dlc = item_data.required_dlc
		if required_dlc then
			local owns_required_dlc = Managers.unlock:is_dlc_unlocked(required_dlc)
			
			if not owns_required_dlc then
				if not table.find(required_dlcs, required_dlc) then
					required_dlcs[#required_dlcs+1] = required_dlc
				end
			end
		end

		if self:has_item(item_key) or self:has_weapon_illusion(item_key) then
			any_owned = true
		else
			all_owned = false
		end
	end







	return all_owned, any_owned, required_dlcs
end

function BackendInterfaceItemPlayfab:get_item_template( item_data, backend_id )
	local template_name = item_data.temporary_template or item_data.template
	local item_template = WeaponUtils.get_weapon_template(template_name)
	
	if item_template then
		return item_template
	end

	item_template = Attachments[template_name]
	
	if item_template then
		return item_template
	end

	item_template = Cosmetics[template_name]
	
	if item_template then
		return item_template
	end

	fassert(false, "no item_template for item: " .. item_data.key .. ", template name = " .. template_name )
end

function BackendInterfaceItemPlayfab:sum_best_power_levels()
	local debug_value = script_data.sum_of_best_power_levels_override
	if debug_value then
		return debug_value
	else
		return self._backend_mirror.sum_best_power_levels
	end
end

function BackendInterfaceItemPlayfab:configure_game_mode_specific_items(game_mode, items)
	self._game_mode_specific_items[game_mode] = items
end

function BackendInterfaceItemPlayfab:set_game_mode_specific_items(game_mode)
	self._active_game_mode_specific_items = self._game_mode_specific_items[game_mode]
	self:make_dirty()
end

function BackendInterfaceItemPlayfab:refresh_game_mode_specific_items()
	self:make_dirty()
end


local DEEDS_CHUNK_LIMIT = 300
function BackendInterfaceItemPlayfab:delete_marked_deeds( deeds_list, start_index, end_index )
	self._is_deleting_deeds = true
	start_index = start_index or 1
	end_index = end_index or DEEDS_CHUNK_LIMIT
    local id = self:_new_id()
	local temp_deeds
	local num_elements = #deeds_list

	if start_index > 1 then
		temp_deeds = table.slice(deeds_list, start_index, num_elements)
	else 
		temp_deeds = deeds_list
	end
    
    local reduced_deeds_list = table.map(temp_deeds, function(entry)
        return {
            ItemInstanceId = entry.ItemInstanceId,
        }
    end)

	if num_elements > end_index then
		for i = DEEDS_CHUNK_LIMIT + 1, num_elements do
            reduced_deeds_list[i] = nil
		end
    end

	local delete_marked_deeds_request = {
		FunctionName = "deleteMarkedDeeds",
		FunctionParameter = {
			marked_deeds_list = reduced_deeds_list,
		}
	}
	
	local data = {
		marked_deeds_list = reduced_deeds_list,
        id = id,
    }
	local success_callback = callback( self, "delete_marked_deeds_request_cb", data, end_index, start_index, deeds_list )
	local request_queue = self._backend_mirror:request_queue()
	request_queue:enqueue( delete_marked_deeds_request, success_callback, true )

end

function BackendInterfaceItemPlayfab:delete_marked_deeds_request_cb(data, end_index, start_index, deeds_list, result)
	local function_result = result.FunctionResult
	local item_revokes = function_result.item_revokes
	local backend_mirror = self._backend_mirror
	if not function_result then
		Managers.backend:playfab_api_error( result )
		return
	elseif function_result.error_message == "no_items_received" then
		Managers.backend:playfab_error( BACKEND_PLAYFAB_ERRORS.ERR_REMOVE_DEEDS_NO_ITEMS_RECEIVED )
		return
	end
	if item_revokes then
		for i = 1, #item_revokes do
			local revoke = item_revokes[i]
			local item_instance_id = revoke.ItemInstanceId
			backend_mirror:remove_item(item_instance_id)
		end
	end
	local num_elements = #deeds_list
	if num_elements > end_index then 
		local next_start_index = start_index + DEEDS_CHUNK_LIMIT
		local next_end_index = end_index + DEEDS_CHUNK_LIMIT
		self:delete_marked_deeds( deeds_list, next_start_index, next_end_index)
	else 
		self._is_deleting_deeds = false
		Managers.backend:dirtify_interfaces()
	end
end

function BackendInterfaceItemPlayfab:is_deleting_deeds()
	return self._is_deleting_deeds
end


function BackendInterfaceItemPlayfab:_new_id()
	self._last_id = self._last_id + 1

	return self._last_id
end


function BackendInterfaceItemPlayfab:can_delete_deeds(current_deeds, marked_deeds)
	
	if #current_deeds == #marked_deeds then
		return true, current_deeds, marked_deeds
	end

	local remaining_deeds = {}
	local deletable_deeds = {}
	remaining_deeds = current_deeds
	for _, deed in ipairs(marked_deeds) do
		local idx = table.index_of(remaining_deeds, deed)
		if idx ~= -1 then
			table.insert(deletable_deeds, deed)
			table.swap_delete(remaining_deeds, idx)
		end
	end

	if table.is_empty(deletable_deeds) then
		return false, remaining_deeds, nil
	end
	
	return true, remaining_deeds, deletable_deeds
end























































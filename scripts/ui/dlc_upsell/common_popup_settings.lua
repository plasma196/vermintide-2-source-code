

CommonPopupSettings = CommonPopupSettings or {}



















CommonPopupSettings.scorpion = {
    definitions_path = "scripts/ui/dlc_upsell/upsell_popup_definitions",
    class_name = "UpsellPopup",
    background_texture = "wom_upsell_popup_bg",
    title_text = "menu_weave_area_no_wom_title",
    body_text = "menu_weave_area_no_wom_body",
    button_text = "menu_weave_area_no_wom_button",
    ok_button_text = "menu_close",
    input_desc = {
        actions = {
            {
                priority = 1,
                input_action = "confirm",
                description_text = "menu_weave_area_no_wom_button",
            },
        }
    },
    popup_type = "upsell",
}

CommonPopupSettings.lake = {
    definitions_path = "scripts/ui/dlc_upsell/upsell_popup_definitions",
    class_name = "UpsellPopup",
    background_texture = "lake_upsell_popup_bg",
    title_text = "upsell_popup_new_career_title",
    body_text = "upsell_popup_lake_body",
    button_text = "menu_weave_area_no_lake_button",
    ok_button_text = "menu_close",
    input_desc = {
        actions = {
            {
                priority = 1,
                input_action = "confirm",
                description_text = "menu_weave_area_no_lake_button",
            },
        }
    },
    popup_type = "upsell",
}

CommonPopupSettings.cog = {
    definitions_path = "scripts/ui/dlc_upsell/upsell_popup_definitions",
    class_name = "UpsellPopup",
    background_texture = "cog_upsell_popup_bg",
    title_text = "upsell_popup_new_career_title",
    body_text = "upsell_popup_cog_body",
    button_text = "upsell_popup_cog_button",
    ok_button_text = "menu_close",
    input_desc = {
        actions = {
            {
                priority = 1,
                input_action = "confirm",
                description_text = "upsell_popup_cog_button",
            },
        }
    },
    popup_type = "upsell",
}

CommonPopupSettings.woods = {
    definitions_path = "scripts/ui/dlc_upsell/upsell_popup_definitions",
    class_name = "UpsellPopup",
    background_texture = "woods_upsell_popup_bg",
    title_text = "upsell_popup_new_career_title",
    body_text = "upsell_popup_woods_body",
    button_text = "upsell_popup_woods_button",
    ok_button_text = "menu_close",
    input_desc = {
        actions = {
            {
                priority = 1,
                input_action = "confirm",
                description_text = "upsell_popup_woods_button",
            },
        }
    },
    popup_type = "upsell",
}

CommonPopupSettings.bless = {
    definitions_path = "scripts/ui/dlc_upsell/upsell_popup_definitions",
    class_name = "UpsellPopup",
    background_texture = "priest_upsell_popup_bg",
    title_text = "upsell_popup_new_career_title",
    body_text = "upsell_popup_bless_body",
    button_text = "upsell_popup_bless_button",
    ok_button_text = "menu_close",
    input_desc = {
        actions = {
            {
                priority = 1,
                input_action = "confirm",
                description_text = "upsell_popup_bless_button",
            },
        }
    },
    popup_type = "upsell",
}

CommonPopupSettings.shovel = {
    definitions_path = "scripts/ui/dlc_upsell/upsell_popup_definitions",
    class_name = "UpsellPopup",
    background_texture = "shovel_upsell_popup_bg",
    title_text = "upsell_popup_new_career_title",
    body_text = "upsell_popup_shovel_body",
    button_text = "upsell_popup_shovel_button",
    ok_button_text = "menu_close",
    input_desc = {
        actions = {
            {
                priority = 1,
                input_action = "confirm",
                description_text = "upsell_popup_shovel_button",
            },
        }
    },
    popup_type = "upsell",
}













































CommonPopupSettings.anniversary = {
    definitions_path = "scripts/ui/active_event/active_event_popup_definitions",
    class_name = "ActiveEventPopup",
    background_texture = "event_upsell_anniversary",
    background_color = {255,200,200,200}, 
    body_text = "popup_anniversary_active_event_flavour_text",
    event_name = "Anniversary", 
    logo_data = {
        logo_texture = "anniversary_logo",
        size = {390, 45},
        offset = {-(390*0.5), -170, 1},
    },
    button_text = "menu_close",
    action_buttons = {
        {
            button_text = "popup_button_open_store_event_tab",
            on_pressed = function()
                Managers.ui:handle_transition("hero_view_force", {
                    use_fade = true,
                    menu_state_name = "store",
                    menu_sub_state_name = { "cosmetics", "event" },
                })
            end
        },
        {
            button_text = "popup_button_open_weekly_challenges",
            on_pressed = function()
                Managers.ui:handle_transition("hero_view_force", {
                    use_fade = true,
                    menu_state_name = "achievements",
                    menu_sub_state_name = {{layout_name="quest"}, {tab_index=3}},
                })
            end
        },
        {
            button_text = "popup_button_open_mission_selection_event_tab",
            on_pressed = function()
                Managers.ui:handle_transition("start_game_view_force", {
                    use_fade = true,
                    menu_state_name = "play",
                    menu_sub_state_name = "event",
                })
            end
        },
    },
    input_desc = {
        actions = {
            {
                priority = 1,
                input_action = "back",
                description_text = "menu_close"
            }
        }
    },
    popup_type = "active_event",
}



CommonPopupSettings.geheimnisnacht = {
    definitions_path = "scripts/ui/active_event/active_event_popup_definitions",
    class_name = "ActiveEventPopup",
    background_texture = "event_upsell_geheimnisnacht",
    body_text = "popup_geheimnisnacht_active_event_flavour_text",
    event_name = "Geheimnisnacht", 
    logo_data = {
        logo_texture = "geheimnisnacht_logo",
        size = {390, 101},
        offset = {-(390*0.5), -220, 1},
    },
    button_text = "menu_close",
    action_buttons = {
        {
            button_text = "popup_button_open_store_event_tab",
            on_pressed = function()
                Managers.ui:handle_transition("hero_view_force", {
                    use_fade = true,
                    menu_state_name = "store",
                    menu_sub_state_name = { "cosmetics", "event" },
                })
            end
        },
        {
            button_text = "popup_button_open_weekly_challenges",
            on_pressed = function()
                Managers.ui:handle_transition("hero_view_force", {
                    use_fade = true,
                    menu_state_name = "achievements",
                    menu_sub_state_name = {{layout_name="quest"}, {tab_index=3}},
                })
            end
        },
        {
            button_text = "popup_button_open_mission_selection_event_tab",
            on_pressed = function()
                local GeheimnisnachtUtils = require "scripts/settings/dlcs/geheimnisnacht_2025/geheimnisnacht_utils"
                local levels = GeheimnisnachtUtils.maps_by_live_event(true)
                if PlayerData then
                    PlayerData.mission_selection = PlayerData.mission_selection or {}
                    PlayerData.mission_selection["custom"] = PlayerData.mission_selection["custom"] or {}
                    PlayerData.mission_selection["custom"].level_id = table.random(levels)
                end

                Managers.ui:handle_transition("start_game_view_force", {
                    use_fade = true,
                    menu_state_name = "play",
                    menu_sub_state_name = "custom_game",
                })
            end
        },
    },
    input_desc = {
        actions = {
            {
                priority = 1,
                input_action = "back",
                description_text = "menu_close"
            }
        }
    },
    popup_type = "active_event",
}



CommonPopupSettings.gotwf = {
    definitions_path = "scripts/ui/active_event/active_event_popup_definitions",
    class_name = "ActiveEventPopup",
    background_texture = "event_upsell_gotwf",
    
    body_text = "popup_gotwf_active_event_flavour_text",
    event_name = "Gifts of the Wolf Father", 
    logo_data = {
        logo_texture = "gotwf_logo",
        size = {443, 81},
        offset = {-(443*0.5), -210, 1},
    },
    button_text = "menu_close",
    action_buttons = {
        {
            button_text = "popup_button_open_calendar",
            on_pressed = function()
                Managers.ui:handle_transition("hero_view_force", {
                    use_fade = true,
                    menu_state_name = "store",
                    menu_sub_state_name = { store_path = {"featured"}, layout_name = "gotwf_overview" },
                })
            end
        },
        {
            button_text = "popup_button_open_store_event_tab",
            on_pressed = function()
                Managers.ui:handle_transition("hero_view_force", {
                    use_fade = true,
                    menu_state_name = "store",
                    menu_sub_state_name = { "cosmetics", "event" },
                })
            end
        },
    },
    input_desc = {
        actions = {
            {
                priority = 1,
                input_action = "back",
                description_text = "menu_close"
            }
        }
    },
    popup_type = "active_event",
}



CommonPopupSettings.default_event = {
    definitions_path = "scripts/ui/active_event/active_event_popup_definitions",
    class_name = "ActiveEventPopup",
    background_texture = "event_upsell_default",
    body_text = "popup_weekly_event_flavour_text",
    button_text = "menu_close",
    action_buttons = {
        {
            button_text = "popup_button_open_mission_selection_event_tab",
            on_pressed = function()
                Managers.ui:handle_transition("start_game_view_force", {
                    use_fade = true,
                    menu_state_name = "play",
                    menu_sub_state_name = "event",
                })
            end
        },
        {
            button_text = "popup_button_open_weekly_challenges",
            on_pressed = function()
                Managers.ui:handle_transition("hero_view_force", {
                    use_fade = true,
                    menu_state_name = "achievements",
                    menu_sub_state_name = {{layout_name="quest"}, {tab_index=2}},
                })
            end
        }
    },
    input_desc = {
        actions = {
            {
                priority = 1,
                input_action = "back",
                description_text = "menu_close"
            }
        }
    },
    popup_type = "active_event",
}

CommonPopupSettings.skulls = {
    definitions_path = "scripts/ui/active_event/active_event_popup_definitions",
    class_name = "ActiveEventPopup",
    background_texture = "event_upsell_skulls",
    
    body_text = "popup_skulls_active_event_flavour_text",
    event_name = "Skulls", 
    logo_data = {
        logo_texture = "skulls_logo",
        size = {390, 122},
        offset = {-(390*0.5), -237, 1},
    },
    button_text = "menu_close",
    action_buttons = {
        {
            button_text = "popup_button_open_store_event_tab",
            on_pressed = function()
                Managers.ui:handle_transition("hero_view_force", {
                    use_fade = true,
                    menu_state_name = "store",
                    menu_sub_state_name = { "cosmetics", "event" },
                })
            end
        },
        {
            button_text = "popup_button_open_weekly_challenges",
            on_pressed = function()
                Managers.ui:handle_transition("hero_view_force", {
                    use_fade = true,
                    menu_state_name = "achievements",
                    menu_sub_state_name = {{layout_name="quest"}, {tab_index=3}},
                })
            end
        },
        {
            button_text = "lb_game_type_quick_play",
            on_pressed = function()
                Managers.ui:handle_transition("start_game_view_force", {
                    use_fade = true,
                    menu_state_name = "play",
                    menu_sub_state_name = "adventure",
                })
            end
        },
    },
    input_desc = {
        actions = {
            {
                priority = 1,
                input_action = "back",
                description_text = "menu_close"
            }
        }
    },
    popup_type = "active_event",
}

CommonPopupSettings.dwarf_fest = {
    definitions_path = "scripts/ui/active_event/active_event_popup_definitions",
    class_name = "ActiveEventPopup",
    background_texture = "event_upsell_dwarf_fest",
    background_color = {255,200,200,200}, 
    
    
    body_text = "popup_dwarffest_active_event_flavour_text",
    event_name = "Feast of Grimnir", 
    logo_data = {
        logo_texture = "dwarf_fest_logo",
        size = {500*0.6, 209*0.6},
        offset = {-(500*0.5*0.6), -250, 1},
    },
    button_text = "menu_close",
    action_buttons = {
        {
            button_text = "popup_button_open_mission_selection_event_tab",
            on_pressed = function()
                Managers.ui:handle_transition("start_game_view_force", {
                    use_fade = true,
                    menu_state_name = "play",
                    menu_sub_state_name = "event",
                })
            end
        },
        {
            button_text = "popup_button_open_weekly_challenges",
            on_pressed = function()
                Managers.ui:handle_transition("hero_view_force", {
                    use_fade = true,
                    menu_state_name = "achievements",
                    menu_sub_state_name = {{layout_name="quest"}, {tab_index=3}},
                })
            end
        },
        {
            button_text = "popup_button_open_store_event_tab",
            on_pressed = function()
                Managers.ui:handle_transition("hero_view_force", {
                    use_fade = true,
                    menu_state_name = "store",
                    menu_sub_state_name = { "cosmetics", "event" },
                })
            end
        }
    },
    input_desc = {
        actions = {
            {
                priority = 1,
                input_action = "back",
                description_text = "menu_close"
            }
        }
    },
    popup_type = "active_event",
}


require "scripts/settings/handbook_settings"
for popup_id, popup_settings in pairs(HandbookSettings.popups) do
    CommonPopupSettings[popup_id] = {
        definitions_path = "scripts/ui/dlc_upsell/handbook_popup_definitions",
        class_name = "HandbookPopup",
        pages = popup_settings.pages,
        popup_type = "handbook",
    }
end
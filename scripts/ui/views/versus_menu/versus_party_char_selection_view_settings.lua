local view_settings = {
    picking_states_strings_lookup = {
        waiting = "Waiting",
        picking = "Picking",
        done = "Done",
    },
    picking_colors = {
        local_player = {255,252,221,0},
        other_player = {255,0,212,212}
    },
    side_colors = {
        hero_team =     {255,0,204,255},
        opponent_team = {255,250,24,24}
    },
    generic_input_actions = {
        default = {
            actions = {
                {
                    priority = 1,
                    input_action = "d_horizontal",
                    ignore_keybinding = true,
                    description_text = "input_description_navigate",
                },
                {
                    priority = 2,
                    input_action = "confirm",
                    description_text = "input_description_select_character",
                },
                {
                    priority = 3,
                    input_action = "cycle_next",
                    description_text = "input_description_next_hero",
                },
                {
                    priority = 4,
                    input_action = "cycle_previous",
                    description_text = "input_description_previous_hero",
                }
            }
        }
    },


    parading = {
        camera_animation = {
            duration = 2,
        }
    }
}

return view_settings
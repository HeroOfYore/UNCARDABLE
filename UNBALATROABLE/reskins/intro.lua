
UNCARDABLE.simple_event_add = function (func, delay, queue, config)
    config = config or {}
    G.E_MANAGER:add_event(Event{
        trigger = config.trigger or 'after',
        delay = delay or 0.1,
        func = func,
        blocking = config.blocking,
        blockable = config.blockable,
    }, queue, config.front)
end --might need to move this somewhere else. but for now, here we are


local gu = Game.main_menu
function Game:main_menu(dt)
    local r = gu(self, dt)
    if not G.PROFILES[G.SETTINGS.profile].uncardable_setup_complete then
        UNCARDABLE.start_config_selection()
    end
    return r
end

UNCARDABLE.wrap_in_col = function(table_ui)
    local x = {}
    for _,v in ipairs(table_ui) do
        x[#x+1] = { n = G.UIT.C, nodes = {v}}
    end
    return x
end

UNCARDABLE.start_config_selection = function()
    UNCARDABLE.simple_event_add(
        function()
            if not G.PROFILES[G.SETTINGS.profile].uncardable_setup_complete then
                G.SETTINGS.paused = true
                G.FUNCS.overlay_menu({
                    definition = UNCARDABLE.UIBox_extras_intro("intro"),
                    config = {
                        align = "cm",
                        offset = {x = -2, y = 10},
                        major = G.ROOM_ATTACH,
                        bond = 'Weak',
                        no_esc = true
                    }
                })
            end
            return true
        end
    )
end

UNCARDABLE.intro_config_selection = {
    none = nil,
    some = nil,
    all = nil
}

G.FUNCS.uncardable_select_intro_config_check = function(val, e)
    if e.config.ref_table.ref_value == "none" then
        UNCARDABLE.intro_config_selection.none = true
        UNCARDABLE.intro_config_selection.some = false
        UNCARDABLE.intro_config_selection.all = false
    end
    if e.config.ref_table.ref_value == "some" then
        UNCARDABLE.intro_config_selection.none = false
        UNCARDABLE.intro_config_selection.some = true
        UNCARDABLE.intro_config_selection.all = false
    end
    if e.config.ref_table.ref_value == "all" then
        UNCARDABLE.intro_config_selection.none = false
        UNCARDABLE.intro_config_selection.some = false
        UNCARDABLE.intro_config_selection.all = true
    end
end

G.FUNCS.uncardable_extras_select_button_enabled = function(e)
    if not UNCARDABLE.intro_config_selection.none and not UNCARDABLE.intro_config_selection.some and not UNCARDABLE.intro_config_selection.all then
        e.config.colour = G.C.GREY
        e.config.button = nil
    else
        e.config.colour = G.C.WHITE
        e.config.button = "uncardable_advance_extras_intro"
    end
end

UNCARDABLE.extras_box = function(page)
    G.SETTINGS.paused = true
    G.FUNCS.overlay_menu({
        definition = UNCARDABLE.UIBox_extras_intro(page),
        config = {
            align = "cm",
            offset = {x= -2, y = 10},
            major = G.ROOM_ATTACH,
            bond = 'Weak',
            no_esc = true,
        }
    })
end


function UNCARDABLE.UIBox_extras_intro(page)
    print("loading page ", page)
    G.UNCARDABLE_current_intro_page = page
    local child_elements = {}
    local buttons = {}
    local shx = {} --what is this
    if page == "intro" then
        localize{type = "descriptions", key = "uncardable_extras_dialog_intro", set = "UNCARDABLE_Dialog", default_col = G.C.WHITE, nodes = shx, vars = {}, scale = 2}
        child_elements = {transparent_multiline_text(shx)}
        buttons = {
            UIBox_button({
                label = {localize('k_uncardable_extras_dialog_intro_next')},
                button = 'uncardable_advance_extras_intro',
                page = page,
                colour = G.C.BLUE,
                minw = 4
            }),
        }
    elseif page == "details" then
        localize{type = "descriptions", key = "uncardable_extras_dialog_details", set = "UNCARDABLE_Dialog", default_col = G.C.WHITE, nodes = shx, vars = {}, scale = 2}
        child_elements = {transparent_multiline_text(shx)}
        buttons = {
            UIBox_button({
                label = {localize('k_uncardable_extras_dialog_intro_next')},
                button = 'uncardable_advance_extras_intro',
                page = page,
                colour = G.C.YORE,
                minw = 4
            }),
        }
    elseif page == "choose" then
        child_elements = {
            {
                n = G.UIT.R, config = {padding = 0.1, align = "cl"}, nodes = {
                    { n = G.UIT.C, config = {padding = 0.1, align = "cl"}, nodes = {
                        create_toggle({w = 0, label = '', scale = 1, ref_table = UNCARDABLE.intro_config_selection, ref_value = 'none', callback = G.FUNCS.uncardable_select_intro_config_check}),
                    }},
                    { n = G.UIT.C, config = { padding = 0.1, align = "cl"}, nodes = {
                        {n = G.UIT.T, config = {colour = G.C.WHITE, text = localize('k_uncardable_intro_dialog_none_text'), scale = 0.8}}
                        }
                    }
                }
            },
            {
              n = G.UIT.R, nodes = {
                {
                    n= G.UIT.T, config = {colour = G.C.BLUE, text = localize('k_uncardable_intro_dialog_none_desc'), scale = 0.5}}
                }
            },
            {
                n = G.UIT.R, config = {h = 0.5, w = 0.1}, nodes = {{n = G.UIT.B, config = {h = 0.2, w = 0.1}},}
            },
            {
                n = G.UIT.R, config = {padding = 0.1, align = "cl"}, nodes = {
                    { n = G.UIT.C, config = {padding = 0.1, align = "cl"}, nodes = {
                        create_toggle({w = 0, label = '', scale = 1, ref_table = UNCARDABLE.intro_config_selection, ref_value = 'some', callback = G.FUNCS.uncardable_select_intro_config_check}),
                    }},
                    { n = G.UIT.C, config = { padding = 0.1, align = "cl"}, nodes = {
                        {n = G.UIT.T, config = {colour = G.C.WHITE, text = localize('k_uncardable_intro_dialog_some_text'), scale = 0.8}}
                        }
                    }
                }
            },
            {
                n = G.UIT.R, nodes = {
                    {n = G.UIT.T, config = {colour = G.C.BLUE, text = localize('k_uncardable_intro_dialog_some_desc'), scale = 0.5}}
                }
            },
            {
                n = G.UIT.R, config = {h = 0.5, w = 0.1}, nodes = {{n = G.UIT.B, config = {h = 0.2, w = 0.1}},}
            },
            {
                n = G.UIT.R, config = {padding = 0.1, align = "cl"}, nodes = {
                    { n = G.UIT.C, config = {padding = 0.1, align = "cl"}, nodes = {
                        create_toggle({w = 0, label = '', scale = 1, ref_table = UNCARDABLE.intro_config_selection, ref_value = 'all', callback = G.FUNCS.uncardable_select_intro_config_check}),
                    }},
                    { n = G.UIT.C, config = { padding = 0.1, align = "cl"}, nodes = {
                        {n = G.UIT.T, config = {colour = G.C.WHITE, text = localize('k_uncardable_intro_dialog_all_text'), scale = 0.8}}
                        }
                    }
                }
            },
            {
                n = G.UIT.R, nodes = {
                    {n = G.UIT.T, config = {colour = G.C.BLUE, text = localize('k_uncardable_intro_dialog_all_desc'), scale = 0.5}}
                }
            },
        }
        buttons = {
            UIBox_button({
                label = {localize('k_uncardable_extra_dialog_finish')},
                button = 'uncardable_advance_extras_intro',
                func = 'uncardable_extras_select_button_enabled',
                page = page,
                minw = 4,
            }),
        }
    end
    return {
        n = G.UIT.ROOT, config = { align = "cm", colour = G.C.DYN_UI.BOSS_DARK, padding = 32.01, r = 0.1, can_collide = true}, nodes = {
            {
                n = G.UIT.R, config = {padding = 0.0}, nodes = {
                    {
                        n = G.UIT.R, config = {align = "cm", r = 0.1, padding = 0.05, minh = G.ROOM.T.h - 3, minw = G.ROOM.T.w - 4, can_collide = true, colour = G.C.DYN_UI.BOSS_MAIN, outline_colour = G.C.JOKER_GREY}, nodes = child_elements
                    },
                    {
                        n =G.UIT.R, config = {align = "cm", r = 0.1, padding = 0.2, minh = 1, minw = G.ROOM.T.w - 4, can_collide = true, colour = G.C.WHITE, outline_colour = mix_colours(G.C.JOKER_GREY, G.C.BLACK, 0.5), emboss = 0.1}, nodes = {
                            {
                                n = G.UIT.C, config = { padding = 0.2}, nodes = UNCARDABLE.wrap_in_col(buttons)
                            }
                        }
                    },
                }
            }
        }
    }
end




G.FUNCS.uncardable_advance_extras_intro = function(e)
    if G.UNCARDABLE_current_intro_page == "intro" then
        UNCARDABLE.extras_box("details")
    elseif G.UNCARDABLE_current_intro_page == "details" then
        UNCARDABLE.extras_box("choose")
    elseif G.UNCARDABLE_current_intro_page == "choose" then
        local picked = nil
        if UNCARDABLE.intro_config_selection.none then
            picked = 'none'
        end
        if UNCARDABLE.intro_config_selection.some then
            picked = 'some'
        end
        if UNCARDABLE.intro_config_selection.all then
            picked = 'all'
        end
        if picked then
            UNCARDABLE.extras_intro_end(picked)
        end
    end
end

UNCARDABLE.extras_intro_end = function(set)
    if set == "none" then
        UNCARDABLE.config.rename_hand_types = false
        UNCARDABLE.config.disablejokernames = true
    end
    if set == "some" then
        UNCARDABLE.config.chipispis = true
    end
    if set == "all" then
        UNCARDABLE.config.chipispis = true
        UNCARDABLE.config.chipnumsis = true
        UNCARDABLE.config.rename_suits = true
    end
    G.PROFILES[G.SETTINGS.profile].uncardable_setup_complete = true
    G.FUNCS.exit_overlay_menu()
    G.SETTINGS.paused = false
end
SMODS.Atlas{
    key = "testobject",
    path = "ROUTES/test.png",
    px = 117,
    py = 174,
}


SMODS.Challenge
{
    key = "ramenroute",
    rules = {
        custom = {
            {id = 'ramenroute_1'},
            {id = 'ramenroute_2'},
        }
    },
    deck = {
        type = "Challenge Deck",
    },
    apply = function(self)
        UNCARDABLE_yuribox()
        G.GAME.RamenState = 1
        print(G.GAME.RamenState)
    end,
    calculate = function(self, context)
        if context.ante_end and context.ante_change then
            UNCARDABLE_yuribox()
            G.GAME.RamenState = G.GAME.RamenState + 1
            print(G.GAME.RamenState)
        end
    end
}


function UNCARDABLE_yuribox()
    local sectionstate = 0
    local atl = G.ASSET_ATLAS['uncardable_testobject']
    local scale = 60
    G.UNCARDABLE_IMAGE = Sprite(16, 12, scale*atl.px/1000, scale*atl.py/1000, atl, {x = 0, y = 0})
    G.UNCARDABLE_IMAGE.T.y = 3
    G.FUNCS.overlay_menu({
        definition = UNCARDABLE_create_dating_UI(G.GAME.RamenState, sectionstate),
    })

end


function UNCARDABLE_create_dating_UI(arcstate, sectionstate)
    buttons = {
        UIBox_button({
            label = {localize('k_uncardable_extras_dialog_intro_next')},
            button = 'uncardable_advance_route',
            minw = 4
        })
    }
    return {
        n = G.UIT.ROOT, config = {align = "cm", colour = {0.32,0.36,0.41,0.6}, padding = 32.01, r = 0.1}, nodes ={
            {
                n = G.UIT.R, config = {padding = 0.0}, nodes = {
                    {
                        n = G.UIT.R, config = {align = "cm", r = 0.1, padding = 0.05, minh = G.ROOM.T.h - 3, minw = G.ROOM.T.w - 4, can_collide = true, colour = G.C.DYN_UI.BOSS_MAIN, outline_colour = G.C.JOKER_GREY},
                    },
                    {
                        n = G.UIT.R, config = {align = "cm", r = 0.1, padding = 0.2, minh = 1, minw = G.ROOM.T.w - 4, can_collide = true, colour = G.C.WHITE, outline_colour = mix_colours(G.C.JOKER_GREY, G.C.BLACK, 0.5), emboss = 0.1}, nodes = {
                            {
                                n = G.UIT.C, config = {padding = 0.2}, nodes = buttons
                            }
                        }
                    },
                }
            }
        }
    }
end

G.FUNCS.uncardable_advance_route = function(arcstate)
    UNCARDABLE.RemoveOverlay() 
end

UNCARDABLE.RemoveOverlay = function(set)
    G.FUNCS.exit_overlay_menu()
    G.SETTINGS.paused = false
end
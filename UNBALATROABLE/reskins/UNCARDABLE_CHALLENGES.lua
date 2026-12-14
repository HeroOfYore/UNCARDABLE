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
        G.GAME.RamenState = 1
        print(G.GAME.RamenState)
    end,
    calculate = function(self, context)
        if context.ante_end and context.ante_change then
            G.GAME.RamenState = G.GAME.RamenState + 1
            print(G.GAME.RamenState)
        end
    end
}
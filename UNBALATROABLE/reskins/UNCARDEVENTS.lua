G.E_MANAGER:add_event(Event({
	trigger = "immediate",
	func = function()
		if G.GAME.current_round.hands_left ~=1 then
			return false
		end
		print("Testing Guacamole!")
		G.FUNCS.yuribox()
		return true
	end,
	blocking = false
}))
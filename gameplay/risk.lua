local rules = require "core.rules".challenge
local track = require "gameplay.track"

global ipairs

local risk = {}
local tracks = { "M", "S", "X", "C" }
risk.tracks = tracks

-- The first card has revealed only its suit. Enumerate the printed table,
-- without looking at the deck, consuming randomness or assuming uniform odds.
function risk.outcomes(suit)
	local rows = { worst = 0 }
	for value = 1, 6 do
		local name = rules[value .. suit]
		local rule = rules[name]
		local row = { name = name, world = rule.world, rival = rule.rival }
		for _, t in ipairs(tracks) do
			if rule[t] then
				local n = track.retreat_amount(t, rule[t])
				if n > 0 then
					row[t] = n
				end
				if n > rows.worst then
					rows.track, rows.worst = t, n
				end
				local _, to_loss = track.distance(t)
				if to_loss and n >= to_loss then
					row.loss = true
				end
			end
		end
		rows[value] = row
	end
	return rows
end

return risk

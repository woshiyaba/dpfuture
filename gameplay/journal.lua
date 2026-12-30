local card = require "gameplay.card"
local persist = require "gameplay.persist"
local track = require "gameplay.track"
local victory = require "gameplay.victory"
local limit = require "core.rules".ui.report.entries
local table = table

global pairs, ipairs

local journal = {}

function journal.entries()
	return persist.get "events"
end

-- Only public totals at stable decision points. No deck order, mutable card
-- references or translated strings are stored in the save.
function journal.snapshot()
	local p = victory.progress()
	p.need = nil
	p.hand = card.count "hand"
	p.rivals = 0
	for _, sector in pairs(persist.get "galaxy") do
		if sector.camp == "neutral" then
			p.rivals = p.rivals + sector.n
		end
	end
	p.upkeep = 0
	for _, n in pairs(persist.get("game").upkeep) do
		p.upkeep = p.upkeep + n
	end
	for _, t in ipairs { "C", "M", "S", "X" } do
		p[t] = -track.distance(t)
	end
	return p
end

function journal.add(kind, before, fields)
	local event = fields or {}
	event.kind = kind
	event.year = card.turn()
	if before then
		for key, n in pairs(journal.snapshot()) do
			if n ~= before[key] then
				event[key] = n - before[key]
			end
		end
	end
	local events = journal.entries()
	table.insert(events, 1, event)
	if #events > limit then
		table.remove(events)
	end
end

-- Take the baseline on phase entry, after the action card has been spent.
-- Resuming from a phase autosave follows exactly the same path.
local actions = {
	start = true, power = true, grow = true, expand = true, settle = true,
	battle = true, advance = true, freepower = true, freeadvance = true,
}

function journal.wrap(name, run)
	if not actions[name] then
		return run
	end
	return function(...)
		local before = journal.snapshot()
		local next_state, args = run(...)
		journal.add(name, before)
		return next_state, args
	end
end

return journal

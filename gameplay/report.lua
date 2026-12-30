local card = require "gameplay.card"
local flow = require "core.flow"
local journal = require "gameplay.journal"
local mouse = require "core.mouse"
local risk = require "gameplay.risk"
local track = require "gameplay.track"
local victory = require "gameplay.victory"
local rules = require "core.rules"
local vdesktop = require "visual.desktop"
local vtips = require "visual.tips".layer "hud"
local tr = require "core.localization".convert
local table = table
local string = string

global ipairs

local report = {}
local condition = rules.victory.condition
local metrics = {
	"people", "sectors", "colony", "home", "tech", "C", "M", "S", "X", "rivals", "hand", "upkeep",
}

local function counter(n, target)
	if target == 0 then
		return "$(report.none)"
	end
	local color = n >= target and "[087450]" or "[174C70]"
	return color .. n .. "/" .. target .. "[n]"
end

local function progress()
	local p = victory.progress()
	local state = {
		turn = card.turn(),
		home = counter(p.home, 3),
		tech = counter(p.tech, condition.tech),
		colony = counter(p.colony, p.need),
		sectors = counter(p.sectors, condition.sectors),
		people = counter(p.people, condition.people),
	}
	for _, t in ipairs(risk.tracks) do
		local win, loss = track.distance(t)
		state[t] = win == 0 and "[087450][star][n]" or win
		if loss then
			state[t .. "loss"] = loss <= 3 and "[AF3028]" .. loss .. "[n]" or loss
		end
	end
	return state
end

local function event_text(e, brief)
	local name = tr("report.event." .. e.kind, {
		suit = e.suit and card.suit_info(e),
		value = e.value,
		n = e.n,
		name = e.name and "$(challenge." .. e.name .. ".name)",
	})
	local changes = {}
	for _, key in ipairs(metrics) do
		if e[key] and e[key] ~= 0 then
			changes[#changes+1] = tr("report.metric." .. key) .. string.format("%+d", e[key])
			if brief and #changes == 2 then
				break
			end
		end
	end
	local summary = name .. "   " .. table.concat(changes, "  ")
	if brief then
		return summary
	end
	return "[527692]" .. e.year .. "[n]    " .. summary
end

local function outcome_text(row)
	local effects = {}
	for _, t in ipairs(risk.tracks) do
		if row[t] then
			effects[#effects+1] = t .. " -" .. row[t]
		end
	end
	if row.world then
		effects[#effects+1] = tr("report.world", { n = row.world })
	elseif row.rival then
		effects[#effects+1] = tr("report.rivals", { n = row.rival })
	end
	return "$(challenge." .. row.name .. ".name)   " .. table.concat(effects, "   ")
end

local function challenge(data, suit, value)
	local state = data.state
	local rows = risk.outcomes(suit)
	local danger = {}
	state.suit = card.suit_info { suit = suit }
	state.detail = "$(report.risk)"
	state.note = "$(report.risk_note)"
	for i, row in ipairs(rows) do
		local label = i .. "    " .. outcome_text(row)
		if row.loss then
			danger[#danger+1] = i
			label = "[AF3028]" .. label .. "   $(report.loss)[n]"
		end
		if i == value then
			label = "[blue]>[n] " .. label
		end
		data["detail" .. i] = { text = label }
	end
	if value then
		state.latest = value .. state.suit .. "   " .. outcome_text(rows[value])
		if rows[value].loss then
			state.latest = "[AF3028]" .. state.latest .. "   $(report.loss)[n]"
		end
	elseif #danger > 0 then
		state.points = table.concat(danger, ", ")
		state.latest = "$(report.warning)"
	else
		state.track, state.worst = rows.track, rows.worst
		state.latest = "$(report.possible)"
	end
end

local function details(data)
	local state = data.state
	state.detail = "$(report.turn)"
	state.note = "$(report.colony_note)"
	state.cap = condition.colony
	state.least = rules.phase.payment.least
	state.challenges = card.count "challenge"
	state.hand = card.count "hand"
	state.upkeep = 0
	state.cost = card.count "homeworld"
	local suits = {}
	for _, c in ipairs(card.pile "homeworld") do
		suits[#suits+1] = card.payment_text(c)
		state.upkeep = state.upkeep + card.upkeep(c)
	end
	state.suits = table.concat(suits, "  /  ")
	for i = 1, 6 do
		data["detail" .. i] = { text = tr("report.turn" .. i, state) }
	end
end

function report.view(suit, value)
	local state = progress()
	local data = { state = state }
	local events = journal.entries()
	for i, event in ipairs(events) do
		data["event" .. i] = { text = event_text(event) }
	end
	if not events[1] then
		data.event1 = { text = "$(report.empty)" }
	end
	state.latest = events[1] and event_text(events[1], true) or "$(report.empty)"
	if suit then
		challenge(data, suit, value)
	else
		details(data)
	end
	state.normal = suit and 0xFFFEF1D8 or 0xFFE7F4FD
	state.text = "report.button"
	return data
end

local current

function report.show(suit, value)
	current = report.view(suit, value)
	vdesktop.button_enable("button_report", current.state)
end

function report.hide()
	current = nil
	vdesktop.button_enable("button_report")
end

function report.open()
	vtips.set()
	vdesktop.report(current)
	local focus = {}
	repeat
		flow.sleep(0)
		mouse.get(focus)
	until mouse.click(focus, "left") or mouse.click(focus, "right")
	vdesktop.report()
end

return report

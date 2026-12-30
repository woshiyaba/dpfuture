local rules = require "core.rules".phase
local card = require "gameplay.card"
local map = require "gameplay.map"
local track = require "gameplay.track"
local util = require "core.util"

global pairs, ipairs, next

local hint = {}
local actions = util.cache(function(action)
	return "$(hand." .. action .. ")"
end)

local function base_action(action)
	if action == "battle" and map.is_safe() then
		return track.all_full() and actions.full or actions.track
	end
	return actions[action]
end

-- Only a choice of sector can determine the exact gain near the population cap.
local function growth()
	local partial, full
	for _, n in pairs(map.territory(1)) do
		if n + rules.grow.add > rules.grow.limit then
			partial = true
		else
			full = true
		end
	end
	if partial then
		return full and actions.grow_max or actions.grow_one
	end
	return actions.grow
end

local function effect(action, spent)
	if action == "grow" then
		return growth()
	elseif action == "power" and card.count "draw" + card.count "discard" + (spent and 0 or 1) == 1 then
		-- The action card goes into the discard pile before drawing.
		return actions.draw_one
	end
	return base_action(action)
end

function hint.describe(c, desc, spent)
	local action = rules.action[c.suit]
	desc.grow = rules.grow.add
	desc.draw = rules.power.draw
	if action == "grow" or action == "power" or (action == "battle" and map.is_safe()) then
		desc.desc = effect(action, spent)
	else
		desc.desc = "$(action." .. action .. ".desc)"
	end
end

function hint.payment_warning(c)
	for _, world in ipairs(card.pile "homeworld") do
		local suits = card.adv_suits(world)
		if suits[c.suit] then
			local matches = card.find_suit("hand", suits)
			matches[c] = nil
			if not next(matches) then
				return "$(tips.action.last_payment)"
			end
		end
	end
end

function hint.action(c, enabled, evoke, last_action)
	local action = rules.action[c.suit]
	if not enabled then
		return base_action(action) .. (action == last_action and "$(hand.used)" or "$(hand.blocked)")
	end
	if evoke and evoke.evoke and not evoke.action then
		return actions.evoke
	end
	local text = effect(action)
	if evoke and evoke.evoke then
		return text .. "$(hand.or_evoke)"
	end
	return text
end

function hint.label(c)
	return c._hint or base_action(rules.action[c.suit])
end

return hint

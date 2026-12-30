local card = require "gameplay.card"
local track = require "gameplay.track"
local map = require "gameplay.map"
local rules_vic = require "core.rules".victory
local math = math

global pairs, setmetatable, ipairs

local victory = {}

local function homeworld_level()
	local world = card.card("homeworld", 1)
	if world and world.type == "world" then
		if card.complete(world) then
			return 3
		end
		for i = 2, 1, -1 do
			local adv = world["adv" .. i]
			if adv and adv.suit then
				return i
			end
		end
	end
	return 0
end

-- count complete tech cards
local function count_complete_techs()
	local count = 0
	for i = 1, card.count "homeworld" do
		local c = card.card("homeworld", i)
		if c.type == "tech" and card.complete(c) then
			count = count + 1
		end
	end
	return count
end

local checker = {}; checker.__index = checker

function checker:totals()
	local sectors, people = 0, 0
	for _, cubes in pairs(self) do
		sectors = sectors + 1
		people = people + cubes
	end
	return sectors, people
end

function checker:territory()
	return self:totals() >= rules_vic.condition.sectors
end

function checker:population()
	local _, people = self:totals()
	return people >= rules_vic.condition.people
end

function checker:culture()
	return track.win "C"
end

function checker:might()
	return track.win "M"
end

function checker:stability()
	return track.win "S"
end

function checker:xeno()
	return track.win "X"
end

function victory.checker()
	local obj = map.territory()
	if obj == nil then
		return
	end
	return setmetatable(obj, checker)
end

local condition = rules_vic.condition

-- The report and the win check use the same prerequisites, including the
-- changing colony requirement as wonders accumulate across games.
function victory.progress(territory)
	local sectors, people = (territory or victory.checker()):totals()
	return {
		home = homeworld_level(),
		tech = count_complete_techs(),
		colony = card.count "colony",
		need = math.min(map.wonder_number(), condition.colony),
		sectors = sectors,
		people = people,
	}
end

function victory.check()
	local territory = victory.checker()
	local p = victory.progress(territory)
	if p.home < 3 or p.tech < condition.tech or p.colony < p.need then
		return
	end
	
	for _, vic in ipairs(rules_vic.name) do
		if territory[vic](territory) then
			return vic
		end
	end
end

return victory

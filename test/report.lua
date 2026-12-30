local soluna = require "soluna"
local language = require "core.language"
local tr = require "core.localization".convert
local persist = require "gameplay.persist"
local card = require "gameplay.card"
local map = require "gameplay.map"
local track = require "gameplay.track"
local victory = require "gameplay.victory"
local journal = require "gameplay.journal"
local hint = require "gameplay.handhint"
local risk = require "gameplay.risk"
local report = require "gameplay.report"
local rules = require "core.rules"
local vdesktop = require "visual.desktop"
local loadsave = require "core.loadsave"
local os = os

global ipairs, print, assert, require

local function check_risks()
	track.use("M", 3)
	local rows = risk.outcomes "H"
	assert(rows[2].loss and rows[4].loss)
	assert(not rows[1].loss and not rows[3].loss and not rows[5].loss and not rows[6].loss)
	assert(rows[2].M == 3 and not rows[2].C) -- C already at the end
	assert(rows[6].world == 5)
	assert(track.distance("M") == 9 and not track.loss())
	track.advance("C", 1)
	assert(risk.outcomes("H")[3].C == 1)
	for _, lang in ipairs { "schinese", "english" } do
		language.switch(lang)
		vdesktop.change_font(language.font_id(lang))
		for _, suit in ipairs { "F", "S", "M", "H", "R", "K" } do
			local view = report.view(suit)
			assert(not tr("report.button", view.state):find("report%."))
			for i = 1, 6 do
				local line = tr("report.row", view["detail" .. i])
				assert(not line:find("challenge%.") and not line:find("report%."))
				assert(risk.outcomes(suit)[i].name == rules.challenge[i .. suit])
			end
			vdesktop.report(view)
			vdesktop.report(report.view(suit, 2))
		end
		vdesktop.report(report.view())
		vdesktop.report()
	end
	assert(card.count("draw") == 0 and card.seen() == 0)
end

local function check_progress(deck)
	local function add(where, kind)
		local c = {
			_id = #deck + 1, type = kind, value = 1, suit = "S", era = 0,
			adv1 = { suit = "S", value = 1, era = 0 },
		}
		deck[c._id] = c
		card.putdown(where, c)
		return c
	end
	local world = add("homeworld", "world")
	world.sector = 22
	map.set_galaxy(22, 4, "player")
	local before = journal.snapshot()
	assert(hint.action({ suit = "R" }, true) == "$(hand.grow_one)")
	map.add_player(22, 2)
	journal.add("grow", before)
	assert(journal.entries()[1].people == 1)
	local p = victory.progress()
	assert(p.people == 5 and p.sectors == 1 and p.need == 0 and p.home == 1)
	world.adv2, world.adv3 = world.adv1, world.adv1
	track.advance("M", 12)
	for i = 1, 3 do
		local tech = add("homeworld", "tech")
		assert(not victory.check())
		tech.adv2, tech.adv3 = tech.adv1, tech.adv1
	end
	assert(victory.check() == "might")
	for i = 1, 5 do
		map.set_sector_name(10 + i, "test" .. i)
		map.set_sector_wonder(10 + i, "M", "S")
	end
	assert(victory.progress().need == 4 and not victory.check())
	for i = 1, 4 do
		add("colony", "world").sector = 10 + i
	end
	assert(victory.check() == "might")
	local sun = add("hand", "blank")
	assert(hint.payment_warning(sun))
	add("hand", "blank")
	assert(not hint.payment_warning(sun))
end

local function check_history()
	for i = 1, 15 do
		journal.add("skip", nil, { n = i })
	end
	journal.add("challenge", nil, { name = "resource", M = -3 })
	local events = journal.entries()
	assert(#events == rules.ui.report.entries and events[2].n == 15)
	-- Round-trip through the real loader with an isolated temporary profile.
	local path = os.tmpname()
	card.profile("report-test", path)
	local game = persist.get "game"
	game.phase = "action"
	assert(persist.save(path))
	card.setup()
	assert(#journal.entries() == 0)
	assert(loadsave.load_game())
	assert(#journal.entries() == #events and journal.entries()[1].M == -3)
	assert(victory.check() == "might")
	persist.drop "events"
	assert(persist.save(path))
	assert(loadsave.load_game())
	assert(#journal.entries() == 0)
	os.remove(path)
end

return function(args)
	require "soluna.text".init "asset/icons.dl"
	language.init()
	language.switch "english"
	vdesktop.init {
		batch = args.batch, width = 1024, height = 768,
		font_id = language.font_id(), sprites = soluna.load_sprites "asset/sprites.dl",
	}
	local deck = persist.init("deck", {})
	persist.init("history", { year = 1000, era = 1 })
	card.load()
	card.setup()
	map.setup()
	track.setup()
	check_risks()
	check_progress(deck)
	check_history()
	print("Report checks passed")
end

local widget = require "core.widget"
local util = require "core.util"
local mask = require "soluna.material.mask"
local mattext = require "soluna.material.text"
local font = require "soluna.font"
local textconv = require "soluna.text"
local localization = require "core.localization"
local config = require "core.rules".ui
local rules = require "core.rules".phase
local vprogress = require "visual.progress"
local math = math

global assert, print, print_r

local card = {}

local FONT_ID
local SPRITES
local BATCH

local card_type = {
	world = "worldcard",
	blank = "blankcard",
	tech = "techcard",
	back = "cardback",
	civ = "civcard",
}

local mask_color <const> = config.card.mask_normal
local hint_style <const> = config.card.hint

local _, _, card_w, card_h = widget.get("blankcard", "card"):get()
local center_x = card_w / 2
local center_y = card_h / 2

local function flush_card(data)
	local ct = card_type[data.type]
	if ct == nil then
		print_r("Invalid card", data)
	end
	return widget.draw_list(ct, data, FONT_ID, SPRITES)
end

local card_draw_list
local hints

-- Keep hand-only text out of the shared card face (deck, tableau and detail view).
local function hint_cache()
	local block, measure = mattext.block(font.cobj(), FONT_ID, hint_style.size, hint_style.color, "LV")
	local height = hint_style.height
	local max_width = card_w * 2	-- measure a single line before fitting it
	return util.cache(function(text)
		return util.cache(function(value)
			local label = localization.convert("card.extra", {
				text = text,
				draw = rules.power.draw,
				grow = rules.grow.add,
				value = value,
			})
			label = textconv.convert[label]
			local line = measure(label, max_width, height):line(1)
			return { obj = block(label, max_width, height), width = line.width }
		end)
	end)
end

function card.change_font(id)
	FONT_ID = id
	card_draw_list = util.cache(flush_card)
	hints = hint_cache()
end

function card.flush(c)
	card_draw_list[c] = flush_card(c)
end

function card.object(c)
	return card_draw_list[c]
end

function card.size()
	return card_w, card_h
end

function card.editbox(c)
	return widget.get(card_type[c.type], "editbox")
end

function card.draw(c, x, y, scale, hint, width)
	local color = c._active
	BATCH:layer(scale or 1, x or 0 , y or 0)
	widget.draw(BATCH, card_draw_list[c])
	if color then
		BATCH:add(mask.mask(SPRITES.cardblank, color))
	end
	if hint then
		if not color then
			hint = hint_style.inactive .. hint .. "[n]"
		end
		local label = hints[hint][c.value]
		-- The next card can cover the right edge. A raised card gets its full width.
		local available = math.min(width or card_w, card_w) - hint_style.left - hint_style.right
		local fit = math.min(1, math.max(1, available) / label.width)
		local cy = c.type == "tech" and hint_style.tech_center_y or hint_style.center_y
		BATCH:layer(fit, hint_style.left, cy - hint_style.height * fit / 2)
		BATCH:add(label.obj, 0, 0)
		BATCH:layer()
	end
	local p = c._progress
	if p then
		vprogress.draw(p, center_x, center_y)
	end
	BATCH:layer()
end

function card.mask(c, color, hint)
	if color == true then
		color = mask_color
	end
	c._active = color
	c._hint = hint
end

function card.test(mx, my, x, y, scale)
	local tx, ty
	if x then
		BATCH:layer(scale or 1, x , y)
		tx, ty = BATCH:point(mx, my)
		BATCH:layer()
	else
		tx, ty = BATCH:point(mx, my)
	end
	return tx >= 0 and tx < card_w and ty >= 0 and ty < card_h
end

function card.focus_adv(c, index, enable)
	local adv = c["adv" .. index]
	if adv then
		if enable then
			adv._stage = adv._stage_focus
			c._hint = adv._hint
		elseif enable == false then
			adv._stage = adv._stage_use
		else
			adv._stage = adv._stage_normal
		end
		card.flush(c)
	end
end

function card.layer(...)
	BATCH:layer(...)
end

function card.adv_info(c, index)
	local adv = c["adv" .. index]
	if adv then
		return adv._name, adv._desc
	end
end

function card.init(args)
	BATCH = assert(args.batch)
	SPRITES = assert(args.sprites)
	card.change_font(assert(args.font_id))
end

return card

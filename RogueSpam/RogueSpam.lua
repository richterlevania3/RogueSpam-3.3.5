-- RogueSpam (3.3.5) — suppress the error-frame spam produced by mashing
-- abilities. Uses the client's GlobalStrings so it works on any locale.
-- Custom phrases: /rs add <phrase>, /rs remove <phrase>, /rs list

local filtered = {}
local function add(msg)
	if msg then filtered[msg] = true end
end

-- cooldowns
add(ERR_ABILITY_COOLDOWN)                 -- "Ability is not ready yet."
add(ERR_SPELL_COOLDOWN)                   -- "Spell is not ready yet."
add(ERR_ITEM_COOLDOWN)                    -- "Item is not ready yet."
add(SPELL_FAILED_SPELL_IN_PROGRESS)       -- "Another action is in progress"

-- resources (rage/focus/runic included for Ascension's custom classes;
-- delete a line if you'd rather keep seeing that one)
add(ERR_OUT_OF_ENERGY)                    -- "Not enough energy"
add(ERR_OUT_OF_RAGE)                      -- "Not enough rage"
add(ERR_OUT_OF_FOCUS)
add(ERR_OUT_OF_RUNIC_POWER)
add(SPELL_FAILED_NO_COMBO_POINTS)         -- "That ability requires combo points"

-- range / positioning
add(ERR_OUT_OF_RANGE)                     -- "Out of range."
add(SPELL_FAILED_OUT_OF_RANGE)
add(ERR_BADATTACKPOS)                     -- "You are too far away!"
add(ERR_BADATTACKFACING)                  -- "You are facing the wrong way!"
add(SPELL_FAILED_UNIT_NOT_INFRONT)        -- "You must be in front of your target."
add(SPELL_FAILED_NOT_BEHIND)              -- "You must be behind your target."

local function db()
	RogueSpamDB = RogueSpamDB or {}
	RogueSpamDB.custom = RogueSpamDB.custom or {}
	return RogueSpamDB
end

local function enabled()
	return not (RogueSpamDB and RogueSpamDB.enabled == false)
end

-- custom phrases match case-insensitively as substrings, so
-- "/rs add behind your target" catches the whole error line
local function customMatch(msg)
	local custom = RogueSpamDB and RogueSpamDB.custom
	if not custom then return false end
	local m = msg:lower()
	for phrase in pairs(custom) do
		if m:find(phrase, 1, true) then return true end
	end
	return false
end

local orig = UIErrorsFrame.AddMessage
UIErrorsFrame.AddMessage = function(self, msg, ...)
	if enabled() and type(msg) == "string"
		and (filtered[msg] or customMatch(msg)) then
		return
	end
	return orig(self, msg, ...)
end

local function say(text)
	DEFAULT_CHAT_FRAME:AddMessage("RogueSpam: " .. text)
end

SLASH_ROGUESPAM1 = "/roguespam"
SLASH_ROGUESPAM2 = "/rs"
SlashCmdList["ROGUESPAM"] = function(input)
	local d = db()
	local cmd, rest = string.match(input or "", "^%s*(%S*)%s*(.-)%s*$")
	rest = string.gsub(rest, '^"(.*)"$', "%1") -- allow quoted phrases
	cmd = string.lower(cmd)

	if cmd == "add" and rest ~= "" then
		d.custom[string.lower(rest)] = true
		say('added "' .. rest .. '"')
	elseif (cmd == "remove" or cmd == "del") and rest ~= "" then
		if d.custom[string.lower(rest)] then
			d.custom[string.lower(rest)] = nil
			say('removed "' .. rest .. '"')
		else
			say('no such phrase "' .. rest .. '" — /rs list to see them')
		end
	elseif cmd == "list" then
		say("custom phrases:")
		local n = 0
		for phrase in pairs(d.custom) do
			n = n + 1
			DEFAULT_CHAT_FRAME:AddMessage("  - " .. phrase)
		end
		if n == 0 then DEFAULT_CHAT_FRAME:AddMessage("  (none)") end
	elseif cmd == "" then
		d.enabled = (d.enabled == false)
		say(enabled() and "|cff00ff00on|r" or "|cffff0000off|r")
	else
		say("usage: /rs  (toggle) | /rs add <phrase> | /rs remove <phrase> | /rs list")
	end
end

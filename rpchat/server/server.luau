print("[RPChat] SERVER SCRIPT IS RUNNING!")
--!strict
-- RPChat v0.1 - Core roleplay chat
-- Place this file at: rpchat/server/server.luau
--
-- This first milestone uses Brickadia's server-side Player.Chat and
-- Player.Command hooks. Character names are currently held in server memory;
-- persistent character storage will be added after it has been tested against
-- the target server/game-mode setup.

local CONFIG = {
    -- Brickadia exposes Entity.position in centimeters.
    -- 2500 cm = 25 meters. Adjust this to tune local chat range.
    LocalChatDistanceCm = 2500,

    -- Keep messages readable and avoid excessively long chat spam.
    MaxMessageLength = 240,

    -- Fallback when a player has not selected a character name yet.
    UseDisplayNameAsFallback = true,
}

-- Session cache, keyed by permanent Brickadia account ID.
local characterNames: {[string]: string} = {}

local function playerKey(player: Player): string
    return tostring(player.userId)
end

local function getCharacterName(player: Player): string
    local savedName = characterNames[playerKey(player)]
    if savedName ~= nil then
        return savedName
    end

    if CONFIG.UseDisplayNameAsFallback and player.displayName ~= "" then
        return player.displayName
    end

    return player.userName
end

local function cleanMessage(message: string): string
    local cleaned = string.gsub(message, "[\r\n]", " ")
    cleaned = string.sub(cleaned, 1, CONFIG.MaxMessageLength)
    return cleaned
end

local function sendGlobal(message: string)
    for _, recipient in Game.Players() do
        recipient:Message(message)
    end
end

local function sendNearby(source: Player, message: string)
    local sourceCharacter = source.character

    -- A player without a live character can still see their own message.
    if sourceCharacter == nil then
        source:Message(message)
        return
    end

    local sourcePosition = sourceCharacter.position

    for _, recipient in Game.Players() do
        if recipient == source then
            recipient:Message(message)
        else
            local recipientCharacter = recipient.character
            if recipientCharacter ~= nil and not recipientCharacter.dead then
                local distance = sourcePosition:Dist(recipientCharacter.position)
                if distance <= CONFIG.LocalChatDistanceCm then
                    recipient:Message(message)
                end
            end
        end
    end
end

local function sendUsage(player: Player, text: string)
    player:Message("[RPChat] " .. text)
end

local function handleSetName(player: Player, args: string)
    -- First milestone: exactly two name parts, letters with optional apostrophe
    -- or hyphen. This intentionally avoids accepting formatting/control text.
    local firstName, lastName = string.match(
        args,
        "^([%a][%a%-']*)%s+([%a][%a%-']*)$"
    )

    if firstName == nil or lastName == nil then
        sendUsage(player, "Usage: /setname First Last")
        return
    end

    local fullName = firstName .. " " .. lastName
    if #fullName > 32 then
        sendUsage(player, "Your character name must be 32 characters or fewer.")
        return
    end

    characterNames[playerKey(player)] = fullName
    sendUsage(player, "Your character name is now " .. fullName .. ".")
end

local function handleCommand(event: PlayerCommandIntercept)
    local player = event.player
    local command = event.command
    local args = cleanMessage(event.args)

    if command == "setname" then
        event:Cancel()
        handleSetName(player, args)
        return
    end

    if command == "me" then
        event:Cancel()
        if args == "" then
            sendUsage(player, "Usage: /me action")
            return
        end

        sendNearby(player, "*" .. getCharacterName(player) .. " " .. args)
        return
    end

    if command == "do" then
        event:Cancel()
        if args == "" then
            sendUsage(player, "Usage: /do description")
            return
        end

        sendNearby(player, "*" .. args)
        return
    end

    if command == "ooc" or command == "b" then
        event:Cancel()
        if args == "" then
            sendUsage(player, "Usage: /ooc message")
            return
        end

        sendGlobal("[OOC] " .. player.userName .. ": " .. args)
        return
    end

    if command == "looc" then
        event:Cancel()
        if args == "" then
            sendUsage(player, "Usage: /looc message")
            return
        end

        sendNearby(player, "[LOOC] " .. player.userName .. ": " .. args)
        return
    end

    if command == "rphelp" then
        event:Cancel()
        sendUsage(player, "Commands: /setname First Last, /me action, /do description, /ooc message, /looc message")
        return
    end

    -- Leave commands not owned by RPChat untouched so Brickadia and other mods
    -- can continue to handle them.
end

-- Intercept normal, non-command chat and relay it as local in-character chat.
Player.Chat:Intercept(function(event: PlayerChatIntercept)
    event:Cancel()

    local message = cleanMessage(event.message)
    if message == "" then
        return
    end

    sendNearby(
        event.player,
        getCharacterName(event.player) .. ": " .. message
    )
end)

-- Intercept only RPChat commands. Unknown commands remain available to the game
-- and to other mods.
Player.Command:Intercept(function(event: PlayerCommandIntercept)
    handleCommand(event)
end)

print("[RPChat] Core chat hooks registered. Use /rphelp for commands.")

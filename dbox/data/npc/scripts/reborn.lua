local config = {
    {name = "Goku", oldVocation = 5, level = 1, NewVocation = 10},
    {name = "Vegeta", oldVocation = 24, level = 1, NewVocation = 30},
    {name = "Piccolo", oldVocation = 44, level = 1, NewVocation = 50},
    {name = "Android 17", oldVocation = 64, level = 1, NewVocation = 70},
    {name = "Android 18", oldVocation = 84, level = 1, NewVocation = 90},
    {name = "Janemba", oldVocation = 104, level = 1, NewVocation = 110},
    {name = "Freeza", oldVocation = 124, level = 1, NewVocation = 130},
    {name = "Cooler", oldVocation = 144, level = 1, NewVocation = 150},
    {name = "Cell", oldVocation = 164, level = 1, NewVocation = 170},
    {name = "Gohan", oldVocation = 184, level = 1, NewVocation = 190},
    {name = "Trunks", oldVocation = 204, level = 1, NewVocation = 210},
    {name = "Majin Boo", oldVocation = 224, level = 1, NewVocation = 230},
    {name = "Dende", oldVocation = 244, level = 1, NewVocation = 250},
    {name = "Broly", oldVocation = 264, level = 1, NewVocation = 270},
    {name = "Uub", oldVocation = 284, level = 1, NewVocation = 290},
    {name = "Tsuful", oldVocation = 304, level = 1, NewVocation = 310},
    {name = "Bardock", oldVocation = 324, level = 1, NewVocation = 330},
    {name = "Kuririn", oldVocation = 344, level = 1, NewVocation = 350},
    {name = "Pan", oldVocation = 364, level = 1, NewVocation = 370},
    {name = "Shenron", oldVocation = 384, level = 1, NewVocation = 390},
    {name = "Kame", oldVocation = 404, level = 1, NewVocation = 410},
    {name = "Vegetto", oldVocation = 424, level = 1, NewVocation = 430},
    {name = "Zaiko", oldVocation = 444, level = 1, NewVocation = 450},
    {name = "King Vegeta", oldVocation = 464, level = 1, NewVocation = 470},
    {name = "Android 8", oldVocation = 484, level = 1, NewVocation = 490},
}

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)

function onCreatureAppear(cid) npcHandler:onCreatureAppear(cid) end
function onCreatureDisappear(cid) npcHandler:onCreatureDisappear(cid) end
function onCreatureSay(cid, type, msg) npcHandler:onCreatureSay(cid, type, msg) end
function onThink() npcHandler:onThink() end

function playerConfig(name)
    for _, settings in ipairs(config) do
        if string.lower(name) == string.lower(settings.name) then
            return settings
        end
    end
    return nil
end

local nameVocation = {}
for _, settings in ipairs(config) do
    table.insert(nameVocation, settings.name)
end

function creatureSayCallback(cid, type, msg)
    if not npcHandler:isFocused(cid) then return false end

    local player = Player(cid)
    local oldVocation = player:getVocation():getId()

    if msgcontains(msg, 'reborn') and player:getStorageValue(30023) == 4 then
        selfSay('Voc� j� deu reborn.', cid)
        npcHandler.topic[cid] = 0
    elseif msgcontains(msg, 'reborn') and (player:getStorageValue(30023) ~= 4 and player:getLevel() > 600) or (player:getLevel() < 200 and player:getStorageValue(30023) ~= 4) then
        selfSay('Voc� precisa estar no nível 200 a 600 para renascer.', cid)
        npcHandler.topic[cid] = 0
    elseif msgcontains(msg, 'reborn') then
        selfSay('Tem certeza disso?', cid)
        npcHandler.topic[cid] = 2
    elseif msgcontains(msg, 'yes') and npcHandler.topic[cid] == 2 then
        for _, nameVoc in ipairs(nameVocation) do
            local config = playerConfig(nameVoc)
            if config and player:getLevel() <= 600 and player:getLevel() >= 200 and oldVocation == config.oldVocation then
                player:getReborn(config.level, config.NewVocation)
                return true
            end
        end
        selfSay('Voc� deve estar na �ltima transforma��o.', cid)
    end
    return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())

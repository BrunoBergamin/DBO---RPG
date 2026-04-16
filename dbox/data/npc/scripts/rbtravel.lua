local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)

function onCreatureAppear(cid) npcHandler:onCreatureAppear(cid) end
function onCreatureDisappear(cid) npcHandler:onCreatureDisappear(cid) end
function onCreatureSay(cid, type, msg) npcHandler:onCreatureSay(cid, type, msg) end
function onThink() npcHandler:onThink() end

local pos = Position(3115, 3204, 7)
local items = {
    13063,
    13064,
    13065,
    13066,
    13067,
    13068,
    13069,
}


function creatureSayCallback(cid, type, msg)
    if not npcHandler:isFocused(cid) then return false end

    local player = Player(cid)
    local hasEnoughItems = true
    for _, itemID in ipairs(items) do
        if player:getItemCount(itemID) < 1 then
            hasEnoughItems = false
            break
        end
    end

    if msgcontains(msg, 'yes') and hasEnoughItems then
        local position = player:getPosition()
        selfSay('Thank you, you can pass.', cid)
        player:setStorageValue(storageId, 1)

        for _, itemID in ipairs(items) do
            player:removeItem(itemID, 1)
        end
        
        player:teleportTo(pos)
        position:sendMagicEffect(11)
        npcHandler.topic[cid] = 0
    else
        selfSay("You don't have the necessary items, you need all seven dragon balls.", cid)
    end
    return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())

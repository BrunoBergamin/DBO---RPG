local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)

function onCreatureAppear(cid) npcHandler:onCreatureAppear(cid) end
function onCreatureDisappear(cid) npcHandler:onCreatureDisappear(cid) end
function onCreatureSay(cid, type, msg) npcHandler:onCreatureSay(cid, type, msg) end
function onThink() npcHandler:onThink() end

local items = {
    5944,
    11215,
}

local storageId = 80001
function creatureSayCallback(cid, type, msg)
    if not npcHandler:isFocused(cid) then return false end

    local player = Player(cid)
    local hasEnoughItems = true
    if player:getStorageValue(storageId) ~= 1 then
        for _, itemID in ipairs(items) do
            if player:getItemCount(itemID) < 50 then
                hasEnoughItems = false
                break
            end
        end

        if msgcontains(msg, 'yes') and hasEnoughItems then
            selfSay('Thank you, take your radar.', cid)
            player:setStorageValue(storageId, 1)

            for _, itemID in ipairs(items) do
                player:removeItem(itemID, 50)
            end

            player:addItem(13062, 1)
            npcHandler.topic[cid] = 0
        else
            selfSay("You don't have the necessary items, you need 50 metal spikes and 50 soul orbs.", cid)
        end
    else
        selfSay("I have nothing to do with you.", cid)
    end
    return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())

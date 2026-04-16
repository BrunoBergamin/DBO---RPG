local itemTroca = 12983
local itemNovo = 12990
local money = 20000
local storage = 9000

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)

function onCreatureAppear(cid) npcHandler:onCreatureAppear(cid) end
function onCreatureDisappear(cid) npcHandler:onCreatureDisappear(cid) end
function onCreatureSay(cid, type, msg) npcHandler:onCreatureSay(cid, type, msg) end
function onThink() npcHandler:onThink() end

function creatureSayCallback(cid, type, msg)
    if not npcHandler:isFocused(cid) then return false end

    local player = Player(cid)


    if player:getStorageValue(storage) ~= 1 then
        if msgcontains(msg, 'yes') and player:getItemCount(itemTroca) >= 5 then
            if player:getMoney() >= money then
                player:addItem(itemNovo, 1)
                player:removeItem(itemTroca, 5)
                player:removeMoney(money)
                player:setStorageValue(storage, 1)
            else
                selfSay("you don't have 2 golds.", cid)
            end
        else
            selfSay("you don't have 5 black papers.", cid)
        end
    else
        selfSay("You've already made this switch.", cid)
    end
    return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())

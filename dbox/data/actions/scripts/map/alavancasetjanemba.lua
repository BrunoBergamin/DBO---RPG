local money = 29600 -- 2 gold e 96 dollars
local level = 300
local pos = Position(1029, 811, 8)

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if player:getMoney() >= money then
        if player:getLevel() >= level then
            player:removeMoney(money)
            player:teleportTo(pos)
        else
            player:sendTextMessage(MESSAGE_INFO_DESCR, "you don't have level. you need level 300.")
        end
    else
        player:sendTextMessage(MESSAGE_INFO_DESCR, "you don't have money. you need 2 gold and 96 dollars.")
    end
    return true
end
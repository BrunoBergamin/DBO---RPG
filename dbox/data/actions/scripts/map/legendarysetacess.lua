local level = 500
local money = 100000
local itemId = 13054
local newPosition = Position(4537, 2831, 7)

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if not player then return false end

    if player:getMoney() >= money then
        if player:getLevel() >= level then
            if player:getItemCount(itemId) >= 1 then
                player:removeMoney(money)
                player:teleportTo(newPosition)
                player:getPosition():sendMagicEffect(11)
                player:removeItem(itemId, 1)
            else
                player:sendTextMessage(MESSAGE_INFO_DESCR, "You do not have access to the Legendary Set quest.")
            end
        else
            player:sendTextMessage(MESSAGE_INFO_DESCR, "You do not have a minimum level required, you need level " .. level .. " to do this action.")
        end
    else
        player:sendTextMessage(MESSAGE_INFO_DESCR, "You don't have 10 gold.")
    end
end
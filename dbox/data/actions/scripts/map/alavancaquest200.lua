local level = 150
local money = 3000

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if not player then return false end

    if player:getMoney() >= money then
        if player:getLevel() >= level then
            local newPosition = Position(1540, 538, 7)
            player:removeMoney(money)
            player:teleportTo(newPosition)
            player:getPosition():sendMagicEffect(11)
        else
            player:sendTextMessage(MESSAGE_INFO_DESCR, "You do not have a minimum level required, you need level 150 to do this action.")
        end
    else
        player:sendTextMessage(MESSAGE_INFO_DESCR, "You don't have 30 dollars.")
    end
end
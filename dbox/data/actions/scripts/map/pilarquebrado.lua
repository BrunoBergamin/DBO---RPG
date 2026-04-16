local level = 50
local money = 300

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if not player then return false end

    if player:getMoney() >= money then
        if player:getLevel() >= level then
            local newPosition = {x = 1450, y = 653, z = 7}
            player:removeMoney(money)
            player:teleportTo(newPosition)
            player:getPosition():sendMagicEffect(11)
        else
            player:sendTextMessage(MESSAGE_INFO_DESCR, "You do not have a minimum level required, you need level 50 to do this action.")
        end
    else
        player:sendTextMessage(MESSAGE_INFO_DESCR, "You don't have 3 dollars.")
    end
end
local days = 30
local itemId = 13056

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    local position = player:getPosition()
    if player:getItemCount(itemId) >= 1 then
        player:addPremiumDays(days)
        player:removeItem(itemId, 1)
        player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Congratulations, you purchased " .. days .." VIP days.")
        position:sendMagicEffect(31)
    end
	return true
end

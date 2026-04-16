local stamina = 42 * 60

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if player:getStamina() >= stamina then
        player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Your Stamina is full.")
    else
        player:setStamina(stamina)
        player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "you filled your stamina.")
        player:getPosition():sendMagicEffect(CONST_ME_MAGIC_RED)
        item:remove(1)
    end
return true
end
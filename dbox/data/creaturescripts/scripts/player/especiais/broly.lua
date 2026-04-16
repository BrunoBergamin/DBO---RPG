local storage = 40009

function onHealthChange(creature, attacker, primaryDamage, primaryType, secondaryDamage, secondaryType, origin)
    local player = Player(creature)
    if player and player:getStorageValue(storage) == 1 then
        local position = player:getPosition()
        position:sendMagicEffect(191)
        player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Blocked!")
        player:say('MISS!', TALKTYPE_MONSTER_SAY)
        return 0, primaryType, 0, secondaryType
    end

    return primaryDamage, primaryType, secondaryDamage, secondaryType
end
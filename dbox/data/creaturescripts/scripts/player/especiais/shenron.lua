local storageDead = 40008

function onHealthChange(creature, attacker, primaryDamage, primaryType, secondaryDamage, secondaryType, origin)
    local player = Player(creature)
    if player and player:getStorageValue(storageDead) == 1 then
        if player:getHealth() - primaryDamage < 0 then
            player:setHealth(1)
            if player:getHealth() <= 1 then
                player:setHealth(player:getMaxHealth())
                player:setStorageValue(storageDead, -1)
                local position = player:getPosition()
                position:sendMagicEffect(81)
                player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "you revived!")
            end
            return 0, primaryType, 0, secondaryType
        end
    end

    return primaryDamage, primaryType, secondaryDamage, secondaryType
end
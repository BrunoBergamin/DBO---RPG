local storage = 30023

function onHealthChange(creature, attacker, primaryDamage, primaryType, secondaryDamage, secondaryType, origin)
    local player = Player(creature)
    if player and player:getStorageValue(storage) ~= 4 then
        return primaryDamage / 1.3, primaryType, secondaryDamage / 1.3, secondaryType
    end
    return primaryDamage, primaryType, secondaryDamage, secondaryType
end
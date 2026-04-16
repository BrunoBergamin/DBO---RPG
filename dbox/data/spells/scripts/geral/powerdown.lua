function onCastSpell(player, variant)
    position = player:getPosition() 
    if player:getMana() > 1 then
        player:addManaSpent(player:getMana())
        player:addMana(-player:getMana())
        position:sendMagicEffect(13)
    end
    return true
end
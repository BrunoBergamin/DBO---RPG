function onSay(player, words, param)
    local mana = player:getMana()
    player:addManaSpent(mana)
    player:addMana(-mana)
    player:say("powerdown")
    return false
end
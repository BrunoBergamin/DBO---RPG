function onCastSpell(creature)
    local monsterSummon = "Clone Kuririn"
    local maxSummons = 4
    local summonsPlayer = creature:getSummons()
    local hasSummon = false

    if #summonsPlayer > 0 then
        for _, summonID in ipairs(summonsPlayer) do
            if string.lower(getCreatureName(summonID)) == string.lower(monsterSummon) then
                hasSummon = true
                break
            end
        end
    end

    if #summonsPlayer < maxSummons and not hasSummon then
        for i = 1, maxSummons - #summonsPlayer do
            local position = creature:getPosition()
            position.x = position.x + math.random(-4, 4)
            position.y = position.y + math.random(-4, 4)

            local mid = Game.createMonster(monsterSummon, position)
            local player = Player(creature)
            if mid then
                creature:addSummon(mid)
                mid:setOutfit(player:getOutfit())
                mid:canAccessPz(true)
                addEvent(removeSummon, 5 * 1500, mid:getId())
            end
        end
    end

    return true
end

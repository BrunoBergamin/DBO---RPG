local timeMonster = 120
local storage = 50005

function onCastSpell(creature)
    local player = Player(creature)
    if not player then
        return false
    end

    if player:getStorageValue(storage) >= os.time() then
        local remainingTime = player:getStorageValue(storage) - os.time()
        player:sendTextMessage(MESSAGE_STATUS_SMALL, "You are exhausted")
        return false
    end

    local summonName = "Janemba Summon"
    local maxSummons = 2
    local summonsPlayer = creature:getSummons()
    local hasSummon = false

    if #summonsPlayer > 0 then
        for _, summonID in ipairs(summonsPlayer) do
            if string.lower(getCreatureName(summonID)) == string.lower(summonName) then
                hasSummon = true
                break
            end
        end
    end

    if #summonsPlayer < maxSummons and not hasSummon then
        for i = 1, maxSummons - #summonsPlayer do
            local mid = Game.createMonster(summonName, creature:getPosition())
            if mid then
                creature:addSummon(mid)
				addEvent(removeSummon, timeMonster * 1000, mid:getId())
				Creature:canAccessPz(mid)
            end
        end
    elseif hasSummon then
        player:sendCancelMessage("Have you already invoked: " .. summonName .. ".")
        return false
    end

    player:setStorageValue(storage, os.time() + 30)
    return true
end

local storage = 40006
local timeSpell = 120

local condition = Condition(CONDITION_ATTRIBUTES)
condition:setParameter(CONDITION_PARAM_TICKS, 30000)
condition:setParameter(CONDITION_PARAM_SKILL_AXE, 20)
condition:setParameter(CONDITION_PARAM_BUFF_SPELL, true)

local function transform(playerId, defaultLooktype)
    local player = Player(playerId)
    if not player then
        return false
    end

    local outfitConfig = { lookType = 295 }
    player:setOutfit(outfitConfig)

    player:addCondition(condition)

    for i = 1, 30 do
        addEvent(function()
            local player = Player(playerId)
            if player and player:getOutfit().lookType == 295 then
                player:getPosition():sendMagicEffect(267)
            end
        end, 1000 * i)
    end

    addEvent(function()
        local player = Player(playerId)
        if player then
            player:setOutfit({ lookType = defaultLooktype })
            player:removeCondition(CONDITION_ATTRIBUTES)
        end
    end, 30000)
end

function onCastSpell(creature, variant)
    local player = Player(creature)
    if player:getExhaustion(storage) <= 0 then
        player:setExhaustion(storage, timeSpell)

        local online = true
        if player.isOnline ~= nil then
            online = player:isOnline()
        end
        
        if online then
            local defaultLooktype = player:getOutfit().lookType
            transform(player:getId(), defaultLooktype)
        end
    else
        player:sendTextMessage(MESSAGE_STATUS_SMALL, 'Você está exausto.')
        return false
    end
    return true
end

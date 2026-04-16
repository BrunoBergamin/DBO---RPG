local storage = 40006
local timeSpell = 60

local combat = Combat()
combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_MAGIC_BLUE)
combat:setParameter(COMBAT_PARAM_AGGRESSIVE, false)

local condition = Condition(CONDITION_ATTRIBUTES)
condition:setParameter(CONDITION_PARAM_TICKS, 15000)
condition:setParameter(CONDITION_PARAM_STAT_MAGICPOINTS, 5)
condition:setParameter(CONDITION_PARAM_SKILL_AXE, 20)
condition:setParameter(CONDITION_PARAM_SKILL_CLUB, 20)
condition:setParameter(CONDITION_PARAM_BUFF_SPELL, true)

local function transform(creatureId, defaultLooktype)
    local player = Player(creatureId)
    if not player then
        return false
    end

    local target = player:getTarget()
    if not target or not target:isCreature() then
        return false
    end

    local outfit = target:getOutfit()
    player:setOutfit(outfit)

    player:addCondition(condition)

    addEvent(function()
        local player = Player(creatureId)
        if player then
            player:setOutfit({ lookType = defaultLooktype })
            player:removeCondition(CONDITION_ATTRIBUTES)
        end
    end, 15000)
end

function onCastSpell(creature, variant)  
    local player = Player(creature)
    if player:getExhaustion(storage) <= 0 then
        player:setExhaustion(storage, timeSpell)

        local target = player:getTarget()
        if not target or not target:isCreature() then
            return false
        end

        local online = true
        if player.isOnline ~= nil then
            online = player:isOnline()
        end
        
        if online then
            local defaultLooktype = player:getOutfit().lookType
            addEvent(transform, 100, player:getId(), defaultLooktype)
            combat:execute(creature, variant)
        end
    else
        player:sendTextMessage(MESSAGE_STATUS_SMALL, 'You are exhausted.')
        return false
    end
    return true
end

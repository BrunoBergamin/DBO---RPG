local storage = 40003
local timeSpell = 1.5

local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
combat:setFormula(COMBAT_FORMULA_LEVELMAGIC, -10.5, -10.5, -12.5, -12.5)

local function efeito(creatureId, targetId)
    local creature = Creature(creatureId)
    local target = Creature(targetId)
    if not creature or not target then
        return
    end
    local position = target:getPosition()
    position.x = position.x 
    position.y = position.y
    position:sendMagicEffect(127)
end

function onCastSpell(creatureId, variant)
    local creature = Creature(creatureId)
    local target = creature:getTarget()

    if not creature or not creature:isPlayer() then
        return false
    end

    if creature:getExhaustion(storage) <= 0 then
        creature:setExhaustion(storage, timeSpell)

        local online = true
        if creature.isOnline ~= nil then
            online = creature:isOnline()
        end

        if online then
            for k = 1, 7 do
                addEvent(function(creatureId)
                    if creature and creature:isPlayer() then
                        local chance = math.random(1, 100)
                        if chance <= 70 then
                            randomDistanceEffect = 103
                        else
                            randomDistanceEffect = 104
                        end
                        combat:setParameter(COMBAT_PARAM_DISTANCEEFFECT, randomDistanceEffect)
                        combat:execute(creature, variant)
                        efeito(creature:getId(), target:getId())
                    end
                end, 1 + ((k-1) * 225), creature:getId())
            end
        end

    else
        creature:sendTextMessage(MESSAGE_STATUS_SMALL, 'You are exhausted.')
        return false
    end
    return true
end
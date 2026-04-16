local storage = 40002
local timeSpell = 3

local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
combat:setParameter(COMBAT_PARAM_DISTANCEEFFECT, 107)

local combat2 = Combat()
combat2:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
combat2:setFormula(COMBAT_FORMULA_LEVELMAGIC, -25, -25, -28, -28)

local function efeit1(creatureId, targetId)
    local creature = Creature(creatureId)
    local target = Creature(targetId)
    if not creature or not target then
        return
    end
    local position = target:getPosition()
    position.x = position.x + 1
    position.y = position.y + 1
    position:sendMagicEffect(196)
end

local function efeit2(creatureId, targetId)
    local creature = Creature(creatureId)
    local target = Creature(targetId)
    if not creature or not target then
        return
    end
    local position = target:getPosition()
    position.x = position.x + 2
    position.y = position.y + 2
    position:sendMagicEffect(300)
end

function onCastSpell(creatureId, variant)
    local creature = Creature(creatureId)
    if not creature or not creature:isPlayer() then
        return false
    end
    if creature:getExhaustion(storage) <= 0 then
		creature:setExhaustion(storage, timeSpell)
        
        local target = creature:getTarget()
		if not target then return false end

        local online = true
        if creature.isOnline ~= nil then
            online = creature:isOnline()
        end

        if online then
            addEvent(function(creatureId)
                if creature and creature:isPlayer() then
                    combat:execute(creature, variant)
                    combat2:execute(creature, variant)
                    efeit1(creature:getId(), target:getId())
                end
            end, 0, creature:getId())

            addEvent(function(creatureId)
                if creature and creature:isPlayer() then
                    combat:execute(creature, variant)
                    combat2:execute(creature, variant)
                    efeit2(creature:getId(), target:getId())
                end
            end, 300, creature:getId())
        end
    else
		creature:sendTextMessage(MESSAGE_STATUS_SMALL,'You are exausted.')
		return false
	end
    return true
end
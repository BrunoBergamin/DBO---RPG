local storage = 40003
local timeSpell = 1.5

local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
combat:setParameter(COMBAT_PARAM_DISTANCEEFFECT, 125)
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
    position:sendMagicEffect(128)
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
                    local creature = Creature(creatureId)
                    if creature and creature:isPlayer() then
                        combat:execute(creature, variant)
                        efeito(creature:getId(), target:getId())
                    end
                end, 1 + ((k-1) * 200), creature:getId())
            end
        end

	else
		creature:sendTextMessage(MESSAGE_STATUS_SMALL,'You are exausted.')
		return false
	end
    return true
end
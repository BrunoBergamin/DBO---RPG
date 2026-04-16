local storage = 40006
local timeSpell = 30

local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
combat:setParameter(COMBAT_PARAM_DISTANCEEFFECT, 107)
combat:setFormula(COMBAT_FORMULA_LEVELMAGIC, -30, -30, -35, -35)

local function castSpellEvent(creatureId, variant, targetId)
    local creature = Creature(creatureId)
    local target = Creature(targetId)
    if not creature or not target then
        return
    end
    combat:execute(creature, variant)
    local position = target:getPosition()
    position.x = position.x
    position.y = position.y
    position:sendMagicEffect(195)
    
    local maxHealth = target:getMaxHealth()
    local healingAmount = math.floor(maxHealth * 0.2)
    creature:addHealth(healingAmount)
end

function onCastSpell(creature, variant)
     if creature:getExhaustion(storage) <= 0 then
		creature:setExhaustion(storage, timeSpell)
        
        local online = true
        if creature.isOnline ~= nil then
            online = creature:isOnline()
        end
        
        if online then

            local target = creature:getTarget()
            if not target then return false end
            
            addEvent(function()
                castSpellEvent(creature:getId(), variant, target:getId())
            end, 0)
        end
    else
		creature:sendTextMessage(MESSAGE_STATUS_SMALL,'You are exausted.')
		return false
	end
    return true
end
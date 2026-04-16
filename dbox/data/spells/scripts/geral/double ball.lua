local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
combat:setParameter(COMBAT_PARAM_EFFECT, 49)
combat:setParameter(COMBAT_PARAM_DISTANCEEFFECT, 126)
combat:setFormula(COMBAT_FORMULA_LEVELMAGIC, 0, 0, -3, -4)

local function dano(creature, variant)
    combat:execute(creature, variant)
end

function onCastSpell(creature, variant)
    if not creature or not creature:isPlayer() then
        return false
    end
	
    local online = true
    if creature.isOnline ~= nil then
        online = creature:isOnline()
    end
	
    if online then
        for k = 1, 2 do
            addEvent(function(creatureId)
                local creature = Creature(creatureId)
                if creature and creature:isPlayer() then
                    dano(creature, variant)
                end
            end, 1 + ((k-1) * 225), creature:getId())
        end
    end
	
    return true
end
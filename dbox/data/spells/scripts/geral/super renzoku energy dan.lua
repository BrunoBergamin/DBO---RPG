local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
combat:setParameter(COMBAT_PARAM_EFFECT, 60)
combat:setParameter(COMBAT_PARAM_DISTANCEEFFECT, 14)
combat:setFormula(COMBAT_FORMULA_LEVELMAGIC, -2, 0, -3, 0)

local function dano(creature, variant)
    combat:execute(creature, variant)
end

function onCastSpell(creature, variant)
    if not creature or not creature:isPlayer() then
        return false
    end
	
	dano(creature, variant)
    return true
end
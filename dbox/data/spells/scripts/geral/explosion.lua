local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
combat:setParameter(COMBAT_PARAM_EFFECT, 6)
combat:setParameter(COMBAT_PARAM_DISTANCEEFFECT, CONST_ANI_EXPLOSION)
combat:setArea(createCombatArea(AREA_SQUARE1X1))
combat:setFormula(COMBAT_FORMULA_LEVELMAGIC, -3, 0, -5, 0)

function onCastSpell(creature, variant, isHotkey)
	return combat:execute(creature, variant)
end

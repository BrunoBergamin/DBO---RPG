local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
combat:setParameter(COMBAT_PARAM_EFFECT, 195)
combat:setArea(createCombatArea(AREA_CIRCLE3X3))
combat:setFormula(COMBAT_FORMULA_LEVELMAGIC, -50, 50, -55, 55)

function onCastSpell(creature, variant, isHotkey)
	return combat:execute(creature, variant)
end

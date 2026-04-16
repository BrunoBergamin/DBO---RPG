local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
combat:setParameter(COMBAT_PARAM_EFFECT, 21)
combat:setParameter(COMBAT_PARAM_DISTANCEEFFECT, 63)

function onGetFormulaValues(player, level, magicLevel)
end

combat:setCallback(CALLBACK_PARAM_LEVELMAGICVALUE, "onGetFormulaValues")

function onCastSpell(creature, variant)
	creature:say('Namek Attack', TALKTYPE_MONSTER_SAY)
	return combat:execute(creature, variant)
end

local storage = 40001
local timeSpell = 2

local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_HEALING)
combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_MAGIC_BLUE)
combat:setParameter(COMBAT_PARAM_DISPEL, CONDITION_PARALYZE)
combat:setParameter(COMBAT_PARAM_AGGRESSIVE, false)
combat:setFormula(COMBAT_FORMULA_HEALING, 15, 15, 20, 20)

function onCastSpell(creature, variant)
	if creature:getExhaustion(storage) <= 0 then
		creature:setExhaustion(storage, timeSpell)
		return combat:execute(creature, variant)
	else
		creature:sendTextMessage(MESSAGE_STATUS_SMALL,'You are exausted.')
		return false
	end
	return true
end

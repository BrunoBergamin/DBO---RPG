local storage = 40000
local timeSpell = 1.8

local combat = Combat()
combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_MAGIC_GREEN)
combat:setParameter(COMBAT_PARAM_AGGRESSIVE, false)

local condition = Condition(CONDITION_HASTE)
condition:setParameter(CONDITION_PARAM_TICKS, 33000)
condition:setFormula(1, -22, 1, -24)
combat:addCondition(condition)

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
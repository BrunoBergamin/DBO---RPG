local storage = 40001
local timeSpell = 2

local combat = Combat()
combat:setParameter(COMBAT_PARAM_EFFECT, 201)
combat:setParameter(COMBAT_PARAM_AGGRESSIVE, false)

local condition = Condition(CONDITION_MANASHIELD)
condition:setParameter(CONDITION_PARAM_TICKS, 30000)
combat:addCondition(condition)

function onCastSpell(creature, variant)
	if creature:getExhaustion(storage) <= 0 then
		creature:setExhaustion(storage, timeSpell)
		combat:execute(creature, variant)
	else
		creature:sendTextMessage(MESSAGE_STATUS_SMALL,'You are exausted.')
		return false
	end
	return true
end

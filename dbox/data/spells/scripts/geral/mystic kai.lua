local storage = 40001
local timeSpell = 2

local combat = Combat()
combat:setParameter(COMBAT_PARAM_EFFECT, 3)
combat:setParameter(COMBAT_PARAM_AGGRESSIVE, false)

function onCastSpell(creature, variant)
	if creature:getExhaustion(storage) <= 0 then
		creature:setExhaustion(storage, timeSpell)
		creature:removeCondition(CONDITION_MANASHIELD)
		combat:execute(creature, variant)
	else
		creature:sendTextMessage(MESSAGE_STATUS_SMALL,'You are exausted.')
		return false
	end
	return true
end

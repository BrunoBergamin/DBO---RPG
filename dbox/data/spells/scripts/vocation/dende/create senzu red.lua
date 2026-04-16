local storage = 40006
local timeSpell = 30

function onCastSpell(creature, variant)
    if creature:getExhaustion(storage) <= 0 then
		creature:setExhaustion(storage, timeSpell)
		creature:conjureItem(0, 12989, 2, CONST_ME_MAGIC_BLUE)
	else
		creature:sendTextMessage(MESSAGE_STATUS_SMALL,'You are exausted.')
		return false
	end
	return true
end

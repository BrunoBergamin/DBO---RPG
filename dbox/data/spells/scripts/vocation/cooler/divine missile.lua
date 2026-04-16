local storage = 40006
local timeSpell = 30

local combat = Combat()
combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_MAGIC_RED)

local condition = Condition(CONDITION_PARALYZE)
condition:setParameter(CONDITION_PARAM_TICKS, 20000)
condition:setFormula(-1, 220, -1, 220)
combat:addCondition(condition)

function onCastSpell(creature, variant, isHotkey)

    if creature:getExhaustion(storage) <= 0 then
		creature:setExhaustion(storage, timeSpell)
        if not combat:execute(creature, variant) then
            return false
        end

	creature:getPosition():sendMagicEffect(CONST_ME_MAGIC_GREEN)
    else
        creature:sendTextMessage(MESSAGE_STATUS_SMALL,'You are exausted.')
        return false
    end
	return true
end
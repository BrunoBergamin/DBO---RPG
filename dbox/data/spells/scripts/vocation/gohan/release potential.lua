local storage = 40006
local timeSpell = 80

local combat = Combat()
combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_MAGIC_BLUE)
combat:setParameter(COMBAT_PARAM_AGGRESSIVE, false)

local condition = Condition(CONDITION_ATTRIBUTES)
condition:setParameter(CONDITION_PARAM_TICKS, 30000)
condition:setParameter(CONDITION_PARAM_STAT_MAGICPOINTS, 4)
condition:setParameter(CONDITION_PARAM_BUFF_SPELL, true)

combat:addCondition(condition)

local function eventRegeneration(playerId, seconds)
    local player = Player(playerId)
    if seconds > 0 and player then
        player:addHealth(2000)
        player:addMana(2000)
		local position = player:getPosition()
		position.x = position.x
		position.y = position.y
		position:sendMagicEffect(231)
        addEvent(eventRegeneration, 1000, playerId, seconds - 1)
    end
end

function onCastSpell(creature, variant)
    local player = Player(creature)

    if creature:getExhaustion(storage) <= 0 then
        creature:setExhaustion(storage, timeSpell)
        if player then
            local healthPercent = (player:getHealth() / player:getMaxHealth()) * 100

            if healthPercent < 40 then
                creature:setExhaustion(storage, timeSpell)
                addEvent(eventRegeneration, 0, creature:getId(), 30)
            else
                player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Your life must be less than 40%.")
                return false
            end
        else
            creature:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, 'Invalid player.')
            return false
        end
    else
        creature:sendTextMessage(MESSAGE_STATUS_SMALL, 'You are exhausted.')
        return false
    end
    return combat:execute(creature, variant)
end

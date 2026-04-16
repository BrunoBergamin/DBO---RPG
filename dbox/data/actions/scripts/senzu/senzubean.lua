local storage = 75000
local time = 2.0
local life = 100000
local mana = 100000

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if not player then return false end
    local creature = Creature(player)
	if player:getExhaustion(storage) <= 0 then
		player:setExhaustion(storage, time)
    
        player:addHealth(life)
        player:addMana(mana)
        creature:say("Aaahhh! this is amazing!", TALKTYPE_ORANGE_1)
        toPosition:sendMagicEffect(14)
		item:remove(1)

    else
        player:sendTextMessage(MESSAGE_STATUS_SMALL,'You are exausted.')
		return false
	end
    return true
end

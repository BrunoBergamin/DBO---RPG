local storage = 75000
local time = 3.0
local life = 5000
local mana = 5000

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if not player then return false end
    local creature = Creature(player)
	if player:getExhaustion(storage) <= 0 then
		player:setExhaustion(storage, time)
    
        player:addHealth(life)
        player:addMana(mana)
        creature:say("Aaahhh! Much better!", TALKTYPE_ORANGE_1)
        toPosition:sendMagicEffect(14)

    else
        player:sendTextMessage(MESSAGE_STATUS_SMALL,'You are exausted.')
		return false
	end
    return true
end

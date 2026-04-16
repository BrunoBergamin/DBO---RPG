local storage = 75002
local valor = 10000
local time = 1.5


function onSay(player, words, param)
	if player:getExhaustion(storage) <= 0 then
		player:setExhaustion(storage, time)

		if player:hasBlessing(1) then
			player:say("You already possess this blessing.", TALKTYPE_MONSTER_SAY)
			return false
		end
		if player:getMoney() >= valor then
			player:addBlessing(1)
			player:addBlessing(2)
			player:addBlessing(3)
			player:addBlessing(4)
			player:addBlessing(5)
			player:removeMoney(valor)
			player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "you bought it bless.")
		else
			player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "You don't have 1 gold to buy !bless.")
		end
	else
		player:sendTextMessage(MESSAGE_STATUS_SMALL, "You are exausted.")
	end
	return false
end

local speed = TalkAction("!attackspeed")

function speed.onSay(player, words, param)
    if not player then
        print("Error: Player is nil.")
        return false
    end

    local speedattack = player:getSkillLevel(SKILL_FIST)
    local message = "Your attack speed is "

    if speedattack < 10 then
        message = message .. "2000 ms."
    elseif speedattack >= 10 and speedattack < 20 then
        message = message .. "1800 ms."
    elseif speedattack >= 20 and speedattack < 40 then
        message = message .. "1600 ms."
    elseif speedattack >= 40 and speedattack < 50 then
        message = message .. "1400 ms."
    elseif speedattack >= 50 and speedattack < 60 then
        message = message .. "1300 ms."
    elseif speedattack >= 60 and speedattack < 70 then
        message = message .. "1200 ms."
    elseif speedattack >= 70 and speedattack < 80 then
        message = message .. "1000 ms."
    elseif speedattack >= 80 and speedattack < 90 then
        message = message .. "900 ms."
    elseif speedattack >= 90 and speedattack < 100 then
        message = message .. "800 ms."
    elseif speedattack >= 100 and speedattack < 110 then
        message = message .. "700 ms."
    elseif speedattack >= 110 and speedattack < 120 then
        message = message .. "500 ms."
    else
        message = message .. "500 ms."
    end

    player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, message)
end

speed:register()

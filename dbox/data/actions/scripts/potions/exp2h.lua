local boostStorage = 75003

local function formatTime(seconds)
    local hours = math.floor(seconds / 3600)
    local minutes = math.floor((seconds % 3600) / 60)
    local seconds = seconds % 60

    local timeString = ""
    if hours > 0 then
        timeString = timeString .. hours .. "h "
    end
    if minutes > 0 then
        timeString = timeString .. minutes .. "m "
    end
    if seconds > 0 then
        timeString = timeString .. seconds .. "s"
    end

    return timeString
end

function onUse(cid, item, fromPosition, itemEx, toPosition)
    local player = Player(cid)
    local boostDuration = 2 * 60 * 60

    if tonumber(player:getStorageValue(boostStorage)) > tonumber(os.time()) then
        local remainingTime = player:getStorageValue(boostStorage) - os.time()
        local formattedTime = formatTime(remainingTime)
        player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "You already have an XP boost active. Time remaining: " .. formattedTime)
        return false
    end

    local newBoostEnd = os.time() + boostDuration

    player:setStorageValue(boostStorage, newBoostEnd)
    local formattedDuration = formatTime(boostDuration)
    player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Congratulations, you activated an XP bonus for " .. formattedDuration .. "!")
    local position = player:getPosition()
    position:sendMagicEffect(CONST_ME_FIREWORK_RED)
    item:remove(1)
    return true
end

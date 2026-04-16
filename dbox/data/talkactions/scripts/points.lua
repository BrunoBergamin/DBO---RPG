function string:firstToUpper()
    return self:gsub("^%l", string.upper)
end

local function ensureShopAccount(accountId)
    local resultId = db.storeQuery('SELECT `id` FROM `znote_accounts` WHERE `account_id` = ' .. accountId .. ' LIMIT 1;')
    if resultId == false then
        db.query("INSERT INTO `znote_accounts` (`account_id`, `ip`, `created`, `points`, `cooldown`, `active`, `active_email`, `activekey`, `flag`) VALUES (" .. accountId .. ", 0, UNIX_TIMESTAMP(), 0, 0, 1, 1, 0, 'br')")
        return
    end

    result.free(resultId)
end

local function getShopPoints(accountId)
    local premiumPoints = 0
    local websitePoints = 0

    local resultId = db.storeQuery('SELECT `premium_points` FROM `accounts` WHERE `id` = ' .. accountId .. ' LIMIT 1;')
    if resultId ~= false then
        premiumPoints = result.getDataInt(resultId, "premium_points")
        result.free(resultId)
    end

    local websiteResult = db.storeQuery('SELECT `points` FROM `znote_accounts` WHERE `account_id` = ' .. accountId .. ' LIMIT 1;')
    if websiteResult ~= false then
        websitePoints = result.getDataInt(websiteResult, "points")
        result.free(websiteResult)
    end

    return math.max(premiumPoints, websitePoints)
end

local function setShopPoints(accountId, points)
    ensureShopAccount(accountId)
    db.query("UPDATE `accounts` SET `premium_points` = " .. points .. " WHERE `id` = " .. accountId)
    db.query("UPDATE `znote_accounts` SET `points` = " .. points .. " WHERE `account_id` = " .. accountId)
end

function onSay(player, words, param)
    local split = param:splitTrimmed(",")
    if param == '' then
        doPlayerSendTextMessage(player, MESSAGE_STATUS_CONSOLE_BLUE, "Missing params.")
        return true
    end

    local command = split[1]
    if not command or not isInArray({"add", "remove"}, command:lower()) then
        doPlayerSendTextMessage(player, MESSAGE_STATUS_CONSOLE_BLUE, "Wrong usage, type '/points add, Isac, 500' or '/points remove, Isac, 500'")
        return true
    end
    
    local name, accountId = split[2], nil
    local resultId = db.storeQuery('SELECT `account_id` FROM `players` WHERE `name` = ' .. db.escapeString(name) .. ' LIMIT 1;')
    if resultId ~= false then
        accountId = result.getDataInt(resultId, "account_id")
        result.free(resultId)
    end

    if not accountId then
        doPlayerSendTextMessage(player, MESSAGE_STATUS_CONSOLE_BLUE, "Player with this name doesn't exsist.")
        return true
    end

    local points = split[3]
    if not points or not isNumber(points) then
        doPlayerSendTextMessage(player, MESSAGE_STATUS_CONSOLE_BLUE, "Missing ammount of points.")
        return true
    end
    
    local target = Player(name)
    command = command:lower()
    local currentPoints = getShopPoints(accountId)
    if command == "add" then
        local newPoints = currentPoints + points
        setShopPoints(accountId, newPoints)

        doPlayerSendTextMessage(player, MESSAGE_STATUS_CONSOLE_ORANGE, string.format("You have added %s shop points to %s.", points, name:firstToUpper()))
        if target ~= nil then
            doPlayerSendTextMessage(target, MESSAGE_STATUS_CONSOLE_ORANGE, string.format("You have got %s shop points from %s.", points, player:getName()))
        end
    elseif command == "remove" then
        local newPoints = math.max(0, currentPoints - points)
        setShopPoints(accountId, newPoints)

        doPlayerSendTextMessage(player, MESSAGE_STATUS_CONSOLE_ORANGE, string.format("You have removed %s shop points from %s.", newPoints == 0 and "all" or points, name))
        if target ~= nil then
            doPlayerSendTextMessage(target, MESSAGE_STATUS_CONSOLE_ORANGE, string.format("Your %s shop points have been removed by %s.", newPoints == 0 and "all" or points, player:getName()))
        end
    end
 
    return true
end
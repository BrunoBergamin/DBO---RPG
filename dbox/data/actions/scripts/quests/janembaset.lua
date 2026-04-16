local rewardTable = {
    {itemId = 13010, count = 1},
    {itemId = 13011, count = 1},
    {itemId = 13012, count = 1},
    {itemId = 13013, count = 1}
}

local playeraddexp = 600000
local storage = 60013

function onUse(player, item, fromPosition, target, toPosition, isHotkey)


    if player:getStorageValue(storage) < 1 then
        local totalWeight = 0
        for _, reward in ipairs(rewardTable) do
            totalWeight = totalWeight + ItemType(reward.itemId):getWeight(reward.count)
        end
        if player:getFreeCapacity() >= totalWeight then
            for _, reward in ipairs(rewardTable) do
                player:addItem(reward.itemId, reward.count)
                player:addExperience(playeraddexp)
            end
            
            player:sendTextMessage(MESSAGE_INFO_DESCR, "You have received a reward.")
            player:setStorageValue(storage, 1)
            return true
        else
            player:sendTextMessage(MESSAGE_INFO_DESCR, "You do not have enough capacity to carry the reward.")
            return true
        end
    else
        player:sendTextMessage(MESSAGE_INFO_DESCR, "Chest is empty.")
        return true
    end
end

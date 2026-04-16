local vocation = 440
local vocationRB = 450

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if player:getStorageValue(30023) ~= 4 then
        player:setVocation(vocation)
        item:remove(1)
        player:remove()
    elseif player:getStorageValue(30023) == 4 then
        player:setVocation(vocationRB)
        item:remove(1)
        player:remove()
    end
    return true
end

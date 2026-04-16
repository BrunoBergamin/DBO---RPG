local storage = 40006
local timeSpell = 45
local storageImune = 40009

function onCastSpell(creature, variant)
    local player = Player(creature)
    if player:getExhaustion(storage) <= 0 then
        player:setExhaustion(storage, timeSpell)

        player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Imortal Ativado!")
        player:setStorageValue(storageImune, 1)

        addEvent(function(creatureId)
            local creature = Player(creatureId)
            if creature and creature:isPlayer() then
                if player:getStorageValue(storageImune) == 1 then
                    player:setStorageValue(storageImune, -1)
                    player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Imortal Desativada!")
                end
            end
        end, 2000, creature:getId())
    else
        player:sendTextMessage(MESSAGE_STATUS_SMALL, 'Você está exausto.')
        return false
    end
    return true
end

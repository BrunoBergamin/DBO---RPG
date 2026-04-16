local rewards = {
    [100] = {storage = 39002,
        [1] = {{2160, 2}}
    },
    [200] = {storage = 39003,
        [1] = {{2160, 2}}
    },
    [300] = {storage = 39004,
        [1] = {{2160, 2}}
    },
    [400] = {storage = 39005,
        [1] = {{2160, 2}}
    },
    [500] = {storage = 39006,
        [1] = {{2160, 10}}
    },
    [600] = {storage = 39007,
        [1] = {{2160, 10}}
    },
}

local magicEffect_reward = 14

function onAdvance(player, skill, oldlevel, newlevel)
    if skill ~= SKILL_LEVEL then return true end
    for i, v in pairs(rewards) do
        if player:getLevel() >= i and player:getStorageValue(rewards[i].storage) == -1 then
            for k = 1, #rewards[i] do
                for j = 1, #rewards[i][k] do
                    player:addItem(rewards[i][k][j][1], rewards[i][k][j][2])
                end
            end

            player:setStorageValue(rewards[i].storage, 1)
            player:sendTextMessage(MESSAGE_STATUS_CONSOLE_ORANGE, "Congratulations, you have reached level " .. i .. " and received your rewards.")
            player:getPosition():sendMagicEffect(magicEffect_reward)
        end
    end
    return true
end

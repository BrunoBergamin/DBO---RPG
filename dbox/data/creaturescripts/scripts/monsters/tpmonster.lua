local portalId, t = 1387,
{
    ["boss vegetto"] = {
        message = "You killed a Boss Vegetto!",
        config = {
            createPos = Position(1750, 384, 13),
            toPos = Position(1793, 372, 13),
            portalTime = 1, --minutes
            storage = 800
        }
    },
    ["boss vegetto furious"] = {
        message = "You killed a Boss Vegetto Furious!",
        config = {
            createPos = Position(1606, 335, 13),
            toPos = Position(1658, 336, 13),
            portalTime = 1, --minutes
            storage = 801
        }
    },
    ["boss skeleton janemba"] = {
        message = "You killed a boss skeleton janemba!",
        config = {
            createPos = Position(1076, 862, 8),
            toPos = Position(1059, 922, 8),
            portalTime = 1, --minutes
            storage = 802
        }
    },
    ["boss super kuririn"] = {
        message = "You killed a boss super kuririn!",
        config = {
            createPos = Position(4723, 2898, 7),
            toPos = Position(5033, 2682, 7),
            portalTime = 1, --minutes
            storage = 803
        }
    },
    ["boss liquir"] = {
        message = "You killed a boss liquir!",
        config = {
            createPos = Position(5178, 2689, 7),
            toPos = Position(5226, 2686, 7),
            portalTime = 1, --minutes
            storage = 804
        }
    },
    ["boss super broly"] = {
        message = "You killed a boss super broly!",
        config = {
            createPos = Position(700, 962, 9),
            toPos = Position(706, 926, 7),
            portalTime = 1, --minutes
            storage = 805
        }
    },
    ["boss supreme broly"] = {
        message = "You killed a boss supreme broly!",
        config = {
            createPos = Position(853, 858, 7),
            toPos = Position(862, 834, 7),
            portalTime = 1, --minutes
            storage = 806
        }
    },
}

local function removePortal(position)
    local portal = Tile(position):getItemById(portalId)
    if portal then
        portal:remove()
    end
end

function onKill(creature, target)
    if not target:isMonster() or target:getMaster() then
        return true
    end
   
    local player = Player(creature)
    local k = t[target:getName():lower()]
    if not k then
        return true
    end
   
    local pos, cPos = target:getPosition()
    if type(k.config.createPos) == 'table' then
        if next(k.config.createPos) == nil then
            cPos = pos
        else
            cPos = k.config.createPos
        end
    end
    local item = Game.createItem(portalId, 1, cPos)
    if item:isTeleport() then
        item:setDestination(k.config.toPos)
    end

    local pt = k.config.portalTime
    for i, damage in pairs(target:getDamageMap()) do
        local p = Player(i)
        if p then
            if p:getStorageValue(k.config.storage) < 1 then
                p:setStorageValue(k.config.storage, 1)
            end
        end
    end

    local killMessage = k.message .. " You have " .. pt .. " " .. (pt > 1 and "minutes" or "minute") .. " to escape!"
    target:say(killMessage, TALKTYPE_MONSTER_SAY, 0, 0, target:getPosition())
    addEvent(removePortal, pt * 60 * 1000, cPos)
   return true
end
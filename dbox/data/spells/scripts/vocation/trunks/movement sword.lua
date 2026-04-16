local storage = 40006
local timeSpell = 30

local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
combat:setFormula(COMBAT_FORMULA_LEVELMAGIC, -30, -30, -35, -35)

local function castSpellEvent(cid, variant)
    local creature = Creature(cid)
    if not creature then
        return
    end
    combat:execute(creature, variant)
end

local function efeit1(creatureId, targetId)
    local creature = Creature(creatureId)
    local target = Creature(targetId)
    if not creature or not target then
        return
    end
    local position = target:getPosition()
    position.x = position.x + 1
    position.y = position.y + 1
    position:sendMagicEffect(142)
end

local function falar(cid)
    local creature = Creature(cid)
    creature:say("You are Dead", TALKTYPE_MONSTER_SAY)
    addEvent(function() creature:say("hAAA", TALKTYPE_MONSTER_SAY) end, 350)
end

function onTargetCreature(player, target)
    target:setMovementBlocked(true)

    addEvent(function(targetId)
        local target = Creature(targetId)
        if not target then
            return false
        end
        target:setMovementBlocked(false)
    end, 1200, target:getId())
end

combat:setCallback(CALLBACK_PARAM_TARGETCREATURE, "onTargetCreature")

local function teleportBack(cid, startPos)
    local creature = Creature(cid)
    if creature and creature:isPlayer() then
        creature:teleportTo(startPos, false)
        local position = creature:getPosition()
        position.x = position.x
        position.y = position.y
        position:sendMagicEffect(11)
    end
end

function onCastSpell(creature, variant)
    local player = Player(creature)
    if creature:getExhaustion(storage) <= 0 then
        creature:setExhaustion(storage, timeSpell)

        local target = creature:getTarget()
        if not target or not target:isCreature() then
            return false
        end

        local startPos = creature:getPosition()

        local targetPos = target:getPosition()
        local offsetX = 0
        local offsetY = 0
        local teleportPos1 = Position(targetPos.x + offsetX - 1, targetPos.y + offsetY, targetPos.z)

        local online = true
        if creature.isOnline ~= nil then
            online = creature:isOnline()
        end

        if online then
            addEvent(falar, 0, creature:getId())

            addEvent(function(creatureId)
                local creature = Creature(creatureId)
                if creature and creature:isPlayer() then
                    creature:teleportTo(teleportPos1, false)
                    local position = creature:getPosition()
                    position.x = position.x
                    position.y = position.y
                    position:sendMagicEffect(11)
                end
            end, 425, creature:getId())

            addEvent(function(creatureId)
                local creature = Creature(creatureId)
                if creature and creature:isPlayer() then
                    efeit1(creature:getId(), target:getId())
                end
            end, 470, creature:getId())

            addEvent(castSpellEvent, 470, creature:getId(), variant)
            addEvent(teleportBack, 900, creature:getId(), startPos)
        end
    else
        creature:sendTextMessage(MESSAGE_STATUS_SMALL, 'You are exhausted.')
        return false
    end
    return true
end

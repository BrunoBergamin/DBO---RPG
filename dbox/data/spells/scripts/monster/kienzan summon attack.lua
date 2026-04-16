local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
combat:setParameter(COMBAT_PARAM_EFFECT, 49)
combat:setParameter(COMBAT_PARAM_DISTANCEEFFECT, 95)

function onGetFormulaValues(player, level, magicLevel)
end

combat:setCallback(CALLBACK_PARAM_LEVELMAGICVALUE, "onGetFormulaValues")

local function castSpellEvent(creatureId, variant)
	local creature = Creature(creatureId)
	combat:execute(creature, variant)
end

function onCastSpell(creature, variant)
    if not creature or not variant then
        return false
    end

    local creatureID = creature:getId()

    addEvent(function()
        local creature = Creature(creatureID)
        if creature then
            creature:say('Ki...', TALKTYPE_MONSTER_SAY)
        end
    end, 0)

    addEvent(function()
        local creature = Creature(creatureID)
        if creature then
            creature:say('Enn...', TALKTYPE_MONSTER_SAY)
        end
    end, 400)

    addEvent(function()
        local creature = Creature(creatureID)
        if creature then
            creature:say('Zann Attack...', TALKTYPE_MONSTER_SAY)
        end
    end, 800)

    addEvent(castSpellEvent, 1000, creature:getId(), variant)
    return true
end

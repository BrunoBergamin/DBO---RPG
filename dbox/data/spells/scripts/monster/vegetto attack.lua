local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
combat:setParameter(COMBAT_PARAM_EFFECT, 93)
combat:setParameter(COMBAT_PARAM_DISTANCEEFFECT, 44)

function onGetFormulaValues(player, level, magicLevel)
end

combat:setCallback(CALLBACK_PARAM_LEVELMAGICVALUE, "onGetFormulaValues")

function onCastSpell(creature, variant)
	creature:say('Vegetto Attack', TALKTYPE_MONSTER_SAY)

	local online = true
	if creature.isOnline ~= nil then
		online = creature:isOnline()
	end

	if online then
		addEvent(function(creatureId)
			local creature = Creature(creatureId)
			if creature then
				combat:execute(creature, variant)
			end
		end, 0, creature:getId())
		addEvent(function(creatureId)
			local creature = Creature(creatureId)
			if creature then
				combat:execute(creature, variant)
			end
		end, 300, creature:getId())
		addEvent(function(creatureId)
			local creature = Creature(creatureId)
			if creature then
				combat:execute(creature, variant)
			end
		end, 600, creature:getId())
		addEvent(function(creatureId)
			local creature = Creature(creatureId)
			if creature then
				combat:execute(creature, variant)
			end
		end, 900, creature:getId())
	end
	return true
end

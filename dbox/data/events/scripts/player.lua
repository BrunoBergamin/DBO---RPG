function Player:onLook(thing, position, distance)
    local player = Player(thing)

    local description = ""
    if hasEventCallback(EVENT_CALLBACK_ONLOOK) then
        description = EventCallback(EVENT_CALLBACK_ONLOOK, self, thing, position, distance, description)
    end
	if thing:isCreature() then
		local str = "%s\nHealth: %d / %d"
		if thing:isPlayer() and thing:getMaxMana() > 0 then
			str = string.format("%s, Mana: %d / %d", str, thing:getMana(), thing:getMaxMana())
		end
		description = string.format(str, description, thing:getHealth(), thing:getMaxHealth()) .. "."
	end
	
    if thing:isPlayer() then
        local reborn = "%s\n[Reborn] = %s"
        
        if player:getStorageValue(30023) == 4 then
            local rebornStatus = "True"
            local rebornStatusLevel = player:getStorageValue(30024)
            description = string.format(reborn, description, rebornStatus .. "\n[Reborn Level: ] " .. rebornStatusLevel .. "") .. "."
        else 
            local rebornStatusOff = "Not Reborn"
            description = string.format(reborn, description, rebornStatusOff) .. "."
        end
    end
    self:sendTextMessage(MESSAGE_INFO_DESCR, description)
end

function Player:onLookInBattleList(creature, distance)
	local description = ""
	if hasEventCallback(EVENT_CALLBACK_ONLOOKINBATTLELIST) then
		description = EventCallback(EVENT_CALLBACK_ONLOOKINBATTLELIST, self, creature, distance, description)
	end
	self:sendTextMessage(MESSAGE_INFO_DESCR, description)
end

function Player:onLookInTrade(partner, item, distance)
	local description = "You see " .. item:getDescription(distance)
	if hasEventCallback(EVENT_CALLBACK_ONLOOKINTRADE) then
		description = EventCallback(EVENT_CALLBACK_ONLOOKINTRADE, self, partner, item, distance, description)
	end
	self:sendTextMessage(MESSAGE_INFO_DESCR, description)
end

function Player:onLookInShop(itemType, count, description)
	local description = "You see " .. description
	if hasEventCallback(EVENT_CALLBACK_ONLOOKINSHOP) then
		description = EventCallback(EVENT_CALLBACK_ONLOOKINSHOP, self, itemType, count, description)
	end
	self:sendTextMessage(MESSAGE_INFO_DESCR, description)
end

function Player:onMoveItem(item, count, fromPosition, toPosition, fromCylinder, toCylinder)
	if hasEventCallback(EVENT_CALLBACK_ONMOVEITEM) then
		return EventCallback(EVENT_CALLBACK_ONMOVEITEM, self, item, count, fromPosition, toPosition, fromCylinder, toCylinder)
	end
	return true
end

function Player:onItemMoved(item, count, fromPosition, toPosition, fromCylinder, toCylinder)
	if hasEventCallback(EVENT_CALLBACK_ONITEMMOVED) then
		EventCallback(EVENT_CALLBACK_ONITEMMOVED, self, item, count, fromPosition, toPosition, fromCylinder, toCylinder)
	end
end

function Player:onMoveCreature(creature, fromPosition, toPosition)
	if hasEventCallback(EVENT_CALLBACK_ONMOVECREATURE) then
		return EventCallback(EVENT_CALLBACK_ONMOVECREATURE, self, creature, fromPosition, toPosition)
	end
	return true
end

function Player:onReportRuleViolation(targetName, reportType, reportReason, comment, translation)
	if hasEventCallback(EVENT_CALLBACK_ONREPORTRULEVIOLATION) then
		EventCallback(EVENT_CALLBACK_ONREPORTRULEVIOLATION, self, targetName, reportType, reportReason, comment, translation)
	end
end

function Player:onReportBug(message, position, category)
	if hasEventCallback(EVENT_CALLBACK_ONREPORTBUG) then
		return EventCallback(EVENT_CALLBACK_ONREPORTBUG, self, message, position, category)
	end
	return true
end

function Player:onTurn(direction)
	if hasEventCallback(EVENT_CALLBACK_ONTURN) then
		return EventCallback(EVENT_CALLBACK_ONTURN, self, direction)
	end
	return true
end

function Player:onTradeRequest(target, item)
	if hasEventCallback(EVENT_CALLBACK_ONTRADEREQUEST) then
		return EventCallback(EVENT_CALLBACK_ONTRADEREQUEST, self, target, item)
	end
	return true
end

function Player:onTradeAccept(target, item, targetItem)
	if hasEventCallback(EVENT_CALLBACK_ONTRADEACCEPT) then
		return EventCallback(EVENT_CALLBACK_ONTRADEACCEPT, self, target, item, targetItem)
	end
	return true
end

function Player:onTradeCompleted(target, item, targetItem, isSuccess)
	if hasEventCallback(EVENT_CALLBACK_ONTRADECOMPLETED) then
		EventCallback(EVENT_CALLBACK_ONTRADECOMPLETED, self, target, item, targetItem, isSuccess)
	end
end

local soulCondition = Condition(CONDITION_SOUL, CONDITIONID_DEFAULT)
soulCondition:setTicks(4 * 60 * 1000)
soulCondition:setParameter(CONDITION_PARAM_SOULGAIN, 1)

local function useStamina(player)
	local staminaMinutes = player:getStamina()
	if staminaMinutes == 0 then
		return
	end

	local playerId = player:getId()
	if not nextUseStaminaTime[playerId] then
		nextUseStaminaTime[playerId] = 0
	end

	local currentTime = os.time()
	local timePassed = currentTime - nextUseStaminaTime[playerId]
	if timePassed <= 0 then
		return
	end

	if timePassed > 60 then
		if staminaMinutes > 2 then
			staminaMinutes = staminaMinutes - 2
		else
			staminaMinutes = 0
		end
		nextUseStaminaTime[playerId] = currentTime + 120
	else
		staminaMinutes = staminaMinutes - 1
		nextUseStaminaTime[playerId] = currentTime + 60
	end
	player:setStamina(staminaMinutes)
end

function Player:onGainExperience(source, exp, rawExp)
	if not source or source:isPlayer() then
		return exp
	end

	-- Soul regeneration
	local vocation = self:getVocation()
	if self:getSoul() < vocation:getMaxSoul() and exp >= self:getLevel() then
		soulCondition:setParameter(CONDITION_PARAM_SOULTICKS, vocation:getSoulGainTicks() * 1000)
		self:addCondition(soulCondition)
	end

	-- Apply experience stage multiplier
	exp = exp * Game.getExperienceStage(self:getLevel())

	-- Potion XP 2hr
	local thing = self:getStorageValue(75003)
    if thing > os.time() then
        return exp * 2.0
    end

	
	-- Stamina modifier
	if configManager.getBoolean(configKeys.STAMINA_SYSTEM) then
		useStamina(self)

		local staminaMinutes = self:getStamina()
		if staminaMinutes > 2400 then
            exp = exp * 1.5
        elseif staminaMinutes <= 840 then
            exp = exp * 0.5
        end
	end

	if self:isPremium() then
		return exp * 1.2
	end

	return hasEventCallback(EVENT_CALLBACK_ONGAINEXPERIENCE) and EventCallback(EVENT_CALLBACK_ONGAINEXPERIENCE, self, source, exp, rawExp) or exp
end

function Player:onLoseExperience(exp)
	return hasEventCallback(EVENT_CALLBACK_ONLOSEEXPERIENCE) and EventCallback(EVENT_CALLBACK_ONLOSEEXPERIENCE, self, exp) or exp
end

skillStages = {}
skillStages[SKILL_FIST] = {{0,8},{25,3},{40,2},{65,1},{80,0.8},{100,0.6},{110,0.4},{120,0.1} ,{125,0}}

skillStages[SKILL_CLUB] = {{0,8},{25,3},{40,2},{65,1},{80,0.8},{100,0.6},{110,0.4},{120,0.1} ,{125,0}}

skillStages[SKILL_SWORD] = {{0,8},{25,3},{40,2},{65,1},{80,0.8},{100,0.6},{110,0.4},{120,0.1} ,{125,0}}

skillStages[SKILL_AXE] = {{0,8},{25,3},{40,2},{65,1},{80,0.8},{100,0.6},{110,0.4},{120,0.1} ,{125,0}}

skillStages[SKILL_DISTANCE] = {{0,8},{25,3},{40,2},{65,1},{80,0.8},{100,0.6},{110,0.4},{120,0.1} ,{125,0}}

skillStages[SKILL_SHIELD] = {{0,8},{25,3},{40,2},{65,1},{80,0.8},{100,0.6},{110,0.4},{120,0.1} ,{125,0}}

skillStages[SKILL_FISHING] = {{0,8},{25,3},{40,2},{65,1},{80,0.8},{100,0.6},{110,0.4},{120,0.1} ,{125,0}}
  
function Player:onGainSkillTries(skill, tries)
	if APPLY_SKILL_MULTIPLIER == false then
		return hasEventCallback(EVENT_CALLBACK_ONGAINSKILLTRIES) and EventCallback(EVENT_CALLBACK_ONGAINSKILLTRIES, self, skill, tries) or tries
	end
  
	local skillName
	local skillRate
    if(skill==0)then
        skillName=SKILL_FIST
    elseif(skill==1)then
        skillName=SKILL_CLUB
    elseif(skill==2)then
        skillName=SKILL_SWORD
    elseif(skill==3)then
        skillName=SKILL_AXE
    elseif(skill==4)then
        skillName=SKILL_DISTANCE
    elseif(skill==5)then
        skillName=SKILL_SHIELD
    elseif(skill==6)then
        skillName=FISHING
    end
     if(skillStages[skill] ~= nil) then
        skillRate = 1
        for i, skillRateInfo in pairs(skillStages[skill]) do
            if(getPlayerSkill(self, skillName) >= skillRateInfo[1]) then
                skillRate = skillRateInfo[2]
            else
                break
            end
        end
    end
	
	local mag = self:getMagicLevel()
	local multiplierMl = 1.0

	if mag >= 1 and mag <= 20 then
		multiplierMl = multiplierMl * 8.0
	elseif mag >= 31 and mag < 50 then
		multiplierMl = multiplierMl * 4.0
	elseif mag >= 50 and mag < 100 then
		multiplierMl = multiplierMl * 3.0
	elseif mag >= 100 and mag < 120 then
		multiplierMl = multiplierMl * 2.0
	elseif mag >= 120 and mag < 145 then
		multiplierMl = multiplierMl * 1.5
	elseif mag >= 145 and mag < 150 then
		multiplierMl = multiplierMl * 1.0
	elseif mag >= 150 and mag < 175 then
		multiplierMl = multiplierMl * 0.8
	elseif mag >= 175 and mag < 180 then
		multiplierMl = multiplierMl * 0.5
	elseif mag >= 180 and mag < 193 then
		multiplierMl = multiplierMl * 0.2
	elseif mag > 194 then
		multiplierMl = 0
	end

    if skill == SKILL_MAGLEVEL then
		tries = tries * configManager.getNumber(configKeys.RATE_MAGIC) * multiplierMl
		return hasEventCallback(EVENT_CALLBACK_ONGAINSKILLTRIES) and EventCallback(EVENT_CALLBACK_ONGAINSKILLTRIES, self, skill, tries) or tries
	end
	tries = tries * configManager.getNumber(configKeys.RATE_SKILL) * skillRate
	return hasEventCallback(EVENT_CALLBACK_ONGAINSKILLTRIES) and EventCallback(EVENT_CALLBACK_ONGAINSKILLTRIES, self, skill, tries) or tries
end

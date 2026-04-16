DBO_OPCODE = 210

DboSystem = DboSystem or {}
DboSystem.storage = {
  transformed = 910001,
  selectedAura = 910002,
  questAuraUnlocked = 910003,
  shopAuraUnlocked = 910004,
  trainingBoostUnlocked = 910158,
  characterProfile = 910020,
  budokaiJoinedDay = 910100,
  budokaiWins = 910101,
  budokaiLosses = 910102,
}

DboSystem.conditions = {
  auraAttributesSubId = 2101,
  auraSpeedSubId = 2102,
}

DboSystem.visual = {
  dashDistance = 2,
}

DboSystem.characterProfiles = {
  [0] = { id = 0, name = 'Sem Perfil', title = 'Sprite pendente' },
  [1] = { id = 1, name = 'Marcial da Terra', title = 'Base equilibrada' },
  [2] = { id = 2, name = 'Invasor Carmesim', title = 'Base ofensiva' },
  [3] = { id = 3, name = 'Elite Real', title = 'Base nobre' },
  [4] = { id = 4, name = 'Eremita Mistico', title = 'Base de ki' },
  [5] = { id = 5, name = 'Patrulheiro Sombrio', title = 'Base agil' },
}

DboSystem.auras = {
  [0] = {
    id = 0,
    clientAuraId = 0,
    name = 'Inativa',
    shader = '',
    source = 'base',
    unlock = 'always',
    speed = 0,
    magicLevel = 0,
    description = 'Nenhuma aura equipada.',
    floorFading = 150,
  },
  [1] = {
    id = 1,
    clientAuraId = 1,
    name = 'Alma do Dragao',
    shader = 'Red Aura (+2 magic level)',
    source = 'quest',
    unlock = 'quest',
    unlockStorage = 910003,
    speed = 22,
    magicLevel = 3,
    description = 'Aura conquistada por quest. Foco em treino, velocidade e poder espiritual.',
    floorFading = 96,
  },
  [2] = {
    id = 2,
    clientAuraId = 2,
    name = 'Pulso Cosmico',
    shader = 'outfit_rainbow',
    source = 'shop',
    unlock = 'shop',
    unlockStorage = 910004,
    premiumFallback = true,
    speed = 28,
    magicLevel = 4,
    description = 'Aura de shop ou premium. Mais mobilidade para hunt, fly e PvP.',
    floorFading = 108,
  },
}

DboSystem.budokai = {
  startHour = 21,
  startMinute = 0,
  registrationMinutes = 15,
  fightMinutes = 20,
  minLevel = 150,
  testRegistrationSeconds = 300,
  testFightSeconds = 600,
  rewardExperience = 250000,
  rewardItemId = 2160,
  rewardItemCount = 5,
  arena = {
    waitPosition = nil,
    exitPosition = nil,
    leftSpawn = nil,
    rightSpawn = nil,
    boundsFrom = nil,
    boundsTo = nil,
  },
}

DboSystem.runtime = DboSystem.runtime or {
  budokaiParticipants = {},
  budokaiParticipantNames = {},
  budokaiPhaseKey = '',
  budokaiEventDay = 0,
  budokaiResolvedDay = 0,
  budokaiRound = 0,
  budokaiRoundLabel = '',
  budokaiBracket = {},
  budokaiActiveOpponents = {},
  budokaiNextRoundPlayers = {},
  budokaiMatchQueue = {},
  budokaiCurrentMatch = nil,
  budokaiChampionGuid = 0,
  budokaiChampionName = '',
  budokaiWindowOverride = nil,
  budokaiUseArenaMode = false,
  budokaiArenaConfig = {},
}

local function getSortedAuraIds()
  local auraIds = {}
  for auraId in pairs(DboSystem.auras) do
    table.insert(auraIds, auraId)
  end
  table.sort(auraIds)
  return auraIds
end

local function getCounterValue(player, storageKey)
  return math.max(0, player:getStorageValue(storageKey))
end

local function addCounterValue(player, storageKey, amount)
  player:setStorageValue(storageKey, getCounterValue(player, storageKey) + (amount or 1))
end

local function shallowCopyArray(source)
  local copy = {}
  for index, value in ipairs(source or {}) do
    copy[index] = value
  end
  return copy
end

local function removeGuidFromList(targetList, guid)
  for index = #targetList, 1, -1 do
    if targetList[index] == guid then
      table.remove(targetList, index)
    end
  end
end

local function getBudokaiPhaseLabel(phase)
  if phase == 'registration' then
    return 'Fila aberta'
  end

  if phase == 'active' then
    return 'Em andamento'
  end

  return 'Fechado'
end

local function isValidPosition(position)
  return position and type(position.x) == 'number' and type(position.y) == 'number' and type(position.z) == 'number'
end

local function clonePosition(position)
  if not isValidPosition(position) then
    return nil
  end

  return Position(position.x, position.y, position.z)
end

local function formatPosition(position)
  if not isValidPosition(position) then
    return 'nao definido'
  end

  return string.format('%d, %d, %d', position.x, position.y, position.z)
end

local function formatPositionLua(position)
  if not isValidPosition(position) then
    return 'nil'
  end

  return string.format('Position(%d, %d, %d)', position.x, position.y, position.z)
end

local function markBudokaiBracketResult(leftGuid, rightGuid, winnerGuid, reason)
  for _, match in ipairs(DboSystem.runtime.budokaiBracket) do
    if (match.leftGuid == leftGuid and match.rightGuid == rightGuid) or (match.leftGuid == rightGuid and match.rightGuid == leftGuid) then
      match.winnerGuid = winnerGuid or 0
      match.reason = reason or 'resultado'
      return match
    end
  end

  return nil
end

local function clearCurrentBudokaiMatch()
  local currentMatch = DboSystem.runtime.budokaiCurrentMatch
  if currentMatch then
    DboSystem.runtime.budokaiActiveOpponents[currentMatch.leftGuid] = nil
    if currentMatch.rightGuid then
      DboSystem.runtime.budokaiActiveOpponents[currentMatch.rightGuid] = nil
    end
  end

  DboSystem.runtime.budokaiCurrentMatch = nil
end

function DboSystem.getDayStamp(timestamp)
  return tonumber(os.date('%Y%j', timestamp or os.time()))
end

function DboSystem.getBudokaiArenaConfig()
  local fixedConfig = DboSystem.budokai.arena or {}
  local runtimeConfig = DboSystem.runtime.budokaiArenaConfig or {}

  return {
    waitPosition = clonePosition(runtimeConfig.waitPosition or fixedConfig.waitPosition),
    exitPosition = clonePosition(runtimeConfig.exitPosition or fixedConfig.exitPosition),
    leftSpawn = clonePosition(runtimeConfig.leftSpawn or fixedConfig.leftSpawn),
    rightSpawn = clonePosition(runtimeConfig.rightSpawn or fixedConfig.rightSpawn),
    boundsFrom = clonePosition(runtimeConfig.boundsFrom or fixedConfig.boundsFrom),
    boundsTo = clonePosition(runtimeConfig.boundsTo or fixedConfig.boundsTo),
  }
end

function DboSystem.hasBudokaiArenaSetup(arenaConfig)
  arenaConfig = arenaConfig or DboSystem.getBudokaiArenaConfig()
  return isValidPosition(arenaConfig.waitPosition)
    and isValidPosition(arenaConfig.leftSpawn)
    and isValidPosition(arenaConfig.rightSpawn)
    and isValidPosition(arenaConfig.boundsFrom)
    and isValidPosition(arenaConfig.boundsTo)
end

function DboSystem.getBudokaiArenaStatus(arenaConfig)
  arenaConfig = arenaConfig or DboSystem.getBudokaiArenaConfig()
  local ready = DboSystem.hasBudokaiArenaSetup(arenaConfig)
  local usingArena = ready and DboSystem.runtime.budokaiUseArenaMode or false
  local label = 'Bracket logico'

  if usingArena then
    label = 'Arena real + ring-out'
  elseif ready then
    label = 'Arena pronta'
  end

  return {
    ready = ready,
    usingArena = usingArena,
    ringOutEnabled = usingArena,
    label = label,
  }
end

function DboSystem.setBudokaiArenaPosition(slot, position)
  local validSlots = {
    waitPosition = true,
    exitPosition = true,
    leftSpawn = true,
    rightSpawn = true,
    boundsFrom = true,
    boundsTo = true,
  }

  if not validSlots[slot] or not isValidPosition(position) then
    return false
  end

  DboSystem.runtime.budokaiArenaConfig = DboSystem.runtime.budokaiArenaConfig or {}
  DboSystem.runtime.budokaiArenaConfig[slot] = clonePosition(position)
  return true
end

function DboSystem.clearBudokaiArenaPositions()
  DboSystem.runtime.budokaiArenaConfig = {}
  return true
end

function DboSystem.describeBudokaiArenaSetup()
  local arenaConfig = DboSystem.getBudokaiArenaConfig()
  local arenaStatus = DboSystem.getBudokaiArenaStatus(arenaConfig)
  return {
    string.format('Modo: %s', arenaStatus.label),
    string.format('Sala de espera: %s', formatPosition(arenaConfig.waitPosition)),
    string.format('Saida: %s', formatPosition(arenaConfig.exitPosition)),
    string.format('Spawn esquerdo: %s', formatPosition(arenaConfig.leftSpawn)),
    string.format('Spawn direito: %s', formatPosition(arenaConfig.rightSpawn)),
    string.format('Bounds from: %s', formatPosition(arenaConfig.boundsFrom)),
    string.format('Bounds to: %s', formatPosition(arenaConfig.boundsTo)),
  }
end

function DboSystem.exportBudokaiArenaSetup()
  local arenaConfig = DboSystem.getBudokaiArenaConfig()
  return table.concat({
    'arena = {',
    string.format('  waitPosition = %s,', formatPositionLua(arenaConfig.waitPosition)),
    string.format('  exitPosition = %s,', formatPositionLua(arenaConfig.exitPosition)),
    string.format('  leftSpawn = %s,', formatPositionLua(arenaConfig.leftSpawn)),
    string.format('  rightSpawn = %s,', formatPositionLua(arenaConfig.rightSpawn)),
    string.format('  boundsFrom = %s,', formatPositionLua(arenaConfig.boundsFrom)),
    string.format('  boundsTo = %s,', formatPositionLua(arenaConfig.boundsTo)),
    '}',
  }, '\n')
end

function DboSystem.getBudokaiExitPosition(player, arenaConfig)
  arenaConfig = arenaConfig or DboSystem.getBudokaiArenaConfig()
  if isValidPosition(arenaConfig.exitPosition) then
    return clonePosition(arenaConfig.exitPosition)
  end

  local town = player and player:getTown() or nil
  if town then
    return clonePosition(town:getTemplePosition())
  end

  return nil
end

function DboSystem.teleportBudokaiPlayer(player, position, message)
  if not player or not player:isPlayer() or not isValidPosition(position) then
    return false
  end

  local currentPosition = player:getPosition()
  currentPosition:sendMagicEffect(CONST_ME_TELEPORT)
  player:teleportTo(position)
  position:sendMagicEffect(CONST_ME_TELEPORT)

  if message and message ~= '' then
    player:sendTextMessage(MESSAGE_EVENT_ADVANCE, message)
  end

  return true
end

function DboSystem.sendBudokaiPlayerToWaitingRoom(player)
  local arenaConfig = DboSystem.getBudokaiArenaConfig()
  if not DboSystem.hasBudokaiArenaSetup(arenaConfig) then
    return false
  end

  return DboSystem.teleportBudokaiPlayer(player, arenaConfig.waitPosition, 'Voce foi movido para a sala de espera do Budokai.')
end

function DboSystem.sendBudokaiPlayerToExit(player, message)
  local exitPosition = DboSystem.getBudokaiExitPosition(player)
  if not isValidPosition(exitPosition) then
    return false
  end

  return DboSystem.teleportBudokaiPlayer(player, exitPosition, message or 'Voce deixou a arena do Budokai.')
end

function DboSystem.sendBudokaiParticipantsToExit(eventDay, message)
  for _, onlinePlayer in ipairs(DboSystem.getOnlinePlayers()) do
    if onlinePlayer:getStorageValue(DboSystem.storage.budokaiJoinedDay) == eventDay then
      DboSystem.sendBudokaiPlayerToExit(onlinePlayer, message)
    end
  end
  return true
end

function DboSystem.findBudokaiQueuedMatch(guid)
  for index, match in ipairs(DboSystem.runtime.budokaiMatchQueue) do
    if match.leftGuid == guid or match.rightGuid == guid then
      return index, match
    end
  end

  return nil, nil
end

function DboSystem.finalizeBudokaiArenaFlow()
  if #DboSystem.runtime.budokaiMatchQueue > 0 then
    return DboSystem.startNextBudokaiArenaMatch()
  end

  local nextRoundPlayers = shallowCopyArray(DboSystem.runtime.budokaiNextRoundPlayers)
  return DboSystem.beginBudokaiRound(nextRoundPlayers)
end

function DboSystem.startNextBudokaiArenaMatch()
  if not DboSystem.runtime.budokaiUseArenaMode then
    return false
  end

  local arenaConfig = DboSystem.getBudokaiArenaConfig()
  if not DboSystem.hasBudokaiArenaSetup(arenaConfig) then
    DboSystem.runtime.budokaiUseArenaMode = false
    return false
  end

  clearCurrentBudokaiMatch()

  while #DboSystem.runtime.budokaiMatchQueue > 0 do
    local match = table.remove(DboSystem.runtime.budokaiMatchQueue, 1)
    local leftPlayer = DboSystem.findOnlinePlayerByGuid(match.leftGuid)
    local rightPlayer = DboSystem.findOnlinePlayerByGuid(match.rightGuid)

    if leftPlayer and rightPlayer then
      DboSystem.runtime.budokaiCurrentMatch = match
      DboSystem.runtime.budokaiActiveOpponents[match.leftGuid] = match.rightGuid
      DboSystem.runtime.budokaiActiveOpponents[match.rightGuid] = match.leftGuid

      DboSystem.teleportBudokaiPlayer(leftPlayer, arenaConfig.leftSpawn, string.format('Sua luta do Budokai contra %s comecou.', rightPlayer:getName()))
      DboSystem.teleportBudokaiPlayer(rightPlayer, arenaConfig.rightSpawn, string.format('Sua luta do Budokai contra %s comecou.', leftPlayer:getName()))

      Game.broadcastMessage(string.format('[Budokai] Arena chamada: %s vs %s. Ring-out ativo.', leftPlayer:getName(), rightPlayer:getName()), MESSAGE_STATUS_WARNING)
      DboSystem.syncOnlinePlayers()
      return true
    end

    if leftPlayer or rightPlayer then
      local winnerPlayer = leftPlayer or rightPlayer
      local winnerGuid = winnerPlayer:getGuid()
      local loserGuid = leftPlayer and match.rightGuid or match.leftGuid
      markBudokaiBracketResult(match.leftGuid, match.rightGuid, winnerGuid, 'W.O.')
      table.insert(DboSystem.runtime.budokaiNextRoundPlayers, winnerGuid)
      addCounterValue(winnerPlayer, DboSystem.storage.budokaiWins, 1)
      winnerPlayer:sendTextMessage(MESSAGE_EVENT_ADVANCE, 'Seu adversario nao entrou na arena. Voce avancou por W.O.')
      DboSystem.sendBudokaiPlayerToWaitingRoom(winnerPlayer)
      Game.broadcastMessage(string.format('[Budokai] %s avancou por W.O.', winnerPlayer:getName()), MESSAGE_STATUS_WARNING)
    else
      markBudokaiBracketResult(match.leftGuid, match.rightGuid, 0, 'duplo W.O.')
      Game.broadcastMessage(string.format('[Budokai] O confronto %s vs %s foi perdido por logout duplo.', DboSystem.getBudokaiDisplayName(match.leftGuid), DboSystem.getBudokaiDisplayName(match.rightGuid)), MESSAGE_STATUS_WARNING)
    end
  end

  return DboSystem.finalizeBudokaiArenaFlow()
end

function DboSystem.resolveBudokaiQueuedArenaForfeit(loserGuid, reason)
  if not DboSystem.runtime.budokaiUseArenaMode then
    return false
  end

  local queueIndex, queuedMatch = DboSystem.findBudokaiQueuedMatch(loserGuid)
  if not queueIndex or not queuedMatch then
    return false
  end

  table.remove(DboSystem.runtime.budokaiMatchQueue, queueIndex)

  local winnerGuid = queuedMatch.leftGuid == loserGuid and queuedMatch.rightGuid or queuedMatch.leftGuid
  if not winnerGuid then
    return false
  end

  markBudokaiBracketResult(queuedMatch.leftGuid, queuedMatch.rightGuid, winnerGuid, reason or 'desistencia')
  table.insert(DboSystem.runtime.budokaiNextRoundPlayers, winnerGuid)

  local winnerPlayer = DboSystem.findOnlinePlayerByGuid(winnerGuid)
  local loserPlayer = DboSystem.findOnlinePlayerByGuid(loserGuid)
  if winnerPlayer then
    addCounterValue(winnerPlayer, DboSystem.storage.budokaiWins, 1)
    winnerPlayer:sendTextMessage(MESSAGE_EVENT_ADVANCE, string.format('Voce avancou no Budokai por %s.', reason or 'desistencia'))
    DboSystem.sendBudokaiPlayerToWaitingRoom(winnerPlayer)
  end

  if loserPlayer then
    addCounterValue(loserPlayer, DboSystem.storage.budokaiLosses, 1)
    loserPlayer:sendTextMessage(MESSAGE_EVENT_ADVANCE, 'Voce foi eliminado do Budokai antes de entrar na arena.')
    loserPlayer:setStorageValue(DboSystem.storage.budokaiJoinedDay, -1)
    DboSystem.sendBudokaiPlayerToExit(loserPlayer)
  end

  Game.broadcastMessage(string.format('[Budokai] %s derrotou %s%s.', DboSystem.getBudokaiDisplayName(winnerGuid), DboSystem.getBudokaiDisplayName(loserGuid), reason and (' (' .. reason .. ')') or ''), MESSAGE_STATUS_WARNING)
  DboSystem.syncOnlinePlayers()

  if not DboSystem.runtime.budokaiCurrentMatch then
    return DboSystem.finalizeBudokaiArenaFlow()
  end

  return true
end

function DboSystem.onBudokaiArenaTick()
  if not DboSystem.runtime.budokaiUseArenaMode then
    return true
  end

  local currentMatch = DboSystem.runtime.budokaiCurrentMatch
  if not currentMatch then
    return true
  end

  local arenaConfig = DboSystem.getBudokaiArenaConfig()
  if not DboSystem.hasBudokaiArenaSetup(arenaConfig) then
    return true
  end

  local leftPlayer = DboSystem.findOnlinePlayerByGuid(currentMatch.leftGuid)
  local rightPlayer = DboSystem.findOnlinePlayerByGuid(currentMatch.rightGuid)

  if not leftPlayer or not rightPlayer then
    if leftPlayer and not rightPlayer then
      return DboSystem.resolveBudokaiMatch(currentMatch.leftGuid, currentMatch.rightGuid, 'W.O.')
    end

    if rightPlayer and not leftPlayer then
      return DboSystem.resolveBudokaiMatch(currentMatch.rightGuid, currentMatch.leftGuid, 'W.O.')
    end

    clearCurrentBudokaiMatch()
    markBudokaiBracketResult(currentMatch.leftGuid, currentMatch.rightGuid, 0, 'duplo W.O.')
    Game.broadcastMessage(string.format('[Budokai] O confronto %s vs %s terminou sem vencedor.', DboSystem.getBudokaiDisplayName(currentMatch.leftGuid), DboSystem.getBudokaiDisplayName(currentMatch.rightGuid)), MESSAGE_STATUS_WARNING)
    return DboSystem.finalizeBudokaiArenaFlow()
  end

  local leftInside = leftPlayer:getPosition():isInRange(arenaConfig.boundsFrom, arenaConfig.boundsTo)
  local rightInside = rightPlayer:getPosition():isInRange(arenaConfig.boundsFrom, arenaConfig.boundsTo)

  if leftInside and rightInside then
    return true
  end

  if not leftInside and rightInside then
    return DboSystem.resolveBudokaiMatch(currentMatch.rightGuid, currentMatch.leftGuid, 'ring-out')
  end

  if leftInside and not rightInside then
    return DboSystem.resolveBudokaiMatch(currentMatch.leftGuid, currentMatch.rightGuid, 'ring-out')
  end

  local leftRatio = leftPlayer:getMaxHealth() > 0 and leftPlayer:getHealth() / leftPlayer:getMaxHealth() or 0
  local rightRatio = rightPlayer:getMaxHealth() > 0 and rightPlayer:getHealth() / rightPlayer:getMaxHealth() or 0

  if leftRatio >= rightRatio then
    return DboSystem.resolveBudokaiMatch(currentMatch.leftGuid, currentMatch.rightGuid, 'ring-out duplo')
  end

  return DboSystem.resolveBudokaiMatch(currentMatch.rightGuid, currentMatch.leftGuid, 'ring-out duplo')
end

function DboSystem.getOnlinePlayers()
  return Game.getPlayers() or {}
end

function DboSystem.findOnlinePlayerByGuid(guid)
  for _, onlinePlayer in ipairs(DboSystem.getOnlinePlayers()) do
    if onlinePlayer:getGuid() == guid then
      return onlinePlayer
    end
  end

  return nil
end

function DboSystem.syncOnlinePlayers()
  for _, onlinePlayer in ipairs(DboSystem.getOnlinePlayers()) do
    DboSystem.syncPlayer(onlinePlayer)
  end
  return true
end

function DboSystem.getCharacterProfile(player)
  local profileId = tonumber(player:getStorageValue(DboSystem.storage.characterProfile)) or 0
  return DboSystem.characterProfiles[profileId] or DboSystem.characterProfiles[0]
end

function DboSystem.isTransformed(player)
  local storedValue = player:getStorageValue(DboSystem.storage.transformed)
  if storedValue == 1 then
    return true
  end

  if storedValue == 0 then
    return false
  end

  local vocation = player:getVocation()
  if not vocation then
    return false
  end

  local baseVocation = vocation:getBase()
  return baseVocation and vocation:getId() ~= baseVocation:getId() or false
end

function DboSystem.setTransformed(player, active)
  player:setStorageValue(DboSystem.storage.transformed, active and 1 or 0)
end

function DboSystem.hasUnlockedAura(player, aura)
  if not aura then
    return false
  end

  if aura.unlock == 'always' then
    return true
  end

  if aura.unlock == 'quest' then
    return player:getStorageValue(aura.unlockStorage or DboSystem.storage.questAuraUnlocked) == 1
  end

  if aura.unlock == 'shop' then
    if player:getStorageValue(aura.unlockStorage or DboSystem.storage.shopAuraUnlocked) == 1 then
      return true
    end
    return aura.premiumFallback and player:isPremium() or false
  end

  return false
end

function DboSystem.getAvailableAuraIds(player)
  local auraIds = {}
  for _, auraId in ipairs(getSortedAuraIds()) do
    local aura = DboSystem.auras[auraId]
    if DboSystem.hasUnlockedAura(player, aura) then
      table.insert(auraIds, auraId)
    end
  end
  return auraIds
end

function DboSystem.getSelectedAuraId(player)
  local auraId = tonumber(player:getStorageValue(DboSystem.storage.selectedAura)) or 0
  local aura = DboSystem.auras[auraId]
  if DboSystem.hasUnlockedAura(player, aura) then
    return auraId
  end

  local availableAuras = DboSystem.getAvailableAuraIds(player)
  return availableAuras[#availableAuras] or 0
end

function DboSystem.getActiveAura(player)
  return DboSystem.auras[DboSystem.getSelectedAuraId(player)] or DboSystem.auras[0]
end

function DboSystem.setSelectedAura(player, auraId)
  auraId = tonumber(auraId) or 0
  local aura = DboSystem.auras[auraId]
  if not DboSystem.hasUnlockedAura(player, aura) then
    return false
  end

  player:setStorageValue(DboSystem.storage.selectedAura, auraId)
  return true
end

function DboSystem.cycleAura(player)
  local availableAuras = DboSystem.getAvailableAuraIds(player)
  if #availableAuras <= 1 then
    player:sendTextMessage(MESSAGE_STATUS_SMALL, 'Voce ainda nao tem outra aura desbloqueada.')
    return false
  end

  local currentAuraId = DboSystem.getSelectedAuraId(player)
  local nextIndex = 1
  for index, auraId in ipairs(availableAuras) do
    if auraId == currentAuraId then
      nextIndex = index + 1
      break
    end
  end

  if nextIndex > #availableAuras then
    nextIndex = 1
  end

  local nextAura = DboSystem.auras[availableAuras[nextIndex]]
  player:setStorageValue(DboSystem.storage.selectedAura, nextAura.id)
  DboSystem.applyAuraBonuses(player)
  player:sendTextMessage(MESSAGE_STATUS_SMALL, string.format('Aura ativa: %s.', nextAura.name))
  return true
end

function DboSystem.setAuraUnlock(player, source, enabled)
  local storageKey = source == 'shop' and DboSystem.storage.shopAuraUnlocked or DboSystem.storage.questAuraUnlocked
  player:setStorageValue(storageKey, enabled and 1 or 0)

  if not DboSystem.hasUnlockedAura(player, DboSystem.getActiveAura(player)) then
    DboSystem.setSelectedAura(player, 0)
  end

  DboSystem.applyAuraBonuses(player)
  return true
end

function DboSystem.clearAuraBonuses(player)
  player:removeCondition(CONDITION_ATTRIBUTES, CONDITIONID_DEFAULT, DboSystem.conditions.auraAttributesSubId, true)
  player:removeCondition(CONDITION_HASTE, CONDITIONID_DEFAULT, DboSystem.conditions.auraSpeedSubId, true)
end

function DboSystem.applyAuraBonuses(player)
  DboSystem.clearAuraBonuses(player)

  local aura = DboSystem.getActiveAura(player)
  if not aura or aura.id == 0 then
    return true
  end

  if aura.magicLevel and aura.magicLevel > 0 then
    local attributeCondition = Condition(CONDITION_ATTRIBUTES, CONDITIONID_DEFAULT)
    attributeCondition:setParameter(CONDITION_PARAM_SUBID, DboSystem.conditions.auraAttributesSubId)
    attributeCondition:setParameter(CONDITION_PARAM_TICKS, -1)
    attributeCondition:setParameter(CONDITION_PARAM_BUFF_SPELL, true)
    attributeCondition:setParameter(CONDITION_PARAM_STAT_MAGICPOINTS, aura.magicLevel)
    player:addCondition(attributeCondition)
  end

  if aura.speed and aura.speed > 0 then
    local speedCondition = Condition(CONDITION_HASTE, CONDITIONID_DEFAULT)
    speedCondition:setParameter(CONDITION_PARAM_SUBID, DboSystem.conditions.auraSpeedSubId)
    speedCondition:setParameter(CONDITION_PARAM_TICKS, -1)
    speedCondition:setParameter(CONDITION_PARAM_BUFF_SPELL, true)
    speedCondition:setParameter(CONDITION_PARAM_SPEED, aura.speed)
    player:addCondition(speedCondition)
  end

  return true
end

function DboSystem.setBudokaiWindowOverride(phase, durationSeconds)
  local now = os.time()
  durationSeconds = math.max(30, tonumber(durationSeconds) or DboSystem.budokai.testRegistrationSeconds)
  local override = {
    phase = phase,
    phaseLabel = getBudokaiPhaseLabel(phase),
    eventDay = DboSystem.getDayStamp(now),
    countdown = durationSeconds,
    registrationStart = now,
    fightStart = now,
    fightEnd = now,
    expiresAt = now + durationSeconds,
  }

  if phase == 'registration' then
    override.fightStart = now + durationSeconds
    override.fightEnd = override.fightStart + (DboSystem.budokai.fightMinutes * 60)
  elseif phase == 'active' then
    override.registrationStart = now - (DboSystem.budokai.registrationMinutes * 60)
    override.fightStart = now
    override.fightEnd = now + durationSeconds
  else
    override.registrationStart = now + durationSeconds
    override.fightStart = now + durationSeconds
    override.fightEnd = now + durationSeconds
  end

  DboSystem.runtime.budokaiWindowOverride = override
  return override
end

function DboSystem.clearBudokaiWindowOverride()
  DboSystem.runtime.budokaiWindowOverride = nil
  return true
end

function DboSystem.getBudokaiWindow(now)
  now = now or os.time()

  local override = DboSystem.runtime.budokaiWindowOverride
  if override then
    if override.expiresAt <= now then
      DboSystem.runtime.budokaiWindowOverride = nil
    else
      return {
        phase = override.phase,
        phaseLabel = override.phaseLabel,
        countdown = math.max(0, override.expiresAt - now),
        registrationStart = override.registrationStart,
        fightStart = override.fightStart,
        fightEnd = override.fightEnd,
        eventDay = override.eventDay,
        testMode = true,
      }
    end
  end

  local eventDate = os.date('*t', now)
  eventDate.hour = DboSystem.budokai.startHour
  eventDate.min = DboSystem.budokai.startMinute
  eventDate.sec = 0

  local fightStart = os.time(eventDate)
  local registrationStart = fightStart - (DboSystem.budokai.registrationMinutes * 60)
  local fightEnd = fightStart + (DboSystem.budokai.fightMinutes * 60)

  if now < registrationStart then
    return {
      phase = 'closed',
      phaseLabel = 'Fechado',
      countdown = registrationStart - now,
      registrationStart = registrationStart,
      fightStart = fightStart,
      fightEnd = fightEnd,
      eventDay = DboSystem.getDayStamp(fightStart),
      testMode = false,
    }
  end

  if now < fightStart then
    return {
      phase = 'registration',
      phaseLabel = 'Fila aberta',
      countdown = fightStart - now,
      registrationStart = registrationStart,
      fightStart = fightStart,
      fightEnd = fightEnd,
      eventDay = DboSystem.getDayStamp(fightStart),
      testMode = false,
    }
  end

  if now < fightEnd then
    return {
      phase = 'active',
      phaseLabel = 'Em andamento',
      countdown = fightEnd - now,
      registrationStart = registrationStart,
      fightStart = fightStart,
      fightEnd = fightEnd,
      eventDay = DboSystem.getDayStamp(fightStart),
      testMode = false,
    }
  end

  eventDate.day = eventDate.day + 1
  local nextFightStart = os.time(eventDate)
  local nextRegistrationStart = nextFightStart - (DboSystem.budokai.registrationMinutes * 60)
  local nextFightEnd = nextFightStart + (DboSystem.budokai.fightMinutes * 60)
  return {
    phase = 'closed',
    phaseLabel = 'Fechado',
    countdown = nextRegistrationStart - now,
    registrationStart = nextRegistrationStart,
    fightStart = nextFightStart,
    fightEnd = nextFightEnd,
    eventDay = DboSystem.getDayStamp(nextFightStart),
    testMode = false,
  }
end

function DboSystem.cleanupBudokaiParticipants(currentEventDay)
  for playerGuid, eventDay in pairs(DboSystem.runtime.budokaiParticipants) do
    if eventDay ~= currentEventDay then
      DboSystem.runtime.budokaiParticipants[playerGuid] = nil
      DboSystem.runtime.budokaiParticipantNames[playerGuid] = nil
    end
  end
end

function DboSystem.getQueuedBudokaiEntries(eventDay)
  local entries = {}
  for _, onlinePlayer in ipairs(DboSystem.getOnlinePlayers()) do
    if onlinePlayer:getStorageValue(DboSystem.storage.budokaiJoinedDay) == eventDay then
      local playerGuid = onlinePlayer:getGuid()
      DboSystem.runtime.budokaiParticipants[playerGuid] = eventDay
      DboSystem.runtime.budokaiParticipantNames[playerGuid] = onlinePlayer:getName()
      table.insert(entries, {
        guid = playerGuid,
        name = onlinePlayer:getName(),
        level = onlinePlayer:getLevel(),
      })
    end
  end

  table.sort(entries, function(left, right)
    if left.level == right.level then
      return left.name < right.name
    end
    return left.level > right.level
  end)
  return entries
end

function DboSystem.getBudokaiRemainingParticipantCount()
  local remaining = {}
  for guid in pairs(DboSystem.runtime.budokaiActiveOpponents) do
    remaining[guid] = true
  end
  for _, match in ipairs(DboSystem.runtime.budokaiMatchQueue) do
    remaining[match.leftGuid] = true
    if match.rightGuid then
      remaining[match.rightGuid] = true
    end
  end
  for _, guid in ipairs(DboSystem.runtime.budokaiNextRoundPlayers) do
    remaining[guid] = true
  end

  local count = 0
  for _ in pairs(remaining) do
    count = count + 1
  end
  return count
end

function DboSystem.getBudokaiParticipantCount(eventDay)
  if DboSystem.runtime.budokaiEventDay == eventDay and DboSystem.runtime.budokaiRound > 0 then
    return DboSystem.getBudokaiRemainingParticipantCount()
  end

  return #DboSystem.getQueuedBudokaiEntries(eventDay)
end

function DboSystem.isQueuedForBudokai(player, window)
  window = window or DboSystem.getBudokaiWindow()
  if DboSystem.runtime.budokaiResolvedDay == window.eventDay then
    return false
  end

  return player:getStorageValue(DboSystem.storage.budokaiJoinedDay) == window.eventDay
end

function DboSystem.getBudokaiRoundLabel(participantCount, roundNumber)
  if participantCount <= 2 then
    return 'Final'
  end

  if participantCount <= 4 then
    return 'Semifinal'
  end

  if participantCount <= 8 then
    return 'Quartas'
  end

  return string.format('Round %d', roundNumber or 1)
end

function DboSystem.getBudokaiDisplayName(guid)
  if DboSystem.runtime.budokaiParticipantNames[guid] then
    return DboSystem.runtime.budokaiParticipantNames[guid]
  end

  local onlinePlayer = DboSystem.findOnlinePlayerByGuid(guid)
  if onlinePlayer then
    return onlinePlayer:getName()
  end

  return string.format('#%d', guid)
end

function DboSystem.clearBudokaiBattleState()
  DboSystem.runtime.budokaiRound = 0
  DboSystem.runtime.budokaiRoundLabel = ''
  DboSystem.runtime.budokaiBracket = {}
  DboSystem.runtime.budokaiActiveOpponents = {}
  DboSystem.runtime.budokaiNextRoundPlayers = {}
  DboSystem.runtime.budokaiMatchQueue = {}
  DboSystem.runtime.budokaiCurrentMatch = nil
  DboSystem.runtime.budokaiUseArenaMode = false
end

function DboSystem.clearBudokaiQueue(eventDay)
  for _, onlinePlayer in ipairs(DboSystem.getOnlinePlayers()) do
    if onlinePlayer:getStorageValue(DboSystem.storage.budokaiJoinedDay) == eventDay then
      onlinePlayer:setStorageValue(DboSystem.storage.budokaiJoinedDay, -1)
    end
  end

  for playerGuid, queuedDay in pairs(DboSystem.runtime.budokaiParticipants) do
    if queuedDay == eventDay then
      DboSystem.runtime.budokaiParticipants[playerGuid] = nil
      DboSystem.runtime.budokaiParticipantNames[playerGuid] = nil
    end
  end
end

function DboSystem.getBudokaiBracketSummary()
  if #DboSystem.runtime.budokaiBracket == 0 then
    return 'Bracket ainda nao montado.'
  end

  local summary = {}
  for _, match in ipairs(DboSystem.runtime.budokaiBracket) do
    local leftName = DboSystem.getBudokaiDisplayName(match.leftGuid)
    if match.rightGuid then
      local rightName = DboSystem.getBudokaiDisplayName(match.rightGuid)
      if match.winnerGuid and match.winnerGuid > 0 then
        table.insert(summary, string.format('%s venceu %s', DboSystem.getBudokaiDisplayName(match.winnerGuid), match.winnerGuid == match.leftGuid and rightName or leftName))
      elseif match.reason == 'duplo W.O.' then
        table.insert(summary, string.format('%s vs %s (sem vencedor)', leftName, rightName))
      else
        table.insert(summary, string.format('%s vs %s', leftName, rightName))
      end
    else
      table.insert(summary, string.format('%s avanca (bye)', leftName))
    end
  end

  return table.concat(summary, ' | ')
end

function DboSystem.getBudokaiActiveMatchCount()
  if DboSystem.runtime.budokaiUseArenaMode then
    return DboSystem.runtime.budokaiCurrentMatch and 1 or 0
  end

  local counted = {}
  local matches = 0
  for leftGuid, rightGuid in pairs(DboSystem.runtime.budokaiActiveOpponents) do
    if not counted[leftGuid] and not counted[rightGuid] then
      counted[leftGuid] = true
      counted[rightGuid] = true
      matches = matches + 1
    end
  end
  return matches
end

function DboSystem.finishBudokaiChampion(winnerGuid, reason)
  local winnerName = DboSystem.getBudokaiDisplayName(winnerGuid)
  local winnerPlayer = DboSystem.findOnlinePlayerByGuid(winnerGuid)
  local eventDay = DboSystem.runtime.budokaiEventDay

  DboSystem.runtime.budokaiChampionGuid = winnerGuid
  DboSystem.runtime.budokaiChampionName = winnerName
  DboSystem.runtime.budokaiResolvedDay = eventDay

  if winnerPlayer then
    winnerPlayer:addExperience(DboSystem.budokai.rewardExperience)
    winnerPlayer:addItem(DboSystem.budokai.rewardItemId, DboSystem.budokai.rewardItemCount)
    winnerPlayer:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
    winnerPlayer:sendTextMessage(MESSAGE_EVENT_ADVANCE, string.format('Voce venceu o Budokai e recebeu %d de experiencia e %dx item %d.', DboSystem.budokai.rewardExperience, DboSystem.budokai.rewardItemCount, DboSystem.budokai.rewardItemId))
    if DboSystem.runtime.budokaiUseArenaMode then
      DboSystem.sendBudokaiPlayerToExit(winnerPlayer, 'Budokai encerrado. Voce saiu da arena como campeao.')
    end
  end

  DboSystem.clearBudokaiQueue(eventDay)
  DboSystem.clearBudokaiBattleState()
  Game.broadcastMessage(string.format('[Budokai] %s e o campeao do torneio diario%s.', winnerName, reason and (' (' .. reason .. ')') or ''), MESSAGE_STATUS_WARNING)
  DboSystem.syncOnlinePlayers()
  return true
end

function DboSystem.cancelBudokaiEvent(reason)
  local eventDay = DboSystem.runtime.budokaiEventDay
  local usingArenaMode = DboSystem.runtime.budokaiUseArenaMode
  if eventDay > 0 then
    if usingArenaMode then
      DboSystem.sendBudokaiParticipantsToExit(eventDay, 'Budokai cancelado. Voce foi removido da arena.')
    end
    DboSystem.clearBudokaiQueue(eventDay)
  end

  DboSystem.runtime.budokaiResolvedDay = eventDay
  DboSystem.clearBudokaiBattleState()
  if reason and reason ~= '' then
    Game.broadcastMessage(string.format('[Budokai] %s', reason), MESSAGE_STATUS_WARNING)
  end
  DboSystem.syncOnlinePlayers()
  return true
end

function DboSystem.beginBudokaiRound(participantGuids)
  if #participantGuids == 0 then
    return DboSystem.cancelBudokaiEvent('Nao houve jogadores suficientes para montar o bracket do Budokai.')
  end

  if #participantGuids == 1 then
    return DboSystem.finishBudokaiChampion(participantGuids[1], 'ultima vaga restante')
  end

  DboSystem.runtime.budokaiRound = DboSystem.runtime.budokaiRound + 1
  DboSystem.runtime.budokaiRoundLabel = DboSystem.getBudokaiRoundLabel(#participantGuids, DboSystem.runtime.budokaiRound)
  DboSystem.runtime.budokaiBracket = {}
  DboSystem.runtime.budokaiActiveOpponents = {}
  DboSystem.runtime.budokaiNextRoundPlayers = {}
  DboSystem.runtime.budokaiMatchQueue = {}
  DboSystem.runtime.budokaiCurrentMatch = nil

  for index = 1, #participantGuids, 2 do
    local leftGuid = participantGuids[index]
    local rightGuid = participantGuids[index + 1]
    local match = {
      index = math.ceil(index / 2),
      leftGuid = leftGuid,
      rightGuid = rightGuid,
      winnerGuid = 0,
      reason = '',
    }

    if rightGuid then
      if DboSystem.runtime.budokaiUseArenaMode then
        table.insert(DboSystem.runtime.budokaiMatchQueue, match)
      else
        DboSystem.runtime.budokaiActiveOpponents[leftGuid] = rightGuid
        DboSystem.runtime.budokaiActiveOpponents[rightGuid] = leftGuid
      end
    else
      match.winnerGuid = leftGuid
      match.reason = 'bye'
      table.insert(DboSystem.runtime.budokaiNextRoundPlayers, leftGuid)
    end

    table.insert(DboSystem.runtime.budokaiBracket, match)
  end

  Game.broadcastMessage(string.format('[Budokai] %s: %s', DboSystem.runtime.budokaiRoundLabel, DboSystem.getBudokaiBracketSummary()), MESSAGE_STATUS_WARNING)

  if DboSystem.runtime.budokaiUseArenaMode then
    if #DboSystem.runtime.budokaiMatchQueue == 0 then
      local nextRoundPlayers = shallowCopyArray(DboSystem.runtime.budokaiNextRoundPlayers)
      return DboSystem.beginBudokaiRound(nextRoundPlayers)
    end

    return DboSystem.startNextBudokaiArenaMatch()
  end

  if DboSystem.getBudokaiActiveMatchCount() == 0 then
    local nextRoundPlayers = shallowCopyArray(DboSystem.runtime.budokaiNextRoundPlayers)
    return DboSystem.beginBudokaiRound(nextRoundPlayers)
  end

  DboSystem.syncOnlinePlayers()
  return true
end

function DboSystem.startBudokaiEvent(window)
  window = window or DboSystem.getBudokaiWindow()
  local entries = DboSystem.getQueuedBudokaiEntries(window.eventDay)
  local arenaConfig = DboSystem.getBudokaiArenaConfig()

  DboSystem.runtime.budokaiEventDay = window.eventDay
  DboSystem.runtime.budokaiResolvedDay = 0
  DboSystem.runtime.budokaiChampionGuid = 0
  DboSystem.runtime.budokaiChampionName = ''
  DboSystem.clearBudokaiBattleState()
  DboSystem.runtime.budokaiUseArenaMode = DboSystem.hasBudokaiArenaSetup(arenaConfig)

  if #entries == 0 then
    return DboSystem.cancelBudokaiEvent('Nenhum guerreiro entrou no Budokai diario.')
  end

  local participantGuids = {}
  local entrantNames = {}
  for _, entry in ipairs(entries) do
    table.insert(participantGuids, entry.guid)
    table.insert(entrantNames, entry.name)
  end

  Game.broadcastMessage(string.format('[Budokai] Entrantes confirmados: %s', table.concat(entrantNames, ', ')), MESSAGE_STATUS_WARNING)

  if DboSystem.runtime.budokaiUseArenaMode then
    Game.broadcastMessage('[Budokai] Arena fisica ativa. Lutadores movidos para a sala de espera.', MESSAGE_STATUS_WARNING)
    for _, entry in ipairs(entries) do
      local entrant = DboSystem.findOnlinePlayerByGuid(entry.guid)
      if entrant then
        DboSystem.sendBudokaiPlayerToWaitingRoom(entrant)
      end
    end
  else
    Game.broadcastMessage('[Budokai] Arena fisica ainda nao foi configurada. O torneio segue em modo logico.', MESSAGE_STATUS_WARNING)
  end

  return DboSystem.beginBudokaiRound(participantGuids)
end

function DboSystem.resolveBudokaiMatch(winnerGuid, loserGuid, reason)
  local opponentGuid = DboSystem.runtime.budokaiActiveOpponents[winnerGuid]
  if opponentGuid ~= loserGuid then
    return false
  end

  local useArenaMode = DboSystem.runtime.budokaiUseArenaMode
  if useArenaMode then
    clearCurrentBudokaiMatch()
  else
    DboSystem.runtime.budokaiActiveOpponents[winnerGuid] = nil
    DboSystem.runtime.budokaiActiveOpponents[loserGuid] = nil
  end

  table.insert(DboSystem.runtime.budokaiNextRoundPlayers, winnerGuid)

  markBudokaiBracketResult(winnerGuid, loserGuid, winnerGuid, reason)

  local winnerPlayer = DboSystem.findOnlinePlayerByGuid(winnerGuid)
  local loserPlayer = DboSystem.findOnlinePlayerByGuid(loserGuid)
  if winnerPlayer then
    addCounterValue(winnerPlayer, DboSystem.storage.budokaiWins, 1)
    winnerPlayer:sendTextMessage(MESSAGE_EVENT_ADVANCE, string.format('Voce avancou no Budokai por %s.', reason or 'vitoria'))
    if useArenaMode then
      DboSystem.sendBudokaiPlayerToWaitingRoom(winnerPlayer)
    end
  end
  if loserPlayer then
    addCounterValue(loserPlayer, DboSystem.storage.budokaiLosses, 1)
    loserPlayer:sendTextMessage(MESSAGE_EVENT_ADVANCE, 'Voce foi eliminado do Budokai.')
    loserPlayer:setStorageValue(DboSystem.storage.budokaiJoinedDay, -1)
    if useArenaMode then
      DboSystem.sendBudokaiPlayerToExit(loserPlayer)
    end
  end

  Game.broadcastMessage(string.format('[Budokai] %s derrotou %s%s.', DboSystem.getBudokaiDisplayName(winnerGuid), DboSystem.getBudokaiDisplayName(loserGuid), reason and (' (' .. reason .. ')') or ''), MESSAGE_STATUS_WARNING)

  if useArenaMode then
    return DboSystem.finalizeBudokaiArenaFlow()
  end

  if DboSystem.getBudokaiActiveMatchCount() == 0 then
    local nextRoundPlayers = shallowCopyArray(DboSystem.runtime.budokaiNextRoundPlayers)
    return DboSystem.beginBudokaiRound(nextRoundPlayers)
  end

  DboSystem.syncOnlinePlayers()
  return true
end

function DboSystem.onBudokaiPlayerDeath(player, killer)
  local loserGuid = player:getGuid()
  local opponentGuid = DboSystem.runtime.budokaiActiveOpponents[loserGuid]
  if not opponentGuid then
    return false
  end

  local reason = 'eliminacao'
  local effectiveKiller = killer
  if effectiveKiller and not effectiveKiller:isPlayer() then
    local master = effectiveKiller:getMaster()
    if master and master:isPlayer() then
      effectiveKiller = master
    end
  end

  if not effectiveKiller or not effectiveKiller:isPlayer() or effectiveKiller:getGuid() ~= opponentGuid then
    reason = 'W.O.'
  end

  return DboSystem.resolveBudokaiMatch(opponentGuid, loserGuid, reason)
end

function DboSystem.onBudokaiPlayerLogout(player)
  local window = DboSystem.getBudokaiWindow()
  local playerGuid = player:getGuid()

  if window.phase == 'registration' and DboSystem.isQueuedForBudokai(player, window) then
    DboSystem.runtime.budokaiParticipants[playerGuid] = nil
    DboSystem.runtime.budokaiParticipantNames[playerGuid] = nil
    player:setStorageValue(DboSystem.storage.budokaiJoinedDay, -1)
    DboSystem.syncOnlinePlayers()
    return true
  end

  local opponentGuid = DboSystem.runtime.budokaiActiveOpponents[playerGuid]
  if opponentGuid then
    return DboSystem.resolveBudokaiMatch(opponentGuid, playerGuid, 'logout')
  end

  if DboSystem.resolveBudokaiQueuedArenaForfeit(playerGuid, 'logout') then
    return true
  end

  removeGuidFromList(DboSystem.runtime.budokaiNextRoundPlayers, playerGuid)
  return false
end

function DboSystem.forceBudokaiWinnerByName(playerName)
  local winnerPlayer = Player(playerName)
  if not winnerPlayer then
    return false, 'Jogador nao encontrado online.'
  end

  local winnerGuid = winnerPlayer:getGuid()
  local loserGuid = DboSystem.runtime.budokaiActiveOpponents[winnerGuid]
  if not loserGuid then
    return false, 'Jogador nao esta em uma luta ativa do Budokai.'
  end

  DboSystem.resolveBudokaiMatch(winnerGuid, loserGuid, 'staff')
  return true, string.format('%s avancou no Budokai.', winnerPlayer:getName())
end

function DboSystem.joinBudokai(player)
  local window = DboSystem.getBudokaiWindow()
  if window.phase ~= 'registration' then
    player:sendCancelMessage('O Budokai diario ainda nao esta aceitando inscricoes.')
    return false
  end

  if DboSystem.runtime.budokaiResolvedDay == window.eventDay then
    player:sendCancelMessage('O Budokai de hoje ja foi encerrado.')
    return false
  end

  if DboSystem.isQueuedForBudokai(player, window) then
    player:sendCancelMessage('Voce ja esta inscrito no Budokai.')
    return false
  end

  if player:getLevel() < DboSystem.budokai.minLevel then
    player:sendCancelMessage(string.format('Voce precisa estar no level %d para entrar no Budokai.', DboSystem.budokai.minLevel))
    return false
  end

  local playerGuid = player:getGuid()
  DboSystem.runtime.budokaiParticipants[playerGuid] = window.eventDay
  DboSystem.runtime.budokaiParticipantNames[playerGuid] = player:getName()
  player:setStorageValue(DboSystem.storage.budokaiJoinedDay, window.eventDay)
  player:sendTextMessage(MESSAGE_STATUS_SMALL, 'Voce entrou na fila do Budokai diario.')
  DboSystem.syncOnlinePlayers()
  return true
end

function DboSystem.leaveBudokai(player)
  local window = DboSystem.getBudokaiWindow()
  local playerGuid = player:getGuid()
  local opponentGuid = DboSystem.runtime.budokaiActiveOpponents[playerGuid]

  if opponentGuid then
    return DboSystem.resolveBudokaiMatch(opponentGuid, playerGuid, 'desistencia')
  end

  if DboSystem.resolveBudokaiQueuedArenaForfeit(playerGuid, 'desistencia') then
    return true
  end

  if not DboSystem.runtime.budokaiParticipants[playerGuid] and not DboSystem.isQueuedForBudokai(player, window) then
    player:sendCancelMessage('Voce nao esta inscrito no Budokai.')
    return false
  end

  DboSystem.runtime.budokaiParticipants[playerGuid] = nil
  DboSystem.runtime.budokaiParticipantNames[playerGuid] = nil
  removeGuidFromList(DboSystem.runtime.budokaiNextRoundPlayers, playerGuid)
  player:setStorageValue(DboSystem.storage.budokaiJoinedDay, -1)
  player:sendTextMessage(MESSAGE_STATUS_SMALL, 'Voce saiu da fila do Budokai diario.')
  DboSystem.syncOnlinePlayers()
  return true
end

function DboSystem.getBudokaiStatus(player)
  local window = DboSystem.getBudokaiWindow()
  local playerGuid = player:getGuid()
  local opponentGuid = DboSystem.runtime.budokaiActiveOpponents[playerGuid]
  local matchLabel = ''
  local arenaStatus = DboSystem.getBudokaiArenaStatus()

  DboSystem.cleanupBudokaiParticipants(window.eventDay)

  if opponentGuid then
    matchLabel = DboSystem.getBudokaiDisplayName(opponentGuid)
  elseif DboSystem.runtime.budokaiUseArenaMode then
    local _, queuedMatch = DboSystem.findBudokaiQueuedMatch(playerGuid)
    if queuedMatch then
      matchLabel = 'Aguardando chamada da arena'
    elseif DboSystem.runtime.budokaiEventDay == window.eventDay and player:getStorageValue(DboSystem.storage.budokaiJoinedDay) == window.eventDay then
      matchLabel = 'Na sala de espera'
    end
  elseif DboSystem.runtime.budokaiEventDay == window.eventDay and player:getStorageValue(DboSystem.storage.budokaiJoinedDay) == window.eventDay then
    matchLabel = 'Aguardando rodada'
  end

  return {
    phase = window.phase,
    phaseLabel = window.phaseLabel,
    countdown = window.countdown,
    joined = DboSystem.isQueuedForBudokai(player, window),
    participants = DboSystem.getBudokaiParticipantCount(window.eventDay),
    minLevel = DboSystem.budokai.minLevel,
    roundLabel = DboSystem.runtime.budokaiRoundLabel,
    matchLabel = matchLabel,
    championName = DboSystem.runtime.budokaiChampionName,
    bracketSummary = DboSystem.getBudokaiBracketSummary(),
    testMode = window.testMode or false,
    arenaLabel = arenaStatus.label,
    arenaReady = arenaStatus.ready,
    ringOutEnabled = arenaStatus.ringOutEnabled,
  }
end

function DboSystem.resolveModeName(player, budokaiStatus)
  if DboSystem.isTransformed(player) then
    return 'Transform'
  end

  if budokaiStatus and budokaiStatus.joined then
    return 'Budokai'
  end

  if player:isPremium() then
    return 'Premium'
  end

  return 'Base'
end

function DboSystem.resolveVisuals(player)
  local budokaiStatus = DboSystem.getBudokaiStatus(player)
  local aura = DboSystem.getActiveAura(player)
  local floorFading = aura and aura.floorFading or 150
  if DboSystem.isTransformed(player) then
    floorFading = math.min(floorFading, 92)
  end

  return {
    auraId = aura and aura.clientAuraId or 0,
    selectedAuraId = aura and aura.id or 0,
    auraName = aura and aura.name or 'Inativa',
    auraDescription = aura and aura.description or 'Nenhuma aura equipada.',
    auraSource = aura and aura.source or 'base',
    auraSpeedBonus = aura and aura.speed or 0,
    auraMagicBonus = aura and aura.magicLevel or 0,
    shader = aura and aura.shader or '',
    modeName = DboSystem.resolveModeName(player, budokaiStatus),
    floorFading = floorFading,
    budokai = budokaiStatus,
  }
end

function DboSystem.getState(player)
  local vocation = player:getVocation()
  local baseVocation = vocation and vocation:getBase() or nil
  local profile = DboSystem.getCharacterProfile(player)
  local visuals = DboSystem.resolveVisuals(player)
  local budokai = visuals.budokai or {}

  return {
    level = player:getLevel(),
    premium = player:isPremium(),
    transformed = DboSystem.isTransformed(player),
    vocationId = vocation and vocation:getId() or 0,
    formName = vocation and vocation:getName() or 'Unknown',
    baseFormName = baseVocation and baseVocation:getName() or 'Unknown',
    profileId = profile.id,
    profileName = profile.name,
    profileTitle = profile.title,
    auraId = visuals.auraId,
    selectedAuraId = visuals.selectedAuraId,
    auraName = visuals.auraName,
    auraDescription = visuals.auraDescription,
    auraSource = visuals.auraSource,
    auraSpeedBonus = visuals.auraSpeedBonus,
    auraMagicBonus = visuals.auraMagicBonus,
    shader = visuals.shader,
    modeName = visuals.modeName,
    dashDistance = DboSystem.visual.dashDistance,
    floorFading = visuals.floorFading,
    budokaiPhase = budokai.phase or 'closed',
    budokaiPhaseLabel = budokai.phaseLabel or 'Fechado',
    budokaiCountdown = budokai.countdown or 0,
    budokaiJoined = budokai.joined or false,
    budokaiParticipants = budokai.participants or 0,
    budokaiMinLevel = budokai.minLevel or DboSystem.budokai.minLevel,
    budokaiRoundLabel = budokai.roundLabel or '',
    budokaiMatchLabel = budokai.matchLabel or '',
    budokaiChampionName = budokai.championName or '',
    budokaiBracketSummary = budokai.bracketSummary or '',
    budokaiTestMode = budokai.testMode or false,
    budokaiArenaLabel = budokai.arenaLabel or 'Bracket logico',
    budokaiArenaReady = budokai.arenaReady or false,
    budokaiRingOutEnabled = budokai.ringOutEnabled or false,
    budokaiWins = getCounterValue(player, DboSystem.storage.budokaiWins),
    budokaiLosses = getCounterValue(player, DboSystem.storage.budokaiLosses),
  }
end

function DboSystem.applyPlayerState(player)
  return DboSystem.applyAuraBonuses(player)
end

function DboSystem.send(player, action, data)
  if not player or not player:isPlayer() or not player:isUsingOtClient() then
    return false
  end

  local ok, payload = pcall(function()
    return json.encode({
      action = action,
      data = data or {}
    })
  end)

  if not ok then
    return false
  end

  return player:sendExtendedOpcode(DBO_OPCODE, payload)
end

function DboSystem.syncPlayer(player)
  return DboSystem.send(player, 'sync', DboSystem.getState(player))
end

function DboSystem.tryDash(player, distance)
  local maxSteps = math.max(1, math.min(tonumber(distance) or DboSystem.visual.dashDistance, 6))
  local direction = player:getDirection()
  local currentPosition = player:getPosition()
  local targetPosition = Position(currentPosition.x, currentPosition.y, currentPosition.z)

  for _ = 1, maxSteps do
    local nextPosition = Position(targetPosition.x, targetPosition.y, targetPosition.z)

    if direction == DIRECTION_NORTH then
      nextPosition.y = nextPosition.y - 1
    elseif direction == DIRECTION_EAST then
      nextPosition.x = nextPosition.x + 1
    elseif direction == DIRECTION_SOUTH then
      nextPosition.y = nextPosition.y + 1
    elseif direction == DIRECTION_WEST then
      nextPosition.x = nextPosition.x - 1
    else
      break
    end

    local tile = Tile(nextPosition)
    if not tile or not tile:isWalkable() then
      break
    end

    targetPosition = nextPosition
  end

  if targetPosition.x == currentPosition.x and targetPosition.y == currentPosition.y and targetPosition.z == currentPosition.z then
    player:sendCancelMessage('No space to dash.')
    return false
  end

  player:teleportTo(targetPosition)
  targetPosition:sendMagicEffect(CONST_ME_TELEPORT)
  return true
end
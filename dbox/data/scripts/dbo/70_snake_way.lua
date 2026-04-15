SnakeWayTrial = SnakeWayTrial or {}

SnakeWayTrial.storage = {
  state = 910140,
  snakeKills = 910141,
  hellFightKills = 910142,
  bossDefeated = 910143,
  snakeGateUnlocked = 60041,
  hellGateUnlocked = 60042,
  rewardGateUnlocked = 60043,
}

SnakeWayTrial.quest = {
  minLevel = 240,
  snakeKillsRequired = 8,
  hellFightKillsRequired = 4,
  rewardExperience = 1250000,
  rewardItemId = 12988,
  rewardItemCount = 12,
  questLogStartStorage = 2044,
  questLogStepStorage = 2045,
  completionStorage = 60040,
}

local function getStorage(player, storageKey)
  local value = player:getStorageValue(storageKey)
  if value < 0 then
    return 0
  end
  return value
end

function SnakeWayTrial.getState(player)
  return getStorage(player, SnakeWayTrial.storage.state)
end

function SnakeWayTrial.getSnakeKills(player)
  return getStorage(player, SnakeWayTrial.storage.snakeKills)
end

function SnakeWayTrial.getHellFightKills(player)
  return getStorage(player, SnakeWayTrial.storage.hellFightKills)
end

function SnakeWayTrial.getProgressText(player)
  local state = SnakeWayTrial.getState(player)

  if state < 1 then
    return 'Fale serpente com o Guia do Kaioh para iniciar a prova do Caminho da Serpente.'
  end

  if state == 1 then
    return string.format('Atravesse a primeira ponte e derrote %d/%d Snakes no trecho inicial do Caminho da Serpente.', SnakeWayTrial.getSnakeKills(player), SnakeWayTrial.quest.snakeKillsRequired)
  end

  if state == 2 then
    return string.format('O primeiro portao caiu. Agora derrote %d/%d Hell Fights na zona infernal central.', SnakeWayTrial.getHellFightKills(player), SnakeWayTrial.quest.hellFightKillsRequired)
  end

  if state == 3 then
    return 'A antecamara final foi aberta. Puxe a alavanca e derrote o guardiao infernal do Snake Way.'
  end

  if state == 4 then
    return 'O guardiao caiu. O ultimo portao foi aberto. Entre na sala final e abra o bau para liberar sua aura de quest.'
  end

  return 'Voce ja concluiu a primeira prova do Caminho da Serpente.'
end

function SnakeWayTrial.acceptQuest(player)
  if not KaiohAnnex or player:getStorageValue(KaiohAnnex.quest.completionStorage) ~= 1 then
    return false, 'Primeiro conclua a base do Kaioh Annex antes de tentar o Caminho da Serpente.'
  end

  if player:getLevel() < SnakeWayTrial.quest.minLevel then
    return false, string.format('Voce precisa estar no level %d para encarar esse trecho do Snake Way.', SnakeWayTrial.quest.minLevel)
  end

  if player:getStorageValue(SnakeWayTrial.quest.completionStorage) == 1 then
    return false, 'Voce ja concluiu a primeira prova do Caminho da Serpente.'
  end

  if SnakeWayTrial.getState(player) >= 1 then
    return false, SnakeWayTrial.getProgressText(player)
  end

  player:setStorageValue(SnakeWayTrial.storage.state, 1)
  player:setStorageValue(SnakeWayTrial.storage.snakeKills, 0)
  player:setStorageValue(SnakeWayTrial.storage.hellFightKills, 0)
  player:setStorageValue(SnakeWayTrial.storage.bossDefeated, 0)
  player:setStorageValue(SnakeWayTrial.storage.snakeGateUnlocked, -1)
  player:setStorageValue(SnakeWayTrial.storage.hellGateUnlocked, -1)
  player:setStorageValue(SnakeWayTrial.storage.rewardGateUnlocked, -1)
  player:setStorageValue(SnakeWayTrial.quest.questLogStartStorage, 1)
  player:setStorageValue(SnakeWayTrial.quest.questLogStepStorage, 2)
  return true, 'Prova aceita. Atravesse a primeira ponte do Snake Way e limpe a rota das serpentes.'
end

function SnakeWayTrial.getEntryPosition(player)
  if not SnakeWayTrial.config or not SnakeWayTrial.config.map then
    return nil, 'O trecho do Snake Way ainda nao foi montado.'
  end

  local state = SnakeWayTrial.getState(player)
  if state >= 4 then
    return SnakeWayTrial.config.map.rewardCheckpointPos, 'Voce voltou direto para a sala final do Snake Way.'
  end

  if state >= 3 then
    return SnakeWayTrial.config.map.bossCheckpointPos, 'Voce voltou direto para a antecamara final do Snake Way.'
  end

  if state >= 2 then
    return SnakeWayTrial.config.map.midCheckpointPos, 'Voce voltou direto para o checkpoint central do Snake Way.'
  end

  return SnakeWayTrial.config.map.spawnPos, 'Voce entrou no trecho inicial do Caminho da Serpente.'
end

function SnakeWayTrial.teleportToMap(player)
  local destination, message = SnakeWayTrial.getEntryPosition(player)
  if not destination then
    return false, message
  end

  local origin = player:getPosition()
  origin:sendMagicEffect(CONST_ME_TELEPORT)
  player:teleportTo(destination)
  destination:sendMagicEffect(CONST_ME_TELEPORT)
  return true, message
end

function SnakeWayTrial.hasActiveBoss()
  if not SnakeWayTrial.config or not SnakeWayTrial.config.map then
    return false
  end

  local spectators = Game.getSpectators(SnakeWayTrial.config.map.bossRoomCenterPos, false, false, 6, 6, 4, 4)
  for _, spectator in ipairs(spectators) do
    if spectator and spectator:isMonster() and spectator:getName():lower() == 'quest demonic' then
      return true
    end
  end

  return false
end

function SnakeWayTrial.activateBossLever(player)
  if SnakeWayTrial.getState(player) < 3 then
    return false, SnakeWayTrial.getProgressText(player)
  end

  if player:getStorageValue(SnakeWayTrial.storage.bossDefeated) == 1 or SnakeWayTrial.getState(player) >= 4 then
    return false, 'O guardiao do Snake Way ja caiu. Atravesse o ultimo portao e pegue o premio.'
  end

  if SnakeWayTrial.hasActiveBoss() then
    return false, 'O guardiao infernal ja esta ativo no santuario.'
  end

  local boss = Game.createMonster('Quest Demonic', SnakeWayTrial.config.map.bossPos, false, false)
  if not boss then
    return false, 'Nao foi possivel materializar o guardiao do Snake Way agora. Tente novamente em instantes.'
  end

  boss:setDirection(DIRECTION_WEST)
  SnakeWayTrial.config.map.bossPos:sendMagicEffect(CONST_ME_MORTAREA)
  return true, 'A alavanca abriu o setor proibido. O guardiao infernal apareceu no fim do Snake Way.'
end

function SnakeWayTrial.claimChestReward(player)
  if SnakeWayTrial.getState(player) < 4 or player:getStorageValue(SnakeWayTrial.storage.bossDefeated) ~= 1 then
    return false, SnakeWayTrial.getProgressText(player)
  end

  if player:getStorageValue(SnakeWayTrial.quest.completionStorage) == 1 then
    return false, 'Esse bau do Snake Way ja foi aberto por voce.'
  end

  local rewardWeight = ItemType(SnakeWayTrial.quest.rewardItemId):getWeight(SnakeWayTrial.quest.rewardItemCount)
  if player:getFreeCapacity() < rewardWeight then
    return false, 'Voce nao tem capacidade suficiente para carregar a recompensa do Snake Way.'
  end

  player:setStorageValue(SnakeWayTrial.storage.state, 5)
  player:setStorageValue(SnakeWayTrial.quest.completionStorage, 1)
  player:setStorageValue(SnakeWayTrial.storage.snakeGateUnlocked, 1)
  player:setStorageValue(SnakeWayTrial.storage.hellGateUnlocked, 1)
  player:setStorageValue(SnakeWayTrial.storage.rewardGateUnlocked, 1)
  player:setStorageValue(SnakeWayTrial.quest.questLogStepStorage, 6)
  player:addExperience(SnakeWayTrial.quest.rewardExperience)
  player:addItem(SnakeWayTrial.quest.rewardItemId, SnakeWayTrial.quest.rewardItemCount)

  if DboSystem then
    DboSystem.setAuraUnlock(player, 'quest', true)
    DboSystem.applyPlayerState(player)
    DboSystem.syncPlayer(player)
  else
    player:setStorageValue(910003, 1)
  end

  return true, 'Bau aberto: experiencia, Senzu Beans e a aura de quest Alma do Dragao foram liberadas pelo Snake Way.'
end

function SnakeWayTrial.onKill(player, target)
  if not player or not target or not target:isMonster() then
    return true
  end

  local state = SnakeWayTrial.getState(player)
  if state < 1 or state >= 5 then
    return true
  end

  local monsterName = target:getName():lower()

  if state == 1 and monsterName == 'snake' then
    local kills = SnakeWayTrial.getSnakeKills(player) + 1
    player:setStorageValue(SnakeWayTrial.storage.snakeKills, kills)
    if kills >= SnakeWayTrial.quest.snakeKillsRequired then
      player:setStorageValue(SnakeWayTrial.storage.state, 2)
      player:setStorageValue(SnakeWayTrial.storage.snakeGateUnlocked, 1)
      player:setStorageValue(SnakeWayTrial.quest.questLogStepStorage, 3)
      player:sendTextMessage(MESSAGE_EVENT_ADVANCE, 'A primeira ponte foi limpa. O primeiro portao do Snake Way foi liberado e a zona infernal central agora esta aberta.')
    else
      player:sendTextMessage(MESSAGE_STATUS_SMALL, string.format('[Snake Way] Serpentes %d/%d.', kills, SnakeWayTrial.quest.snakeKillsRequired))
    end
    return true
  end

  if state == 2 and monsterName == 'hell fight' then
    local kills = SnakeWayTrial.getHellFightKills(player) + 1
    player:setStorageValue(SnakeWayTrial.storage.hellFightKills, kills)
    if kills >= SnakeWayTrial.quest.hellFightKillsRequired then
      player:setStorageValue(SnakeWayTrial.storage.state, 3)
      player:setStorageValue(SnakeWayTrial.storage.hellGateUnlocked, 1)
      player:setStorageValue(SnakeWayTrial.quest.questLogStepStorage, 4)
      player:sendTextMessage(MESSAGE_EVENT_ADVANCE, 'A zona infernal caiu. O segundo portao foi aberto. Va ate a antecamara e puxe a alavanca do guardiao final.')
    else
      player:sendTextMessage(MESSAGE_STATUS_SMALL, string.format('[Snake Way] Guardas infernais %d/%d.', kills, SnakeWayTrial.quest.hellFightKillsRequired))
    end
    return true
  end

  if state == 3 and monsterName == 'quest demonic' then
    player:setStorageValue(SnakeWayTrial.storage.bossDefeated, 1)
    player:setStorageValue(SnakeWayTrial.storage.state, 4)
    player:setStorageValue(SnakeWayTrial.storage.rewardGateUnlocked, 1)
    player:setStorageValue(SnakeWayTrial.quest.questLogStepStorage, 5)
    player:sendTextMessage(MESSAGE_EVENT_ADVANCE, 'O guardiao infernal caiu. O ultimo portao foi aberto. Entre na sala final e abra o bau do Snake Way.')
    return true
  end

  return true
end

local function spawnConfiguredMonster(entry)
  local tile = Tile(entry.position)
  local topCreature = tile and tile:getTopCreature() or nil
  if topCreature then
    return true
  end

  local monster = Game.createMonster(entry.name, entry.position, false, false)
  if monster and entry.direction then
    monster:setDirection(entry.direction)
  end
  return true
end

local snakeWayRespawn = GlobalEvent('SnakeWayRespawn')

function snakeWayRespawn.onThink(interval)
  if not SnakeWayTrial.config or not SnakeWayTrial.config.monsterSpawns then
    return true
  end

  for _, spawnEntry in ipairs(SnakeWayTrial.config.monsterSpawns) do
    spawnConfiguredMonster(spawnEntry)
  end

  return true
end

snakeWayRespawn:interval(15000)
snakeWayRespawn:register()

local snakeWayKill = CreatureEvent('SnakeWayKill')

function snakeWayKill.onKill(player, target)
  return SnakeWayTrial.onKill(player, target)
end

snakeWayKill:register()
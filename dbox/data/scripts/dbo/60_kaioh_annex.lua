KaiohAnnex = KaiohAnnex or {}

KaiohAnnex.storage = {
  state = 910130,
  snakeKills = 910131,
  janembaKills = 910132,
  bossDefeated = 910133,
  snakeGateUnlocked = 60032,
  bossGateUnlocked = 60033,
  rewardGateUnlocked = 60034,
}

KaiohAnnex.quest = {
  minLevel = 220,
  snakeKillsRequired = 6,
  janembaKillsRequired = 4,
  rewardExperience = 850000,
  rewardItemId = 12988,
  rewardItemCount = 8,
  questLogStartStorage = 2042,
  questLogStepStorage = 2043,
  completionStorage = 60031,
}

local function getStorage(player, storageKey)
  local value = player:getStorageValue(storageKey)
  if value < 0 then
    return 0
  end
  return value
end

function KaiohAnnex.getState(player)
  return getStorage(player, KaiohAnnex.storage.state)
end

function KaiohAnnex.getSnakeKills(player)
  return getStorage(player, KaiohAnnex.storage.snakeKills)
end

function KaiohAnnex.getJanembaKills(player)
  return getStorage(player, KaiohAnnex.storage.janembaKills)
end

function KaiohAnnex.getProgressText(player)
  local state = KaiohAnnex.getState(player)

  if state < 1 then
    return 'Fale com o Guia do Kaioh para aceitar a missao base do anexo.'
  end

  if state == 1 then
    return string.format('Derrote %d/%d Snakes no corredor inicial do anexo.', KaiohAnnex.getSnakeKills(player), KaiohAnnex.quest.snakeKillsRequired)
  end

  if state == 2 then
    return string.format('Derrote %d/%d Janembas no setor central.', KaiohAnnex.getJanembaKills(player), KaiohAnnex.quest.janembaKillsRequired)
  end

  if state == 3 then
    return 'O santuario final foi aberto. Entre na antecamara, puxe a alavanca e invoque o Big Janemba.'
  end

  if state == 4 then
    return 'Big Janemba caiu. A sala do premio foi aberta. Atravesse o terceiro portao e abra o bau sagrado.'
  end

  return 'Voce ja concluiu a base do Kaioh Annex.'
end

function KaiohAnnex.hasActiveBoss()
  if not KaiohAnnex.config or not KaiohAnnex.config.map or not KaiohAnnex.config.map.bossRoomCenterPos then
    return false
  end

  local spectators = Game.getSpectators(KaiohAnnex.config.map.bossRoomCenterPos, false, false, 5, 5, 4, 4)
  for _, spectator in ipairs(spectators) do
    if spectator and spectator:isMonster() and spectator:getName():lower() == 'big janemba' then
      return true
    end
  end

  return false
end

function KaiohAnnex.getEntryPosition(player)
  if not KaiohAnnex.config or not KaiohAnnex.config.map then
    return nil, 'O mapa do anexo ainda nao foi montado.'
  end

  local state = KaiohAnnex.getState(player)
  if state >= 4 then
    return KaiohAnnex.config.map.rewardCheckpointPos, 'Voce voltou direto para a sala do premio do Kaioh Annex.'
  end

  if state >= 3 then
    return KaiohAnnex.config.map.bossCheckpointPos, 'Voce voltou direto para a antecamara do santuario final.'
  end

  return KaiohAnnex.config.map.spawnPos, 'Voce entrou no circuito inicial do Kaioh Annex.'
end

function KaiohAnnex.acceptQuest(player)
  if player:getLevel() < KaiohAnnex.quest.minLevel then
    return false, string.format('Voce precisa estar no level %d para entrar nessa prova.', KaiohAnnex.quest.minLevel)
  end

  if player:getStorageValue(KaiohAnnex.quest.completionStorage) == 1 then
    return false, 'Voce ja finalizou a quest base do Kaioh Annex.'
  end

  if KaiohAnnex.getState(player) >= 1 then
    return false, KaiohAnnex.getProgressText(player)
  end

  player:setStorageValue(KaiohAnnex.storage.state, 1)
  player:setStorageValue(KaiohAnnex.storage.snakeKills, 0)
  player:setStorageValue(KaiohAnnex.storage.janembaKills, 0)
  player:setStorageValue(KaiohAnnex.storage.bossDefeated, 0)
  player:setStorageValue(KaiohAnnex.storage.snakeGateUnlocked, -1)
  player:setStorageValue(KaiohAnnex.storage.bossGateUnlocked, -1)
  player:setStorageValue(KaiohAnnex.storage.rewardGateUnlocked, -1)
  player:setStorageValue(KaiohAnnex.quest.questLogStartStorage, 1)
  player:setStorageValue(KaiohAnnex.quest.questLogStepStorage, 2)
  return true, 'Missao aceita. Atravesse a gate e limpe o corredor das serpentes.'
end

function KaiohAnnex.teleportToMap(player)
  local destination, message = KaiohAnnex.getEntryPosition(player)
  if not destination then
    return false, message
  end

  local origin = player:getPosition()
  origin:sendMagicEffect(CONST_ME_TELEPORT)
  player:teleportTo(destination)
  destination:sendMagicEffect(CONST_ME_TELEPORT)
  return true, message
end

function KaiohAnnex.activateBossLever(player)
  if KaiohAnnex.getState(player) < 3 then
    return false, KaiohAnnex.getProgressText(player)
  end

  if player:getStorageValue(KaiohAnnex.storage.bossDefeated) == 1 or KaiohAnnex.getState(player) >= 4 then
    return false, 'Big Janemba ja foi derrotado. Atravesse o terceiro portao e pegue o premio final.'
  end

  if KaiohAnnex.hasActiveBoss() then
    return false, 'Big Janemba ja esta ativo no santuario final.'
  end

  local boss = Game.createMonster('Big Janemba', KaiohAnnex.config.map.bossPos, false, false)
  if not boss then
    return false, 'Nao foi possivel materializar o Big Janemba agora. Tente novamente em instantes.'
  end

  boss:setDirection(DIRECTION_WEST)
  KaiohAnnex.config.map.bossPos:sendMagicEffect(CONST_ME_MORTAREA)
  return true, 'A alavanca rompeu o santuario. Big Janemba apareceu na arena final.'
end

function KaiohAnnex.giveReward(player)
  if player:getStorageValue(KaiohAnnex.quest.completionStorage) == 1 then
    return false, 'A recompensa ja foi retirada do bau sagrado do Kaioh Annex.'
  end

  if KaiohAnnex.getState(player) < 4 then
    return false, KaiohAnnex.getProgressText(player)
  end

  return false, 'A recompensa final agora fica na sala do premio. Atravesse o terceiro portao e abra o bau sagrado.'
end

function KaiohAnnex.claimChestReward(player)
  if KaiohAnnex.getState(player) < 4 or player:getStorageValue(KaiohAnnex.storage.bossDefeated) ~= 1 then
    return false, KaiohAnnex.getProgressText(player)
  end

  if player:getStorageValue(KaiohAnnex.quest.completionStorage) == 1 then
    return false, 'Esse bau ja foi aberto por voce.'
  end

  local rewardWeight = ItemType(KaiohAnnex.quest.rewardItemId):getWeight(KaiohAnnex.quest.rewardItemCount)
  if player:getFreeCapacity() < rewardWeight then
    return false, 'Voce nao tem capacidade suficiente para carregar a recompensa do bau.'
  end

  player:setStorageValue(KaiohAnnex.storage.state, 5)
  player:setStorageValue(KaiohAnnex.quest.completionStorage, 1)
  player:setStorageValue(KaiohAnnex.storage.snakeGateUnlocked, 1)
  player:setStorageValue(KaiohAnnex.storage.bossGateUnlocked, 1)
  player:setStorageValue(KaiohAnnex.storage.rewardGateUnlocked, 1)
  player:setStorageValue(KaiohAnnex.quest.questLogStepStorage, 6)
  player:addExperience(KaiohAnnex.quest.rewardExperience)
  player:addItem(KaiohAnnex.quest.rewardItemId, KaiohAnnex.quest.rewardItemCount)
  return true, 'Bau aberto: voce recebeu experiencia, Senzu Beans e concluiu a base do Kaioh Annex.'
end

function KaiohAnnex.onKill(player, target)
  if not player or not target or not target:isMonster() then
    return true
  end

  local state = KaiohAnnex.getState(player)
  if state < 1 or state >= 5 then
    return true
  end

  local monsterName = target:getName():lower()

  if state == 1 and monsterName == 'snake' then
    local kills = KaiohAnnex.getSnakeKills(player) + 1
    player:setStorageValue(KaiohAnnex.storage.snakeKills, kills)
    if kills >= KaiohAnnex.quest.snakeKillsRequired then
      player:setStorageValue(KaiohAnnex.storage.state, 2)
      player:setStorageValue(KaiohAnnex.storage.snakeGateUnlocked, 1)
      player:setStorageValue(KaiohAnnex.quest.questLogStepStorage, 3)
      player:sendTextMessage(MESSAGE_EVENT_ADVANCE, 'As serpentes foram derrotadas. O primeiro portao foi liberado. Agora avance sobre os Janembas do setor central.')
    else
      player:sendTextMessage(MESSAGE_STATUS_SMALL, string.format('[Kaioh Annex] Serpentes %d/%d.', kills, KaiohAnnex.quest.snakeKillsRequired))
    end
    return true
  end

  if state == 2 and monsterName == 'janemba' then
    local kills = KaiohAnnex.getJanembaKills(player) + 1
    player:setStorageValue(KaiohAnnex.storage.janembaKills, kills)
    if kills >= KaiohAnnex.quest.janembaKillsRequired then
      player:setStorageValue(KaiohAnnex.storage.state, 3)
      player:setStorageValue(KaiohAnnex.storage.bossGateUnlocked, 1)
      player:setStorageValue(KaiohAnnex.quest.questLogStepStorage, 4)
      player:sendTextMessage(MESSAGE_EVENT_ADVANCE, 'O setor central caiu. O segundo portao foi liberado. Entre na antecamara do santuario e puxe a alavanca para invocar o Big Janemba.')
    else
      player:sendTextMessage(MESSAGE_STATUS_SMALL, string.format('[Kaioh Annex] Janembas %d/%d.', kills, KaiohAnnex.quest.janembaKillsRequired))
    end
    return true
  end

  if state == 3 and monsterName == 'big janemba' then
    player:setStorageValue(KaiohAnnex.storage.bossDefeated, 1)
    player:setStorageValue(KaiohAnnex.storage.state, 4)
    player:setStorageValue(KaiohAnnex.storage.rewardGateUnlocked, 1)
    player:setStorageValue(KaiohAnnex.quest.questLogStepStorage, 5)
    player:sendTextMessage(MESSAGE_EVENT_ADVANCE, 'Big Janemba foi derrotado. O terceiro portao foi liberado e a sala do premio ja pode ser saqueada.')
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

local kaiohAnnexRespawn = GlobalEvent('KaiohAnnexRespawn')

function kaiohAnnexRespawn.onThink(interval)
  if not KaiohAnnex.config or not KaiohAnnex.config.monsterSpawns then
    return true
  end

  for _, spawnEntry in ipairs(KaiohAnnex.config.monsterSpawns) do
    spawnConfiguredMonster(spawnEntry)
  end

  return true
end

kaiohAnnexRespawn:interval(15000)
kaiohAnnexRespawn:register()

local kaiohAnnexKill = CreatureEvent('KaiohAnnexKill')

function kaiohAnnexKill.onKill(player, target)
  return KaiohAnnex.onKill(player, target)
end

kaiohAnnexKill:register()
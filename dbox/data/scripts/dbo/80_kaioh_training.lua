KaiohTraining = KaiohTraining or {}

KaiohTraining.storage = {
  state = 910150,
  janembaKills = 910151,
  summonKills = 910152,
  eliteKills = 910153,
  bossDefeated = 910154,
  trainingBoostUnlocked = 910158,
  orbitGateUnlocked = 60051,
  coreGateUnlocked = 60052,
  rewardGateUnlocked = 60053,
}

KaiohTraining.quest = {
  minLevel = 260,
  janembaKillsRequired = 6,
  summonKillsRequired = 5,
  eliteKillsRequired = 4,
  rewardExperience = 2250000,
  rewardItemId = 12988,
  rewardItemCount = 20,
  skillTrainingMultiplier = 1.5,
  questLogStartStorage = 2046,
  questLogStepStorage = 2047,
  completionStorage = 60050,
}

KaiohTraining.runtime = KaiohTraining.runtime or {
  furiousBossId = 0,
  phaseOneDone = false,
  phaseTwoDone = false,
  nextPulseAt = 0,
}

local bossAddPositions = {
  Position(5942, 5601, 7),
  Position(5942, 5609, 7),
  Position(5951, 5601, 7),
  Position(5951, 5609, 7),
}

local function getStorage(player, storageKey)
  local value = player:getStorageValue(storageKey)
  if value < 0 then
    return 0
  end
  return value
end

function KaiohTraining.getState(player)
  return getStorage(player, KaiohTraining.storage.state)
end

function KaiohTraining.getJanembaKills(player)
  return getStorage(player, KaiohTraining.storage.janembaKills)
end

function KaiohTraining.getSummonKills(player)
  return getStorage(player, KaiohTraining.storage.summonKills)
end

function KaiohTraining.getEliteKills(player)
  return getStorage(player, KaiohTraining.storage.eliteKills)
end

function KaiohTraining.getProgressText(player)
  local state = KaiohTraining.getState(player)

  if state < 1 then
    return 'Fale planeta com o Guia do Kaioh para iniciar o treino de gravidade no planeta do Sr. Kaioh.'
  end

  if state == 1 then
    return string.format('Derrote %d/%d Janembas na pista orbital antes de entrar no nucleo de gravidade.', KaiohTraining.getJanembaKills(player), KaiohTraining.quest.janembaKillsRequired)
  end

  if state == 2 then
    return string.format('A pista orbital foi limpa. Agora derrote %d/%d Janemba Summons no setor 10x de gravidade.', KaiohTraining.getSummonKills(player), KaiohTraining.quest.summonKillsRequired)
  end

  if state == 3 then
    return string.format('As invocacoes cairam. Derrote %d/%d elites corrompidas no nucleo do planeta.', KaiohTraining.getEliteKills(player), KaiohTraining.quest.eliteKillsRequired)
  end

  if state == 4 then
    return 'O nucleo foi estabilizado. Puxe a alavanca do santuario e derrote o Furious Janemba do treino final.'
  end

  if state == 5 then
    return 'O Furious Janemba caiu. O ultimo portao foi aberto. Entre na sala final e abra o bau do treino do Sr. Kaioh.'
  end

  return string.format('Voce ja concluiu o treino de gravidade do planeta do Sr. Kaioh. Seu treino de skills agora rende %.1fx mais.', KaiohTraining.quest.skillTrainingMultiplier)
end

function KaiohTraining.acceptQuest(player)
  if not SnakeWayTrial or player:getStorageValue(SnakeWayTrial.quest.completionStorage) ~= 1 then
    return false, 'Primeiro conclua a rota longa do Snake Way antes de subir para o treino de gravidade do Sr. Kaioh.'
  end

  if player:getLevel() < KaiohTraining.quest.minLevel then
    return false, string.format('Voce precisa estar no level %d para suportar a gravidade do planeta do Sr. Kaioh.', KaiohTraining.quest.minLevel)
  end

  if player:getStorageValue(KaiohTraining.quest.completionStorage) == 1 then
    return false, 'Voce ja concluiu o treino de gravidade do planeta do Sr. Kaioh.'
  end

  if KaiohTraining.getState(player) >= 1 then
    return false, KaiohTraining.getProgressText(player)
  end

  player:setStorageValue(KaiohTraining.storage.state, 1)
  player:setStorageValue(KaiohTraining.storage.janembaKills, 0)
  player:setStorageValue(KaiohTraining.storage.summonKills, 0)
  player:setStorageValue(KaiohTraining.storage.eliteKills, 0)
  player:setStorageValue(KaiohTraining.storage.bossDefeated, 0)
  player:setStorageValue(KaiohTraining.storage.orbitGateUnlocked, -1)
  player:setStorageValue(KaiohTraining.storage.coreGateUnlocked, -1)
  player:setStorageValue(KaiohTraining.storage.rewardGateUnlocked, -1)
  player:setStorageValue(KaiohTraining.quest.questLogStartStorage, 1)
  player:setStorageValue(KaiohTraining.quest.questLogStepStorage, 2)
  return true, 'Treino aceito. Comece limpando a pista orbital do planeta do Sr. Kaioh e prepare-se para ondas de inimigos cada vez mais pesadas.'
end

function KaiohTraining.getEntryPosition(player)
  if not KaiohTraining.config or not KaiohTraining.config.map then
    return nil, 'O planeta do Sr. Kaioh ainda nao foi montado.'
  end

  if player:getStorageValue(KaiohTraining.quest.completionStorage) == 1 then
    return KaiohTraining.config.map.spawnPos, 'Voce voltou ao inicio do planeta do Sr. Kaioh para revisar o treino inteiro.'
  end

  local state = KaiohTraining.getState(player)
  if state >= 5 then
    return KaiohTraining.config.map.rewardCheckpointPos, 'Voce voltou direto para a sala final do treino do Sr. Kaioh.'
  end

  if state >= 4 then
    return KaiohTraining.config.map.bossCheckpointPos, 'Voce voltou direto para o santuario final do treino do Sr. Kaioh.'
  end

  if state >= 3 then
    return KaiohTraining.config.map.coreCheckpointPos, 'Voce voltou direto para o nucleo do planeta do Sr. Kaioh.'
  end

  if state >= 2 then
    return KaiohTraining.config.map.gravityCheckpointPos, 'Voce voltou direto para o setor 10x de gravidade do planeta do Sr. Kaioh.'
  end

  return KaiohTraining.config.map.spawnPos, 'Voce entrou no planeta do Sr. Kaioh para iniciar o treino de gravidade.'
end

function KaiohTraining.teleportToMap(player)
  local destination, message = KaiohTraining.getEntryPosition(player)
  if not destination then
    return false, message
  end

  local origin = player:getPosition()
  origin:sendMagicEffect(CONST_ME_TELEPORT)
  player:teleportTo(destination)
  destination:sendMagicEffect(CONST_ME_TELEPORT)
  return true, message
end

function KaiohTraining.hasActiveBoss()
  return KaiohTraining.getActiveBoss() ~= nil
end

function KaiohTraining.getActiveBoss()
  if not KaiohTraining.config or not KaiohTraining.config.map then
    return nil
  end

  local runtimeBossId = KaiohTraining.runtime.furiousBossId or 0
  if runtimeBossId > 0 then
    local runtimeBoss = Creature(runtimeBossId)
    if runtimeBoss and runtimeBoss:isMonster() and runtimeBoss:getName():lower() == 'furious janemba' then
      return runtimeBoss
    end
  end

  local spectators = Game.getSpectators(KaiohTraining.config.map.bossRoomCenterPos, false, false, 8, 8, 6, 6)
  for _, spectator in ipairs(spectators) do
    if spectator and spectator:isMonster() and spectator:getName():lower() == 'furious janemba' then
      KaiohTraining.runtime.furiousBossId = spectator:getId()
      return spectator
    end
  end

  return nil
end

function KaiohTraining.resetBossRuntime()
  KaiohTraining.runtime.furiousBossId = 0
  KaiohTraining.runtime.phaseOneDone = false
  KaiohTraining.runtime.phaseTwoDone = false
  KaiohTraining.runtime.nextPulseAt = 0
end

function KaiohTraining.damageBossRoomPlayers(minDamage, maxDamage, effect, broadcastMessage)
  if not KaiohTraining.config or not KaiohTraining.config.map then
    return true
  end

  local spectators = Game.getSpectators(KaiohTraining.config.map.bossRoomCenterPos, false, true, 8, 8, 6, 6)
  for _, spectator in ipairs(spectators) do
    if spectator and spectator:isPlayer() then
      doTargetCombatHealth(0, spectator, COMBAT_PHYSICALDAMAGE, -minDamage, -maxDamage, effect or CONST_ME_MORTAREA)
      if broadcastMessage then
        spectator:sendTextMessage(MESSAGE_STATUS_WARNING, broadcastMessage)
      end
    end
  end

  return true
end

function KaiohTraining.spawnBossAdds(monsterNames)
  for index, monsterName in ipairs(monsterNames or {}) do
    local position = bossAddPositions[index]
    if position then
      local tile = Tile(position)
      local topCreature = tile and tile:getTopCreature() or nil
      if not topCreature then
        local summon = Game.createMonster(monsterName, position, false, false)
        if summon then
          summon:setDirection(DIRECTION_WEST)
          position:sendMagicEffect(CONST_ME_TELEPORT)
        end
      end
    end
  end
  return true
end

function KaiohTraining.handleBossMechanics()
  local boss = KaiohTraining.getActiveBoss()
  if not boss then
    KaiohTraining.resetBossRuntime()
    return true
  end

  local now = os.time()
  if KaiohTraining.runtime.nextPulseAt == 0 then
    KaiohTraining.runtime.nextPulseAt = now + 7
  end

  local maxHealth = boss:getMaxHealth()
  local healthPercent = maxHealth > 0 and (boss:getHealth() / maxHealth) or 1

  if not KaiohTraining.runtime.phaseOneDone and healthPercent <= 0.75 then
    KaiohTraining.runtime.phaseOneDone = true
    boss:say('Sintam o peso de 10x!', TALKTYPE_MONSTER_SAY)
    boss:getPosition():sendMagicEffect(CONST_ME_MORTAREA)
    KaiohTraining.damageBossRoomPlayers(450, 700, CONST_ME_EXPLOSIONAREA, 'Uma onda de gravidade percorreu a arena do Sr. Kaioh.')
    KaiohTraining.spawnBossAdds({ 'Janemba Summon', 'Janemba Summon' })
    KaiohTraining.runtime.nextPulseAt = now + 6
  end

  if not KaiohTraining.runtime.phaseTwoDone and healthPercent <= 0.40 then
    KaiohTraining.runtime.phaseTwoDone = true
    boss:say('Vou esmagar todos voces!', TALKTYPE_MONSTER_SAY)
    boss:addHealth(math.floor(maxHealth * 0.08))
    boss:getPosition():sendMagicEffect(CONST_ME_MORTAREA)
    KaiohTraining.damageBossRoomPlayers(700, 1050, CONST_ME_MORTAREA, 'A gravidade aumentou e Furious Janemba absorveu energia da sala!')
    KaiohTraining.spawnBossAdds({ 'Janemba Summon', 'Quest Strong Janemba', 'Janemba Summon', 'Quest Dark Janemba' })
    KaiohTraining.runtime.nextPulseAt = now + 5
  end

  if now >= KaiohTraining.runtime.nextPulseAt then
    boss:say('10x Gravidade!', TALKTYPE_MONSTER_SAY)
    if KaiohTraining.runtime.phaseTwoDone then
      KaiohTraining.damageBossRoomPlayers(350, 650, CONST_ME_MORTAREA)
      KaiohTraining.runtime.nextPulseAt = now + 6
    else
      KaiohTraining.damageBossRoomPlayers(220, 420, CONST_ME_EXPLOSIONAREA)
      KaiohTraining.runtime.nextPulseAt = now + 8
    end
  end

  return true
end

function KaiohTraining.activateBossLever(player)
  if KaiohTraining.getState(player) < 4 then
    return false, KaiohTraining.getProgressText(player)
  end

  if player:getStorageValue(KaiohTraining.storage.bossDefeated) == 1 or KaiohTraining.getState(player) >= 5 then
    return false, 'O Furious Janemba ja caiu. Atravesse o ultimo portao e pegue a recompensa do treino.'
  end

  if KaiohTraining.hasActiveBoss() then
    return false, 'O Furious Janemba ja esta ativo no santuario do planeta do Sr. Kaioh.'
  end

  local boss = Game.createMonster('Furious Janemba', KaiohTraining.config.map.bossPos, false, false)
  if not boss then
    return false, 'Nao foi possivel materializar o Furious Janemba agora. Tente novamente em instantes.'
  end

  boss:setDirection(DIRECTION_WEST)
  KaiohTraining.resetBossRuntime()
  KaiohTraining.runtime.furiousBossId = boss:getId()
  KaiohTraining.runtime.nextPulseAt = os.time() + 7
  KaiohTraining.config.map.bossPos:sendMagicEffect(CONST_ME_MORTAREA)
  return true, 'A gravidade foi concentrada no santuario. O Furious Janemba apareceu no centro do planeta do Sr. Kaioh.'
end

function KaiohTraining.claimChestReward(player)
  if KaiohTraining.getState(player) < 5 or player:getStorageValue(KaiohTraining.storage.bossDefeated) ~= 1 then
    return false, KaiohTraining.getProgressText(player)
  end

  if player:getStorageValue(KaiohTraining.quest.completionStorage) == 1 then
    return false, 'Esse bau do planeta do Sr. Kaioh ja foi aberto por voce.'
  end

  local rewardWeight = ItemType(KaiohTraining.quest.rewardItemId):getWeight(KaiohTraining.quest.rewardItemCount)
  if player:getFreeCapacity() < rewardWeight then
    return false, 'Voce nao tem capacidade suficiente para carregar a recompensa do planeta do Sr. Kaioh.'
  end

  player:setStorageValue(KaiohTraining.storage.state, 6)
  player:setStorageValue(KaiohTraining.quest.completionStorage, 1)
  player:setStorageValue(KaiohTraining.storage.trainingBoostUnlocked, 1)
  player:setStorageValue(KaiohTraining.storage.orbitGateUnlocked, 1)
  player:setStorageValue(KaiohTraining.storage.coreGateUnlocked, 1)
  player:setStorageValue(KaiohTraining.storage.rewardGateUnlocked, 1)
  player:setStorageValue(KaiohTraining.quest.questLogStepStorage, 7)
  player:addExperience(KaiohTraining.quest.rewardExperience)
  player:addItem(KaiohTraining.quest.rewardItemId, KaiohTraining.quest.rewardItemCount)
  return true, string.format('Bau aberto: experiencia, Senzu Beans e o buff de treino %.1fx para skills foram liberados no planeta do Sr. Kaioh.', KaiohTraining.quest.skillTrainingMultiplier)
end

function KaiohTraining.onKill(player, target)
  if not player or not target or not target:isMonster() then
    return true
  end

  local state = KaiohTraining.getState(player)
  if state < 1 or state >= 6 then
    return true
  end

  local monsterName = target:getName():lower()

  if state == 1 and monsterName == 'janemba' then
    local kills = KaiohTraining.getJanembaKills(player) + 1
    player:setStorageValue(KaiohTraining.storage.janembaKills, kills)
    if kills >= KaiohTraining.quest.janembaKillsRequired then
      player:setStorageValue(KaiohTraining.storage.state, 2)
      player:setStorageValue(KaiohTraining.storage.orbitGateUnlocked, 1)
      player:setStorageValue(KaiohTraining.quest.questLogStepStorage, 3)
      player:sendTextMessage(MESSAGE_EVENT_ADVANCE, 'A pista orbital foi limpa. O primeiro portao caiu. Entre no setor 10x e elimine as invocacoes de Janemba.')
    else
      player:sendTextMessage(MESSAGE_STATUS_SMALL, string.format('[Kaioh] Janembas orbitais %d/%d.', kills, KaiohTraining.quest.janembaKillsRequired))
    end
    return true
  end

  if state == 2 and monsterName == 'janemba summon' then
    local kills = KaiohTraining.getSummonKills(player) + 1
    player:setStorageValue(KaiohTraining.storage.summonKills, kills)
    if kills >= KaiohTraining.quest.summonKillsRequired then
      player:setStorageValue(KaiohTraining.storage.state, 3)
      player:setStorageValue(KaiohTraining.storage.coreGateUnlocked, 1)
      player:setStorageValue(KaiohTraining.quest.questLogStepStorage, 4)
      player:sendTextMessage(MESSAGE_EVENT_ADVANCE, 'As invocacoes cairam. O nucleo central foi aberto. Avance e elimine a elite corrompida do planeta do Sr. Kaioh.')
    else
      player:sendTextMessage(MESSAGE_STATUS_SMALL, string.format('[Kaioh] Invocacoes de Janemba %d/%d.', kills, KaiohTraining.quest.summonKillsRequired))
    end
    return true
  end

  if state == 3 and (monsterName == 'quest strong janemba' or monsterName == 'quest dark janemba') then
    local kills = KaiohTraining.getEliteKills(player) + 1
    player:setStorageValue(KaiohTraining.storage.eliteKills, kills)
    if kills >= KaiohTraining.quest.eliteKillsRequired then
      player:setStorageValue(KaiohTraining.storage.state, 4)
      player:setStorageValue(KaiohTraining.quest.questLogStepStorage, 5)
      player:sendTextMessage(MESSAGE_EVENT_ADVANCE, 'A elite corrompida caiu. Avance para o santuario, puxe a alavanca e enfrente o Furious Janemba.')
    else
      player:sendTextMessage(MESSAGE_STATUS_SMALL, string.format('[Kaioh] Elite corrompida %d/%d.', kills, KaiohTraining.quest.eliteKillsRequired))
    end
    return true
  end

  if state == 4 and monsterName == 'furious janemba' then
    KaiohTraining.resetBossRuntime()
    player:setStorageValue(KaiohTraining.storage.bossDefeated, 1)
    player:setStorageValue(KaiohTraining.storage.state, 5)
    player:setStorageValue(KaiohTraining.storage.rewardGateUnlocked, 1)
    player:setStorageValue(KaiohTraining.quest.questLogStepStorage, 6)
    player:sendTextMessage(MESSAGE_EVENT_ADVANCE, 'O Furious Janemba caiu. O ultimo portao foi aberto. Entre na sala final e abra o bau do treino do Sr. Kaioh.')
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

local kaiohTrainingRespawn = GlobalEvent('KaiohTrainingRespawn')

function kaiohTrainingRespawn.onThink(interval)
  if not KaiohTraining.config or not KaiohTraining.config.monsterSpawns then
    return true
  end

  for _, spawnEntry in ipairs(KaiohTraining.config.monsterSpawns) do
    spawnConfiguredMonster(spawnEntry)
  end

  return true
end

kaiohTrainingRespawn:interval(15000)
kaiohTrainingRespawn:register()

local kaiohTrainingBossTicker = GlobalEvent('KaiohTrainingBossTicker')

function kaiohTrainingBossTicker.onThink(interval)
  return KaiohTraining.handleBossMechanics()
end

kaiohTrainingBossTicker:interval(3000)
kaiohTrainingBossTicker:register()

local kaiohTrainingKill = CreatureEvent('KaiohTrainingKill')

function kaiohTrainingKill.onKill(player, target)
  return KaiohTraining.onKill(player, target)
end

kaiohTrainingKill:register()
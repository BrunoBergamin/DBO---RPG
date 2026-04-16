local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)

function onCreatureAppear(cid) npcHandler:onCreatureAppear(cid) end
function onCreatureDisappear(cid) npcHandler:onCreatureDisappear(cid) end
function onCreatureSay(cid, type, msg) npcHandler:onCreatureSay(cid, type, msg) end
function onThink() npcHandler:onThink() end

local function creatureSayCallback(cid, type, msg)
  if not npcHandler:isFocused(cid) then
    return false
  end

  local player = Player(cid)
  if not player then
    return false
  end

  local lowered = msg:lower()

  if (msgcontains(lowered, 'serpente') or msgcontains(lowered, 'snake way') or msgcontains(lowered, 'palacio')) and SnakeWayTrial then
    if player:getStorageValue(KaiohAnnex.quest.completionStorage) ~= 1 then
      npcHandler:say('Primeiro conclua a base do Kaioh Annex. So depois eu libero o Caminho da Serpente.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if player:getStorageValue(SnakeWayTrial.quest.completionStorage) == 1 then
      npcHandler:say('Voce ja venceu a rota longa do Caminho da Serpente. Se quiser revisar a rota inteira, diga {treino}.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if SnakeWayTrial.getState(player) >= 1 then
      npcHandler:say(SnakeWayTrial.getProgressText(player), cid)
      npcHandler.topic[cid] = 0
      return true
    end

    npcHandler:say('Quer iniciar a rota longa do Caminho da Serpente, cruzar o palacio e tentar liberar sua aura de quest?', cid)
    npcHandler.topic[cid] = 2
    return true
  end

  if msgcontains(lowered, 'planeta') or msgcontains(lowered, 'gravidade') then
    if not KaiohTraining then
      npcHandler:say('O treino do planeta do Sr. Kaioh ainda nao foi preparado.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if player:getStorageValue(SnakeWayTrial.quest.completionStorage) ~= 1 then
      npcHandler:say('Antes de subir para o planeta do Sr. Kaioh, voce precisa concluir toda a rota longa do Snake Way.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if player:getStorageValue(KaiohTraining.quest.completionStorage) == 1 or KaiohTraining.getState(player) >= 1 then
      local success, response = KaiohTraining.teleportToMap(player)
      if player:getStorageValue(KaiohTraining.quest.completionStorage) == 1 then
        npcHandler:say('Seu treino do Sr. Kaioh ja foi concluido e o buff de treino 1.5x esta ativo. ' .. response, cid)
      else
        npcHandler:say(response, cid)
      end
      npcHandler.topic[cid] = 0
      return true
    end

    npcHandler:say('Quer iniciar o treino de gravidade no planeta do Sr. Kaioh e enfrentar o nucleo corrompido?', cid)
    npcHandler.topic[cid] = 3
    return true
  end

  if msgcontains(lowered, 'inferno') or msgcontains(lowered, 'yama') or msgcontains(lowered, 'tribunal') then
    if not YamaTrial then
      npcHandler:say('O tribunal de Yama ainda nao foi preparado.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if not KaiohTraining or player:getStorageValue(KaiohTraining.quest.completionStorage) ~= 1 then
      npcHandler:say('Antes de descer ao tribunal de Yama, voce precisa concluir o treino do planeta do Sr. Kaioh.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if player:getStorageValue(YamaTrial.quest.completionStorage) == 1 or YamaTrial.getState(player) >= 1 then
      local success, response = YamaTrial.teleportToMap(player)
      if player:getStorageValue(YamaTrial.quest.completionStorage) == 1 then
        npcHandler:say('Seu julgamento no tribunal de Yama ja foi vencido e o buff de experiencia 1.15x contra monstros esta ativo. ' .. response, cid)
      else
        npcHandler:say(response, cid)
      end
      npcHandler.topic[cid] = 0
      return true
    end

    npcHandler:say('Quer iniciar o tribunal de Yama, atravessar o inferno e enfrentar o BOSS Skeleton Janemba?', cid)
    npcHandler.topic[cid] = 4
    return true
  end

  if msgcontains(lowered, 'ceu') or msgcontains(lowered, 'heaven') or msgcontains(lowered, 'celestial') then
    if not HeavenTrial then
      npcHandler:say('A arena celestial ainda nao foi preparada.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if not YamaTrial or player:getStorageValue(YamaTrial.quest.completionStorage) ~= 1 then
      npcHandler:say('Antes de subir ao ceu do Outro Mundo, voce precisa concluir o tribunal de Yama.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if player:getStorageValue(HeavenTrial.quest.completionStorage) == 1 or HeavenTrial.getState(player) >= 1 then
      local success, response = HeavenTrial.teleportToMap(player)
      if player:getStorageValue(HeavenTrial.quest.completionStorage) == 1 then
        npcHandler:say('Sua arena celestial ja foi vencida e a bencao de +2 magic level esta ativa. ' .. response, cid)
      else
        npcHandler:say(response, cid)
      end
      npcHandler.topic[cid] = 0
      return true
    end

    npcHandler:say('Quer iniciar a arena celestial do Outro Mundo, vencer Paikuhan e enfrentar o BOSS Vegetto?', cid)
    npcHandler.topic[cid] = 5
    return true
  end

  if (msgcontains(lowered, 'cell') and not msgcontains(lowered, 'games')) or msgcontains(lowered, 'campo') then
    if not CellArenaQuest then
      npcHandler:say('O campo de Cell ainda nao foi preparado.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if not HeavenTrial or player:getStorageValue(HeavenTrial.quest.completionStorage) ~= 1 then
      npcHandler:say('Antes de entrar no campo de Cell, voce precisa concluir a arena celestial do Outro Mundo.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if player:getStorageValue(CellArenaQuest.quest.completionStorage) == 1 or CellArenaQuest.getState(player) >= 1 then
      local success, response = CellArenaQuest.teleportToMap(player)
      if player:getStorageValue(CellArenaQuest.quest.completionStorage) == 1 then
        npcHandler:say('Sua prova do campo de Cell ja foi vencida e o impulso de combate permanente esta ativo. ' .. response, cid)
      else
        npcHandler:say(response, cid)
      end
      npcHandler.topic[cid] = 0
      return true
    end

    npcHandler:say('Quer iniciar a prova escalavel do campo de Cell, atravessar as arenas e derrubar o Cell perfeito?', cid)
    npcHandler.topic[cid] = 6
    return true
  end

  if msgcontains(lowered, 'ilha') or msgcontains(lowered, 'monster island') or msgcontains(lowered, 'selvagem') then
    if not MonsterIslandQuest then
      npcHandler:say('Monster Island ainda nao foi preparada.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if not CellArenaQuest or player:getStorageValue(CellArenaQuest.quest.completionStorage) ~= 1 then
      npcHandler:say('Antes de entrar em Monster Island, voce precisa concluir o campo de Cell.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if player:getStorageValue(MonsterIslandQuest.quest.completionStorage) == 1 or MonsterIslandQuest.getState(player) >= 1 then
      local success, response = MonsterIslandQuest.teleportToMap(player)
      if player:getStorageValue(MonsterIslandQuest.quest.completionStorage) == 1 then
        npcHandler:say('Sua caçada em Monster Island ja foi vencida, o instinto selvagem permanente esta ativo e o Companheiro Selvagem foi liberado. Use !pet para ver a progressao. ' .. response, cid)
      else
        npcHandler:say(response, cid)
      end
      npcHandler.topic[cid] = 0
      return true
    end

    npcHandler:say('Quer iniciar Monster Island, limpar a costa, derrubar os cacadores e enfrentar o Black Dragon dominante?', cid)
    npcHandler.topic[cid] = 7
    return true
  end

  if msgcontains(lowered, 'broly tower') or msgcontains(lowered, 'torre broly') or msgcontains(lowered, 'broly') then
    if not BrolyTowerQuest then
      npcHandler:say('A Broly Tower ainda nao foi preparada.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if not CellGamesQuest or player:getStorageValue(CellGamesQuest.quest.completionStorage) ~= 1 then
      npcHandler:say('Antes de entrar na Broly Tower, voce precisa concluir o Cell Games.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if player:getStorageValue(BrolyTowerQuest.quest.completionStorage) == 1 or BrolyTowerQuest.getState(player) >= 1 then
      local success, response = BrolyTowerQuest.teleportToMap(player)
      if player:getStorageValue(BrolyTowerQuest.quest.completionStorage) == 1 then
        npcHandler:say('Sua Broly Tower ja foi vencida e os caches por camada da rota ja foram entregues. ' .. response, cid)
      else
        npcHandler:say(response, cid)
      end
      npcHandler.topic[cid] = 0
      return true
    end

    npcHandler:say('Quer iniciar a Broly Tower, subir quatro camadas brutais e enfrentar o Supreme Broly no topo?', cid)
    npcHandler.topic[cid] = 12
    return true
  end

  if msgcontains(lowered, 'trial') or msgcontains(lowered, 'legado') or msgcontains(lowered, 'raca') or msgcontains(lowered, 'personagem') then
    if not LegacyTrial then
      npcHandler:say('A Trial de Legado ainda nao foi preparada.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if not BrolyTowerQuest or player:getStorageValue(BrolyTowerQuest.quest.completionStorage) ~= 1 then
      npcHandler:say('Antes de abrir a Trial de Legado, voce precisa concluir a Broly Tower.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if player:getStorageValue(LegacyTrial.quest.completionStorage) == 1 or LegacyTrial.getState(player) >= 1 then
      local success, response = LegacyTrial.teleportToMap(player)
      if player:getStorageValue(LegacyTrial.quest.completionStorage) == 1 then
        npcHandler:say('Sua Trial de Legado ja foi vencida e a blessing permanente da sua linhagem ja esta ativa. ' .. response, cid)
      else
        npcHandler:say(response, cid)
      end
      npcHandler.topic[cid] = 0
      return true
    end

    npcHandler:say('Quer iniciar a Trial de Legado da sua linhagem, limpar tres setores e derrubar o boss final do seu personagem?', cid)
    npcHandler.topic[cid] = 13
    return true
  end

  if msgcontains(lowered, 'torre') or msgcontains(lowered, 'muscle tower') or msgcontains(lowered, 'muscle') or msgcontains(lowered, 'red ribbon') then
    if not MuscleTowerQuest then
      npcHandler:say('A Muscle Tower ainda nao foi preparada.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if not MonsterIslandQuest or player:getStorageValue(MonsterIslandQuest.quest.completionStorage) ~= 1 then
      npcHandler:say('Antes de subir a Muscle Tower, voce precisa concluir Monster Island.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if player:getStorageValue(MuscleTowerQuest.quest.completionStorage) == 1 or MuscleTowerQuest.getState(player) >= 1 then
      local success, response = MuscleTowerQuest.teleportToMap(player)
      if player:getStorageValue(MuscleTowerQuest.quest.completionStorage) == 1 then
        npcHandler:say('Sua escalada da Muscle Tower ja foi vencida, a blindagem Red Ribbon permanente esta ativa e o pacote de materiais do pet ja foi liberado. ' .. response, cid)
      else
        npcHandler:say(response, cid)
      end
      npcHandler.topic[cid] = 0
      return true
    end

    npcHandler:say('Quer iniciar a Muscle Tower, subir piso por piso e derrubar o Major Metallitron no topo?', cid)
    npcHandler.topic[cid] = 8
    return true
  end

  if msgcontains(lowered, 'namek') or msgcontains(lowered, 'guerra') or msgcontains(lowered, 'esferas') then
    if not NamekWarQuest then
      npcHandler:say('A Guerra de Namek ainda nao foi preparada.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if not MuscleTowerQuest or player:getStorageValue(MuscleTowerQuest.quest.completionStorage) ~= 1 then
      npcHandler:say('Antes de seguir para Namek, voce precisa concluir a Muscle Tower.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if player:getStorageValue(NamekWarQuest.quest.completionStorage) == 1 or NamekWarQuest.getState(player) >= 1 then
      local success, response = NamekWarQuest.teleportToMap(player)
      if player:getStorageValue(NamekWarQuest.quest.completionStorage) == 1 then
        npcHandler:say('Sua Guerra de Namek ja foi vencida, a sintonia de KI permanente esta ativa e o Radar das Esferas foi liberado. ' .. response, cid)
      else
        npcHandler:say(response, cid)
      end
      npcHandler.topic[cid] = 0
      return true
    end

    npcHandler:say('Quer iniciar a Guerra de Namek, limpar as rotas de invasao e derrubar o Patrol Frost?', cid)
    npcHandler.topic[cid] = 9
    return true
  end

  if msgcontains(lowered, 'cell games') or msgcontains(lowered, 'games') or msgcontains(lowered, 'raid cell') then
    if not CellGamesQuest then
      npcHandler:say('O Cell Games ainda nao foi preparado.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if not TimeChamberQuest or player:getStorageValue(TimeChamberQuest.quest.completionStorage) ~= 1 then
      npcHandler:say('Antes de entrar no Cell Games, voce precisa concluir a Sala do Tempo.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if player:getStorageValue(CellGamesQuest.quest.completionStorage) == 1 or CellGamesQuest.getState(player) >= 1 then
      local success, response = CellGamesQuest.teleportToMap(player)
      if player:getStorageValue(CellGamesQuest.quest.completionStorage) == 1 then
        npcHandler:say('Seu Cell Games ja foi vencido e a raid fixa do arco esta liberada para revisoes futuras de reward. ' .. response, cid)
      else
        npcHandler:say(response, cid)
      end
      npcHandler.topic[cid] = 0
      return true
    end

    npcHandler:say('Quer iniciar o Cell Games, limpar a arena, conter os Cell Juniors e travar o grupo na arena final do Perfect Cell?', cid)
    npcHandler.topic[cid] = 11
    return true
  end

  if msgcontains(lowered, 'sala do tempo') or msgcontains(lowered, 'tempo') or msgcontains(lowered, 'mastery') then
    if not TimeChamberQuest then
      npcHandler:say('A Sala do Tempo ainda nao foi preparada.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if not NamekWarQuest or player:getStorageValue(NamekWarQuest.quest.completionStorage) ~= 1 then
      npcHandler:say('Antes de entrar na Sala do Tempo, voce precisa concluir a Guerra de Namek.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if player:getStorageValue(TimeChamberQuest.quest.completionStorage) == 1 or TimeChamberQuest.getState(player) >= 1 then
      local success, response = TimeChamberQuest.teleportToMap(player)
      if player:getStorageValue(TimeChamberQuest.quest.completionStorage) == 1 then
        npcHandler:say('Sua Sala do Tempo ja foi vencida e a mastery temporal permanente esta ativa com bonus percentuais de vida e KI. ' .. response, cid)
      else
        npcHandler:say(response, cid)
      end
      npcHandler.topic[cid] = 0
      return true
    end

    npcHandler:say('Quer iniciar a Sala do Tempo, vencer ecos, espelhos, sentinelas e derrubar o Chrono Avatar no julgamento final?', cid)
    npcHandler.topic[cid] = 10
    return true
  end

  if msgcontains(lowered, 'missao') or msgcontains(lowered, 'quest') then
    if LegacyTrial and BrolyTowerQuest and player:getStorageValue(BrolyTowerQuest.quest.completionStorage) == 1 then
      if player:getStorageValue(LegacyTrial.quest.completionStorage) == 1 then
        npcHandler:say('Voce fechou a Trial de Legado e concluiu o bloco de quests de 6 meses. O proximo foco natural agora fica em combate e no Budokai com arena fisica. Se quiser revisar a rota do personagem, diga {trial}.', cid)
      elseif LegacyTrial.getState(player) >= 1 then
        npcHandler:say(LegacyTrial.getProgressText(player), cid)
      else
        npcHandler:say('O proximo bloco do arco agora fica em {trial}. Se quiser iniciar a Trial de Legado do seu personagem, diga {trial}.', cid)
      end
      npcHandler.topic[cid] = 0
      return true
    end

    if BrolyTowerQuest and CellGamesQuest and player:getStorageValue(CellGamesQuest.quest.completionStorage) == 1 then
      if player:getStorageValue(BrolyTowerQuest.quest.completionStorage) == 1 then
        npcHandler:say('Voce ja concluiu a Broly Tower. O proximo bloco do roadmap agora fica nas trials de raca/personagem, enquanto o reward desta torre ainda pode ser refinado depois. Se quiser revisar a subida, diga {broly}.', cid)
      elseif BrolyTowerQuest.getState(player) >= 1 then
        npcHandler:say(BrolyTowerQuest.getProgressText(player), cid)
      else
        npcHandler:say('A proxima etapa do arco agora fica em {broly}. Se quiser iniciar a Broly Tower, diga {broly}.', cid)
      end
      npcHandler.topic[cid] = 0
      return true
    end

    if CellGamesQuest and TimeChamberQuest and player:getStorageValue(TimeChamberQuest.quest.completionStorage) == 1 then
      if player:getStorageValue(CellGamesQuest.quest.completionStorage) == 1 then
        npcHandler:say('Voce ja concluiu o Cell Games. O proximo bloco natural do roadmap agora fica em Broly Tower, enquanto o reward final do Cell Games ainda pode ser refinado depois. Se quiser revisar a raid, diga {games}.', cid)
      elseif CellGamesQuest.getState(player) >= 1 then
        npcHandler:say(CellGamesQuest.getProgressText(player), cid)
      else
        npcHandler:say('A proxima etapa do arco agora fica em {games}. Se quiser iniciar o Cell Games, diga {games}.', cid)
      end
      npcHandler.topic[cid] = 0
      return true
    end

    if TimeChamberQuest and NamekWarQuest and player:getStorageValue(NamekWarQuest.quest.completionStorage) == 1 then
      if player:getStorageValue(TimeChamberQuest.quest.completionStorage) == 1 then
        npcHandler:say('Voce ja concluiu a Sala do Tempo. Seu personagem agora possui mastery temporal com bonus percentuais de vida e KI. A proxima etapa do roadmap agora fica em {games}.', cid)
      elseif TimeChamberQuest.getState(player) >= 1 then
        npcHandler:say(TimeChamberQuest.getProgressText(player), cid)
      else
        npcHandler:say('A proxima etapa do arco agora fica na {tempo}. Se quiser iniciar a Sala do Tempo, diga {tempo}.', cid)
      end
      npcHandler.topic[cid] = 0
      return true
    end

    if NamekWarQuest and MuscleTowerQuest and player:getStorageValue(MuscleTowerQuest.quest.completionStorage) == 1 then
      if player:getStorageValue(NamekWarQuest.quest.completionStorage) == 1 then
        npcHandler:say('Voce ja concluiu a Guerra de Namek. Seu personagem agora possui KI maximo ampliado, um Radar para a futura linha das esferas e a proxima etapa do arco esta na {tempo}.', cid)
      elseif NamekWarQuest.getState(player) >= 1 then
        npcHandler:say(NamekWarQuest.getProgressText(player), cid)
      else
        npcHandler:say('A proxima etapa do arco agora fica em {namek}. Se quiser iniciar a Guerra de Namek, diga {namek}.', cid)
      end
      npcHandler.topic[cid] = 0
      return true
    end

    if MuscleTowerQuest and MonsterIslandQuest and player:getStorageValue(MonsterIslandQuest.quest.completionStorage) == 1 then
      if player:getStorageValue(MuscleTowerQuest.quest.completionStorage) == 1 then
        npcHandler:say('Voce ja concluiu a Muscle Tower. Seu personagem agora possui a blindagem Red Ribbon com bonus permanente de vida maxima e a proxima etapa do arco esta em {namek}.', cid)
      elseif MuscleTowerQuest.getState(player) >= 1 then
        npcHandler:say(MuscleTowerQuest.getProgressText(player), cid)
      else
        npcHandler:say('A proxima etapa do arco agora fica na {torre}. Se quiser iniciar a Muscle Tower, diga {torre}.', cid)
      end
      npcHandler.topic[cid] = 0
      return true
    end

    if MonsterIslandQuest and CellArenaQuest and player:getStorageValue(CellArenaQuest.quest.completionStorage) == 1 then
      if player:getStorageValue(MonsterIslandQuest.quest.completionStorage) == 1 then
        npcHandler:say('Voce ja concluiu Monster Island. Seu personagem agora possui instinto selvagem com bonus de critico e liberou o Companheiro Selvagem. A proxima etapa do arco esta na {torre}.', cid)
      elseif MonsterIslandQuest.getState(player) >= 1 then
        npcHandler:say(MonsterIslandQuest.getProgressText(player), cid)
      else
        npcHandler:say('A proxima etapa do arco agora fica em {ilha}. Se quiser iniciar Monster Island, diga {ilha}.', cid)
      end
      npcHandler.topic[cid] = 0
      return true
    end

    if CellArenaQuest and HeavenTrial and player:getStorageValue(HeavenTrial.quest.completionStorage) == 1 then
      if player:getStorageValue(CellArenaQuest.quest.completionStorage) == 1 then
        npcHandler:say('Voce ja concluiu o campo de Cell. Seu personagem agora possui um impulso permanente de velocidade e pode revisar a rota dizendo {cell}.', cid)
      elseif CellArenaQuest.getState(player) >= 1 then
        npcHandler:say(CellArenaQuest.getProgressText(player), cid)
      else
        npcHandler:say('A proxima etapa do arco agora fica no {cell}. Se quiser iniciar, diga {cell}.', cid)
      end
      npcHandler.topic[cid] = 0
      return true
    end

    if HeavenTrial and YamaTrial and player:getStorageValue(YamaTrial.quest.completionStorage) == 1 then
      if player:getStorageValue(HeavenTrial.quest.completionStorage) == 1 then
        npcHandler:say('Voce ja concluiu a arena celestial. Seu personagem agora recebeu +2 magic level permanentes e pode revisar a rota dizendo {ceu}.', cid)
      elseif HeavenTrial.getState(player) >= 1 then
        npcHandler:say(HeavenTrial.getProgressText(player), cid)
      else
        npcHandler:say('A proxima etapa do arco agora fica no {ceu} do Outro Mundo. Se quiser iniciar, diga {ceu}.', cid)
      end
      npcHandler.topic[cid] = 0
      return true
    end

    if YamaTrial and KaiohTraining and player:getStorageValue(KaiohTraining.quest.completionStorage) == 1 then
      if player:getStorageValue(YamaTrial.quest.completionStorage) == 1 then
        npcHandler:say('Voce ja concluiu o tribunal de Yama. Seu personagem agora recebe 1.15x de experiencia contra monstros e pode revisar a rota dizendo {inferno}.', cid)
      elseif YamaTrial.getState(player) >= 1 then
        npcHandler:say(YamaTrial.getProgressText(player), cid)
      else
        npcHandler:say('A proxima etapa do arco agora fica no {inferno} de Yama. Se quiser iniciar, diga {inferno}.', cid)
      end
      npcHandler.topic[cid] = 0
      return true
    end

    if KaiohTraining and player:getStorageValue(SnakeWayTrial.quest.completionStorage) == 1 then
      if player:getStorageValue(KaiohTraining.quest.completionStorage) == 1 then
        npcHandler:say('Voce ja concluiu o treino do planeta do Sr. Kaioh. Seu treino de skill agora rende 1.5x e voce pode revisar a rota dizendo {planeta}.', cid)
      elseif KaiohTraining.getState(player) >= 1 then
        npcHandler:say(KaiohTraining.getProgressText(player), cid)
      else
        npcHandler:say('A proxima etapa do arco agora fica no {planeta} do Sr. Kaioh. Se quiser iniciar, diga {planeta}.', cid)
      end
      npcHandler.topic[cid] = 0
      return true
    end

    if player:getStorageValue(KaiohAnnex.quest.completionStorage) == 1 then
      npcHandler:say('Voce ja concluiu a base do Kaioh Annex. Para a proxima etapa do arco, diga {serpente}.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if KaiohAnnex.getState(player) >= 1 then
      npcHandler:say(KaiohAnnex.getProgressText(player), cid)
      npcHandler.topic[cid] = 0
      return true
    end

    npcHandler:say('Quer aceitar a missao base do Kaioh Annex e limpar a rota inteira?', cid)
    npcHandler.topic[cid] = 1
    return true
  end

  if msgcontains(lowered, 'status') or msgcontains(lowered, 'progresso') then
    if LegacyTrial and player:getStorageValue(LegacyTrial.quest.completionStorage) == 1 then
      npcHandler:say('Voce ja concluiu a Trial de Legado e a blessing permanente da sua linhagem esta ativa. Diga {trial} se quiser revisar a rota do seu personagem.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if LegacyTrial and LegacyTrial.getState(player) >= 1 and player:getStorageValue(LegacyTrial.quest.completionStorage) ~= 1 then
      npcHandler:say(LegacyTrial.getProgressText(player), cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if BrolyTowerQuest and player:getStorageValue(BrolyTowerQuest.quest.completionStorage) == 1 then
      npcHandler:say('Voce ja concluiu a Broly Tower, abriu os caches por camada e fechou o premio final provisório. Diga {broly} se quiser revisar a torre.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if BrolyTowerQuest and BrolyTowerQuest.getState(player) >= 1 and player:getStorageValue(BrolyTowerQuest.quest.completionStorage) ~= 1 then
      npcHandler:say(BrolyTowerQuest.getProgressText(player), cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if CellGamesQuest and player:getStorageValue(CellGamesQuest.quest.completionStorage) == 1 then
      npcHandler:say('Voce ja concluiu o Cell Games e a raid fixa do arco esta aberta. O pacote de reward desta etapa ainda pode ser refinado depois; diga {games} se quiser revisar a arena.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if CellGamesQuest and CellGamesQuest.getState(player) >= 1 and player:getStorageValue(CellGamesQuest.quest.completionStorage) ~= 1 then
      npcHandler:say(CellGamesQuest.getProgressText(player), cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if TimeChamberQuest and player:getStorageValue(TimeChamberQuest.quest.completionStorage) == 1 then
      npcHandler:say('Voce ja concluiu a Sala do Tempo, recebeu mastery temporal permanente de +5% max HP e +5% KI maximo. Diga {tempo} se quiser revisar a prova.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if TimeChamberQuest and TimeChamberQuest.getState(player) >= 1 and player:getStorageValue(TimeChamberQuest.quest.completionStorage) ~= 1 then
      npcHandler:say(TimeChamberQuest.getProgressText(player), cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if NamekWarQuest and player:getStorageValue(NamekWarQuest.quest.completionStorage) == 1 then
      npcHandler:say('Voce ja concluiu a Guerra de Namek, recebeu +1800 de KI maximo permanente e liberou o Radar das Esferas. Diga {namek} se quiser revisar a campanha.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if NamekWarQuest and NamekWarQuest.getState(player) >= 1 and player:getStorageValue(NamekWarQuest.quest.completionStorage) ~= 1 then
      npcHandler:say(NamekWarQuest.getProgressText(player), cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if MuscleTowerQuest and player:getStorageValue(MuscleTowerQuest.quest.completionStorage) == 1 then
      npcHandler:say('Voce ja concluiu a Muscle Tower, liberou a blindagem Red Ribbon com bonus permanente de vida maxima e recebeu materiais extras para evoluir o pet. Diga {torre} se quiser revisar a subida.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if MuscleTowerQuest and MuscleTowerQuest.getState(player) >= 1 and player:getStorageValue(MuscleTowerQuest.quest.completionStorage) ~= 1 then
      npcHandler:say(MuscleTowerQuest.getProgressText(player), cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if MonsterIslandQuest and player:getStorageValue(MonsterIslandQuest.quest.completionStorage) == 1 then
      npcHandler:say('Voce ja concluiu Monster Island, ganhou bonus permanentes de critico e liberou o Companheiro Selvagem com evolucoes e poderes. Use !pet status para ver o bond level e diga {ilha} se quiser revisar o mapa.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if MonsterIslandQuest and MonsterIslandQuest.getState(player) >= 1 and player:getStorageValue(MonsterIslandQuest.quest.completionStorage) ~= 1 then
      npcHandler:say(MonsterIslandQuest.getProgressText(player), cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if CellArenaQuest and player:getStorageValue(CellArenaQuest.quest.completionStorage) == 1 then
      npcHandler:say('Voce ja concluiu o campo de Cell e seu personagem agora possui um impulso permanente de velocidade. Quando quiser revisar o mapa, diga {cell}.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if CellArenaQuest and CellArenaQuest.getState(player) >= 1 and player:getStorageValue(CellArenaQuest.quest.completionStorage) ~= 1 then
      npcHandler:say(CellArenaQuest.getProgressText(player), cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if HeavenTrial and player:getStorageValue(HeavenTrial.quest.completionStorage) == 1 then
      npcHandler:say('Voce ja concluiu a arena celestial e seu personagem agora possui +2 magic level permanentes. Quando quiser revisar o mapa, diga {ceu}.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if HeavenTrial and HeavenTrial.getState(player) >= 1 and player:getStorageValue(HeavenTrial.quest.completionStorage) ~= 1 then
      npcHandler:say(HeavenTrial.getProgressText(player), cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if YamaTrial and player:getStorageValue(YamaTrial.quest.completionStorage) == 1 then
      npcHandler:say('Voce ja concluiu o tribunal de Yama e seu personagem agora ganha 1.15x de experiencia contra monstros. Quando quiser revisar o mapa, diga {inferno}.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if YamaTrial and YamaTrial.getState(player) >= 1 and player:getStorageValue(YamaTrial.quest.completionStorage) ~= 1 then
      npcHandler:say(YamaTrial.getProgressText(player), cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if KaiohTraining and player:getStorageValue(KaiohTraining.quest.completionStorage) == 1 then
      npcHandler:say('Voce ja concluiu o treino de gravidade do planeta do Sr. Kaioh e seu treino de skill agora rende 1.5x. Quando quiser revisar o mapa, diga {planeta}.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if KaiohTraining and KaiohTraining.getState(player) >= 1 and player:getStorageValue(KaiohTraining.quest.completionStorage) ~= 1 then
      npcHandler:say(KaiohTraining.getProgressText(player), cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if SnakeWayTrial and player:getStorageValue(SnakeWayTrial.quest.completionStorage) == 1 then
      npcHandler:say('Voce ja limpou a rota longa do Snake Way e liberou a aura Alma do Dragao. A proxima etapa esta no {planeta} do Sr. Kaioh.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    if SnakeWayTrial and SnakeWayTrial.getState(player) >= 1 and player:getStorageValue(SnakeWayTrial.quest.completionStorage) ~= 1 then
      npcHandler:say(SnakeWayTrial.getProgressText(player), cid)
      npcHandler.topic[cid] = 0
      return true
    end

    npcHandler:say(KaiohAnnex.getProgressText(player), cid)
    npcHandler.topic[cid] = 0
    return true
  end

  if msgcontains(lowered, 'entrar') then
    if KaiohAnnex.getState(player) < 1 then
      npcHandler:say('Primeiro aceite a {missao}.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    local success, response = KaiohAnnex.teleportToMap(player)
    npcHandler:say(response, cid)
    npcHandler.topic[cid] = 0
    return true
  end

  if msgcontains(lowered, 'atalho') or msgcontains(lowered, 'checkpoint') then
    local success, response = KaiohAnnex.teleportToMap(player)
    npcHandler:say(response, cid)
    npcHandler.topic[cid] = 0
    return true
  end

  if msgcontains(lowered, 'recompensa') then
    local success, response = KaiohAnnex.giveReward(player)
    npcHandler:say(response, cid)
    npcHandler.topic[cid] = 0
    return true
  end

  if msgcontains(lowered, 'treino') and SnakeWayTrial then
    if SnakeWayTrial.getState(player) < 1 then
      npcHandler:say('Primeiro aceite a prova dizendo {serpente}.', cid)
      npcHandler.topic[cid] = 0
      return true
    end

    local success, response = SnakeWayTrial.teleportToMap(player)
    npcHandler:say(response, cid)
    npcHandler.topic[cid] = 0
    return true
  end

  if msgcontains(lowered, 'bau') or msgcontains(lowered, 'bau sagrado') then
    if LegacyTrial and LegacyTrial.getState(player) >= 1 and player:getStorageValue(LegacyTrial.quest.completionStorage) ~= 1 then
      npcHandler:say(LegacyTrial.getProgressText(player), cid)
    elseif BrolyTowerQuest and BrolyTowerQuest.getState(player) >= 1 and player:getStorageValue(BrolyTowerQuest.quest.completionStorage) ~= 1 then
      npcHandler:say(BrolyTowerQuest.getProgressText(player), cid)
    elseif CellGamesQuest and CellGamesQuest.getState(player) >= 1 and player:getStorageValue(CellGamesQuest.quest.completionStorage) ~= 1 then
      npcHandler:say(CellGamesQuest.getProgressText(player), cid)
    elseif TimeChamberQuest and TimeChamberQuest.getState(player) >= 1 and player:getStorageValue(TimeChamberQuest.quest.completionStorage) ~= 1 then
      npcHandler:say(TimeChamberQuest.getProgressText(player), cid)
    elseif NamekWarQuest and NamekWarQuest.getState(player) >= 1 and player:getStorageValue(NamekWarQuest.quest.completionStorage) ~= 1 then
      npcHandler:say(NamekWarQuest.getProgressText(player), cid)
    elseif MuscleTowerQuest and MuscleTowerQuest.getState(player) >= 1 and player:getStorageValue(MuscleTowerQuest.quest.completionStorage) ~= 1 then
      npcHandler:say(MuscleTowerQuest.getProgressText(player), cid)
    elseif CellArenaQuest and CellArenaQuest.getState(player) >= 1 and player:getStorageValue(CellArenaQuest.quest.completionStorage) ~= 1 then
      npcHandler:say(CellArenaQuest.getProgressText(player), cid)
    elseif HeavenTrial and HeavenTrial.getState(player) >= 1 and player:getStorageValue(HeavenTrial.quest.completionStorage) ~= 1 then
      npcHandler:say(HeavenTrial.getProgressText(player), cid)
    elseif YamaTrial and YamaTrial.getState(player) >= 1 and player:getStorageValue(YamaTrial.quest.completionStorage) ~= 1 then
      npcHandler:say(YamaTrial.getProgressText(player), cid)
    elseif KaiohTraining and KaiohTraining.getState(player) >= 1 and player:getStorageValue(KaiohTraining.quest.completionStorage) ~= 1 then
      npcHandler:say(KaiohTraining.getProgressText(player), cid)
    elseif SnakeWayTrial and SnakeWayTrial.getState(player) >= 1 and player:getStorageValue(SnakeWayTrial.quest.completionStorage) ~= 1 then
      npcHandler:say(SnakeWayTrial.getProgressText(player), cid)
    else
      npcHandler:say(KaiohAnnex.getProgressText(player), cid)
    end
    npcHandler.topic[cid] = 0
    return true
  end

  if msgcontains(lowered, 'yes') and npcHandler.topic[cid] == 1 then
    local success, response = KaiohAnnex.acceptQuest(player)
    npcHandler:say(response, cid)
    if success then
      npcHandler:say('Se quiser atalho, diga {entrar}. O portal fisico do hub tambem permanece ativo.', cid)
    end
    npcHandler.topic[cid] = 0
    return true
  end

  if msgcontains(lowered, 'yes') and npcHandler.topic[cid] == 2 and SnakeWayTrial then
    local success, response = SnakeWayTrial.acceptQuest(player)
    npcHandler:say(response, cid)
    if success then
      npcHandler:say('Quando quiser entrar na prova, diga {treino}. Eu mando voce para o checkpoint correto da rota longa do Snake Way.', cid)
    end
    npcHandler.topic[cid] = 0
    return true
  end

  if msgcontains(lowered, 'yes') and npcHandler.topic[cid] == 3 and KaiohTraining then
    local success, response = KaiohTraining.acceptQuest(player)
    npcHandler:say(response, cid)
    if success then
      npcHandler:say('Quando quiser entrar no mapa, diga {planeta}. Eu mando voce para o checkpoint correto do treino do Sr. Kaioh.', cid)
    end
    npcHandler.topic[cid] = 0
    return true
  end

  if msgcontains(lowered, 'yes') and npcHandler.topic[cid] == 4 and YamaTrial then
    local success, response = YamaTrial.acceptQuest(player)
    npcHandler:say(response, cid)
    if success then
      npcHandler:say('Quando quiser entrar no mapa, diga {inferno}. Eu mando voce para o checkpoint correto do tribunal de Yama.', cid)
    end
    npcHandler.topic[cid] = 0
    return true
  end

  if msgcontains(lowered, 'yes') and npcHandler.topic[cid] == 5 and HeavenTrial then
    local success, response = HeavenTrial.acceptQuest(player)
    npcHandler:say(response, cid)
    if success then
      npcHandler:say('Quando quiser entrar no mapa, diga {ceu}. Eu mando voce para o checkpoint correto da arena celestial.', cid)
    end
    npcHandler.topic[cid] = 0
    return true
  end

  if msgcontains(lowered, 'yes') and npcHandler.topic[cid] == 6 and CellArenaQuest then
    local success, response = CellArenaQuest.acceptQuest(player)
    npcHandler:say(response, cid)
    if success then
      npcHandler:say('Quando quiser entrar no mapa, diga {cell}. Eu mando voce para o checkpoint correto do campo de Cell.', cid)
    end
    npcHandler.topic[cid] = 0
    return true
  end

  if msgcontains(lowered, 'yes') and npcHandler.topic[cid] == 7 and MonsterIslandQuest then
    local success, response = MonsterIslandQuest.acceptQuest(player)
    npcHandler:say(response, cid)
    if success then
      npcHandler:say('Quando quiser entrar no mapa, diga {ilha}. Eu mando voce para o checkpoint correto de Monster Island.', cid)
    end
    npcHandler.topic[cid] = 0
    return true
  end

  if msgcontains(lowered, 'yes') and npcHandler.topic[cid] == 8 and MuscleTowerQuest then
    local success, response = MuscleTowerQuest.acceptQuest(player)
    npcHandler:say(response, cid)
    if success then
      npcHandler:say('Quando quiser entrar no mapa, diga {torre}. Eu mando voce para o checkpoint correto da Muscle Tower.', cid)
    end
    npcHandler.topic[cid] = 0
    return true
  end

  if msgcontains(lowered, 'yes') and npcHandler.topic[cid] == 9 and NamekWarQuest then
    local success, response = NamekWarQuest.acceptQuest(player)
    npcHandler:say(response, cid)
    if success then
      npcHandler:say('Quando quiser entrar no mapa, diga {namek}. Eu mando voce para o checkpoint correto da Guerra de Namek.', cid)
    end
    npcHandler.topic[cid] = 0
    return true
  end

  if msgcontains(lowered, 'yes') and npcHandler.topic[cid] == 10 and TimeChamberQuest then
    local success, response = TimeChamberQuest.acceptQuest(player)
    npcHandler:say(response, cid)
    if success then
      npcHandler:say('Quando quiser entrar no mapa, diga {tempo}. Eu mando voce para o checkpoint correto da Sala do Tempo.', cid)
    end
    npcHandler.topic[cid] = 0
    return true
  end

  if msgcontains(lowered, 'yes') and npcHandler.topic[cid] == 11 and CellGamesQuest then
    local success, response = CellGamesQuest.acceptQuest(player)
    npcHandler:say(response, cid)
    if success then
      npcHandler:say('Quando quiser entrar no mapa, diga {games}. Eu mando voce para o checkpoint correto do Cell Games.', cid)
    end
    npcHandler.topic[cid] = 0
    return true
  end

  if msgcontains(lowered, 'yes') and npcHandler.topic[cid] == 12 and BrolyTowerQuest then
    local success, response = BrolyTowerQuest.acceptQuest(player)
    npcHandler:say(response, cid)
    if success then
      npcHandler:say('Quando quiser entrar no mapa, diga {broly}. Eu mando voce para o checkpoint correto da Broly Tower.', cid)
    end
    npcHandler.topic[cid] = 0
    return true
  end

  if msgcontains(lowered, 'yes') and npcHandler.topic[cid] == 13 and LegacyTrial then
    local success, response = LegacyTrial.acceptQuest(player)
    npcHandler:say(response, cid)
    if success then
      npcHandler:say('Quando quiser entrar no mapa, diga {trial}. Eu mando voce para o checkpoint correto da Trial de Legado do seu personagem.', cid)
    end
    npcHandler.topic[cid] = 0
    return true
  end

  if msgcontains(lowered, 'no') and (npcHandler.topic[cid] == 1 or npcHandler.topic[cid] == 2 or npcHandler.topic[cid] == 3 or npcHandler.topic[cid] == 4 or npcHandler.topic[cid] == 5 or npcHandler.topic[cid] == 6 or npcHandler.topic[cid] == 7 or npcHandler.topic[cid] == 8 or npcHandler.topic[cid] == 9 or npcHandler.topic[cid] == 10 or npcHandler.topic[cid] == 11 or npcHandler.topic[cid] == 12 or npcHandler.topic[cid] == 13) then
    npcHandler:say('Volte quando quiser testar sua forca no Kaioh, no Snake Way, no tribunal de Yama, na arena celestial, no campo de Cell, em Monster Island, na Muscle Tower, em Namek, na Sala do Tempo, no Cell Games, na Broly Tower ou na Trial de Legado.', cid)
    npcHandler.topic[cid] = 0
    return true
  end

  return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())
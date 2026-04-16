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

  if msgcontains(lowered, 'missao') or msgcontains(lowered, 'quest') then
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
    if KaiohTraining and KaiohTraining.getState(player) >= 1 and player:getStorageValue(KaiohTraining.quest.completionStorage) ~= 1 then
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

  if msgcontains(lowered, 'no') and (npcHandler.topic[cid] == 1 or npcHandler.topic[cid] == 2 or npcHandler.topic[cid] == 3) then
    npcHandler:say('Volte quando quiser testar sua forca no Kaioh e no Caminho da Serpente.', cid)
    npcHandler.topic[cid] = 0
    return true
  end

  return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())
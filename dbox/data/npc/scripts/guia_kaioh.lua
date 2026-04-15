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

  if msgcontains(lowered, 'missao') or msgcontains(lowered, 'quest') then
    if player:getStorageValue(KaiohAnnex.quest.completionStorage) == 1 then
      npcHandler:say('Voce ja concluiu a base do Kaioh Annex. Quando quiser revisar, diga {status}.', cid)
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

  if msgcontains(lowered, 'bau') or msgcontains(lowered, 'bau sagrado') then
    npcHandler:say(KaiohAnnex.getProgressText(player), cid)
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

  if msgcontains(lowered, 'no') and npcHandler.topic[cid] == 1 then
    npcHandler:say('Volte quando quiser testar sua forca no anexo.', cid)
    npcHandler.topic[cid] = 0
    return true
  end

  return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())
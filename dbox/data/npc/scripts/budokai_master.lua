local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)

function onCreatureAppear(cid) npcHandler:onCreatureAppear(cid) end
function onCreatureDisappear(cid) npcHandler:onCreatureDisappear(cid) end
function onCreatureSay(cid, type, msg) npcHandler:onCreatureSay(cid, type, msg) end
function onThink() npcHandler:onThink() end

local function safeCounter(player, storageKey)
  return math.max(0, player:getStorageValue(storageKey))
end

local function buildStatusText(player)
  local state = DboSystem.getBudokaiStatus(player)
  local championName = state.championName ~= '' and state.championName or 'nenhum campeao ainda'
  local roundLabel = state.roundLabel ~= '' and state.roundLabel or 'aguardando rodada'
  local matchLabel = state.matchLabel ~= '' and state.matchLabel or 'nenhum confronto no momento'

  return string.format('Fase: %s. Participantes: %d. Arena: %s. Rodada: %s. Confronto: %s. Campeao do dia: %s.', state.phaseLabel, state.participants, state.arenaLabel, roundLabel, matchLabel, championName)
end

local function buildRecordText(player)
  local wins = safeCounter(player, DboSystem.storage.budokaiWins)
  local losses = safeCounter(player, DboSystem.storage.budokaiLosses)
  return string.format('Seu historico atual no Budokai e %d vitorias e %d derrotas.', wins, losses)
end

local function creatureSayCallback(cid, type, msg)
  if not npcHandler:isFocused(cid) then
    return false
  end

  local player = Player(cid)
  if not player or not DboSystem then
    return false
  end

  local lowered = msg:lower()

  if msgcontains(lowered, 'entrar') or msgcontains(lowered, 'join') or msgcontains(lowered, 'inscrever') then
    local success = DboSystem.joinBudokai(player)
    if success then
      npcHandler:say('Inscricao confirmada. ' .. buildStatusText(player), cid)
    else
      npcHandler:say('Nao consegui te inscrever agora. ' .. buildStatusText(player), cid)
    end
    return true
  end

  if msgcontains(lowered, 'sair') or msgcontains(lowered, 'leave') or msgcontains(lowered, 'desistir') then
    local success = DboSystem.leaveBudokai(player)
    if success then
      npcHandler:say('Voce saiu do Budokai. ' .. buildRecordText(player), cid)
    else
      npcHandler:say('Voce nao estava inscrito ou ainda nao era hora de sair. ' .. buildStatusText(player), cid)
    end
    return true
  end

  if msgcontains(lowered, 'bracket') or msgcontains(lowered, 'chave') or msgcontains(lowered, 'rodada') then
    local state = DboSystem.getBudokaiStatus(player)
    local bracketSummary = state.bracketSummary ~= '' and state.bracketSummary or 'Bracket ainda vazio.'
    npcHandler:say(string.format('Round atual: %s. Chave: %s.', state.roundLabel ~= '' and state.roundLabel or 'aguardando', bracketSummary), cid)
    return true
  end

  if msgcontains(lowered, 'campeao') or msgcontains(lowered, 'ranking') or msgcontains(lowered, 'recorde') or msgcontains(lowered, 'historico') then
    local state = DboSystem.getBudokaiStatus(player)
    local championName = state.championName ~= '' and state.championName or 'ninguem ainda'
    npcHandler:say(string.format('Campeao do dia: %s. %s', championName, buildRecordText(player)), cid)
    return true
  end

  if msgcontains(lowered, 'arena') or msgcontains(lowered, 'ring') then
    local state = DboSystem.getBudokaiStatus(player)
    local ringOutLabel = state.ringOutEnabled and 'Ring-out ativo.' or 'Ring-out ainda inativo.'
    npcHandler:say(string.format('A arena atual esta em modo %s. %s', state.arenaLabel, ringOutLabel), cid)
    return true
  end

  if msgcontains(lowered, 'status') or msgcontains(lowered, 'budokai') or msgcontains(lowered, 'torneio') then
    npcHandler:say(buildStatusText(player), cid)
    return true
  end

  npcHandler:say('Diga status, entrar, sair, bracket, campeao ou arena.', cid)
  return true
end

npcHandler:setMessage(MESSAGE_WALKAWAY, 'Volte quando quiser revisar a chave do Budokai.')
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())
local dungeonButton = nil
local dungeonWindow = nil

local budokaiPhaseLabel = nil
local budokaiTimerLabel = nil
local budokaiParticipantsLabel = nil
local budokaiChampionLabel = nil
local budokaiMatchLabel = nil
local budokaiBracketLabel = nil
local budokaiRecordLabel = nil
local budokaiActionButton = nil

local function formatCountdown(totalSeconds)
  local safeSeconds = math.max(0, tonumber(totalSeconds) or 0)
  local minutes = math.floor(safeSeconds / 60)
  local seconds = safeSeconds % 60
  return string.format('%02d:%02d', minutes, seconds)
end

local function getBudokaiState()
  if modules.game_aura then
    return modules.game_aura.getState() or {}
  end

  return {}
end

local function setStaticText(widgetId, text)
  if not dungeonWindow then
    return
  end

  local widget = dungeonWindow:recursiveGetChildById(widgetId)
  if widget then
    widget:setText(text)
  end
end

local function applyStaticContent()
  setStaticText('budokaiDescriptionLabel', 'Budokai diario com inscricao, bracket, campeao do dia e arena fisica fixa com sala de espera e ring-out por padrao.')

  setStaticText('dungeonCurrentLabel', 'Arco ativo do endgame: Kaioh Annex -> Snake Way -> Sr. Kaioh -> Yama -> Ceu -> Campo de Cell -> Monster Island -> Muscle Tower -> Namek -> Sala do Tempo -> Cell Games -> Broly Tower -> Trial de Legado. Tudo em formato de quest com checkpoint, alavanca e bau.')
  setStaticText('dungeonPlannedLabel1', 'Mes 6 fechado: Broly Tower ao vivo e Trial de Legado entregue para Goku, Vegeta, Piccolo, Android, Janemba e Shenron.')
  setStaticText('dungeonPlannedLabel2', 'Producao dos proximos 2 meses: ranking/reward do Budokai e primeira passada pesada no combate.')
  setStaticText('dungeonNoteLabel', 'Cada novo bloco precisa nascer escalavel: setores por estagio, boss com mecanica, checkpoint claro e recompensa permanente ou loop repetivel.')

  setStaticText('researchArc1', 'Mes 1: Monster Island agora entrega pet evolutivo real. O Companheiro Selvagem sobe ate o level 30, evolui por materiais e salva o player da morte uma vez a cada 60 segundos, alem de liberar regen total.')
  setStaticText('researchArc2', 'Mes 2: Muscle Tower ja entregue como torre Red Ribbon de cinco pisos, com checkpoint por progresso, Ninja Murasaki, Buyon e Major Metallitron no topo.')
  setStaticText('researchArc3', 'Mes 3: Guerra de Namek ja entregue com praia invadida, vila sagrada, canyon patrulhado, Frost final e reward permanente de KI + radar.')

  setStaticText('researchRaid1', 'Mes 4: Sala do Tempo ja entregue como quest de mastery, com ecos, espelhos, sentinelas e Chrono Avatar no julgamento final.')
  setStaticText('researchRaid2', 'Mes 5: Cell Games ja entregue como raid-quest fixa, com aquecimento, Cell Juniors, arena final travada por grupo e Perfect Cell com auto-destruicao.')
  setStaticText('researchRaid3', 'Mes 6: Broly Tower e Trial de Legado ja entregues. Cada linhagem agora fecha sua rota propria com blessing permanente e o proximo foco pode migrar para combate.')
  setStaticText('researchRuleLabel', 'Regra de producao: nada de evento solto. Toda entrega nova entra como quest escalavel, com roster, boss, reward e documentacao de continuidade.')
  setStaticText('budokaiHintLabel', 'Staff: !budokai setup agora virou override manual. O mapa fixo da arena sobe no startup; use status/export para revisar e reset para voltar ao padrao.')
end

local function refreshBudokai(state)
  if not dungeonWindow or not budokaiPhaseLabel or not budokaiActionButton then
    return
  end

  local currentState = state or getBudokaiState()
  local phaseLabel = currentState.budokaiPhaseLabel or 'Fechado'
  local participants = tonumber(currentState.budokaiParticipants) or 0
  local minLevel = tonumber(currentState.budokaiMinLevel) or 0
  local championName = currentState.budokaiChampionName
  local roundLabel = currentState.budokaiRoundLabel
  local matchLabel = currentState.budokaiMatchLabel
  local bracketSummary = currentState.budokaiBracketSummary
  local wins = tonumber(currentState.budokaiWins) or 0
  local losses = tonumber(currentState.budokaiLosses) or 0
  local arenaLabel = currentState.budokaiArenaLabel or 'Bracket logico'
  local ringOutSuffix = currentState.budokaiRingOutEnabled and ' | ring-out on' or ''

  if not championName or championName == '' then
    championName = 'Sem campeao definido'
  end

  if not roundLabel or roundLabel == '' then
    roundLabel = 'Aguardando rodada'
  end

  if not matchLabel or matchLabel == '' then
    matchLabel = 'Nenhum confronto no momento'
  end

  if not bracketSummary or bracketSummary == '' then
    bracketSummary = 'Bracket ainda vazio. Abrir inscricoes para montar chave.'
  end

  budokaiPhaseLabel:setText(string.format('Fase: %s%s', phaseLabel, currentState.budokaiTestMode and ' | modo staff' or ''))
  budokaiTimerLabel:setText('Tempo restante: ' .. formatCountdown(currentState.budokaiCountdown))
  budokaiParticipantsLabel:setText(string.format('Participantes: %d | Nivel minimo: %d | Arena: %s%s', participants, minLevel, arenaLabel, ringOutSuffix))
  budokaiChampionLabel:setText('Campeao do dia: ' .. championName)
  budokaiMatchLabel:setText(string.format('Rodada: %s | Confronto: %s', roundLabel, matchLabel))
  budokaiBracketLabel:setText('Bracket: ' .. bracketSummary)
  budokaiRecordLabel:setText(string.format('Historico pessoal: %d vitorias / %d derrotas', wins, losses))

  if currentState.budokaiJoined then
    budokaiActionButton:setEnabled(true)
    budokaiActionButton:setText('Sair do Budokai')
  elseif currentState.budokaiPhase == 'registration' then
    budokaiActionButton:setEnabled(true)
    budokaiActionButton:setText('Entrar no Budokai')
  else
    budokaiActionButton:setEnabled(false)
    budokaiActionButton:setText('Inscricoes fechadas')
  end
end

local function cacheWidgets()
  budokaiPhaseLabel = dungeonWindow:recursiveGetChildById('budokaiPhaseLabel')
  budokaiTimerLabel = dungeonWindow:recursiveGetChildById('budokaiTimerLabel')
  budokaiParticipantsLabel = dungeonWindow:recursiveGetChildById('budokaiParticipantsLabel')
  budokaiChampionLabel = dungeonWindow:recursiveGetChildById('budokaiChampionLabel')
  budokaiMatchLabel = dungeonWindow:recursiveGetChildById('budokaiMatchLabel')
  budokaiBracketLabel = dungeonWindow:recursiveGetChildById('budokaiBracketLabel')
  budokaiRecordLabel = dungeonWindow:recursiveGetChildById('budokaiRecordLabel')
  budokaiActionButton = dungeonWindow:recursiveGetChildById('budokaiActionButton')
end

local function openDefaultSection()
  showListButtonClicked(1)
end

local function online()
  if modules.game_aura then
    modules.game_aura.removeListener('dbo_events')
    modules.game_aura.addListener('dbo_events', refreshBudokai)
    modules.game_aura.requestSyncSoon(150)
  end

  refreshBudokai(getBudokaiState())
end

local function offline()
  if modules.game_aura then
    modules.game_aura.removeListener('dbo_events')
  end

  if dungeonWindow then
    dungeonWindow:setVisible(false)
  end

  if dungeonButton then
    dungeonButton:setOn(false)
  end

  refreshBudokai({
    budokaiPhaseLabel = 'Offline',
    budokaiCountdown = 0,
    budokaiParticipants = 0,
    budokaiMinLevel = 0,
    budokaiChampionName = '',
    budokaiRoundLabel = '',
    budokaiMatchLabel = '',
    budokaiBracketSummary = '',
    budokaiArenaLabel = 'Offline',
    budokaiRingOutEnabled = false,
    budokaiWins = 0,
    budokaiLosses = 0,
    budokaiJoined = false,
    budokaiTestMode = false,
  })
end

function init()
  dungeonButton = modules.client_topmenu.addRightGameToggleButton('dboEventsButton', tr('Eventos DBO'), '/images/topbuttons/dungeon', toggle)
  dungeonButton:setOn(false)

  dungeonWindow = g_ui.displayUI('dungeon')
  dungeonWindow:setVisible(false)

  cacheWidgets()
  applyStaticContent()
  openDefaultSection()

  connect(g_game, {
    onGameStart = online,
    onGameEnd = offline,
  })

  if g_game.isOnline() then
    online()
  else
    offline()
  end
end

function terminate()
  disconnect(g_game, {
    onGameStart = online,
    onGameEnd = offline,
  })

  if modules.game_aura then
    modules.game_aura.removeListener('dbo_events')
  end

  if dungeonButton then
    dungeonButton:destroy()
    dungeonButton = nil
  end

  if dungeonWindow then
    dungeonWindow:destroy()
    dungeonWindow = nil
  end
end

function toggle()
  if dungeonButton:isOn() then
    dungeonWindow:setVisible(false)
    dungeonButton:setOn(false)
    return
  end

  dungeonWindow:setVisible(true)
  dungeonButton:setOn(true)
  openDefaultSection()

  if modules.game_aura then
    modules.game_aura.requestSyncSoon(50)
  end
end

function onMiniWindowClose()
  if dungeonButton then
    dungeonButton:setOn(false)
  end
end

function closeAllListFrames()
  for i = 1, 4 do
    local listFrame = dungeonWindow:getChildById('listFrame' .. i)
    local scrollBar = dungeonWindow:getChildById('ScrollBar' .. i)
    if listFrame then
      listFrame:setVisible(false)
    end
    if scrollBar then
      scrollBar:setVisible(false)
    end
  end
end

function showListButtonClicked(buttonId)
  closeAllListFrames()

  local listFrame = dungeonWindow:getChildById('listFrame' .. buttonId)
  local scrollBar = dungeonWindow:getChildById('ScrollBar' .. buttonId)

  if listFrame then
    listFrame:setVisible(true)
  end

  if scrollBar then
    scrollBar:setVisible(true)
  end
end

function showListButton1Clicked()
  showListButtonClicked(1)
end

function showListButton2Clicked()
  showListButtonClicked(2)
end

function showListButton3Clicked()
  showListButtonClicked(3)
end

function showListButton4Clicked()
  showListButtonClicked(4)
end

function requestBudokaiSync()
  if modules.game_aura then
    modules.game_aura.requestSync()
  end
end

function toggleBudokai()
  if not modules.game_aura then
    return
  end

  local state = getBudokaiState()
  if state.budokaiJoined then
    modules.game_aura.sendAction('leaveBudokai')
  elseif state.budokaiPhase == 'registration' then
    modules.game_aura.sendAction('joinBudokai')
  else
    modules.game_aura.requestSyncSoon(50)
  end
end

function lvl50()
  local protocolGame = g_game.getProtocolGame()
  if protocolGame then
    protocolGame:sendExtendedOpcode(50)
  end
end

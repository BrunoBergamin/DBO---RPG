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
  setStaticText('budokaiDescriptionLabel', 'Budokai diario com inscricao, bracket, campeao do dia e suporte a arena fisica com sala de espera e ring-out quando a staff fecha o setup.')

  setStaticText('dungeonCurrentLabel', 'Dungeon Lv.50 ativa agora. Regra atual do servidor: party minima de 2 jogadores, somente o lider inicia e cada membro precisa pagar 5000 zeni.')
  setStaticText('dungeonPlannedLabel1', 'Trial do Caminho da Serpente: mapa longo com bordas perigosas, checkpoint de stamina e boss trap da Princess Snake.')
  setStaticText('dungeonPlannedLabel2', 'Treino do Sr. Kaioh: mapa pequeno sob gravidade 10x, desafio de corrida, captura do Bubbles e reward tecnico.')
  setStaticText('dungeonNoteLabel', 'Quando uma dungeon nova entrar no servidor, ela deve ser listada aqui com regra, reward e boss final.')

  setStaticText('researchArc1', 'Snake Way: referencia forte para um mapa linear com risco de queda, atalhos, sweeper e fruta de recuperacao. Boss final sugerido: Princess Snake.')
  setStaticText('researchArc2', 'Princess Snake\'s Palace: castelo-trap no meio da rota, com corredores internos, hot spring falsa e luta final dentro do palacio.')
  setStaticText('researchArc3', 'King Kai\'s Planet: planeta pequeno e redondo, gravidade 10x, road circular, casa do Kaioh, Bubbles e Gregory. Ideal para quest de treino.')

  setStaticText('researchRaid1', 'Hell: pode virar raid setorial com Bloody Pond, icy hell e onis. Boss final mais forte para esse arco: Janemba, com Cell/Frieza/Ginyu como mid bosses.')
  setStaticText('researchRaid2', 'Muscle Tower: dungeon vertical de 6 andares com soldados Red Ribbon, Major Metallitron, Ninja Murasaki, Buyon e General White no topo.')
  setStaticText('researchRaid3', 'Budokai expandido: a pesquisa de torneios aponta para preliminares indoor, sala de espera, top 8, ring-out real e premio em zeni/token.')
  setStaticText('researchRuleLabel', 'Regra de producao: toda nova quest ou evento precisa nascer com referencia de mapa, roster de bixos, boss final e reward loop.')
  setStaticText('budokaiHintLabel', 'Staff: !budokai setup status, wait, left, right, from, to, exit e export. Com o setup completo, o torneio sobe em arena real automaticamente.')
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

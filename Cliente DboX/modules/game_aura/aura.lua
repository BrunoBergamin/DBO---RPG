local DBO_EXTENDED_OPCODE = 210
local SYNC_INTERVAL = 5000

local state = {}
local listeners = {}
local syncEvent = nil

local function createDefaultState()
  return {
    level = 0,
    premium = false,
    transformed = false,
    vocationId = 0,
    formName = 'Offline',
    baseFormName = 'Offline',
    profileId = 0,
    profileName = 'Offline',
    profileTitle = 'Offline',
    auraId = 0,
    selectedAuraId = 0,
    auraName = 'Inactive',
    auraDescription = '',
    auraSource = 'base',
    auraSpeedBonus = 0,
    auraMagicBonus = 0,
    shader = '',
    modeName = 'Offline',
    dashDistance = 2,
    floorFading = 0,
    budokaiPhase = 'closed',
    budokaiPhaseLabel = 'Fechado',
    budokaiCountdown = 0,
    budokaiJoined = false,
    budokaiParticipants = 0,
    budokaiMinLevel = 0,
    budokaiRoundLabel = '',
    budokaiMatchLabel = '',
    budokaiChampionName = '',
    budokaiBracketSummary = '',
    budokaiTestMode = false,
    budokaiArenaLabel = 'Bracket logico',
    budokaiArenaReady = false,
    budokaiRingOutEnabled = false,
    budokaiWins = 0,
    budokaiLosses = 0,
  }
end

local function getFallbackFloorFading()
  return g_settings.getNumber('floorFading', 150)
end

local function notifyListeners()
  for _, callback in pairs(listeners) do
    pcall(callback, state)
  end
end

local function applyState()
  local mapPanel = modules.game_interface.getMapPanel()
  if mapPanel then
    local floorFading = state.floorFading
    if not floorFading or floorFading <= 0 then
      floorFading = getFallbackFloorFading()
    end
    mapPanel:setFloorFading(floorFading)
  end

  local player = g_game.getLocalPlayer()
  if player then
    player:setOutfitShader(state.shader or '')
  end
end

local function stopSyncLoop()
  if syncEvent then
    removeEvent(syncEvent)
    syncEvent = nil
  end
end

local function scheduleSyncLoop()
  stopSyncLoop()
  syncEvent = scheduleEvent(function()
    syncEvent = nil
    if g_game.isOnline() then
      requestSync()
      scheduleSyncLoop()
    end
  end, SYNC_INTERVAL)
end

local function resetState()
  state = createDefaultState()
  applyState()
  notifyListeners()
end

local function mergeState(data)
  if type(data) ~= 'table' then
    return
  end

  state = createDefaultState()
  for key, value in pairs(data) do
    state[key] = value
  end

  if not state.formName or state.formName == '' then
    state.formName = 'Unknown'
  end

  if not state.baseFormName or state.baseFormName == '' then
    state.baseFormName = state.formName
  end

  if not state.auraName or state.auraName == '' then
    state.auraName = 'Inactive'
  end
end

local function onExtendedJSONOpcode(protocol, opcode, payload)
  if opcode ~= DBO_EXTENDED_OPCODE or type(payload) ~= 'table' then
    return
  end

  if payload.action ~= 'sync' then
    return
  end

  mergeState(payload.data)
  applyState()
  notifyListeners()
end

local function online()
  requestSyncSoon(200)
  scheduleSyncLoop()
end

function init()
  resetState()

  connect(g_game, {
    onGameStart = online,
    onGameEnd = offline
  })

  ProtocolGame.registerExtendedJSONOpcode(DBO_EXTENDED_OPCODE, onExtendedJSONOpcode)

  if g_game.isOnline() then
    online()
  end
end

function terminate()
  stopSyncLoop()

  disconnect(g_game, {
    onGameStart = online,
    onGameEnd = offline
  })

  ProtocolGame.unregisterExtendedJSONOpcode(DBO_EXTENDED_OPCODE)
  listeners = {}
  resetState()
end

function offline()
  stopSyncLoop()
  resetState()
end

function addListener(name, callback)
  listeners[name] = callback
end

function removeListener(name)
  listeners[name] = nil
end

function getState()
  return state
end

function getOpcode()
  return DBO_EXTENDED_OPCODE
end

function sendAction(action, data)
  if not g_game.isOnline() or not g_game.getFeature(GameExtendedOpcode) then
    return false
  end

  local protocolGame = g_game.getProtocolGame()
  if not protocolGame then
    return false
  end

  protocolGame:sendExtendedJSONOpcode(DBO_EXTENDED_OPCODE, {
    action = action,
    data = data or {}
  })
  return true
end

function requestSync()
  return sendAction('sync')
end

function requestSyncSoon(delay)
  scheduleEvent(function()
    if g_game.isOnline() then
      requestSync()
    end
  end, delay or 250)
end
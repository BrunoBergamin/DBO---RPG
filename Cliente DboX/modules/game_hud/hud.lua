local hud = nil
local levelValue = nil
local formValue = nil
local profileValue = nil
local auraValue = nil
local petValue = nil
local modeValue = nil
local budokaiValue = nil
local transformButton = nil
local revertButton = nil
local dashButton = nil
local auraButton = nil
local petButton = nil
local budokaiButton = nil

local function formatCountdown(totalSeconds)
  local safeSeconds = math.max(0, tonumber(totalSeconds) or 0)
  local minutes = math.floor(safeSeconds / 60)
  local seconds = safeSeconds % 60
  return string.format('%02d:%02d', minutes, seconds)
end

local function shortenText(text, limit)
  local value = text or ''
  if value:len() <= limit then
    return value
  end

  return value:sub(1, limit - 1) .. '.'
end

local function ensureHud()
  if hud then
    return
  end

  local topBar = modules.game_interface.getTopBar()
  if not topBar then
    return
  end

  hud = g_ui.loadUI('hud', topBar)
  levelValue = hud:getChildById('levelTag'):getChildById('value')
  profileValue = hud:getChildById('profileTag'):getChildById('value')
  formValue = hud:getChildById('formTag'):getChildById('value')
  auraValue = hud:getChildById('auraTag'):getChildById('value')
  petValue = hud:getChildById('petTag'):getChildById('value')
  modeValue = hud:getChildById('modeTag'):getChildById('value')
  budokaiValue = hud:getChildById('budokaiTag'):getChildById('value')
  transformButton = hud:getChildById('transformButton')
  revertButton = hud:getChildById('revertButton')
  dashButton = hud:getChildById('dashButton')
  auraButton = hud:getChildById('auraButton')
  petButton = hud:getChildById('petButton')
  budokaiButton = hud:getChildById('budokaiButton')
end

local function destroyHud()
  if not hud then
    return
  end

  hud:destroy()
  hud = nil
  levelValue = nil
  profileValue = nil
  formValue = nil
  auraValue = nil
  petValue = nil
  modeValue = nil
  budokaiValue = nil
  transformButton = nil
  revertButton = nil
  dashButton = nil
  auraButton = nil
  petButton = nil
  budokaiButton = nil
end

local function buildBudokaiText(state)
  if state.budokaiPhase == 'active' or state.budokaiPhase == 'registration' then
    local primary = state.budokaiRoundLabel ~= '' and state.budokaiRoundLabel or state.budokaiPhaseLabel or 'Budokai'
    return string.format('%s P%d %s', shortenText(primary, 8), state.budokaiParticipants or 0, formatCountdown(state.budokaiCountdown))
  end

  if state.budokaiChampionName and state.budokaiChampionName ~= '' then
    return 'Camp ' .. shortenText(state.budokaiChampionName, 8)
  end

  return state.budokaiPhaseLabel or 'Fechado'
end

local function refresh(state)
  ensureHud()
  if not hud or type(state) ~= 'table' then
    return
  end

  levelValue:setText(tostring(state.level or 0))
  profileValue:setText(state.profileName or 'Unknown')
  formValue:setText(state.formName or 'Unknown')
  auraValue:setText(state.auraName or 'Inactive')
  petValue:setText(state.petLabel or 'Locked')
  modeValue:setText(state.modeName or 'Base')
  budokaiValue:setText(buildBudokaiText(state))

  transformButton:setEnabled(not state.transformed)
  revertButton:setEnabled(state.transformed)
  dashButton:setText(string.format('Dash x%d', state.dashDistance or 2))
  auraButton:setText(string.format('Aura +%d ML', state.auraMagicBonus or 0))
  petButton:setText(state.petActive and 'Pet ON' or 'Pet OFF')

  if state.budokaiMatchLabel and state.budokaiMatchLabel ~= '' and state.budokaiPhase == 'active' then
    budokaiButton:setText('VS ' .. shortenText(state.budokaiMatchLabel, 10))
  else
    budokaiButton:setText(state.budokaiJoined and 'Sair Budokai' or 'Entrar Budokai')
  end

  budokaiButton:setEnabled(state.budokaiJoined or state.budokaiPhase == 'registration' or state.budokaiPhase == 'active')
end

local function online()
  ensureHud()
  modules.game_aura.removeListener('game_hud')
  modules.game_aura.addListener('game_hud', refresh)
  refresh(modules.game_aura.getState())
end

local function offline()
  modules.game_aura.removeListener('game_hud')
  destroyHud()
end

function init()
  connect(g_game, {
    onGameStart = online,
    onGameEnd = offline
  })

  if g_game.isOnline() then
    online()
  end
end

function terminate()
  disconnect(g_game, {
    onGameStart = online,
    onGameEnd = offline
  })

  offline()
end

function cycleAura()
  modules.game_aura.sendAction('cycleAura')
end

function toggleBudokai()
  local state = modules.game_aura.getState()
  if state.budokaiJoined then
    modules.game_aura.sendAction('leaveBudokai')
  else
    modules.game_aura.sendAction('joinBudokai')
  end
end

function togglePetWindow()
  if modules.game_pet and modules.game_pet.toggle then
    modules.game_pet.toggle()
  end
end
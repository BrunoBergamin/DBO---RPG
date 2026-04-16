local petWindow = nil
local petButton = nil

local statusLabel = nil
local nameValue = nil
local stageValue = nil
local activeValue = nil
local levelValue = nil
local expBar = nil
local attackCountValue = nil
local attacksValue = nil
local immunityValue = nil
local regenValue = nil
local emergencyValue = nil
local evolutionValue = nil
local activateButton = nil
local dismissButton = nil
local evolveButton = nil

local function formatCooldown(seconds)
  local safeSeconds = math.max(0, tonumber(seconds) or 0)
  local minutes = math.floor(safeSeconds / 60)
  local remainder = safeSeconds % 60
  return string.format('%02d:%02d', minutes, remainder)
end

local function updateStatus(text, color)
  if not statusLabel then
    return
  end

  statusLabel:setText(text or '')
  statusLabel:setColor(color or '#a9a9a9')
end

local function refresh(state)
  if not petWindow or type(state) ~= 'table' then
    return
  end

  if not state.petUnlocked then
    nameValue:setText('Locked')
    stageValue:setText('Locked')
    activeValue:setText('Inativo')
    levelValue:setText('0')
    expBar:setValue(0, 0, 1)
    expBar:setText('0 / 0')
    attackCountValue:setText('0')
    attacksValue:setText('Nenhuma magia automatica desbloqueada.')
    immunityValue:setText('Bloqueada')
    regenValue:setText('Bloqueada')
    emergencyValue:setText('Conclua Monster Island para liberar o pet.')
    evolutionValue:setText('Monster Island libera o primeiro pet evolutivo.')
    activateButton:setEnabled(false)
    dismissButton:setEnabled(false)
    evolveButton:setEnabled(false)
    return
  end

  local currentExp = tonumber(state.petExp) or 0
  local nextExp = tonumber(state.petExpToNext) or 0
  local progressMax = nextExp > 0 and nextExp or 1

  nameValue:setText(state.petName or 'Pet')
  stageValue:setText(state.petStageName or 'Locked')
  activeValue:setText(state.petActive and 'Ativo' or 'Inativo')
  levelValue:setText(tostring(state.petLevel or 0))
  expBar:setValue(math.min(currentExp, progressMax), 0, progressMax)
  expBar:setText(nextExp > 0 and string.format('%d / %d', currentExp, nextExp) or 'MAX')
  attackCountValue:setText(tostring(state.petAutoAttackCount or 0))
  attacksValue:setText(state.petAutoAttackSummary or 'Nenhuma magia automatica desbloqueada.')
  immunityValue:setText(state.petImmunityReady and 'Pronta' or (state.petImmunityCooldown and state.petImmunityCooldown > 0 and formatCooldown(state.petImmunityCooldown) or 'Bloqueada'))
  regenValue:setText(state.petRegenReady and 'Pronta' or (state.petRegenCooldown and state.petRegenCooldown > 0 and formatCooldown(state.petRegenCooldown) or 'Bloqueada'))
  emergencyValue:setText(state.petEmergencySummary or 'Nenhuma emergencia desbloqueada.')
  evolutionValue:setText(state.petNextEvolutionText or 'Forma final desbloqueada.')

  activateButton:setEnabled(not state.petActive)
  dismissButton:setEnabled(state.petActive)
  evolveButton:setEnabled(state.petNextEvolutionText ~= 'Forma final desbloqueada.')
end

local function showNotice(data)
  if type(data) ~= 'table' then
    return
  end

  local title = data.title or 'Pet DBO'
  local message = data.message or ''
  local status = data.status or 'info'

  if message == '' then
    return
  end

  updateStatus(message, status == 'success' and '#72d68b' or status == 'error' and '#ff7a7a' or '#a9a9a9')

  if status == 'success' or status == 'info' then
    displayInfoBox(title, message)
  else
    displayErrorBox(title, message)
  end
end

local function doActivate()
  modules.game_aura.sendAction('petSummon')
end

local function doDismiss()
  modules.game_aura.sendAction('petDismiss')
end

local function doEvolve()
  modules.game_aura.sendAction('petEvolve')
end

function show()
  if not petWindow then
    return
  end

  petWindow:show()
  petWindow:raise()
  petWindow:focus()
  if petButton then
    petButton:setOn(true)
  end

  modules.game_aura.requestSync()
end

function hide()
  if not petWindow then
    return
  end

  petWindow:hide()
  if petButton then
    petButton:setOn(false)
  end
end

function toggle()
  if not petWindow then
    return
  end

  if petWindow:isVisible() then
    hide()
  else
    show()
  end
end

local function onGameStart()
  modules.game_aura.requestSyncSoon(150)
  refresh(modules.game_aura.getState())
end

local function onGameEnd()
  hide()
  updateStatus('Nenhum pet sincronizado nesta sessao.', '#a9a9a9')
  refresh(modules.game_aura.getState())
end

function init()
  connect(g_game, {
    onGameStart = onGameStart,
    onGameEnd = onGameEnd
  })

  petWindow = g_ui.displayUI('pet')
  petWindow:hide()

  statusLabel = petWindow:recursiveGetChildById('statusLabel')
  nameValue = petWindow:recursiveGetChildById('nameValue')
  stageValue = petWindow:recursiveGetChildById('stageValue')
  activeValue = petWindow:recursiveGetChildById('activeValue')
  levelValue = petWindow:recursiveGetChildById('levelValue')
  expBar = petWindow:recursiveGetChildById('expBar')
  attackCountValue = petWindow:recursiveGetChildById('attackCountValue')
  attacksValue = petWindow:recursiveGetChildById('attacksValue')
  immunityValue = petWindow:recursiveGetChildById('immunityValue')
  regenValue = petWindow:recursiveGetChildById('regenValue')
  emergencyValue = petWindow:recursiveGetChildById('emergencyValue')
  evolutionValue = petWindow:recursiveGetChildById('evolutionValue')
  activateButton = petWindow:recursiveGetChildById('activateButton')
  dismissButton = petWindow:recursiveGetChildById('dismissButton')
  evolveButton = petWindow:recursiveGetChildById('evolveButton')

  activateButton.onClick = doActivate
  dismissButton.onClick = doDismiss
  evolveButton.onClick = doEvolve

  petButton = modules.client_topmenu.addRightGameToggleButton('petButton', tr('Pet DBO') .. ' (Ctrl+Shift+P)', '/images/topbuttons/buttons', toggle, false, 11)
  petButton:setOn(false)
  g_keyboard.bindKeyDown('Ctrl+Shift+P', toggle)

  modules.game_aura.removeListener('game_pet')
  modules.game_aura.addListener('game_pet', refresh)
  modules.game_aura.removeNoticeListener('game_pet')
  modules.game_aura.addNoticeListener('game_pet', showNotice)

  updateStatus('Nenhum pet sincronizado nesta sessao.', '#a9a9a9')
  refresh(modules.game_aura.getState())

  if g_game.isOnline() then
    onGameStart()
  end
end

function terminate()
  disconnect(g_game, {
    onGameStart = onGameStart,
    onGameEnd = onGameEnd
  })

  modules.game_aura.removeListener('game_pet')
  modules.game_aura.removeNoticeListener('game_pet')
  g_keyboard.unbindKeyDown('Ctrl+Shift+P')

  if petButton then
    petButton:destroy()
    petButton = nil
  end

  if petWindow then
    petWindow:destroy()
    petWindow = nil
  end

  statusLabel = nil
  nameValue = nil
  stageValue = nil
  activeValue = nil
  levelValue = nil
  expBar = nil
  attackCountValue = nil
  attacksValue = nil
  immunityValue = nil
  regenValue = nil
  emergencyValue = nil
  evolutionValue = nil
  activateButton = nil
  dismissButton = nil
  evolveButton = nil
end
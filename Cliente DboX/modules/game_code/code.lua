local DBO_CODE_OPCODE = 194

local codeWindow = nil
local codeButton = nil
local helperLabel = nil
local categoryDescription = nil
local codeInput = nil
local statusLabel = nil
local redeemButton = nil

local categories = {
  eventos = {
    key = 'eventos',
    title = 'Eventos',
    description = 'Codigos de temporadas, raids e Budokai.'
  },
  doacoes = {
    key = 'doacoes',
    title = 'Doacoes',
    description = 'Codigos promocionais liberados pela equipe.'
  },
  outros = {
    key = 'outros',
    title = 'Outros',
    description = 'Codigos gerais de boas-vindas e comunicados.'
  }
}

local currentCategory = 'eventos'

local function sendAction(action, data)
  if not g_game.isOnline() or not g_game.getFeature(GameExtendedOpcode) then
    return
  end

  local protocolGame = g_game.getProtocolGame()
  if not protocolGame then
    return
  end

  protocolGame:sendExtendedJSONOpcode(DBO_CODE_OPCODE, { action = action, data = data or {} })
end

local function updateStatus(text, color)
  if not statusLabel then
    return
  end

  statusLabel:setText(text or '')
  statusLabel:setColor(color or '#a9a9a9')
end

local function selectCategory(categoryKey)
  if not categories[categoryKey] or not codeWindow then
    return
  end

  currentCategory = categoryKey
  codeWindow:getChildById('eventosButton'):setOn(categoryKey == 'eventos')
  codeWindow:getChildById('doacoesButton'):setOn(categoryKey == 'doacoes')
  codeWindow:getChildById('outrosButton'):setOn(categoryKey == 'outros')
  categoryDescription:setText(categories[categoryKey].description or '')
end

local function requestInit()
  sendAction('init')
end

function show()
  if not codeWindow then
    return
  end

  codeWindow:show()
  codeWindow:raise()
  codeWindow:focus()
  if codeButton then
    codeButton:setOn(true)
  end

  if g_game.isOnline() then
    requestInit()
  end
end

function hide()
  if not codeWindow then
    return
  end

  codeWindow:hide()
  if codeButton then
    codeButton:setOn(false)
  end
end

function toggle()
  if not codeWindow then
    return
  end

  if codeWindow:isVisible() then
    hide()
  else
    show()
  end
end

local function redeemCode()
  if not codeInput then
    return
  end

  local code = codeInput:getText() or ''
  if code:match('^%s*$') then
    updateStatus('Digite um codigo antes de tentar resgatar.', '#ff7a7a')
    displayErrorBox(tr('Codigo invalido'), tr('Digite um codigo antes de tentar resgatar.'))
    return
  end

  sendAction('redeem', {
    category = currentCategory,
    code = code
  })
end

local function onGameStart()
  requestInit()
end

local function onGameEnd()
  hide()
  updateStatus('Nenhum codigo resgatado nesta sessao.', '#a9a9a9')
  if codeInput then
    codeInput:clearText()
  end
end

local function onExtendedJSONOpcode(protocol, opcode, payload)
  if opcode ~= DBO_CODE_OPCODE or type(payload) ~= 'table' then
    return
  end

  local action = payload.action
  local status = payload.status
  local data = payload.data or {}

  if action == 'init' then
    if type(data.categories) == 'table' then
      for _, category in ipairs(data.categories) do
        if category.key and categories[category.key] then
          categories[category.key].title = category.title or categories[category.key].title
          categories[category.key].description = category.description or categories[category.key].description
        end
      end
    end

    if helperLabel and data.helperText then
      helperLabel:setText(data.helperText)
    end

    selectCategory(currentCategory)
    return
  end

  if action == 'redeem' then
    local title = data.title or (status == 'success' and 'Codigo resgatado' or 'Erro')
    local message = data.message or ''
    updateStatus(message, status == 'success' and '#72d68b' or '#ff7a7a')
    if status == 'success' then
      codeInput:clearText()
      displayInfoBox(title, message)
    else
      displayErrorBox(title, message)
    end
  end
end

function init()
  connect(g_game, {
    onGameStart = onGameStart,
    onGameEnd = onGameEnd
  })

  ProtocolGame.registerExtendedJSONOpcode(DBO_CODE_OPCODE, onExtendedJSONOpcode)

  codeWindow = g_ui.displayUI('code')
  codeWindow:hide()

  helperLabel = codeWindow:getChildById('helperLabel')
  categoryDescription = codeWindow:getChildById('categoryDescription')
  codeInput = codeWindow:getChildById('codeInput')
  statusLabel = codeWindow:getChildById('statusLabel')
  redeemButton = codeWindow:getChildById('redeemButton')

  codeWindow:getChildById('eventosButton').onClick = function() selectCategory('eventos') end
  codeWindow:getChildById('doacoesButton').onClick = function() selectCategory('doacoes') end
  codeWindow:getChildById('outrosButton').onClick = function() selectCategory('outros') end
  redeemButton.onClick = redeemCode
  codeInput.onEnterPress = redeemCode

  selectCategory(currentCategory)
  updateStatus('Nenhum codigo resgatado nesta sessao.', '#a9a9a9')

  codeButton = modules.client_topmenu.addRightGameToggleButton('codeButton', tr('Codigos DBO') .. ' (Ctrl+U)', '/images/topbuttons/buttons', toggle, false, 9)
  codeButton:setOn(false)
  g_keyboard.bindKeyDown('Ctrl+U', toggle)

  if g_game.isOnline() then
    onGameStart()
  end
end

function terminate()
  disconnect(g_game, {
    onGameStart = onGameStart,
    onGameEnd = onGameEnd
  })

  ProtocolGame.unregisterExtendedJSONOpcode(DBO_CODE_OPCODE)
  g_keyboard.unbindKeyDown('Ctrl+U')

  if codeButton then
    codeButton:destroy()
    codeButton = nil
  end

  if codeWindow then
    codeWindow:destroy()
    codeWindow = nil
    helperLabel = nil
    categoryDescription = nil
    codeInput = nil
    statusLabel = nil
    redeemButton = nil
  end
end
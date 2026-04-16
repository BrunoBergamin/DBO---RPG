local DBO_PLAYER_MARKET_OPCODE = 195

local marketWindow = nil
local marketButton = nil

local helperLabel = nil
local statusLabel = nil
local pointsLabel = nil
local goldLabel = nil
local bankLabel = nil
local inventorySearch = nil
local inventoryList = nil
local selectedItemLabel = nil
local amountInput = nil
local priceInput = nil
local goldCurrencyButton = nil
local pointsCurrencyButton = nil
local createOfferButton = nil
local refreshButton = nil
local offersTabButton = nil
local myOffersTabButton = nil
local historyTabButton = nil
local offerSearch = nil
local offersList = nil

local wallet = { points = 0, gold = 0, bank = 0 }
local inventoryItems = {}
local marketOffers = {}
local myOffers = {}
local historyOffers = {}

local currentView = 'offers'
local currentCurrency = 'gold'
local selectedInventoryItemId = nil

local function sendAction(action, data)
  if not g_game.isOnline() or not g_game.getFeature(GameExtendedOpcode) then
    return
  end

  local protocolGame = g_game.getProtocolGame()
  if not protocolGame then
    return
  end

  protocolGame:sendExtendedJSONOpcode(DBO_PLAYER_MARKET_OPCODE, { action = action, data = data or {} })
end

local function updateStatus(text, color)
  if not statusLabel then
    return
  end

  statusLabel:setText(text or '')
  statusLabel:setColor(color or '#a9a9a9')
end

local function formatCurrency(offer)
  return string.format('%d %s', offer.price or 0, offer.currency == 'points' and 'points' or 'gold')
end

local function formatTimestamp(timestamp)
  if not timestamp or timestamp <= 0 then
    return ''
  end

  return os.date('%d/%m %H:%M', timestamp)
end

local function setCurrency(currency)
  currentCurrency = currency == 'points' and 'points' or 'gold'
  goldCurrencyButton:setOn(currentCurrency == 'gold')
  pointsCurrencyButton:setOn(currentCurrency == 'points')
end

local function setView(view)
  currentView = view
  offersTabButton:setOn(view == 'offers')
  myOffersTabButton:setOn(view == 'myOffers')
  historyTabButton:setOn(view == 'history')
  updateStatus(view == 'offers' and 'Visualizando ofertas ativas.' or view == 'myOffers' and 'Visualizando suas ofertas ativas.' or 'Visualizando o historico do personagem.', '#a9a9a9')
end

local function getSelectedInventoryItem()
  for _, item in ipairs(inventoryItems) do
    if item.itemId == selectedInventoryItemId then
      return item
    end
  end

  return nil
end

local function refreshSelectedItemLabel()
  local selectedItem = getSelectedInventoryItem()
  if not selectedItem then
    selectedItemLabel:setText('Selecione um item da mochila para anunciar.')
    return
  end

  selectedItemLabel:setText(string.format('Selecionado: %s | disponivel: %d', selectedItem.name, selectedItem.amount))
end

local function clearList(listWidget)
  while listWidget:getChildCount() > 0 do
    local child = listWidget:getLastChild()
    listWidget:destroyChildren(child)
  end
end

local function sortOfferList(list)
  table.sort(list, function(left, right)
    return (left.id or 0) > (right.id or 0)
  end)
end

local function renderInventory()
  clearList(inventoryList)

  local searchText = (inventorySearch:getText() or ''):lower()
  for _, item in ipairs(inventoryItems) do
    if searchText == '' or item.name:lower():find(searchText, 1, true) then
      local row = g_ui.createWidget('DboMarketInventoryEntry', inventoryList)
      row.itemId = item.itemId
      row.icon:setItemId(item.clientId)
      row.name:setText(item.name)
      row.count:setText('x' .. item.amount)
      row.onClick = function()
        selectedInventoryItemId = item.itemId
        inventoryList:focusChild(row)
        refreshSelectedItemLabel()
      end
      if item.itemId == selectedInventoryItemId then
        inventoryList:focusChild(row)
      end
    end
  end

  refreshSelectedItemLabel()
end

local function getVisibleOffers()
  local list = {}
  if currentView == 'myOffers' then
    for _, offer in ipairs(myOffers) do
      list[#list + 1] = offer
    end
  elseif currentView == 'history' then
    for _, offer in ipairs(historyOffers) do
      list[#list + 1] = offer
    end
  else
    for _, offer in ipairs(marketOffers) do
      list[#list + 1] = offer
    end
  end

  sortOfferList(list)
  return list
end

local function renderOffers()
  clearList(offersList)

  local searchText = (offerSearch:getText() or ''):lower()
  for _, offer in ipairs(getVisibleOffers()) do
    local haystack = string.format('%s %s %s', offer.itemName or '', offer.sellerName or '', offer.buyerName or ''):lower()
    if searchText == '' or haystack:find(searchText, 1, true) then
      local row = g_ui.createWidget('DboMarketOfferEntry', offersList)
      row.offerId = offer.id
      row.icon:setItemId(offer.clientId)
      row.title:setText(string.format('%s x%d', offer.itemName, offer.amount))

      if currentView == 'offers' then
        local ownerText = offer.isOwnOffer and 'Sua oferta' or ('Vendedor: ' .. offer.sellerName)
        row.meta:setText(string.format('%s | %s', ownerText, formatCurrency(offer)))
        row.time:setText('Criada em ' .. formatTimestamp(offer.createdAt))
        if offer.isOwnOffer then
          row.actionButton:hide()
        else
          row.actionButton:setText('Comprar')
          row.actionButton.onClick = function()
            local question = string.format('Comprar %dx %s por %s?', offer.amount, offer.itemName, formatCurrency(offer))
            displayGeneralBox('Confirmar compra', question, {
              { text = 'Comprar', callback = function() sendAction('buy', { offerId = offer.id }) end },
              { text = 'Fechar' }
            })
          end
        end
      elseif currentView == 'myOffers' then
        row.meta:setText(string.format('Preco: %s | status: ativa', formatCurrency(offer)))
        row.time:setText('Criada em ' .. formatTimestamp(offer.createdAt))
        row.actionButton:setText('Cancelar')
        row.actionButton.onClick = function()
          local question = string.format('Cancelar a oferta de %dx %s?', offer.amount, offer.itemName)
          displayGeneralBox('Cancelar oferta', question, {
            { text = 'Cancelar oferta', callback = function() sendAction('cancel', { offerId = offer.id }) end },
            { text = 'Fechar' }
          })
        end
      else
        row.meta:setText(string.format('Status: %s | %s', offer.statusLabel or 'Finalizada', formatCurrency(offer)))
        if offer.buyerName and offer.buyerName:len() > 0 then
          row.time:setText(string.format('Atualizada em %s | comprador: %s', formatTimestamp(offer.updatedAt), offer.buyerName))
        else
          row.time:setText('Atualizada em ' .. formatTimestamp(offer.updatedAt))
        end
        row.actionButton:hide()
      end
    end
  end
end

local function refreshAll()
  pointsLabel:setText('Points: ' .. (wallet.points or 0))
  goldLabel:setText('Gold total: ' .. (wallet.gold or 0))
  bankLabel:setText('Banco: ' .. (wallet.bank or 0))
  renderInventory()
  renderOffers()
end

local function createOffer()
  local selectedItem = getSelectedInventoryItem()
  if not selectedItem then
    updateStatus('Selecione um item da mochila antes de publicar.', '#ff7a7a')
    displayErrorBox('Oferta invalida', 'Selecione um item da mochila antes de publicar.')
    return
  end

  local amount = tonumber(amountInput:getText())
  local price = tonumber(priceInput:getText())
  if not amount or amount < 1 or amount > selectedItem.amount then
    updateStatus('Quantidade invalida para o item selecionado.', '#ff7a7a')
    displayErrorBox('Quantidade invalida', 'Informe uma quantidade valida para o item selecionado.')
    return
  end

  if not price or price < 1 then
    updateStatus('Preco invalido.', '#ff7a7a')
    displayErrorBox('Preco invalido', 'Informe um preco maior que zero.')
    return
  end

  sendAction('create', {
    itemId = selectedItem.itemId,
    amount = amount,
    price = price,
    currency = currentCurrency,
  })
end

function show()
  if not marketWindow then
    return
  end

  marketWindow:show()
  marketWindow:raise()
  marketWindow:focus()
  if marketButton then
    marketButton:setOn(true)
  end

  if g_game.isOnline() then
    sendAction('refresh')
  end
end

function hide()
  if not marketWindow then
    return
  end

  marketWindow:hide()
  if marketButton then
    marketButton:setOn(false)
  end
end

function toggle()
  if not marketWindow then
    return
  end

  if marketWindow:isVisible() then
    hide()
  else
    show()
  end
end

local function onGameStart()
  sendAction('init')
end

local function onGameEnd()
  hide()
  inventoryItems = {}
  marketOffers = {}
  myOffers = {}
  historyOffers = {}
  wallet = { points = 0, gold = 0, bank = 0 }
  selectedInventoryItemId = nil
  refreshAll()
end

local function handleNotice(payload)
  local title = payload.data.title or 'Mercado DBO'
  local message = payload.data.message or ''
  local isSuccess = payload.status == 'success'
  updateStatus(message, isSuccess and '#72d68b' or '#ff7a7a')
  if isSuccess then
    displayInfoBox(title, message)
  else
    displayErrorBox(title, message)
  end
end

local function handleSnapshot(payload)
  local data = payload.data or {}
  if data.helperText then
    helperLabel:setText(data.helperText)
  end

  wallet = data.wallet or wallet
  inventoryItems = data.inventory or {}
  marketOffers = data.offers or {}
  myOffers = data.myOffers or {}
  historyOffers = data.history or {}

  local selectedItem = getSelectedInventoryItem()
  if not selectedItem then
    selectedInventoryItemId = inventoryItems[1] and inventoryItems[1].itemId or nil
  end

  refreshAll()
  if statusLabel:getText() == 'Sincronizando mercado...' then
    updateStatus('Mercado sincronizado.', '#a9a9a9')
  end
end

local function onExtendedJSONOpcode(protocol, opcode, payload)
  if opcode ~= DBO_PLAYER_MARKET_OPCODE or type(payload) ~= 'table' then
    return
  end

  if payload.action == 'notice' then
    handleNotice(payload)
    return
  end

  if payload.action == 'snapshot' then
    handleSnapshot(payload)
  end
end

function init()
  connect(g_game, {
    onGameStart = onGameStart,
    onGameEnd = onGameEnd,
  })

  ProtocolGame.registerExtendedJSONOpcode(DBO_PLAYER_MARKET_OPCODE, onExtendedJSONOpcode)

  marketWindow = g_ui.displayUI('market')
  marketWindow:hide()

  helperLabel = marketWindow:getChildById('helperLabel')
  statusLabel = marketWindow:getChildById('statusLabel')
  pointsLabel = marketWindow:getChildById('pointsLabel')
  goldLabel = marketWindow:getChildById('goldLabel')
  bankLabel = marketWindow:getChildById('bankLabel')
  inventorySearch = marketWindow:getChildById('inventorySearch')
  inventoryList = marketWindow:getChildById('inventoryList')
  selectedItemLabel = marketWindow:getChildById('selectedItemLabel')
  amountInput = marketWindow:getChildById('amountInput')
  priceInput = marketWindow:getChildById('priceInput')
  goldCurrencyButton = marketWindow:getChildById('goldCurrencyButton')
  pointsCurrencyButton = marketWindow:getChildById('pointsCurrencyButton')
  createOfferButton = marketWindow:getChildById('createOfferButton')
  refreshButton = marketWindow:getChildById('refreshButton')
  offersTabButton = marketWindow:getChildById('offersTabButton')
  myOffersTabButton = marketWindow:getChildById('myOffersTabButton')
  historyTabButton = marketWindow:getChildById('historyTabButton')
  offerSearch = marketWindow:getChildById('offerSearch')
  offersList = marketWindow:getChildById('offersList')

  inventorySearch.onTextChange = renderInventory
  offerSearch.onTextChange = renderOffers
  goldCurrencyButton.onClick = function() setCurrency('gold') end
  pointsCurrencyButton.onClick = function() setCurrency('points') end
  createOfferButton.onClick = createOffer
  refreshButton.onClick = function() sendAction('refresh') end
  offersTabButton.onClick = function() setView('offers') renderOffers() end
  myOffersTabButton.onClick = function() setView('myOffers') renderOffers() end
  historyTabButton.onClick = function() setView('history') renderOffers() end
  amountInput.onEnterPress = createOffer
  priceInput.onEnterPress = createOffer

  setCurrency('gold')
  setView('offers')
  refreshAll()
  updateStatus('Sincronizando mercado...', '#a9a9a9')

  marketButton = modules.client_topmenu.addRightGameToggleButton('dboMarketButton', tr('Mercado DBO') .. ' (Ctrl+M)', '/images/topbuttons/buttons', toggle, false, 10)
  marketButton:setOn(false)
  g_keyboard.bindKeyDown('Ctrl+M', toggle)

  if g_game.isOnline() then
    onGameStart()
  end
end

function terminate()
  disconnect(g_game, {
    onGameStart = onGameStart,
    onGameEnd = onGameEnd,
  })

  ProtocolGame.unregisterExtendedJSONOpcode(DBO_PLAYER_MARKET_OPCODE)
  g_keyboard.unbindKeyDown('Ctrl+M')

  if marketButton then
    marketButton:destroy()
    marketButton = nil
  end

  if marketWindow then
    marketWindow:destroy()
    marketWindow = nil
  end
end
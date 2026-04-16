storevocationButton = nil
storevocationWindow = nil

function init()
  storevocationButton = modules.client_topmenu.addCenterGameToggleButton('storevocationButton', tr('Loja de Vocação'), '/images/topbuttons/vocation', closing)
  storevocationButton:setOn(false)

  storevocationWindow = g_ui.displayUI('vocstore')
  storevocationWindow:setVisible(false)
	
  -- Obter os valores de ajuda
  allTabs = storevocationWindow:recursiveGetChildById('allTabs')
  allTabs:setContentWidget(storevocationWindow:getChildById('optionsTabContent'))

  connect(g_game, {
    onGameEnd = onMiniWindowClose
  })
end

function terminate()
  storevocationButton:destroy()
  storevocationWindow:destroy()
end

function closing()
  if storevocationButton:isOn() then
    storevocationWindow:setVisible(false)
    storevocationButton:setOn(false)
  else
    storevocationWindow:setVisible(true)
    storevocationButton:setOn(true)
  end
end

function onMiniWindowClose()
  storevocationButton:setOn(false)
end

function showListButtonClicked(buttonId)
  local listFrame = storevocationWindow:getChildById('listFrame' .. buttonId)
  local scrollBar = storevocationWindow:getChildById('ScrollBar' .. buttonId)
  local isOpen = listFrame:isVisible()

  closeAllListFrames()

  listFrame:setVisible(not isOpen)
  scrollBar:setVisible(not isOpen)
end

function closeAllListFrames()
  for i = 1, 4 do
    local listFrame = storevocationWindow:getChildById('listFrame' .. i)
    local scrollBar = storevocationWindow:getChildById('ScrollBar' .. i)
    listFrame:setVisible(false)
    scrollBar:setVisible(false)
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


--Tier S
function c17()
local protocolGame = g_game.getProtocolGame()
  if storevocationButton:isOn() then
  if protocolGame then
      protocolGame:sendExtendedOpcode(17)
    end
  else
    storevocationWindow:setVisible(true)
    storevocationButton:setOn(true)
  end
end

function gohan()
local protocolGame = g_game.getProtocolGame()
  if storevocationButton:isOn() then
  if protocolGame then
      protocolGame:sendExtendedOpcode(20)
    end
  else
    storevocationWindow:setVisible(true)
    storevocationButton:setOn(true)
  end
end

--Tier A
function boo()
local protocolGame = g_game.getProtocolGame()
  if storevocationButton:isOn() then
  if protocolGame then
      protocolGame:sendExtendedOpcode(14)
    end
  else
    storevocationWindow:setVisible(true)
    storevocationButton:setOn(true)
  end
end
function c18()
local protocolGame = g_game.getProtocolGame()
  if storevocationButton:isOn() then
  if protocolGame then
      protocolGame:sendExtendedOpcode(18)
    end
  else
    storevocationWindow:setVisible(true)
    storevocationButton:setOn(true)
  end
end
function cell()
local protocolGame = g_game.getProtocolGame()
  if storevocationButton:isOn() then
  if protocolGame then
      protocolGame:sendExtendedOpcode(19)
    end
  else
    storevocationWindow:setVisible(true)
    storevocationButton:setOn(true)
  end
end

--Tier B
function tenshinhan()
local protocolGame = g_game.getProtocolGame()
  if storevocationButton:isOn() then
  if protocolGame then
      protocolGame:sendExtendedOpcode(16)
    end
  else
    storevocationWindow:setVisible(true)
    storevocationButton:setOn(true)
  end
end

function gotenks()
local protocolGame = g_game.getProtocolGame()
  if storevocationButton:isOn() then
  if protocolGame then
      protocolGame:sendExtendedOpcode(23)
    end
  else
    storevocationWindow:setVisible(true)
    storevocationButton:setOn(true)
  end
end

--Tier C
function kuririn()
local protocolGame = g_game.getProtocolGame()
  if storevocationButton:isOn() then
  if protocolGame then
      protocolGame:sendExtendedOpcode(15)
    end
  else
    storevocationWindow:setVisible(true)
    storevocationButton:setOn(true)
  end
end

function yamcha()
local protocolGame = g_game.getProtocolGame()
  if storevocationButton:isOn() then
  if protocolGame then
      protocolGame:sendExtendedOpcode(21)
    end
  else
    storevocationWindow:setVisible(true)
    storevocationButton:setOn(true)
  end
end

function drgero()
local protocolGame = g_game.getProtocolGame()
  if storevocationButton:isOn() then
  if protocolGame then
      protocolGame:sendExtendedOpcode(22)
    end
  else
    storevocationWindow:setVisible(true)
    storevocationButton:setOn(true)
  end
end

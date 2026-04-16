local bossBar = nil
local creatureWidget = nil
local nameLabel = nil
local healthBar = nil
local refreshEvent = nil

local trackedBosses = {
  ['big janemba'] = true,
  ['quest demonic'] = true,
  ['furious janemba'] = true,
  ['boss skeleton janemba'] = true,
  ['boss vegetto'] = true,
  ['black dragon'] = true,
  ['major metallitron'] = true,
  ['patrol frost'] = true,
  ['chrono avatar'] = true,
  ['perfect cell'] = true,
  ['supreme broly'] = true,
  ['boss goku jr'] = true,
  ['royal vegeta avatar'] = true,
  ['ancient piccolo'] = true,
  ['android apex'] = true,
  ['red max shenron'] = true
}

local specialTrackedBosses = {
  ['cell'] = {
    displayName = 'Cell Perfeito',
    areaFrom = { x = 6410, y = 5600, z = 7 },
    areaTo = { x = 6426, y = 5612, z = 7 }
  }
}

local function shortenText(text, limit)
  local value = text or ''
  if value:len() <= limit then
    return value
  end

  return value:sub(1, limit - 1) .. '.'
end

local function stopRefresh()
  if refreshEvent then
    removeEvent(refreshEvent)
    refreshEvent = nil
  end
end

local function isPositionInArea(position, fromPos, toPos)
  return position and position.x >= fromPos.x and position.x <= toPos.x and position.y >= fromPos.y and position.y <= toPos.y and position.z == fromPos.z
end

local function getTrackedBossConfig(target)
  if not target then
    return nil
  end

  local name = target:getName()
  if not name then
    return nil
  end

  local normalizedName = name:lower()
  if trackedBosses[normalizedName] then
    return {
      displayName = name
    }
  end

  local specialConfig = specialTrackedBosses[normalizedName]
  if not specialConfig then
    return nil
  end

  local player = g_game.getLocalPlayer()
  local playerPos = player and player:getPosition()
  local targetPos = target:getPosition()
  if not isPositionInArea(playerPos, specialConfig.areaFrom, specialConfig.areaTo) or not isPositionInArea(targetPos, specialConfig.areaFrom, specialConfig.areaTo) then
    return nil
  end

  return specialConfig
end

local function getTrackedTarget()
  if not g_game.isOnline() then
    return nil
  end

  local target = g_game.getAttackingCreature()
  if not target or not target:isMonster() then
    return nil
  end

  local trackedConfig = getTrackedBossConfig(target)
  if not trackedConfig then
    return nil
  end

  return target, trackedConfig
end

local function getHealthColor(healthPercent)
  if healthPercent >= 70 then
    return '#5fd08c'
  elseif healthPercent >= 35 then
    return '#ffb347'
  elseif healthPercent >= 15 then
    return '#ff7a45'
  end

  return '#ff5454'
end

local function hideBar()
  stopRefresh()

  if bossBar then
    bossBar:hide()
  end
end

local function refreshBar()
  local target, trackedConfig = getTrackedTarget()
  if not target then
    hideBar()
    return
  end

  local healthPercent = math.max(0, math.min(100, tonumber(target:getHealthPercent()) or 0))
  local fullName = trackedConfig.displayName or target:getName()

  creatureWidget:setOutfit(target:getOutfit())
  creatureWidget:setOldScaling(true)
  nameLabel:setText(shortenText(fullName, 34))
  nameLabel:setTooltip(fullName)
  healthBar:setText(string.format('%d%%', healthPercent))
  healthBar:setTooltip(string.format('%s: %d%% de vida restante.', fullName, healthPercent))
  healthBar:setPercent(healthPercent)
  healthBar:setBackgroundColor(getHealthColor(healthPercent))

  bossBar:show()
  refreshEvent = scheduleEvent(refreshBar, 120)
end

local function ensureBar()
  if bossBar then
    return true
  end

  local rootPanel = modules.game_interface.getRootPanel()
  if not rootPanel then
    return false
  end

  bossBar = g_ui.loadUI('monsterbar', rootPanel)
  creatureWidget = bossBar:getChildById('creature')
  nameLabel = bossBar:getChildById('name')
  healthBar = bossBar:getChildById('health')
  bossBar:raise()
  bossBar:hide()
  return true
end

local function onTargetChange()
  stopRefresh()

  if not bossBar and not ensureBar() then
    return
  end

  if not getTrackedTarget() then
    bossBar:hide()
    return
  end

  refreshBar()
end

local function onGameStart()
  if ensureBar() then
    onTargetChange()
  end
end

local function onGameEnd()
  hideBar()
end

function init()
  connect(g_game, {
    onGameStart = onGameStart,
    onGameEnd = onGameEnd,
    onAttackingCreatureChange = onTargetChange
  })

  if g_game.isOnline() then
    onGameStart()
  end
end

function terminate()
  disconnect(g_game, {
    onGameStart = onGameStart,
    onGameEnd = onGameEnd,
    onAttackingCreatureChange = onTargetChange
  })

  hideBar()

  if bossBar then
    bossBar:destroy()
    bossBar = nil
    creatureWidget = nil
    nameLabel = nil
    healthBar = nil
  end
end
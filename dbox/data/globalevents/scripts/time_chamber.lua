TimeChamberQuest = TimeChamberQuest or {}

TimeChamberQuest.config = {
  name = 'Time Chamber Quest',
  earthTownId = 2,
  groundId = 413,
  wallId = 3712,
  portalItemId = 1387,
  map = {
    fromPos = Position(6980, 5588, 7),
    toPos = Position(7132, 5624, 7),
    spawnPos = Position(6984, 5606, 7),
    returnHubPos = Position(6983, 5606, 7),
    mirrorCheckpointPos = Position(7030, 5606, 7),
    sentinelCheckpointPos = Position(7074, 5606, 7),
    bossCheckpointPos = Position(7098, 5606, 7),
    rewardCheckpointPos = Position(7120, 5606, 7),
    entryGatePos = Position(7024, 5606, 7),
    mirrorGatePos = Position(7068, 5606, 7),
    rewardGatePos = Position(7118, 5606, 7),
    bossLeverPos = Position(7100, 5610, 7),
    bossPos = Position(7106, 5606, 7),
    bossRoomCenterPos = Position(7106, 5606, 7),
    rewardChestPos = Position(7121, 5606, 7),
    rewardReturnPos = Position(7127, 5606, 7),
  },
  monsterSpawns = {
    { name = 'Temporal Echo', position = Position(6988, 5600, 7), direction = DIRECTION_EAST },
    { name = 'Temporal Echo Agile', position = Position(6992, 5611, 7), direction = DIRECTION_WEST },
    { name = 'Temporal Echo', position = Position(6998, 5603, 7), direction = DIRECTION_EAST },
    { name = 'Temporal Echo Agile', position = Position(7004, 5609, 7), direction = DIRECTION_WEST },
    { name = 'Temporal Echo', position = Position(7010, 5601, 7), direction = DIRECTION_EAST },
    { name = 'Temporal Echo Agile', position = Position(7016, 5610, 7), direction = DIRECTION_WEST },
    { name = 'Mirror Adept', position = Position(7032, 5600, 7), direction = DIRECTION_EAST },
    { name = 'Mirror Adept', position = Position(7038, 5611, 7), direction = DIRECTION_WEST },
    { name = 'Mirror Adept', position = Position(7044, 5602, 7), direction = DIRECTION_EAST },
    { name = 'Mirror Adept', position = Position(7050, 5609, 7), direction = DIRECTION_WEST },
    { name = 'Mirror Adept', position = Position(7056, 5604, 7), direction = DIRECTION_EAST },
    { name = 'Mirror Adept', position = Position(7062, 5608, 7), direction = DIRECTION_WEST },
    { name = 'Mastery Sentinel', position = Position(7076, 5601, 7), direction = DIRECTION_EAST },
    { name = 'Mastery Sentinel', position = Position(7082, 5610, 7), direction = DIRECTION_WEST },
    { name = 'Mastery Sentinel', position = Position(7088, 5602, 7), direction = DIRECTION_EAST },
    { name = 'Mastery Sentinel', position = Position(7094, 5609, 7), direction = DIRECTION_WEST },
  },
}

local config = TimeChamberQuest.config

local function ensureTile(position)
  local tile = Tile(position)
  if tile then
    return tile
  end

  return Game.createTile(position, true)
end

local function ensureGround(position, groundId)
  local tile = ensureTile(position)
  if not tile:getGround() then
    tile:addItem(groundId, 1)
  end
  return tile
end

local function ensureItem(position, itemId, subType)
  local tile = ensureGround(position, config.groundId)
  local item = tile:getItemById(itemId)
  if item then
    return item
  end

  return tile:addItem(itemId, subType or 1)
end

local function ensureTeleport(position, destination)
  local teleportItem = ensureItem(position, config.portalItemId, 1)
  if teleportItem and teleportItem:isTeleport() then
    teleportItem:setDestination(destination)
  end
  return teleportItem
end

local function removeItemById(position, itemId)
  local tile = Tile(position)
  if not tile then
    return
  end

  local item = tile:getItemById(itemId)
  if item then
    item:remove()
  end
end

local function fillRectangle(fromPos, toPos)
  for x = fromPos.x, toPos.x do
    for y = fromPos.y, toPos.y do
      ensureGround(Position(x, y, fromPos.z), config.groundId)
    end
  end
end

local function perimeterKey(position)
  return string.format('%d:%d:%d', position.x, position.y, position.z)
end

local function buildPerimeter(fromPos, toPos, openings)
  openings = openings or {}
  for x = fromPos.x, toPos.x do
    for y = fromPos.y, toPos.y do
      if x == fromPos.x or x == toPos.x or y == fromPos.y or y == toPos.y then
        local position = Position(x, y, fromPos.z)
        if not openings[perimeterKey(position)] then
          ensureItem(position, config.wallId, 1)
        end
      end
    end
  end
end

local function addVerticalWallLine(x, fromY, toY, z, openings)
  openings = openings or {}
  for y = fromY, toY do
    if not openings[y] then
      ensureItem(Position(x, y, z), config.wallId, 1)
    end
  end
end

local function addHorizontalWallLine(fromX, toX, y, z, openings)
  openings = openings or {}
  for x = fromX, toX do
    if not openings[x] then
      ensureItem(Position(x, y, z), config.wallId, 1)
    end
  end
end

local function addColumn(position, itemId)
  ensureItem(position, itemId or config.wallId, 1)
end

local function getReturnDestination()
  if KaiohAnnex and KaiohAnnex.config and KaiohAnnex.config.hub and KaiohAnnex.config.hub.entryPos then
    return KaiohAnnex.config.hub.entryPos
  end

  local town = Town(config.earthTownId)
  if town then
    return town:getTemplePosition()
  end

  return config.map.spawnPos
end

local function buildMainMap()
  local openings = {
    [perimeterKey(config.map.returnHubPos)] = true,
    [perimeterKey(config.map.rewardReturnPos)] = true,
  }

  fillRectangle(config.map.fromPos, config.map.toPos)
  buildPerimeter(config.map.fromPos, config.map.toPos, openings)

  addVerticalWallLine(config.map.entryGatePos.x, config.map.fromPos.y + 1, config.map.toPos.y - 1, config.map.fromPos.z)
  addVerticalWallLine(config.map.mirrorGatePos.x, config.map.fromPos.y + 1, config.map.toPos.y - 1, config.map.fromPos.z)
  addVerticalWallLine(config.map.rewardGatePos.x, config.map.fromPos.y + 1, config.map.toPos.y - 1, config.map.fromPos.z)

  addHorizontalWallLine(6988, 7018, 5598, config.map.fromPos.z, {
    [6998] = true,
    [7010] = true,
  })
  addHorizontalWallLine(6988, 7018, 5614, config.map.fromPos.z, {
    [6992] = true,
    [7014] = true,
  })
  addHorizontalWallLine(7030, 7062, 5599, config.map.fromPos.z, {
    [7040] = true,
    [7054] = true,
  })
  addHorizontalWallLine(7030, 7062, 5613, config.map.fromPos.z, {
    [7036] = true,
    [7058] = true,
  })
  addHorizontalWallLine(7074, 7094, 5599, config.map.fromPos.z, {
    [7082] = true,
    [7090] = true,
  })
  addHorizontalWallLine(7074, 7094, 5613, config.map.fromPos.z, {
    [7078] = true,
    [7092] = true,
  })

  addColumn(Position(6988, 5594, 7), 10700)
  addColumn(Position(6988, 5618, 7), 10700)
  addColumn(Position(7018, 5594, 7), 10700)
  addColumn(Position(7018, 5618, 7), 10700)
  addColumn(Position(7030, 5595, 7), 10700)
  addColumn(Position(7030, 5617, 7), 10700)
  addColumn(Position(7062, 5595, 7), 10700)
  addColumn(Position(7062, 5617, 7), 10700)
  addColumn(Position(7074, 5595, 7), 10700)
  addColumn(Position(7074, 5617, 7), 10700)
  addColumn(Position(7094, 5595, 7), 10700)
  addColumn(Position(7094, 5617, 7), 10700)
  addColumn(Position(7120, 5598, 7), 10700)
  addColumn(Position(7120, 5614, 7), 10700)

  removeItemById(config.map.entryGatePos, config.wallId)
  removeItemById(config.map.mirrorGatePos, config.wallId)
  removeItemById(config.map.rewardGatePos, config.wallId)

  local entryGate = ensureItem(config.map.entryGatePos, 1224, 1)
  if entryGate then
    entryGate:setActionId(60121)
  end

  local mirrorGate = ensureItem(config.map.mirrorGatePos, 1224, 1)
  if mirrorGate then
    mirrorGate:setActionId(60122)
  end

  local rewardGate = ensureItem(config.map.rewardGatePos, 1224, 1)
  if rewardGate then
    rewardGate:setActionId(60123)
  end

  local bossLever = ensureItem(config.map.bossLeverPos, 1945, 1)
  if bossLever then
    bossLever:setActionId(60124)
  end

  local rewardChest = ensureItem(config.map.rewardChestPos, 1740, 1)
  if rewardChest then
    rewardChest:setActionId(60125)
  end

  local returnDestination = getReturnDestination()
  ensureTeleport(config.map.returnHubPos, returnDestination)
  ensureTeleport(config.map.rewardReturnPos, returnDestination)
end

function onStartup()
  buildMainMap()
  print(string.format('[%s] Sala do Tempo carregada com arenas curtas, boss por alavanca e reward por bau.', config.name))
  return true
end
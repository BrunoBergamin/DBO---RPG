CellGamesQuest = CellGamesQuest or {}

CellGamesQuest.config = {
  name = 'Cell Games Quest',
  earthTownId = 2,
  groundId = 413,
  wallId = 3712,
  portalItemId = 1387,
  map = {
    fromPos = Position(7140, 5590, 7),
    toPos = Position(7320, 5626, 7),
    spawnPos = Position(7144, 5608, 7),
    returnHubPos = Position(7143, 5608, 7),
    juniorCheckpointPos = Position(7192, 5608, 7),
    eliteCheckpointPos = Position(7240, 5608, 7),
    stagingCheckpointPos = Position(7280, 5608, 7),
    rewardCheckpointPos = Position(7312, 5608, 7),
    warmupGatePos = Position(7184, 5608, 7),
    juniorGatePos = Position(7232, 5608, 7),
    stagingGatePos = Position(7272, 5608, 7),
    rewardGatePos = Position(7308, 5608, 7),
    bossLeverPos = Position(7284, 5612, 7),
    bossPos = Position(7299, 5608, 7),
    bossRoomCenterPos = Position(7299, 5608, 7),
    rewardChestPos = Position(7313, 5608, 7),
    rewardReturnPos = Position(7317, 5608, 7),
    raidEntryPositions = {
      Position(7280, 5606, 7),
      Position(7280, 5608, 7),
      Position(7280, 5610, 7),
      Position(7282, 5607, 7),
      Position(7282, 5609, 7),
    },
    bossTeleportPositions = {
      Position(7293, 5605, 7),
      Position(7293, 5608, 7),
      Position(7293, 5611, 7),
      Position(7295, 5606, 7),
      Position(7295, 5610, 7),
    },
  },
  monsterSpawns = {
    { name = 'Cell Games Challenger', position = Position(7148, 5600, 7), direction = DIRECTION_EAST },
    { name = 'Cell Games Challenger', position = Position(7152, 5613, 7), direction = DIRECTION_WEST },
    { name = 'Cell Games Challenger', position = Position(7158, 5603, 7), direction = DIRECTION_EAST },
    { name = 'Cell Games Challenger', position = Position(7164, 5610, 7), direction = DIRECTION_WEST },
    { name = 'Cell Games Challenger', position = Position(7169, 5601, 7), direction = DIRECTION_EAST },
    { name = 'Cell Games Challenger', position = Position(7174, 5609, 7), direction = DIRECTION_WEST },
    { name = 'Cell Games Challenger', position = Position(7178, 5605, 7), direction = DIRECTION_WEST },
    { name = 'Cell Junior', position = Position(7194, 5600, 7), direction = DIRECTION_EAST },
    { name = 'Cell Junior', position = Position(7198, 5613, 7), direction = DIRECTION_WEST },
    { name = 'Cell Junior', position = Position(7204, 5603, 7), direction = DIRECTION_EAST },
    { name = 'Cell Junior', position = Position(7208, 5610, 7), direction = DIRECTION_WEST },
    { name = 'Cell Junior', position = Position(7214, 5601, 7), direction = DIRECTION_EAST },
    { name = 'Cell Junior', position = Position(7218, 5612, 7), direction = DIRECTION_WEST },
    { name = 'Cell Junior', position = Position(7222, 5604, 7), direction = DIRECTION_EAST },
    { name = 'Cell Junior', position = Position(7226, 5609, 7), direction = DIRECTION_WEST },
    { name = 'Cell Junior Elite', position = Position(7242, 5600, 7), direction = DIRECTION_EAST },
    { name = 'Cell Junior Elite', position = Position(7248, 5613, 7), direction = DIRECTION_WEST },
    { name = 'Cell Junior Elite', position = Position(7254, 5603, 7), direction = DIRECTION_EAST },
    { name = 'Cell Junior Elite', position = Position(7260, 5610, 7), direction = DIRECTION_WEST },
    { name = 'Cell Junior Elite', position = Position(7266, 5606, 7), direction = DIRECTION_WEST },
  },
}

local config = CellGamesQuest.config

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

  addVerticalWallLine(config.map.warmupGatePos.x, config.map.fromPos.y + 1, config.map.toPos.y - 1, config.map.fromPos.z)
  addVerticalWallLine(config.map.juniorGatePos.x, config.map.fromPos.y + 1, config.map.toPos.y - 1, config.map.fromPos.z)
  addVerticalWallLine(config.map.stagingGatePos.x, config.map.fromPos.y + 1, config.map.toPos.y - 1, config.map.fromPos.z)
  addVerticalWallLine(7290, config.map.fromPos.y + 1, config.map.toPos.y - 1, config.map.fromPos.z)
  addVerticalWallLine(config.map.rewardGatePos.x, config.map.fromPos.y + 1, config.map.toPos.y - 1, config.map.fromPos.z)

  addHorizontalWallLine(7148, 7178, 5598, config.map.fromPos.z, {
    [7156] = true,
    [7168] = true,
  })
  addHorizontalWallLine(7148, 7178, 5616, config.map.fromPos.z, {
    [7152] = true,
    [7172] = true,
  })
  addHorizontalWallLine(7192, 7226, 5598, config.map.fromPos.z, {
    [7202] = true,
    [7216] = true,
  })
  addHorizontalWallLine(7192, 7226, 5616, config.map.fromPos.z, {
    [7198] = true,
    [7220] = true,
  })
  addHorizontalWallLine(7240, 7268, 5598, config.map.fromPos.z, {
    [7250] = true,
    [7260] = true,
  })
  addHorizontalWallLine(7240, 7268, 5616, config.map.fromPos.z, {
    [7246] = true,
    [7264] = true,
  })
  addHorizontalWallLine(7292, 7306, 5598, config.map.fromPos.z, {
    [7298] = true,
    [7302] = true,
  })
  addHorizontalWallLine(7292, 7306, 5616, config.map.fromPos.z, {
    [7296] = true,
    [7304] = true,
  })

  addColumn(Position(7148, 5594, 7), 10700)
  addColumn(Position(7148, 5620, 7), 10700)
  addColumn(Position(7178, 5594, 7), 10700)
  addColumn(Position(7178, 5620, 7), 10700)
  addColumn(Position(7192, 5594, 7), 10700)
  addColumn(Position(7192, 5620, 7), 10700)
  addColumn(Position(7226, 5594, 7), 10700)
  addColumn(Position(7226, 5620, 7), 10700)
  addColumn(Position(7240, 5594, 7), 10700)
  addColumn(Position(7240, 5620, 7), 10700)
  addColumn(Position(7268, 5594, 7), 10700)
  addColumn(Position(7268, 5620, 7), 10700)
  addColumn(Position(7292, 5594, 7), 10700)
  addColumn(Position(7292, 5620, 7), 10700)
  addColumn(Position(7306, 5594, 7), 10700)
  addColumn(Position(7306, 5620, 7), 10700)
  addColumn(Position(7310, 5598, 7), 10700)
  addColumn(Position(7310, 5616, 7), 10700)

  removeItemById(config.map.warmupGatePos, config.wallId)
  removeItemById(config.map.juniorGatePos, config.wallId)
  removeItemById(config.map.stagingGatePos, config.wallId)
  removeItemById(config.map.rewardGatePos, config.wallId)

  local warmupGate = ensureItem(config.map.warmupGatePos, 1224, 1)
  if warmupGate then
    warmupGate:setActionId(60131)
  end

  local juniorGate = ensureItem(config.map.juniorGatePos, 1224, 1)
  if juniorGate then
    juniorGate:setActionId(60132)
  end

  local stagingGate = ensureItem(config.map.stagingGatePos, 1224, 1)
  if stagingGate then
    stagingGate:setActionId(60133)
  end

  local rewardGate = ensureItem(config.map.rewardGatePos, 1224, 1)
  if rewardGate then
    rewardGate:setActionId(60134)
  end

  local bossLever = ensureItem(config.map.bossLeverPos, 1945, 1)
  if bossLever then
    bossLever:setActionId(60135)
  end

  local rewardChest = ensureItem(config.map.rewardChestPos, 1740, 1)
  if rewardChest then
    rewardChest:setActionId(60136)
  end

  local returnDestination = getReturnDestination()
  ensureTeleport(config.map.returnHubPos, returnDestination)
  ensureTeleport(config.map.rewardReturnPos, returnDestination)
end

function onStartup()
  buildMainMap()
  print(string.format('[%s] Cell Games carregado com raid fixa, arena final travada por grupo e reward por bau.', config.name))
  return true
end
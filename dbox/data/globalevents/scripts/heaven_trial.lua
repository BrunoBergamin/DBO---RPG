HeavenTrial = HeavenTrial or {}

HeavenTrial.config = {
  name = 'Heaven Celestial Arena',
  earthTownId = 2,
  groundId = 413,
  wallId = 3712,
  portalItemId = 1387,
  map = {
    fromPos = Position(6130, 5592, 7),
    toPos = Position(6278, 5620, 7),
    spawnPos = Position(6134, 5606, 7),
    returnHubPos = Position(6133, 5606, 7),
    upperArenaCheckpointPos = Position(6176, 5606, 7),
    sacredHallCheckpointPos = Position(6216, 5606, 7),
    bossCheckpointPos = Position(6248, 5606, 7),
    rewardCheckpointPos = Position(6270, 5606, 7),
    openingGatePos = Position(6170, 5606, 7),
    upperGatePos = Position(6210, 5606, 7),
    rewardGatePos = Position(6266, 5606, 7),
    bossLeverPos = Position(6250, 5610, 7),
    bossPos = Position(6258, 5606, 7),
    bossRoomCenterPos = Position(6258, 5606, 7),
    rewardChestPos = Position(6271, 5606, 7),
    rewardReturnPos = Position(6275, 5606, 7),
  },
  monsterSpawns = {
    { name = 'Goku Kaioken', position = Position(6140, 5600, 7), direction = DIRECTION_EAST },
    { name = 'Vegeta', position = Position(6144, 5609, 7), direction = DIRECTION_WEST },
    { name = 'Goku Kaioken', position = Position(6148, 5602, 7), direction = DIRECTION_EAST },
    { name = 'Vegeta', position = Position(6152, 5610, 7), direction = DIRECTION_WEST },
    { name = 'Goku Kaioken', position = Position(6156, 5604, 7), direction = DIRECTION_EAST },
    { name = 'Vegeta', position = Position(6160, 5608, 7), direction = DIRECTION_WEST },
    { name = 'Goku Kaioken', position = Position(6164, 5606, 7), direction = DIRECTION_WEST },
    { name = 'Gohan', position = Position(6180, 5601, 7), direction = DIRECTION_EAST },
    { name = 'Goku Ssj1', position = Position(6186, 5610, 7), direction = DIRECTION_WEST },
    { name = 'Gohan', position = Position(6192, 5602, 7), direction = DIRECTION_EAST },
    { name = 'Goku Ssj1', position = Position(6198, 5609, 7), direction = DIRECTION_WEST },
    { name = 'Gohan', position = Position(6204, 5605, 7), direction = DIRECTION_WEST },
    { name = 'Paikuhan', position = Position(6220, 5600, 7), direction = DIRECTION_EAST },
    { name = 'Paikuhan', position = Position(6226, 5610, 7), direction = DIRECTION_WEST },
    { name = 'Paikuhan', position = Position(6232, 5602, 7), direction = DIRECTION_EAST },
    { name = 'Paikuhan', position = Position(6238, 5608, 7), direction = DIRECTION_WEST },
  },
}

local config = HeavenTrial.config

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

  addVerticalWallLine(config.map.openingGatePos.x, config.map.fromPos.y + 1, config.map.toPos.y - 1, config.map.fromPos.z)
  addVerticalWallLine(config.map.upperGatePos.x, config.map.fromPos.y + 1, config.map.toPos.y - 1, config.map.fromPos.z)
  addVerticalWallLine(config.map.rewardGatePos.x, config.map.fromPos.y + 1, config.map.toPos.y - 1, config.map.fromPos.z)
  addHorizontalWallLine(6140, 6164, 5598, config.map.fromPos.z, {
    [6148] = true,
    [6158] = true,
  })
  addHorizontalWallLine(6140, 6164, 5614, config.map.fromPos.z, {
    [6144] = true,
    [6160] = true,
  })
  addHorizontalWallLine(6180, 6204, 5599, config.map.fromPos.z, {
    [6190] = true,
    [6200] = true,
  })
  addHorizontalWallLine(6180, 6204, 5613, config.map.fromPos.z, {
    [6186] = true,
    [6196] = true,
  })
  addHorizontalWallLine(6220, 6240, 5599, config.map.fromPos.z, {
    [6228] = true,
    [6236] = true,
  })
  addHorizontalWallLine(6220, 6240, 5613, config.map.fromPos.z, {
    [6224] = true,
    [6232] = true,
  })

  addColumn(Position(6140, 5594, 7), 10700)
  addColumn(Position(6140, 5618, 7), 10700)
  addColumn(Position(6164, 5594, 7), 10700)
  addColumn(Position(6164, 5618, 7), 10700)
  addColumn(Position(6180, 5595, 7), 10700)
  addColumn(Position(6180, 5617, 7), 10700)
  addColumn(Position(6204, 5595, 7), 10700)
  addColumn(Position(6204, 5617, 7), 10700)
  addColumn(Position(6220, 5595, 7), 10700)
  addColumn(Position(6220, 5617, 7), 10700)
  addColumn(Position(6240, 5595, 7), 10700)
  addColumn(Position(6240, 5617, 7), 10700)
  addColumn(Position(6270, 5598, 7), 10700)
  addColumn(Position(6270, 5614, 7), 10700)

  removeItemById(config.map.openingGatePos, config.wallId)
  removeItemById(config.map.upperGatePos, config.wallId)
  removeItemById(config.map.rewardGatePos, config.wallId)

  local openingGate = ensureItem(config.map.openingGatePos, 1224, 1)
  if openingGate then
    openingGate:setActionId(60071)
  end

  local upperGate = ensureItem(config.map.upperGatePos, 1224, 1)
  if upperGate then
    upperGate:setActionId(60072)
  end

  local rewardGate = ensureItem(config.map.rewardGatePos, 1224, 1)
  if rewardGate then
    rewardGate:setActionId(60073)
  end

  local bossLever = ensureItem(config.map.bossLeverPos, 1945, 1)
  if bossLever then
    bossLever:setActionId(60074)
  end

  local rewardChest = ensureItem(config.map.rewardChestPos, 1740, 1)
  if rewardChest then
    rewardChest:setActionId(60075)
  end

  local returnDestination = getReturnDestination()
  ensureTeleport(config.map.returnHubPos, returnDestination)
  ensureTeleport(config.map.rewardReturnPos, returnDestination)
end

function onStartup()
  buildMainMap()
  print(string.format('[%s] Arena celestial carregada com tres setores de combate, boss por alavanca e reward por bau.', config.name))
  return true
end
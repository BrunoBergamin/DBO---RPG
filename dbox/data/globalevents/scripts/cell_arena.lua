CellArenaQuest = CellArenaQuest or {}

CellArenaQuest.config = {
  name = 'Cell Arena Quest',
  earthTownId = 2,
  groundId = 413,
  wallId = 3712,
  portalItemId = 1387,
  map = {
    fromPos = Position(6290, 5592, 7),
    toPos = Position(6438, 5620, 7),
    spawnPos = Position(6294, 5606, 7),
    returnHubPos = Position(6293, 5606, 7),
    championCheckpointPos = Position(6334, 5606, 7),
    regenerationCheckpointPos = Position(6378, 5606, 7),
    bossCheckpointPos = Position(6412, 5606, 7),
    rewardCheckpointPos = Position(6430, 5606, 7),
    outerGatePos = Position(6328, 5606, 7),
    championGatePos = Position(6372, 5606, 7),
    rewardGatePos = Position(6426, 5606, 7),
    bossLeverPos = Position(6414, 5610, 7),
    bossPos = Position(6418, 5606, 7),
    bossRoomCenterPos = Position(6418, 5606, 7),
    rewardChestPos = Position(6431, 5606, 7),
    rewardReturnPos = Position(6435, 5606, 7),
  },
  monsterSpawns = {
    { name = 'Cell', position = Position(6298, 5600, 7), direction = DIRECTION_EAST },
    { name = 'Cell', position = Position(6301, 5610, 7), direction = DIRECTION_WEST },
    { name = 'Cell', position = Position(6305, 5602, 7), direction = DIRECTION_EAST },
    { name = 'Cell', position = Position(6308, 5608, 7), direction = DIRECTION_WEST },
    { name = 'Cell', position = Position(6312, 5604, 7), direction = DIRECTION_EAST },
    { name = 'Cell', position = Position(6315, 5610, 7), direction = DIRECTION_WEST },
    { name = 'Cell', position = Position(6318, 5601, 7), direction = DIRECTION_EAST },
    { name = 'Cell', position = Position(6322, 5607, 7), direction = DIRECTION_WEST },
    { name = 'Goku Kaioken', position = Position(6336, 5600, 7), direction = DIRECTION_EAST },
    { name = 'Vegeta', position = Position(6342, 5610, 7), direction = DIRECTION_WEST },
    { name = 'Gohan', position = Position(6348, 5602, 7), direction = DIRECTION_EAST },
    { name = 'Goku Ssj1', position = Position(6354, 5609, 7), direction = DIRECTION_WEST },
    { name = 'Vegeta', position = Position(6360, 5604, 7), direction = DIRECTION_EAST },
    { name = 'Gohan', position = Position(6366, 5608, 7), direction = DIRECTION_WEST },
    { name = 'Cell', position = Position(6380, 5601, 7), direction = DIRECTION_EAST },
    { name = 'Cell', position = Position(6386, 5610, 7), direction = DIRECTION_WEST },
    { name = 'Cell', position = Position(6392, 5602, 7), direction = DIRECTION_EAST },
    { name = 'Cell', position = Position(6398, 5609, 7), direction = DIRECTION_WEST },
    { name = 'Cell', position = Position(6404, 5605, 7), direction = DIRECTION_WEST },
  },
}

local config = CellArenaQuest.config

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

  addVerticalWallLine(config.map.outerGatePos.x, config.map.fromPos.y + 1, config.map.toPos.y - 1, config.map.fromPos.z)
  addVerticalWallLine(config.map.championGatePos.x, config.map.fromPos.y + 1, config.map.toPos.y - 1, config.map.fromPos.z)
  addVerticalWallLine(config.map.rewardGatePos.x, config.map.fromPos.y + 1, config.map.toPos.y - 1, config.map.fromPos.z)
  addHorizontalWallLine(6298, 6322, 5598, config.map.fromPos.z, {
    [6304] = true,
    [6316] = true,
  })
  addHorizontalWallLine(6298, 6322, 5614, config.map.fromPos.z, {
    [6301] = true,
    [6318] = true,
  })
  addHorizontalWallLine(6336, 6366, 5599, config.map.fromPos.z, {
    [6346] = true,
    [6358] = true,
  })
  addHorizontalWallLine(6336, 6366, 5613, config.map.fromPos.z, {
    [6342] = true,
    [6362] = true,
  })
  addHorizontalWallLine(6380, 6404, 5599, config.map.fromPos.z, {
    [6390] = true,
    [6400] = true,
  })
  addHorizontalWallLine(6380, 6404, 5613, config.map.fromPos.z, {
    [6386] = true,
    [6398] = true,
  })

  addColumn(Position(6298, 5594, 7), 10700)
  addColumn(Position(6298, 5618, 7), 10700)
  addColumn(Position(6322, 5594, 7), 10700)
  addColumn(Position(6322, 5618, 7), 10700)
  addColumn(Position(6336, 5595, 7), 10700)
  addColumn(Position(6336, 5617, 7), 10700)
  addColumn(Position(6366, 5595, 7), 10700)
  addColumn(Position(6366, 5617, 7), 10700)
  addColumn(Position(6380, 5595, 7), 10700)
  addColumn(Position(6380, 5617, 7), 10700)
  addColumn(Position(6404, 5595, 7), 10700)
  addColumn(Position(6404, 5617, 7), 10700)
  addColumn(Position(6430, 5598, 7), 10700)
  addColumn(Position(6430, 5614, 7), 10700)

  removeItemById(config.map.outerGatePos, config.wallId)
  removeItemById(config.map.championGatePos, config.wallId)
  removeItemById(config.map.rewardGatePos, config.wallId)

  local outerGate = ensureItem(config.map.outerGatePos, 1224, 1)
  if outerGate then
    outerGate:setActionId(60081)
  end

  local championGate = ensureItem(config.map.championGatePos, 1224, 1)
  if championGate then
    championGate:setActionId(60082)
  end

  local rewardGate = ensureItem(config.map.rewardGatePos, 1224, 1)
  if rewardGate then
    rewardGate:setActionId(60083)
  end

  local bossLever = ensureItem(config.map.bossLeverPos, 1945, 1)
  if bossLever then
    bossLever:setActionId(60084)
  end

  local rewardChest = ensureItem(config.map.rewardChestPos, 1740, 1)
  if rewardChest then
    rewardChest:setActionId(60085)
  end

  local returnDestination = getReturnDestination()
  ensureTeleport(config.map.returnHubPos, returnDestination)
  ensureTeleport(config.map.rewardReturnPos, returnDestination)
end

function onStartup()
  buildMainMap()
  print(string.format('[%s] Campo de Cell carregado com estagios escalaveis, boss por alavanca e reward por bau.', config.name))
  return true
end
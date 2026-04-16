YamaTrial = YamaTrial or {}

YamaTrial.config = {
  name = 'Yama Tribunal',
  earthTownId = 2,
  groundId = 413,
  wallId = 3712,
  portalItemId = 1387,
  map = {
    fromPos = Position(5980, 5590, 7),
    toPos = Position(6118, 5622, 7),
    spawnPos = Position(5984, 5606, 7),
    returnHubPos = Position(5983, 5606, 7),
    prisonCheckpointPos = Position(6020, 5606, 7),
    ossuaryCheckpointPos = Position(6060, 5606, 7),
    bossCheckpointPos = Position(6086, 5606, 7),
    rewardCheckpointPos = Position(6108, 5606, 7),
    fireGatePos = Position(6014, 5606, 7),
    prisonGatePos = Position(6054, 5606, 7),
    rewardGatePos = Position(6104, 5606, 7),
    bossLeverPos = Position(6088, 5610, 7),
    bossPos = Position(6096, 5606, 7),
    bossRoomCenterPos = Position(6096, 5606, 7),
    rewardChestPos = Position(6109, 5606, 7),
    rewardReturnPos = Position(6114, 5606, 7),
  },
  monsterSpawns = {
    { name = 'Hell Fight', position = Position(5991, 5600, 7), direction = DIRECTION_EAST },
    { name = 'Hell Fight', position = Position(5994, 5609, 7), direction = DIRECTION_EAST },
    { name = 'Hell Fight', position = Position(5998, 5602, 7), direction = DIRECTION_EAST },
    { name = 'Hell Fight', position = Position(6001, 5610, 7), direction = DIRECTION_WEST },
    { name = 'Hell Fight', position = Position(6004, 5601, 7), direction = DIRECTION_EAST },
    { name = 'Hell Fight', position = Position(6007, 5608, 7), direction = DIRECTION_WEST },
    { name = 'Hell Fight', position = Position(6010, 5604, 7), direction = DIRECTION_WEST },
    { name = 'Quest Hell Janemba', position = Position(6021, 5601, 7), direction = DIRECTION_EAST },
    { name = 'Quest Hell Janemba', position = Position(6028, 5610, 7), direction = DIRECTION_WEST },
    { name = 'Quest Hell Janemba', position = Position(6034, 5602, 7), direction = DIRECTION_EAST },
    { name = 'Quest Hell Janemba', position = Position(6041, 5609, 7), direction = DIRECTION_WEST },
    { name = 'Quest Hell Janemba', position = Position(6048, 5604, 7), direction = DIRECTION_WEST },
    { name = 'Big Janemba', position = Position(6063, 5601, 7), direction = DIRECTION_EAST },
    { name = 'Big Janemba', position = Position(6071, 5609, 7), direction = DIRECTION_WEST },
    { name = 'Big Janemba', position = Position(6079, 5604, 7), direction = DIRECTION_WEST },
  },
}

local config = YamaTrial.config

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

  addVerticalWallLine(config.map.fireGatePos.x, config.map.fromPos.y + 1, config.map.toPos.y - 1, config.map.fromPos.z)
  addVerticalWallLine(config.map.prisonGatePos.x, config.map.fromPos.y + 1, config.map.toPos.y - 1, config.map.fromPos.z)
  addVerticalWallLine(config.map.rewardGatePos.x, config.map.fromPos.y + 1, config.map.toPos.y - 1, config.map.fromPos.z)
  addHorizontalWallLine(5990, 6008, 5598, config.map.fromPos.z, {
    [5998] = true,
    [6004] = true,
  })
  addHorizontalWallLine(5990, 6008, 5614, config.map.fromPos.z, {
    [5994] = true,
    [6006] = true,
  })
  addHorizontalWallLine(6020, 6048, 5599, config.map.fromPos.z, {
    [6030] = true,
    [6042] = true,
  })
  addHorizontalWallLine(6020, 6048, 5613, config.map.fromPos.z, {
    [6036] = true,
  })
  addHorizontalWallLine(6060, 6084, 5599, config.map.fromPos.z, {
    [6068] = true,
    [6078] = true,
  })
  addHorizontalWallLine(6060, 6084, 5613, config.map.fromPos.z, {
    [6072] = true,
  })

  addColumn(Position(5990, 5594, 7), 10700)
  addColumn(Position(5990, 5618, 7), 10700)
  addColumn(Position(6010, 5594, 7), 10700)
  addColumn(Position(6010, 5618, 7), 10700)
  addColumn(Position(6020, 5595, 7), 10700)
  addColumn(Position(6020, 5617, 7), 10700)
  addColumn(Position(6048, 5595, 7), 10700)
  addColumn(Position(6048, 5617, 7), 10700)
  addColumn(Position(6060, 5595, 7), 10700)
  addColumn(Position(6060, 5617, 7), 10700)
  addColumn(Position(6084, 5595, 7), 10700)
  addColumn(Position(6084, 5617, 7), 10700)
  addColumn(Position(6108, 5598, 7), 10700)
  addColumn(Position(6108, 5614, 7), 10700)

  removeItemById(config.map.fireGatePos, config.wallId)
  removeItemById(config.map.prisonGatePos, config.wallId)
  removeItemById(config.map.rewardGatePos, config.wallId)

  local fireGate = ensureItem(config.map.fireGatePos, 1224, 1)
  if fireGate then
    fireGate:setActionId(60061)
  end

  local prisonGate = ensureItem(config.map.prisonGatePos, 1224, 1)
  if prisonGate then
    prisonGate:setActionId(60062)
  end

  local rewardGate = ensureItem(config.map.rewardGatePos, 1224, 1)
  if rewardGate then
    rewardGate:setActionId(60063)
  end

  local bossLever = ensureItem(config.map.bossLeverPos, 1945, 1)
  if bossLever then
    bossLever:setActionId(60064)
  end

  local rewardChest = ensureItem(config.map.rewardChestPos, 1740, 1)
  if rewardChest then
    rewardChest:setActionId(60065)
  end

  local returnDestination = getReturnDestination()
  ensureTeleport(config.map.returnHubPos, returnDestination)
  ensureTeleport(config.map.rewardReturnPos, returnDestination)
end

function onStartup()
  buildMainMap()
  print(string.format('[%s] Tribunal infernal carregado com tres setores de combate, boss por alavanca e reward por bau.', config.name))
  return true
end
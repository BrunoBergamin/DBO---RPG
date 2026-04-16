KaiohTraining = KaiohTraining or {}

KaiohTraining.config = {
  name = 'Kaioh Training Grounds',
  earthTownId = 2,
  groundId = 413,
  wallId = 3712,
  portalItemId = 1387,
  map = {
    fromPos = Position(5860, 5594, 7),
    toPos = Position(5964, 5616, 7),
    spawnPos = Position(5864, 5605, 7),
    returnHubPos = Position(5863, 5606, 7),
    gravityCheckpointPos = Position(5900, 5605, 7),
    coreCheckpointPos = Position(5938, 5605, 7),
    bossCheckpointPos = Position(5948, 5605, 7),
    rewardCheckpointPos = Position(5958, 5605, 7),
    orbitGatePos = Position(5894, 5605, 7),
    coreGatePos = Position(5934, 5605, 7),
    rewardGatePos = Position(5954, 5605, 7),
    bossLeverPos = Position(5942, 5608, 7),
    bossPos = Position(5948, 5605, 7),
    bossRoomCenterPos = Position(5948, 5605, 7),
    rewardChestPos = Position(5958, 5605, 7),
    rewardReturnPos = Position(5962, 5605, 7),
    regulatorOnePos = Position(5906, 5598, 7),
    regulatorTwoPos = Position(5918, 5612, 7),
    regulatorThreePos = Position(5928, 5598, 7),
  },
  monsterSpawns = {
    { name = 'Janemba', position = Position(5870, 5600, 7), direction = DIRECTION_EAST },
    { name = 'Janemba', position = Position(5872, 5609, 7), direction = DIRECTION_EAST },
    { name = 'Janemba', position = Position(5876, 5598, 7), direction = DIRECTION_EAST },
    { name = 'Janemba', position = Position(5878, 5606, 7), direction = DIRECTION_EAST },
    { name = 'Janemba', position = Position(5884, 5601, 7), direction = DIRECTION_EAST },
    { name = 'Janemba', position = Position(5888, 5608, 7), direction = DIRECTION_EAST },
    { name = 'Janemba Summon', position = Position(5906, 5600, 7), direction = DIRECTION_EAST },
    { name = 'Janemba Summon', position = Position(5910, 5608, 7), direction = DIRECTION_WEST },
    { name = 'Janemba Summon', position = Position(5916, 5602, 7), direction = DIRECTION_EAST },
    { name = 'Janemba Summon', position = Position(5922, 5609, 7), direction = DIRECTION_WEST },
    { name = 'Janemba Summon', position = Position(5928, 5601, 7), direction = DIRECTION_EAST },
    { name = 'Quest Strong Janemba', position = Position(5940, 5600, 7), direction = DIRECTION_EAST },
    { name = 'Quest Strong Janemba', position = Position(5944, 5608, 7), direction = DIRECTION_WEST },
    { name = 'Quest Dark Janemba', position = Position(5948, 5600, 7), direction = DIRECTION_EAST },
    { name = 'Quest Dark Janemba', position = Position(5950, 5608, 7), direction = DIRECTION_WEST },
  },
}

local config = KaiohTraining.config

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

  addVerticalWallLine(config.map.orbitGatePos.x, config.map.fromPos.y + 1, config.map.toPos.y - 1, config.map.fromPos.z)
  addVerticalWallLine(config.map.coreGatePos.x, config.map.fromPos.y + 1, config.map.toPos.y - 1, config.map.fromPos.z)
  addVerticalWallLine(config.map.rewardGatePos.x, config.map.fromPos.y + 1, config.map.toPos.y - 1, config.map.fromPos.z)
  addHorizontalWallLine(5900, 5932, 5599, config.map.fromPos.z, {
    [config.map.regulatorOnePos.x] = true,
    [config.map.regulatorThreePos.x] = true,
  })
  addHorizontalWallLine(5900, 5932, 5611, config.map.fromPos.z, {
    [config.map.regulatorTwoPos.x] = true,
  })
  addHorizontalWallLine(5940, 5952, 5599, config.map.fromPos.z, {
    [5946] = true,
  })
  addHorizontalWallLine(5940, 5952, 5611, config.map.fromPos.z, {
    [5944] = true,
  })

  addColumn(Position(5872, 5596, 7), 10700)
  addColumn(Position(5872, 5614, 7), 10700)
  addColumn(Position(5900, 5596, 7), 10700)
  addColumn(Position(5900, 5614, 7), 10700)
  addColumn(Position(5932, 5596, 7), 10700)
  addColumn(Position(5932, 5614, 7), 10700)
  addColumn(Position(5940, 5598, 7), 10700)
  addColumn(Position(5940, 5612, 7), 10700)
  addColumn(Position(5952, 5598, 7), 10700)
  addColumn(Position(5952, 5612, 7), 10700)

  removeItemById(config.map.orbitGatePos, config.wallId)
  removeItemById(config.map.coreGatePos, config.wallId)
  removeItemById(config.map.rewardGatePos, config.wallId)

  local orbitGate = ensureItem(config.map.orbitGatePos, 1224, 1)
  if orbitGate then
    orbitGate:setActionId(60051)
  end

  local coreGate = ensureItem(config.map.coreGatePos, 1224, 1)
  if coreGate then
    coreGate:setActionId(60052)
  end

  local rewardGate = ensureItem(config.map.rewardGatePos, 1224, 1)
  if rewardGate then
    rewardGate:setActionId(60053)
  end

  local bossLever = ensureItem(config.map.bossLeverPos, 1945, 1)
  if bossLever then
    bossLever:setActionId(60054)
  end

  local rewardChest = ensureItem(config.map.rewardChestPos, 1740, 1)
  if rewardChest then
    rewardChest:setActionId(60055)
  end

  local returnDestination = getReturnDestination()
  ensureTeleport(config.map.returnHubPos, returnDestination)
  ensureTeleport(config.map.rewardReturnPos, returnDestination)
end

function onStartup()
  buildMainMap()
  print(string.format('[%s] Planeta do Sr. Kaioh carregado com rota de combate, ondas de Janemba e boss final com mecanicas.', config.name))
  return true
end
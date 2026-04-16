MuscleTowerQuest = MuscleTowerQuest or {}

MuscleTowerQuest.config = {
  name = 'Muscle Tower Quest',
  earthTownId = 2,
  groundId = 413,
  wallId = 3712,
  portalItemId = 1387,
  map = {
    spawnPos = Position(6724, 5606, 7),
    returnHubPos = Position(6720, 5606, 7),
    secondFloorCheckpointPos = Position(6724, 5606, 6),
    thirdFloorCheckpointPos = Position(6724, 5606, 5),
    fourthFloorCheckpointPos = Position(6724, 5606, 4),
    bossCheckpointPos = Position(6724, 5606, 3),
    rewardCheckpointPos = Position(6751, 5606, 3),
    bossPos = Position(6738, 5606, 3),
    bossLeverPos = Position(6733, 5610, 3),
    bossRoomCenterPos = Position(6738, 5606, 3),
    rewardGatePos = Position(6748, 5606, 3),
    rewardChestPos = Position(6752, 5606, 3),
    rewardReturnPos = Position(6757, 5606, 3),
  },
  floors = {
    {
      fromPos = Position(6720, 5596, 7),
      toPos = Position(6748, 5616, 7),
      gatePos = Position(6744, 5606, 7),
      liftPos = Position(6746, 5606, 7),
      gateActionId = 60101,
      liftDestination = Position(6724, 5606, 6),
    },
    {
      fromPos = Position(6720, 5596, 6),
      toPos = Position(6748, 5616, 6),
      gatePos = Position(6744, 5606, 6),
      liftPos = Position(6746, 5606, 6),
      gateActionId = 60102,
      liftDestination = Position(6724, 5606, 5),
    },
    {
      fromPos = Position(6720, 5596, 5),
      toPos = Position(6748, 5616, 5),
      gatePos = Position(6744, 5606, 5),
      liftPos = Position(6746, 5606, 5),
      gateActionId = 60103,
      liftDestination = Position(6724, 5606, 4),
    },
    {
      fromPos = Position(6720, 5596, 4),
      toPos = Position(6748, 5616, 4),
      gatePos = Position(6744, 5606, 4),
      liftPos = Position(6746, 5606, 4),
      gateActionId = 60104,
      liftDestination = Position(6724, 5606, 3),
    },
  },
  bossFloor = {
    fromPos = Position(6720, 5596, 3),
    toPos = Position(6758, 5616, 3),
  },
  monsterSpawns = {
    { name = 'Red Ribbon Soldier', position = Position(6724, 5600, 7), direction = DIRECTION_EAST },
    { name = 'Red Ribbon Soldier', position = Position(6728, 5610, 7), direction = DIRECTION_WEST },
    { name = 'Red Ribbon Soldier', position = Position(6731, 5602, 7), direction = DIRECTION_EAST },
    { name = 'Red Ribbon Soldier', position = Position(6735, 5611, 7), direction = DIRECTION_WEST },
    { name = 'Red Ribbon Soldier', position = Position(6738, 5603, 7), direction = DIRECTION_EAST },
    { name = 'Red Ribbon Soldier', position = Position(6741, 5609, 7), direction = DIRECTION_WEST },
    { name = 'Red Ribbon Soldier', position = Position(6742, 5605, 7), direction = DIRECTION_WEST },
    { name = 'Red Ribbon Elite', position = Position(6724, 5600, 6), direction = DIRECTION_EAST },
    { name = 'Red Ribbon Elite', position = Position(6729, 5610, 6), direction = DIRECTION_WEST },
    { name = 'Red Ribbon Elite', position = Position(6734, 5602, 6), direction = DIRECTION_EAST },
    { name = 'Red Ribbon Elite', position = Position(6739, 5611, 6), direction = DIRECTION_WEST },
    { name = 'Red Ribbon Elite', position = Position(6742, 5604, 6), direction = DIRECTION_EAST },
    { name = 'Ninja Murasaki', position = Position(6726, 5600, 5), direction = DIRECTION_EAST },
    { name = 'Ninja Murasaki', position = Position(6730, 5610, 5), direction = DIRECTION_WEST },
    { name = 'Ninja Murasaki', position = Position(6736, 5602, 5), direction = DIRECTION_EAST },
    { name = 'Ninja Murasaki', position = Position(6741, 5609, 5), direction = DIRECTION_WEST },
    { name = 'Buyon', position = Position(6728, 5601, 4), direction = DIRECTION_EAST },
    { name = 'Buyon', position = Position(6734, 5610, 4), direction = DIRECTION_WEST },
    { name = 'Buyon', position = Position(6740, 5605, 4), direction = DIRECTION_WEST },
  },
}

local config = MuscleTowerQuest.config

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

local function buildCombatFloor(floorConfig, includeReturnTeleport)
  local openings = {}
  if includeReturnTeleport then
    openings[perimeterKey(config.map.returnHubPos)] = true
  end

  fillRectangle(floorConfig.fromPos, floorConfig.toPos)
  buildPerimeter(floorConfig.fromPos, floorConfig.toPos, openings)

  addVerticalWallLine(floorConfig.gatePos.x, floorConfig.fromPos.y + 1, floorConfig.toPos.y - 1, floorConfig.fromPos.z, {
    [floorConfig.gatePos.y] = true,
  })

  addHorizontalWallLine(floorConfig.fromPos.x + 4, floorConfig.gatePos.x - 2, floorConfig.fromPos.y + 3, floorConfig.fromPos.z, {
    [floorConfig.fromPos.x + 10] = true,
    [floorConfig.fromPos.x + 16] = true,
  })
  addHorizontalWallLine(floorConfig.fromPos.x + 4, floorConfig.gatePos.x - 2, floorConfig.toPos.y - 3, floorConfig.fromPos.z, {
    [floorConfig.fromPos.x + 8] = true,
    [floorConfig.fromPos.x + 18] = true,
  })

  addColumn(Position(floorConfig.fromPos.x + 4, floorConfig.fromPos.y + 1, floorConfig.fromPos.z), 10700)
  addColumn(Position(floorConfig.fromPos.x + 4, floorConfig.toPos.y - 1, floorConfig.fromPos.z), 10700)
  addColumn(Position(floorConfig.gatePos.x - 2, floorConfig.fromPos.y + 1, floorConfig.fromPos.z), 10700)
  addColumn(Position(floorConfig.gatePos.x - 2, floorConfig.toPos.y - 1, floorConfig.fromPos.z), 10700)

  removeItemById(floorConfig.gatePos, config.wallId)

  local gate = ensureItem(floorConfig.gatePos, 1224, 1)
  if gate then
    gate:setActionId(floorConfig.gateActionId)
  end

  ensureTeleport(floorConfig.liftPos, floorConfig.liftDestination)

  if includeReturnTeleport then
    ensureTeleport(config.map.returnHubPos, getReturnDestination())
  end
end

local function buildBossFloor()
  local openings = {
    [perimeterKey(config.map.rewardReturnPos)] = true,
  }

  fillRectangle(config.bossFloor.fromPos, config.bossFloor.toPos)
  buildPerimeter(config.bossFloor.fromPos, config.bossFloor.toPos, openings)

  addVerticalWallLine(config.map.rewardGatePos.x, config.bossFloor.fromPos.y + 1, config.bossFloor.toPos.y - 1, config.bossFloor.fromPos.z, {
    [config.map.rewardGatePos.y] = true,
  })

  addHorizontalWallLine(6724, 6744, 5599, config.bossFloor.fromPos.z, {
    [6732] = true,
    [6740] = true,
  })
  addHorizontalWallLine(6724, 6744, 5613, config.bossFloor.fromPos.z, {
    [6728] = true,
    [6742] = true,
  })

  addColumn(Position(6724, 5597, 3), 10700)
  addColumn(Position(6724, 5615, 3), 10700)
  addColumn(Position(6744, 5597, 3), 10700)
  addColumn(Position(6744, 5615, 3), 10700)
  addColumn(Position(6752, 5599, 3), 10700)
  addColumn(Position(6752, 5613, 3), 10700)

  removeItemById(config.map.rewardGatePos, config.wallId)

  local rewardGate = ensureItem(config.map.rewardGatePos, 1224, 1)
  if rewardGate then
    rewardGate:setActionId(60105)
  end

  local bossLever = ensureItem(config.map.bossLeverPos, 1945, 1)
  if bossLever then
    bossLever:setActionId(60106)
  end

  local rewardChest = ensureItem(config.map.rewardChestPos, 1740, 1)
  if rewardChest then
    rewardChest:setActionId(60107)
  end

  ensureTeleport(config.map.rewardReturnPos, getReturnDestination())
end

function onStartup()
  for index, floorConfig in ipairs(config.floors) do
    buildCombatFloor(floorConfig, index == 1)
  end

  buildBossFloor()
  print(string.format('[%s] Muscle Tower carregada com cinco pisos, elevadores bloqueados por progresso e boss final por alavanca.', config.name))
  return true
end
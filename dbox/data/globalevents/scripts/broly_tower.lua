BrolyTowerQuest = BrolyTowerQuest or {}

BrolyTowerQuest.config = {
  name = 'Broly Tower Quest',
  earthTownId = 2,
  groundId = 413,
  wallId = 3712,
  portalItemId = 1387,
  map = {
    spawnPos = Position(7364, 5608, 7),
    returnHubPos = Position(7360, 5608, 7),
    secondFloorCheckpointPos = Position(7364, 5608, 6),
    thirdFloorCheckpointPos = Position(7364, 5608, 5),
    fourthFloorCheckpointPos = Position(7364, 5608, 4),
    bossCheckpointPos = Position(7364, 5608, 3),
    rewardCheckpointPos = Position(7398, 5608, 3),
    bossPos = Position(7379, 5608, 3),
    bossLeverPos = Position(7372, 5612, 3),
    bossRoomCenterPos = Position(7379, 5608, 3),
    rewardGatePos = Position(7394, 5608, 3),
    layerChestPositions = {
      Position(7398, 5604, 3),
      Position(7400, 5604, 3),
      Position(7398, 5612, 3),
      Position(7400, 5612, 3),
    },
    layerChestActionIds = { 60146, 60147, 60148, 60149 },
    finalChestPos = Position(7401, 5608, 3),
    rewardReturnPos = Position(7404, 5608, 3),
  },
  floors = {
    {
      fromPos = Position(7360, 5596, 7),
      toPos = Position(7390, 5618, 7),
      gatePos = Position(7386, 5608, 7),
      liftPos = Position(7388, 5608, 7),
      gateActionId = 60141,
      liftDestination = Position(7364, 5608, 6),
    },
    {
      fromPos = Position(7360, 5596, 6),
      toPos = Position(7390, 5618, 6),
      gatePos = Position(7386, 5608, 6),
      liftPos = Position(7388, 5608, 6),
      gateActionId = 60142,
      liftDestination = Position(7364, 5608, 5),
    },
    {
      fromPos = Position(7360, 5596, 5),
      toPos = Position(7390, 5618, 5),
      gatePos = Position(7386, 5608, 5),
      liftPos = Position(7388, 5608, 5),
      gateActionId = 60143,
      liftDestination = Position(7364, 5608, 4),
    },
    {
      fromPos = Position(7360, 5596, 4),
      toPos = Position(7390, 5618, 4),
      gatePos = Position(7386, 5608, 4),
      liftPos = Position(7388, 5608, 4),
      gateActionId = 60144,
      liftDestination = Position(7364, 5608, 3),
    },
  },
  bossFloor = {
    fromPos = Position(7360, 5596, 3),
    toPos = Position(7405, 5618, 3),
  },
  monsterSpawns = {
    { name = 'Broly Brute', position = Position(7364, 5600, 7), direction = DIRECTION_EAST },
    { name = 'Broly Brute', position = Position(7368, 5613, 7), direction = DIRECTION_WEST },
    { name = 'Broly Brute', position = Position(7372, 5602, 7), direction = DIRECTION_EAST },
    { name = 'Broly Brute', position = Position(7375, 5611, 7), direction = DIRECTION_WEST },
    { name = 'Broly Brute', position = Position(7379, 5603, 7), direction = DIRECTION_EAST },
    { name = 'Broly Brute', position = Position(7382, 5610, 7), direction = DIRECTION_WEST },
    { name = 'Broly Brute', position = Position(7385, 5605, 7), direction = DIRECTION_EAST },
    { name = 'Broly Brute', position = Position(7387, 5614, 7), direction = DIRECTION_WEST },
    { name = 'Broly Berserker', position = Position(7364, 5600, 6), direction = DIRECTION_EAST },
    { name = 'Broly Berserker', position = Position(7369, 5613, 6), direction = DIRECTION_WEST },
    { name = 'Broly Berserker', position = Position(7374, 5602, 6), direction = DIRECTION_EAST },
    { name = 'Broly Berserker', position = Position(7378, 5611, 6), direction = DIRECTION_WEST },
    { name = 'Broly Berserker', position = Position(7383, 5604, 6), direction = DIRECTION_EAST },
    { name = 'Broly Berserker', position = Position(7386, 5610, 6), direction = DIRECTION_WEST },
    { name = 'Broly Vanguard', position = Position(7366, 5600, 5), direction = DIRECTION_EAST },
    { name = 'Broly Vanguard', position = Position(7371, 5613, 5), direction = DIRECTION_WEST },
    { name = 'Broly Vanguard', position = Position(7376, 5602, 5), direction = DIRECTION_EAST },
    { name = 'Broly Vanguard', position = Position(7381, 5611, 5), direction = DIRECTION_WEST },
    { name = 'Broly Vanguard', position = Position(7386, 5605, 5), direction = DIRECTION_EAST },
    { name = 'Legendary Broly', position = Position(7368, 5601, 4), direction = DIRECTION_EAST },
    { name = 'Legendary Broly', position = Position(7376, 5612, 4), direction = DIRECTION_WEST },
    { name = 'Legendary Broly', position = Position(7384, 5606, 4), direction = DIRECTION_WEST },
  },
}

local config = BrolyTowerQuest.config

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

  addHorizontalWallLine(floorConfig.fromPos.x + 5, floorConfig.gatePos.x - 2, floorConfig.fromPos.y + 3, floorConfig.fromPos.z, {
    [floorConfig.fromPos.x + 11] = true,
    [floorConfig.fromPos.x + 18] = true,
  })
  addHorizontalWallLine(floorConfig.fromPos.x + 5, floorConfig.gatePos.x - 2, floorConfig.toPos.y - 3, floorConfig.fromPos.z, {
    [floorConfig.fromPos.x + 9] = true,
    [floorConfig.fromPos.x + 19] = true,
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

  addHorizontalWallLine(7364, 7390, 5599, config.bossFloor.fromPos.z, {
    [7372] = true,
    [7384] = true,
  })
  addHorizontalWallLine(7364, 7390, 5615, config.bossFloor.fromPos.z, {
    [7368] = true,
    [7388] = true,
  })

  addColumn(Position(7364, 5597, 3), 10700)
  addColumn(Position(7364, 5617, 3), 10700)
  addColumn(Position(7390, 5597, 3), 10700)
  addColumn(Position(7390, 5617, 3), 10700)
  addColumn(Position(7398, 5602, 3), 10700)
  addColumn(Position(7398, 5614, 3), 10700)
  addColumn(Position(7402, 5602, 3), 10700)
  addColumn(Position(7402, 5614, 3), 10700)

  removeItemById(config.map.rewardGatePos, config.wallId)

  local rewardGate = ensureItem(config.map.rewardGatePos, 1224, 1)
  if rewardGate then
    rewardGate:setActionId(60145)
  end

  local bossLever = ensureItem(config.map.bossLeverPos, 1945, 1)
  if bossLever then
    bossLever:setActionId(60150)
  end

  for index, chestPosition in ipairs(config.map.layerChestPositions) do
    local layerChest = ensureItem(chestPosition, 1740, 1)
    if layerChest then
      layerChest:setActionId(config.map.layerChestActionIds[index])
    end
  end

  local finalChest = ensureItem(config.map.finalChestPos, 1740, 1)
  if finalChest then
    finalChest:setActionId(60151)
  end

  ensureTeleport(config.map.rewardReturnPos, getReturnDestination())
end

function onStartup()
  for index, floorConfig in ipairs(config.floors) do
    buildCombatFloor(floorConfig, index == 1)
  end

  buildBossFloor()
  print(string.format('[%s] Broly Tower carregada com quatro camadas, caches por piso e boss final Supreme Broly.', config.name))
  return true
end
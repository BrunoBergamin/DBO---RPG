MonsterIslandQuest = MonsterIslandQuest or {}

MonsterIslandQuest.config = {
  name = 'Monster Island Quest',
  earthTownId = 2,
  groundId = 413,
  wallId = 3712,
  portalItemId = 1387,
  map = {
    fromPos = Position(6460, 5588, 7),
    toPos = Position(6642, 5624, 7),
    spawnPos = Position(6464, 5606, 7),
    returnHubPos = Position(6463, 5606, 7),
    poacherCheckpointPos = Position(6510, 5606, 7),
    reserveCheckpointPos = Position(6556, 5606, 7),
    bossCheckpointPos = Position(6600, 5606, 7),
    rewardCheckpointPos = Position(6632, 5606, 7),
    shoreGatePos = Position(6504, 5606, 7),
    poacherGatePos = Position(6548, 5606, 7),
    rewardGatePos = Position(6594, 5606, 7),
    bossLeverPos = Position(6610, 5610, 7),
    bossPos = Position(6618, 5606, 7),
    bossRoomCenterPos = Position(6618, 5606, 7),
    rewardChestPos = Position(6633, 5606, 7),
    rewardReturnPos = Position(6638, 5606, 7),
  },
  monsterSpawns = {
    { name = 'Dinosaur', position = Position(6468, 5600, 7), direction = DIRECTION_EAST },
    { name = 'Triceratops', position = Position(6472, 5611, 7), direction = DIRECTION_WEST },
    { name = 'Dinosaur', position = Position(6478, 5603, 7), direction = DIRECTION_EAST },
    { name = 'Triceratops', position = Position(6483, 5609, 7), direction = DIRECTION_WEST },
    { name = 'Dinosaur', position = Position(6488, 5601, 7), direction = DIRECTION_EAST },
    { name = 'Triceratops', position = Position(6494, 5610, 7), direction = DIRECTION_WEST },
    { name = 'Dinosaur', position = Position(6498, 5605, 7), direction = DIRECTION_WEST },
    { name = 'Android', position = Position(6512, 5600, 7), direction = DIRECTION_EAST },
    { name = 'Android Warrior', position = Position(6518, 5610, 7), direction = DIRECTION_WEST },
    { name = 'Android', position = Position(6524, 5602, 7), direction = DIRECTION_EAST },
    { name = 'Android Warrior', position = Position(6530, 5609, 7), direction = DIRECTION_WEST },
    { name = 'Android', position = Position(6536, 5604, 7), direction = DIRECTION_EAST },
    { name = 'Android Warrior', position = Position(6542, 5608, 7), direction = DIRECTION_WEST },
    { name = 'Ancient Dinosaur', position = Position(6558, 5601, 7), direction = DIRECTION_EAST },
    { name = 'Dragon', position = Position(6564, 5611, 7), direction = DIRECTION_WEST },
    { name = 'Ancient Dinosaur', position = Position(6572, 5602, 7), direction = DIRECTION_EAST },
    { name = 'Dragon', position = Position(6578, 5609, 7), direction = DIRECTION_WEST },
    { name = 'Ancient Dinosaur', position = Position(6586, 5605, 7), direction = DIRECTION_WEST },
  },
}

local config = MonsterIslandQuest.config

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

  addVerticalWallLine(config.map.shoreGatePos.x, config.map.fromPos.y + 1, config.map.toPos.y - 1, config.map.fromPos.z)
  addVerticalWallLine(config.map.poacherGatePos.x, config.map.fromPos.y + 1, config.map.toPos.y - 1, config.map.fromPos.z)
  addVerticalWallLine(config.map.rewardGatePos.x, config.map.fromPos.y + 1, config.map.toPos.y - 1, config.map.fromPos.z)

  addHorizontalWallLine(6468, 6498, 5598, config.map.fromPos.z, {
    [6476] = true,
    [6488] = true,
  })
  addHorizontalWallLine(6468, 6498, 5614, config.map.fromPos.z, {
    [6472] = true,
    [6492] = true,
  })
  addHorizontalWallLine(6510, 6542, 5599, config.map.fromPos.z, {
    [6520] = true,
    [6532] = true,
  })
  addHorizontalWallLine(6510, 6542, 5613, config.map.fromPos.z, {
    [6516] = true,
    [6538] = true,
  })
  addHorizontalWallLine(6554, 6588, 5599, config.map.fromPos.z, {
    [6564] = true,
    [6578] = true,
  })
  addHorizontalWallLine(6554, 6588, 5613, config.map.fromPos.z, {
    [6558] = true,
    [6582] = true,
  })

  addColumn(Position(6468, 5594, 7), 10700)
  addColumn(Position(6468, 5618, 7), 10700)
  addColumn(Position(6498, 5594, 7), 10700)
  addColumn(Position(6498, 5618, 7), 10700)
  addColumn(Position(6510, 5595, 7), 10700)
  addColumn(Position(6510, 5617, 7), 10700)
  addColumn(Position(6542, 5595, 7), 10700)
  addColumn(Position(6542, 5617, 7), 10700)
  addColumn(Position(6554, 5595, 7), 10700)
  addColumn(Position(6554, 5617, 7), 10700)
  addColumn(Position(6588, 5595, 7), 10700)
  addColumn(Position(6588, 5617, 7), 10700)
  addColumn(Position(6632, 5598, 7), 10700)
  addColumn(Position(6632, 5614, 7), 10700)

  removeItemById(config.map.shoreGatePos, config.wallId)
  removeItemById(config.map.poacherGatePos, config.wallId)
  removeItemById(config.map.rewardGatePos, config.wallId)

  local shoreGate = ensureItem(config.map.shoreGatePos, 1224, 1)
  if shoreGate then
    shoreGate:setActionId(60091)
  end

  local poacherGate = ensureItem(config.map.poacherGatePos, 1224, 1)
  if poacherGate then
    poacherGate:setActionId(60092)
  end

  local rewardGate = ensureItem(config.map.rewardGatePos, 1224, 1)
  if rewardGate then
    rewardGate:setActionId(60093)
  end

  local bossLever = ensureItem(config.map.bossLeverPos, 1945, 1)
  if bossLever then
    bossLever:setActionId(60094)
  end

  local rewardChest = ensureItem(config.map.rewardChestPos, 1740, 1)
  if rewardChest then
    rewardChest:setActionId(60095)
  end

  local returnDestination = getReturnDestination()
  ensureTeleport(config.map.returnHubPos, returnDestination)
  ensureTeleport(config.map.rewardReturnPos, returnDestination)
end

function onStartup()
  buildMainMap()
  print(string.format('[%s] Monster Island carregada com tres setores escalaveis, boss por alavanca e reward por bau.', config.name))
  return true
end
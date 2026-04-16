NamekWarQuest = NamekWarQuest or {}

NamekWarQuest.config = {
  name = 'Namek War Quest',
  earthTownId = 2,
  groundId = 413,
  wallId = 3712,
  portalItemId = 1387,
  map = {
    fromPos = Position(6780, 5588, 7),
    toPos = Position(6962, 5624, 7),
    spawnPos = Position(6784, 5606, 7),
    returnHubPos = Position(6783, 5606, 7),
    villageCheckpointPos = Position(6830, 5606, 7),
    canyonCheckpointPos = Position(6874, 5606, 7),
    bossCheckpointPos = Position(6920, 5606, 7),
    rewardCheckpointPos = Position(6950, 5606, 7),
    landingGatePos = Position(6824, 5606, 7),
    villageGatePos = Position(6868, 5606, 7),
    bossGatePos = Position(6912, 5606, 7),
    rewardGatePos = Position(6948, 5606, 7),
    bossLeverPos = Position(6928, 5610, 7),
    bossPos = Position(6934, 5606, 7),
    bossRoomCenterPos = Position(6934, 5606, 7),
    rewardChestPos = Position(6951, 5606, 7),
    rewardReturnPos = Position(6957, 5606, 7),
  },
  monsterSpawns = {
    { name = 'Freeza Raider', position = Position(6788, 5600, 7), direction = DIRECTION_EAST },
    { name = 'Freeza Raider', position = Position(6792, 5611, 7), direction = DIRECTION_WEST },
    { name = 'Freeza Raider', position = Position(6798, 5603, 7), direction = DIRECTION_EAST },
    { name = 'Freeza Raider', position = Position(6804, 5609, 7), direction = DIRECTION_WEST },
    { name = 'Freeza Raider', position = Position(6810, 5601, 7), direction = DIRECTION_EAST },
    { name = 'Freeza Raider', position = Position(6816, 5610, 7), direction = DIRECTION_WEST },
    { name = 'Freeza Raider', position = Position(6818, 5605, 7), direction = DIRECTION_WEST },
    { name = 'Namek Guardian', position = Position(6832, 5600, 7), direction = DIRECTION_EAST },
    { name = 'Namekuseijin Warrior', position = Position(6838, 5611, 7), direction = DIRECTION_WEST },
    { name = 'Namek Guardian', position = Position(6844, 5602, 7), direction = DIRECTION_EAST },
    { name = 'Namekuseijin Warrior', position = Position(6850, 5609, 7), direction = DIRECTION_WEST },
    { name = 'Namek Guardian', position = Position(6856, 5604, 7), direction = DIRECTION_EAST },
    { name = 'Namekuseijin Warrior', position = Position(6862, 5608, 7), direction = DIRECTION_WEST },
    { name = 'Freeza Enforcer', position = Position(6876, 5601, 7), direction = DIRECTION_EAST },
    { name = 'Freeza Enforcer', position = Position(6882, 5610, 7), direction = DIRECTION_WEST },
    { name = 'Freeza Enforcer', position = Position(6890, 5602, 7), direction = DIRECTION_EAST },
    { name = 'Freeza Enforcer', position = Position(6898, 5609, 7), direction = DIRECTION_WEST },
    { name = 'Freeza Enforcer', position = Position(6906, 5605, 7), direction = DIRECTION_WEST },
  },
}

local config = NamekWarQuest.config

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

  addVerticalWallLine(config.map.landingGatePos.x, config.map.fromPos.y + 1, config.map.toPos.y - 1, config.map.fromPos.z)
  addVerticalWallLine(config.map.villageGatePos.x, config.map.fromPos.y + 1, config.map.toPos.y - 1, config.map.fromPos.z)
  addVerticalWallLine(config.map.bossGatePos.x, config.map.fromPos.y + 1, config.map.toPos.y - 1, config.map.fromPos.z)
  addVerticalWallLine(config.map.rewardGatePos.x, config.map.fromPos.y + 1, config.map.toPos.y - 1, config.map.fromPos.z)

  addHorizontalWallLine(6788, 6818, 5598, config.map.fromPos.z, {
    [6798] = true,
    [6810] = true,
  })
  addHorizontalWallLine(6788, 6818, 5614, config.map.fromPos.z, {
    [6792] = true,
    [6814] = true,
  })
  addHorizontalWallLine(6830, 6862, 5599, config.map.fromPos.z, {
    [6840] = true,
    [6854] = true,
  })
  addHorizontalWallLine(6830, 6862, 5613, config.map.fromPos.z, {
    [6836] = true,
    [6858] = true,
  })
  addHorizontalWallLine(6874, 6906, 5599, config.map.fromPos.z, {
    [6884] = true,
    [6896] = true,
  })
  addHorizontalWallLine(6874, 6906, 5613, config.map.fromPos.z, {
    [6880] = true,
    [6900] = true,
  })
  addHorizontalWallLine(6924, 6944, 5599, config.map.fromPos.z, {
    [6932] = true,
    [6940] = true,
  })
  addHorizontalWallLine(6924, 6944, 5613, config.map.fromPos.z, {
    [6928] = true,
    [6942] = true,
  })

  addColumn(Position(6788, 5594, 7), 10700)
  addColumn(Position(6788, 5618, 7), 10700)
  addColumn(Position(6818, 5594, 7), 10700)
  addColumn(Position(6818, 5618, 7), 10700)
  addColumn(Position(6830, 5595, 7), 10700)
  addColumn(Position(6830, 5617, 7), 10700)
  addColumn(Position(6862, 5595, 7), 10700)
  addColumn(Position(6862, 5617, 7), 10700)
  addColumn(Position(6874, 5595, 7), 10700)
  addColumn(Position(6874, 5617, 7), 10700)
  addColumn(Position(6906, 5595, 7), 10700)
  addColumn(Position(6906, 5617, 7), 10700)
  addColumn(Position(6950, 5598, 7), 10700)
  addColumn(Position(6950, 5614, 7), 10700)

  removeItemById(config.map.landingGatePos, config.wallId)
  removeItemById(config.map.villageGatePos, config.wallId)
  removeItemById(config.map.bossGatePos, config.wallId)
  removeItemById(config.map.rewardGatePos, config.wallId)

  local landingGate = ensureItem(config.map.landingGatePos, 1224, 1)
  if landingGate then
    landingGate:setActionId(60111)
  end

  local villageGate = ensureItem(config.map.villageGatePos, 1224, 1)
  if villageGate then
    villageGate:setActionId(60112)
  end

  local bossGate = ensureItem(config.map.bossGatePos, 1224, 1)
  if bossGate then
    bossGate:setActionId(60113)
  end

  local rewardGate = ensureItem(config.map.rewardGatePos, 1224, 1)
  if rewardGate then
    rewardGate:setActionId(60114)
  end

  local bossLever = ensureItem(config.map.bossLeverPos, 1945, 1)
  if bossLever then
    bossLever:setActionId(60115)
  end

  local rewardChest = ensureItem(config.map.rewardChestPos, 1740, 1)
  if rewardChest then
    rewardChest:setActionId(60116)
  end

  local returnDestination = getReturnDestination()
  ensureTeleport(config.map.returnHubPos, returnDestination)
  ensureTeleport(config.map.rewardReturnPos, returnDestination)
end

function onStartup()
  buildMainMap()
  print(string.format('[%s] Guerra de Namek carregada com tres rotas de invasao, boss por alavanca e reward por bau.', config.name))
  return true
end
SnakeWayTrial = SnakeWayTrial or {}

SnakeWayTrial.config = {
  name = 'Snake Way Trial',
  earthTownId = 2,
  groundId = 413,
  wallId = 3712,
  portalItemId = 1387,
  map = {
    fromPos = Position(5700, 5596, 7),
    toPos = Position(5826, 5610, 7),
    spawnPos = Position(5704, 5603, 7),
    returnHubPos = Position(5703, 5604, 7),
    midCheckpointPos = Position(5732, 5603, 7),
    palaceCheckpointPos = Position(5756, 5603, 7),
    corruptedCheckpointPos = Position(5782, 5603, 7),
    bossCheckpointPos = Position(5796, 5603, 7),
    rewardCheckpointPos = Position(5816, 5603, 7),
    snakeGatePos = Position(5722, 5603, 7),
    hellGatePos = Position(5748, 5603, 7),
    palaceGatePos = Position(5772, 5603, 7),
    rewardGatePos = Position(5812, 5603, 7),
    bossLeverPos = Position(5798, 5605, 7),
    bossPos = Position(5804, 5603, 7),
    bossRoomCenterPos = Position(5802, 5603, 7),
    rewardChestPos = Position(5818, 5603, 7),
    rewardReturnPos = Position(5823, 5603, 7),
    sealOnePos = Position(5755, 5599, 7),
    sealTwoPos = Position(5760, 5607, 7),
    sealThreePos = Position(5766, 5599, 7),
  },
  monsterSpawns = {
    { name = 'Snake', position = Position(5709, 5601, 7), direction = DIRECTION_EAST },
    { name = 'Snake', position = Position(5711, 5605, 7), direction = DIRECTION_EAST },
    { name = 'Snake', position = Position(5713, 5602, 7), direction = DIRECTION_EAST },
    { name = 'Snake', position = Position(5715, 5604, 7), direction = DIRECTION_EAST },
    { name = 'Snake', position = Position(5717, 5601, 7), direction = DIRECTION_EAST },
    { name = 'Snake', position = Position(5719, 5605, 7), direction = DIRECTION_EAST },
    { name = 'Snake', position = Position(5720, 5602, 7), direction = DIRECTION_EAST },
    { name = 'Snake', position = Position(5720, 5604, 7), direction = DIRECTION_EAST },
    { name = 'Hell Fight', position = Position(5733, 5600, 7), direction = DIRECTION_EAST },
    { name = 'Hell Fight', position = Position(5737, 5606, 7), direction = DIRECTION_WEST },
    { name = 'Hell Fight', position = Position(5741, 5600, 7), direction = DIRECTION_EAST },
    { name = 'Hell Fight', position = Position(5744, 5606, 7), direction = DIRECTION_WEST },
    { name = 'Quest Hell Janemba', position = Position(5778, 5601, 7), direction = DIRECTION_EAST },
    { name = 'Quest Hell Janemba', position = Position(5784, 5605, 7), direction = DIRECTION_WEST },
    { name = 'Quest Hell Janemba', position = Position(5790, 5601, 7), direction = DIRECTION_EAST },
  },
}

local config = SnakeWayTrial.config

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

  addVerticalWallLine(config.map.snakeGatePos.x, config.map.fromPos.y + 1, config.map.toPos.y - 1, config.map.fromPos.z)
  addVerticalWallLine(config.map.hellGatePos.x, config.map.fromPos.y + 1, config.map.toPos.y - 1, config.map.fromPos.z)
  addVerticalWallLine(config.map.palaceGatePos.x, config.map.fromPos.y + 1, config.map.toPos.y - 1, config.map.fromPos.z)
  addVerticalWallLine(config.map.rewardGatePos.x, config.map.fromPos.y + 1, config.map.toPos.y - 1, config.map.fromPos.z)
  addHorizontalWallLine(5752, 5768, 5601, config.map.fromPos.z, {
    [config.map.sealOnePos.x] = true,
    [config.map.sealThreePos.x] = true,
  })
  addHorizontalWallLine(5752, 5768, 5605, config.map.fromPos.z, {
    [config.map.sealTwoPos.x] = true,
  })

  addColumn(Position(5712, 5598, 7), 10700)
  addColumn(Position(5712, 5608, 7), 10700)
  addColumn(Position(5736, 5598, 7), 10700)
  addColumn(Position(5736, 5608, 7), 10700)
  addColumn(Position(5754, 5598, 7), 10700)
  addColumn(Position(5754, 5608, 7), 10700)
  addColumn(Position(5768, 5598, 7), 10700)
  addColumn(Position(5768, 5608, 7), 10700)
  addColumn(Position(5790, 5598, 7), 10700)
  addColumn(Position(5790, 5608, 7), 10700)
  addColumn(Position(5816, 5600, 7), 10700)
  addColumn(Position(5816, 5606, 7), 10700)

  removeItemById(config.map.snakeGatePos, config.wallId)
  removeItemById(config.map.hellGatePos, config.wallId)
  removeItemById(config.map.palaceGatePos, config.wallId)
  removeItemById(config.map.rewardGatePos, config.wallId)

  local snakeGate = ensureItem(config.map.snakeGatePos, 1224, 1)
  if snakeGate then
    snakeGate:setActionId(60041)
  end

  local hellGate = ensureItem(config.map.hellGatePos, 1224, 1)
  if hellGate then
    hellGate:setActionId(60042)
  end

  local palaceGate = ensureItem(config.map.palaceGatePos, 1224, 1)
  if palaceGate then
    palaceGate:setActionId(60043)
  end

  local rewardGate = ensureItem(config.map.rewardGatePos, 1224, 1)
  if rewardGate then
    rewardGate:setActionId(60046)
  end

  local sealOne = ensureItem(config.map.sealOnePos, 1945, 1)
  if sealOne then
    sealOne:setActionId(60047)
  end

  local sealTwo = ensureItem(config.map.sealTwoPos, 1945, 1)
  if sealTwo then
    sealTwo:setActionId(60048)
  end

  local sealThree = ensureItem(config.map.sealThreePos, 1945, 1)
  if sealThree then
    sealThree:setActionId(60049)
  end

  local bossLever = ensureItem(config.map.bossLeverPos, 1945, 1)
  if bossLever then
    bossLever:setActionId(60044)
  end

  local rewardChest = ensureItem(config.map.rewardChestPos, 1740, 1)
  if rewardChest then
    rewardChest:setActionId(60045)
  end

  local returnDestination = getReturnDestination()
  ensureTeleport(config.map.returnHubPos, returnDestination)
  ensureTeleport(config.map.rewardReturnPos, returnDestination)
end

function onStartup()
  buildMainMap()
  print(string.format('[%s] Rota longa carregada com selos, elite corrompida, boss por alavanca e reward por bau.', config.name))
  return true
end
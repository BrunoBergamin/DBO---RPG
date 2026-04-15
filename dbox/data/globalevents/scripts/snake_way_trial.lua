SnakeWayTrial = SnakeWayTrial or {}

SnakeWayTrial.config = {
  name = 'Snake Way Trial',
  earthTownId = 2,
  groundId = 413,
  wallId = 3712,
  portalItemId = 1387,
  map = {
    fromPos = Position(5700, 5598, 7),
    toPos = Position(5778, 5608, 7),
    spawnPos = Position(5704, 5603, 7),
    returnHubPos = Position(5703, 5604, 7),
    midCheckpointPos = Position(5730, 5603, 7),
    bossCheckpointPos = Position(5754, 5603, 7),
    rewardCheckpointPos = Position(5770, 5603, 7),
    snakeGatePos = Position(5722, 5603, 7),
    hellGatePos = Position(5748, 5603, 7),
    rewardGatePos = Position(5768, 5603, 7),
    bossLeverPos = Position(5756, 5605, 7),
    bossPos = Position(5761, 5603, 7),
    bossRoomCenterPos = Position(5760, 5603, 7),
    rewardChestPos = Position(5772, 5603, 7),
    rewardReturnPos = Position(5775, 5603, 7),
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
    { name = 'Hell Fight', position = Position(5733, 5601, 7), direction = DIRECTION_EAST },
    { name = 'Hell Fight', position = Position(5737, 5605, 7), direction = DIRECTION_WEST },
    { name = 'Hell Fight', position = Position(5741, 5601, 7), direction = DIRECTION_EAST },
    { name = 'Hell Fight', position = Position(5744, 5605, 7), direction = DIRECTION_WEST },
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

local function addVerticalWallLine(x, fromY, toY, z)
  for y = fromY, toY do
    ensureItem(Position(x, y, z), config.wallId, 1)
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
  addVerticalWallLine(config.map.rewardGatePos.x, config.map.fromPos.y + 1, config.map.toPos.y - 1, config.map.fromPos.z)

  addColumn(Position(5712, 5600, 7), 10700)
  addColumn(Position(5712, 5606, 7), 10700)
  addColumn(Position(5736, 5600, 7), 10700)
  addColumn(Position(5736, 5606, 7), 10700)
  addColumn(Position(5758, 5600, 7), 10700)
  addColumn(Position(5758, 5606, 7), 10700)

  removeItemById(config.map.snakeGatePos, config.wallId)
  removeItemById(config.map.hellGatePos, config.wallId)
  removeItemById(config.map.rewardGatePos, config.wallId)

  local snakeGate = ensureItem(config.map.snakeGatePos, 1224, 1)
  if snakeGate then
    snakeGate:setActionId(60041)
  end

  local hellGate = ensureItem(config.map.hellGatePos, 1224, 1)
  if hellGate then
    hellGate:setActionId(60042)
  end

  local rewardGate = ensureItem(config.map.rewardGatePos, 1224, 1)
  if rewardGate then
    rewardGate:setActionId(60043)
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
  print(string.format('[%s] Trecho inicial do Snake Way carregado com checkpoint, boss por alavanca e reward por bau.', config.name))
  return true
end
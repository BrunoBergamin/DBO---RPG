KaiohAnnex = KaiohAnnex or {}

KaiohAnnex.config = {
  name = 'Kaioh Annex',
  earthTownId = 2,
  levelRequirement = 220,
  groundId = 413,
  wallId = 371,
  portalItemId = 1387,
  levelDoorItemId = 1227,
  guideName = 'Guia do Kaioh',
  earthPortalOffsets = {
    { x = 2, y = 0 },
    { x = 1, y = 0 },
    { x = 0, y = 2 },
    { x = 0, y = 1 },
    { x = -1, y = 0 },
    { x = 0, y = -1 },
    { x = -2, y = 0 },
    { x = 0, y = -2 },
  },
  hub = {
    fromPos = Position(5600, 5600, 7),
    toPos = Position(5610, 5610, 7),
    entryPos = Position(5605, 5608, 7),
    earthReturnPos = Position(5604, 5608, 7),
    guidePos = Position(5607, 5608, 7),
    levelDoorPos = Position(5605, 5603, 7),
    mapTeleportPos = Position(5605, 5601, 7),
  },
  map = {
    fromPos = Position(5640, 5588, 7),
    toPos = Position(5674, 5616, 7),
    spawnPos = Position(5643, 5602, 7),
    bossCheckpointPos = Position(5665, 5605, 7),
    rewardCheckpointPos = Position(5670, 5607, 7),
    snakeGatePos = Position(5650, 5602, 7),
    bossGatePos = Position(5664, 5602, 7),
    rewardGatePos = Position(5668, 5607, 7),
    bossLeverPos = Position(5666, 5605, 7),
    returnHubPos = Position(5643, 5603, 7),
    returnEarthPos = Position(5674, 5607, 7),
    bossPos = Position(5667, 5602, 7),
    rewardChestPos = Position(5671, 5607, 7),
    bossRoomCenterPos = Position(5669, 5599, 7),
  },
  monsterSpawns = {
    { name = 'Snake', position = Position(5646, 5598, 7), direction = DIRECTION_EAST },
    { name = 'Snake', position = Position(5648, 5600, 7), direction = DIRECTION_SOUTH },
    { name = 'Snake', position = Position(5648, 5604, 7), direction = DIRECTION_NORTH },
    { name = 'Snake', position = Position(5646, 5606, 7), direction = DIRECTION_EAST },
    { name = 'Snake', position = Position(5656, 5596, 7), direction = DIRECTION_EAST },
    { name = 'Snake', position = Position(5656, 5608, 7), direction = DIRECTION_EAST },
    { name = 'Janemba', position = Position(5658, 5599, 7), direction = DIRECTION_WEST },
    { name = 'Janemba', position = Position(5658, 5605, 7), direction = DIRECTION_WEST },
    { name = 'Janemba', position = Position(5662, 5597, 7), direction = DIRECTION_WEST },
    { name = 'Janemba', position = Position(5662, 5607, 7), direction = DIRECTION_WEST },
  },
}

local config = KaiohAnnex.config

local function offsetPosition(position, offset)
  return Position(position.x + offset.x, position.y + offset.y, position.z)
end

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

local function addWallLine(fromX, toX, y, z)
  for x = fromX, toX do
    ensureItem(Position(x, y, z), config.wallId, 1)
  end
end

local function addVerticalWallLine(x, fromY, toY, z)
  for y = fromY, toY do
    ensureItem(Position(x, y, z), config.wallId, 1)
  end
end

local function addColumn(position)
  ensureItem(position, config.wallId, 1)
end

local function getEarthPortalPosition()
  local earthTown = Town(config.earthTownId)
  if not earthTown then
    return nil, nil
  end

  local templePos = earthTown:getTemplePosition()
  for _, offset in ipairs(config.earthPortalOffsets) do
    local candidate = offsetPosition(templePos, offset)
    local tile = Tile(candidate)
    if tile and tile:getGround() and not tile:hasProperty(CONST_PROP_BLOCKSOLID) then
      return candidate, templePos
    end
  end

  return templePos, templePos
end

local function ensureGuideNpc()
  local tile = Tile(config.hub.guidePos)
  local topCreature = tile and tile:getTopCreature() or nil
  if topCreature and topCreature:getName() == config.guideName then
    return topCreature
  end

  local npc = Game.createNpc(config.guideName, config.hub.guidePos, false, true)
  if npc then
    npc:setDirection(DIRECTION_WEST)
    npc:setMasterPos(config.hub.guidePos, 1, 1)
  end
  return npc
end

local function buildEarthPortal()
  local earthPortalPos, templePos = getEarthPortalPosition()
  if not earthPortalPos then
    print(string.format('[%s] Small City nao encontrada. Portal em Earth nao criado.', config.name))
    return
  end

  ensureTeleport(earthPortalPos, config.hub.entryPos)

  if templePos then
    ensureTeleport(config.hub.earthReturnPos, templePos)
    ensureTeleport(config.map.returnEarthPos, templePos)
  end
end

local function buildHub()
  local openings = {
    [perimeterKey(config.hub.mapTeleportPos)] = true,
  }

  fillRectangle(config.hub.fromPos, config.hub.toPos)
  buildPerimeter(config.hub.fromPos, config.hub.toPos, openings)

  addWallLine(config.hub.fromPos.x + 1, config.hub.toPos.x - 1, config.hub.levelDoorPos.y - 1, config.hub.levelDoorPos.z)
  addColumn(Position(config.hub.levelDoorPos.x - 1, config.hub.levelDoorPos.y, config.hub.levelDoorPos.z))
  addColumn(Position(config.hub.levelDoorPos.x + 1, config.hub.levelDoorPos.y, config.hub.levelDoorPos.z))

  local levelDoor = ensureItem(config.hub.levelDoorPos, config.levelDoorItemId, 1)
  if levelDoor then
    levelDoor:setActionId(actionIds.levelDoor + config.levelRequirement)
  end

  ensureTeleport(config.hub.mapTeleportPos, config.map.spawnPos)
end

local function buildMainMap()
  local openings = {
    [perimeterKey(config.map.returnEarthPos)] = true,
  }

  fillRectangle(config.map.fromPos, config.map.toPos)
  buildPerimeter(config.map.fromPos, config.map.toPos, openings)

  addWallLine(config.map.fromPos.x + 5, config.map.toPos.x - 5, config.map.fromPos.y + 5, config.map.fromPos.z)
  addWallLine(config.map.fromPos.x + 5, config.map.toPos.x - 5, config.map.toPos.y - 5, config.map.fromPos.z)
  addVerticalWallLine(config.map.fromPos.x + 10, config.map.fromPos.y + 6, config.map.toPos.y - 6, config.map.fromPos.z)
  addVerticalWallLine(config.map.toPos.x - 10, config.map.fromPos.y + 6, config.map.toPos.y - 6, config.map.fromPos.z)
  addVerticalWallLine(config.map.rewardGatePos.x, 5604, 5610, config.map.fromPos.z)
  addWallLine(5669, 5673, 5604, config.map.fromPos.z)
  addWallLine(5669, 5673, 5610, config.map.fromPos.z)

  addColumn(Position(5650, 5596, 7))
  addColumn(Position(5650, 5608, 7))
  addColumn(Position(5664, 5596, 7))
  addColumn(Position(5664, 5608, 7))

  removeItemById(config.map.snakeGatePos, config.wallId)
  removeItemById(config.map.bossGatePos, config.wallId)
  removeItemById(config.map.rewardGatePos, config.wallId)

  local snakeGate = ensureItem(config.map.snakeGatePos, 1224, 1)
  if snakeGate then
    snakeGate:setActionId(60032)
  end

  local bossGate = ensureItem(config.map.bossGatePos, 1224, 1)
  if bossGate then
    bossGate:setActionId(60033)
  end

  local rewardGate = ensureItem(config.map.rewardGatePos, 1224, 1)
  if rewardGate then
    rewardGate:setActionId(60034)
  end

  local rewardChest = ensureItem(config.map.rewardChestPos, 1740, 1)
  if rewardChest then
    rewardChest:setActionId(60035)
  end

  local bossLever = ensureItem(config.map.bossLeverPos, 1945, 1)
  if bossLever then
    bossLever:setActionId(60036)
  end

  ensureTeleport(config.map.returnHubPos, config.hub.entryPos)
end

function onStartup()
  buildHub()
  buildMainMap()
  buildEarthPortal()
  ensureGuideNpc()
  print(string.format('[%s] Chunk custom carregado com level door %d e portal em Earth.', config.name, config.levelRequirement))
  return true
end
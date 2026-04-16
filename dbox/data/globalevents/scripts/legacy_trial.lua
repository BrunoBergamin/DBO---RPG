LegacyTrial = LegacyTrial or {}

local config = {
  name = 'Legacy Trial',
  groundId = 413,
  wallId = 3712,
  portalItemId = 1387,
}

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

local function getReturnDestination()
  if KaiohAnnex and KaiohAnnex.config and KaiohAnnex.config.hub and KaiohAnnex.config.hub.entryPos then
    return KaiohAnnex.config.hub.entryPos
  end

  local town = Town(LegacyTrial.config.earthTownId)
  if town then
    return town:getTemplePosition()
  end

  return Position(1000, 1000, 7)
end

local function buildRoute(route)
  local map = route.map
  local openings = {
    [perimeterKey(map.returnHubPos)] = true,
    [perimeterKey(map.rewardReturnPos)] = true,
  }

  fillRectangle(map.sectorFromPos, map.sectorToPos)
  buildPerimeter(map.sectorFromPos, map.sectorToPos, openings)

  for _, gatePosition in ipairs(map.gatePositions) do
    addVerticalWallLine(gatePosition.x, map.sectorFromPos.y + 1, map.sectorToPos.y - 1, map.sectorFromPos.z, {
      [gatePosition.y] = true,
    })
    removeItemById(gatePosition, config.wallId)
  end

  local firstGate = ensureItem(map.gatePositions[1], 1224, 1)
  local secondGate = ensureItem(map.gatePositions[2], 1224, 1)
  local thirdGate = ensureItem(map.gatePositions[3], 1224, 1)
  local rewardGate = ensureItem(map.gatePositions[4], 1224, 1)
  if firstGate then
    firstGate:setActionId(60161)
  end
  if secondGate then
    secondGate:setActionId(60162)
  end
  if thirdGate then
    thirdGate:setActionId(60163)
  end
  if rewardGate then
    rewardGate:setActionId(60164)
  end

  local bossLever = ensureItem(map.bossLeverPos, 1945, 1)
  if bossLever then
    bossLever:setActionId(60165)
  end

  local finalChest = ensureItem(map.finalChestPos, 1740, 1)
  if finalChest then
    finalChest:setActionId(60166)
  end

  ensureTeleport(map.returnHubPos, getReturnDestination())
  ensureTeleport(map.rewardReturnPos, getReturnDestination())
end

function onStartup()
  for _, routeKey in ipairs(LegacyTrial.routeOrder or {}) do
    local route = LegacyTrial.routes and LegacyTrial.routes[routeKey] or nil
    if route and route.map then
      buildRoute(route)
    end
  end

  print(string.format('[%s] Trials de legado carregadas para Goku, Vegeta, Piccolo, Android, Janemba e Shenron.', config.name))
  return true
end
local SHOP_EXTENDED_OPCODE = 201
local SHOP_OFFERS = {}
local SHOP_CALLBACKS = {}
local SHOP_CATEGORIES = nil
local SHOP_BUY_URL = "http://127.0.0.1/" -- can be empty
local SHOP_AD = { -- can be nil
  image = "https://i.imgur.com/A2kf6Gb.png",
  url = "http://127.0.0.1/",
  text = ""
}
local MAX_PACKET_SIZE = 50000

--[[ SQL TABLE

CREATE TABLE `shop_history` (
  `id` int(11) NOT NULL,
  `account` int(11) NOT NULL,
  `player` int(11) NOT NULL,
  `date` datetime NOT NULL,
  `title` varchar(100) NOT NULL,
  `cost` int(11) NOT NULL,
  `details` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

ALTER TABLE `shop_history`
  ADD PRIMARY KEY (`id`);
ALTER TABLE `shop_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

]]--

function init()
  --  print(json.encode(g_game.getLocalPlayer():getOutfit())) -- in console in otclient, will print current outfit and mount
  
  SHOP_CATEGORIES = {}

	local category1 = addCategory({
    type="item",
    item=ItemType(5952):getClientId(),
    count=100,
    name="Items"
  })
	local category2 = addCategory({
    type="item",
    item=ItemType(13010):getClientId(),
    count=1,
    name="Helmet"
  })
	local category3 = addCategory({
    type="item",
    item=ItemType(12965):getClientId(),
    count=1,
    name="Armor"
  })
	local category4 = addCategory({
    type="item",
    item=ItemType(12985):getClientId(),
    count=1,
    name="Legs"
  })
	local category5 = addCategory({
    type="item",
    item=ItemType(12967):getClientId(),
    count=1,
    name="Boots"
  })
	local category6 = addCategory({
    type="item",
  item=ItemType(13113):getClientId(),
    count=1,
    name="Vocations"
  })
	local category7 = addCategory({
    type="item",
    item=ItemType(13014):getClientId(),
    count=1,
    name="Weapons"
  })
	local category10 = addCategory({
    type="item",
    item=ItemType(3909):getClientId(),
    count=1,
    name="Itens de Casa"
  })
  
  -- ITEM
  category1.addItem(25, 13118, 1, "1 Damage Scroll", "Consumivel. Ao usar, libera +15% de dano permanente.")
  category1.addItem(3, 10308, 1, "1 Scroll 7 days vip", "ao abrir Ganha 7 dias de VIP.")
  category1.addItem(5, 13055, 1, "1 Scroll 15 days vip", "ao abrir Ganha 15 dias de VIP.")
  category1.addItem(10, 13056, 1, "1 Scroll 30 days vip", "ao abrir Ganha 30 dias de VIP.")
  category1.addItem(12, 13054, 1, "1 Acess Legendary Quest", "Access letter for quest legendary.")
  category1.addItem(20, 5091, 1, "1 Roulette Key Set VIP", "Used to roulette your VIP set.")
  category1.addItem(4, 7439, 1, "1 Stamina Potion", "Reset your stamina.")
  category1.addItem(8, 7440, 1, "1 Frag Remover", "Remove all your frags.")
  category1.addItem(10, 7443, 1, "1 Potion Double XP 2hr", "For 2 hours you have double XP.")
  
  -- Helmet
  category2.addItem(2, 12968, 1, "1 Piccolo Helmet", "Heals 1360 Health and 1550 Mana per second.")
  category2.addItem(4, 12990, 1, "1 Red Bandana", "Heals 450 Health and 600 Mana per second.")
  category2.addItem(6, 13010, 1, "1 Janemba Helmet", "Heals 2600 Health and 3000 Mana per second.")
  category2.addItem(7, 13050, 1, "1 Honor Bandana", "Heals 4050 Health and 4100 Mana per second.")
  category2.addItem(25, 13070, 1, "1 Golden Helmet", "Heals 6110 Health and 6250 Mana per second, +2 All Skills, +1% of Protect All.")
  
  -- Armor
  category3.addItem(3, 12969, 1, "1 Piccolo Armor", "Heals 1430 Health and 1650 Mana per second.")
  category3.addItem(5, 12984, 1, "1 Fusion Armor", "Heals 1900 Health and 2080 Mana per second.")
  category3.addItem(7, 13011, 1, "1 Janemba Armor", "Heals 2750 Health and 3100 Mana per second.")
  category3.addItem(8, 13051, 1, "1 Honor Armor", "Heals 4180 Health and 4220 Mana per second, +1% of Protect All.")
  category3.addItem(25, 13071, 1, "1 Golden Armor", "Heals 6180 Health and 6220 Mana per second, +2 All Skills, +1% of Protect All.")
  
  -- Legs
  category4.addItem(3, 12970, 1, "1 Piccolo Legs", "Heals 1330 Health and 1630 Mana per second.")
  category4.addItem(5, 12985, 1, "1 Fusion Legs", "Heals 1970 Health and 2180 Mana per second.")
  category4.addItem(7, 13012, 1, "1 janemba Legs", "Heals 2800 Health and 3050 Mana per second.")
  category4.addItem(8, 13052, 1, "1 Honor Legs", "Heals 4200 Health and 4120 Mana per second.")
  category4.addItem(25, 13072, 1, "1 Golden Legs", "Heals 6260 Health and 6220 Mana per second, +2 All Skills, +1% of Protect All.")

  -- Boots
  category5.addItem(2, 12971, 1, "1 Piccolo Boots", "Heals 1290 Health and 1330 Mana per second.")
  category5.addItem(4, 12986, 1, "1 Fusion Boots", "Heals 1960 Health and 2130 Mana per second.")
  category5.addItem(6, 13013, 1, "1 janemba Boots", "Heals 2760 Health and 2860 Mana per second, +1% of Protect All.")
  category5.addItem(7, 13053, 1, "1 Honor Boots", "Heals 3980 Health and 4300 Mana per second, +1% of Protect All.")
  category5.addItem(25, 13073, 1, "1 Golden Boots", "Heals 6180 Health and 6300 Mana per second, +2 All Skills, +1% of Protect All.")

  --Vocations
  category6.addItem(30, 13113, 1, "1 Vegetto Vocation Scroll", "Consumivel. Troca sua vocation para Vegetto.")
  category6.addItem(30, 13114, 1, "1 Shenron Vocation Scroll", "Consumivel. Troca sua vocation para Shenron.")
  category6.addItem(30, 13115, 1, "1 Kame Vocation Scroll", "Consumivel. Troca sua vocation para Kame.")
  category6.addItem(30, 13116, 1, "1 Zaiko Vocation Scroll", "Consumivel. Troca sua vocation para Zaiko.")
  category6.addItem(30, 13117, 1, "1 King Vegeta Vocation Scroll", "Consumivel. Troca sua vocation para King Vegeta.")
  category6.addItem(30, 13125, 1, "1 Android 8 Vocation Scroll", "Consumivel. Troca sua vocation para Android 8.")

  -- Weapons
  category7.addItem(20, 13122, 1, "1 Golden Ki", "90 atk, +2 Magic level, +5 distance skill.")
  category7.addItem(20, 13124, 1, "1 Glove", "90 atk, +2 Magic level, +5 glove skill.")
  category7.addItem(20, 13123, 1, "1 Sword", "90 atk, +2 Magic level, +5 sword skill.")

  -- HOUSE
  category10.addItem(6, 3910, 1, "1 Arvore de natal", "pode usar apenas em casa.")
  category10.addItem(4, 6115, 1, "1 Alcapao de armas", "pode usar apenas em casa.")
  category10.addItem(6, 11126, 1, "1 Alcapao de armas moderno", "pode usar apenas em casa.")
  category10.addItem(6, 8692, 1, "1 Lareira", "pode usar apenas em casa.")
  category10.addItem(3, 8692, 1, "1 Cadeira de diamante", "pode usar apenas em casa.")
  category10.addItem(8, 11133, 1, "1 Estatua de dragao", "pode usar apenas em casa.")
  category10.addItem(8, 11124, 1, "1 Boneco de neve", "pode usar apenas em casa.")
  category10.addItem(8, 11205, 1, "1 Trono medieval", "pode usar apenas em casa.")
end

function addCategory(data)
  data['offers'] = {}
  table.insert(SHOP_CATEGORIES, data)
  table.insert(SHOP_CALLBACKS, {})
  local index = #SHOP_CATEGORIES
  return {
    addItem = function(cost, itemId, count, title, description, callback)      
      if not callback then
        callback = defaultItemBuyAction
      end
      table.insert(SHOP_CATEGORIES[index]['offers'], {
        cost=cost,
        type="item",
        item=ItemType(itemId):getClientId(), -- displayed
        itemId=itemId,
        count=count,
        title=title,
        description=description
      })
      table.insert(SHOP_CALLBACKS[index], callback)
    end,
    addOutfit = function(cost, outfit, title, description, callback)
      if not callback then
        callback = defaultOutfitBuyAction
      end
      table.insert(SHOP_CATEGORIES[index]['offers'], {
        cost=cost,
        type="outfit",
        outfit=outfit,
        title=title,
        description=description
      })    
      table.insert(SHOP_CALLBACKS[index], callback)
    end,
    addImage = function(cost, image, title, description, callback)
      if not callback then
        callback = defaultImageBuyAction
      end
      table.insert(SHOP_CATEGORIES[index]['offers'], {
        cost=cost,
        type="image",
        image=image,
        title=title,
        description=description
      })
      table.insert(SHOP_CALLBACKS[index], callback)
    end
  }
end

function getPoints(player)
  local points = 0
  local resultId = db.storeQuery("SELECT `premium_points` FROM `accounts` WHERE `id` = " .. player:getAccountId())
  if resultId ~= false then
    points = result.getDataInt(resultId, "premium_points")
    result.free(resultId)
  end
  return points
end

function getStatus(player)
  local status = {
    ad = SHOP_AD,
    points = getPoints(player),
    buyUrl = SHOP_BUY_URL
  }
  return status
end

function sendJSON(player, action, data, forceStatus)
  local status = nil
  if not player:getStorageValue(1150001) or player:getStorageValue(1150001) + 10 < os.time() or forceStatus then
      status = getStatus(player)
  end
  player:setStorageValue(1150001, os.time())
  

  local buffer = json.encode({action = action, data = data, status = status})  
  local s = {}
  for i=1, #buffer, MAX_PACKET_SIZE do
     s[#s+1] = buffer:sub(i,i+MAX_PACKET_SIZE - 1)
  end
  local msg = NetworkMessage()
  if #s == 1 then
    msg:addByte(50)
    msg:addByte(SHOP_EXTENDED_OPCODE)
    msg:addString(s[1])
    msg:sendToPlayer(player)
    return  
  end
  -- split message if too big
  msg:addByte(50)
  msg:addByte(SHOP_EXTENDED_OPCODE)
  msg:addString("S" .. s[1])
  msg:sendToPlayer(player)
  for i=2,#s - 1 do
    msg = NetworkMessage()
    msg:addByte(50)
    msg:addByte(SHOP_EXTENDED_OPCODE)
    msg:addString("P" .. s[i])
    msg:sendToPlayer(player)
  end
  msg = NetworkMessage()
  msg:addByte(50)
  msg:addByte(SHOP_EXTENDED_OPCODE)
  msg:addString("E" .. s[#s])
  msg:sendToPlayer(player)
end

function sendMessage(player, title, msg, forceStatus)
  sendJSON(player, "message", {title=title, msg=msg}, forceStatus)
end

function onExtendedOpcode(player, opcode, buffer)
  if opcode ~= SHOP_EXTENDED_OPCODE then
    return false
  end
  local status, json_data = pcall(function() return json.decode(buffer) end)
  if not status then
    return false
  end

  local action = json_data['action']
  local data = json_data['data']
  if not action or not data then
    return false
  end

  if SHOP_CATEGORIES == nil then
    init()    
  end

  if action == 'init' then
    sendJSON(player, "categories", SHOP_CATEGORIES)
  elseif action == 'buy' then
    processBuy(player, data)
  elseif action == "history" then
    sendHistory(player)
  end
  return true
end

function processBuy(player, data)
  local categoryId = tonumber(data["category"])
  local offerId = tonumber(data["offer"])
  local offer = SHOP_CATEGORIES[categoryId]['offers'][offerId]
  local callback = SHOP_CALLBACKS[categoryId][offerId]
  if not offer or not callback or data["title"] ~= offer["title"] or data["cost"] ~= offer["cost"] then
    sendJSON(player, "categories", SHOP_CATEGORIES) -- refresh categories, maybe invalid
    return sendMessage(player, "Error!", "Invalid offer")      
  end
  local points = getPoints(player)
  if not offer['cost'] or offer['cost'] > points or points < 1 then
    return sendMessage(player, "Error!", "You don't have enough points to buy " .. offer['title'] .."!", true)    
  end
  local status = callback(player, offer)
  if status == true then    
    db.query("UPDATE `accounts` set `premium_points` = `premium_points` - " .. offer['cost'] .. " WHERE `id` = " .. player:getAccountId())
    db.asyncQuery("INSERT INTO `shop_history` (`account`, `player`, `date`, `title`, `cost`, `details`) VALUES ('" .. player:getAccountId() .. "', '" .. player:getGuid() .. "', NOW(), " .. db.escapeString(offer['title']) .. ", " .. db.escapeString(offer['cost']) .. ", " .. db.escapeString(json.encode(offer)) .. ")")
    return sendMessage(player, "Success!", "You bought " .. offer['title'] .."!", true)
  end
  if status == nil or status == false then
    status = "Unknown error while buying " .. offer['title']
  end
  sendMessage(player, "Error!", status)
end

function sendHistory(player)
  if player:getStorageValue(1150002) and player:getStorageValue(1150002) + 10 > os.time() then
    return -- min 10s delay
  end
  player:setStorageValue(1150002, os.time())
  
  local history = {}
	local resultId = db.storeQuery("SELECT * FROM `shop_history` WHERE `account` = " .. player:getAccountId() .. " order by `id` DESC")

	if resultId ~= false then
    repeat
      local details = result.getDataString(resultId, "details")
      local status, json_data = pcall(function() return json.decode(details) end)
      if not status then    
        json_data = {
          type = "image",
          title = result.getDataString(resultId, "title"),
          cost = result.getDataInt(resultId, "cost")
        }
      end
      table.insert(history, json_data)
      history[#history]["description"] = "Bought on " .. result.getDataString(resultId, "date") .. " for " .. result.getDataInt(resultId, "cost") .. " points."
    until not result.next(resultId)
    result.free(resultId)
	end
  
  sendJSON(player, "history", history)
end

-- BUY CALLBACKS
-- May be useful: print(json.encode(offer))

function defaultItemBuyAction(player, offer)
  -- todo: check if has capacity
  if player:addItem(offer["itemId"], offer["count"], false) then
    return true
  end
  return "Can't add item! Do you have enough space?"
end

function defaultOutfitBuyAction(player, offer)
  return "default outfit buy action is not implemented"
end

function defaultImageBuyAction(player, offer)
  return "default image buy action is not implemented"
end

function customImageBuyAction(player, offer)
  return "custom image buy action is not implemented. Offer: " .. offer['title']
end
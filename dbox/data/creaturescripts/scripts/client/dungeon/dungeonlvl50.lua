local config = {
    [50] = {level = 50, players = 2, money = 5000},
}

function onExtendedOpcode(player, opcode, buffer)
    local opcodeInfo = config[opcode]
    if not opcodeInfo then
        return
    end

    local levelDungeon = opcodeInfo.level
    local requiredPlayers = opcodeInfo.players
    local moneyForEnter = opcodeInfo.money

    local party = player:getParty()
    if not party then
        player:popupFYI("You are not in a party.")
        return
    end

    local leader = party:getLeader()

    if player ~= leader then
        player:popupFYI("Only the party leader can initiate the dungeon.")
        return
    end

    local allParty = {}
    local members = party:getMembers()
    local count = party:getMemberCount()

    for _, member in ipairs(members) do
        table.insert(allParty, member)
        -- print("Member's name: " .. member:getName())
    end

    count = count + 1

    table.insert(allParty, leader)

    if count <= requiredPlayers then
        for _, partyMember in ipairs(allParty) do
            if partyMember:getMoney() >= moneyForEnter then
                partyMember:popupFYI("You have 5 minutes to complete the dungeon.")
            else
                partyMember:popupFYI("Some member of the party is without the necessary amount to enter the Dungeon.")
            end
        end
    else
        leader:popupFYI("Incorrect number of players in the party. Required: 1 to ".. requiredPlayers .. " players, Current: " .. count .. ".")
    end

end

local storageValues = {
    2000, 2001, -- Classic Set
    2002, 2003, -- Green Gun
    2004, 2005, -- Jin Sword
    2006, 2007, -- White Glove
    2008, 2009,  -- Jr Set
    2010, 2011,  -- Goku Set
    2012, 2013,  -- Piccolo Set
    2014, 2015,  -- Fusion Armor
    2016, 2017,  -- Fusion Part2
    2018, 2019,  -- Red Bandana
    2020, 2021,  -- Strong Arms
    2022, 2023,  -- Janemba Set
    2024, 2025,  -- Super Weapons
    2026, 2027,  -- Set Honor
    2028, 2029,  -- Set Legendary
    2030, 2031,  -- Stars
    2032, 2033,  -- Supreme arms
    2042, 2043,  -- Kaioh Annex
    2044, 2045,  -- Snake Way Trial
    2046, 2047,  -- Kaioh Training
}

function onLogin(player)
    for _, storage in ipairs(storageValues) do
        if player:getStorageValue(storage) < 1 then
            player:setStorageValue(storage, 1)
        end
    end
    return true
end
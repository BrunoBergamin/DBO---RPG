local vocationOutfits = {
    [1] = 5,    -- Goku
    [10] = 79,    -- Goku Reborn

    [20] = 83,    -- Vegeta
    [30] = 90,    -- Vegeta Reborn

    [40] = 97,    -- Piccolo
    [50] = 102,    -- Piccolo Reborn

    [60] = 110,    -- C17
    [70] = 114,    -- C17 Reborn

    [80] = 124,    -- C18
    [90] = 124,    -- C18 Reborn

    [100] = 133,    -- Janemba
    [110] = 134,    -- Janemba Reborn

    [120] = 146,    -- Freeza
    [130] = 147,    -- Freeza Reborn

    [140] = 156,    -- Cooler
    [150] = 159,    -- Cooler Reborn

    [160] = 167,    -- Cell
    [170] = 167,    -- Cell Reborn

    [180] = 174,    -- Gohan
    [190] = 193,    -- Gohan Reborn

    [200] = 215,    -- Trunks
    [210] = 220,    -- Trunks Reborn

    [220] = 229,    -- Boo
    [230] = 229,    -- Boo Reborn

    [240] = 241,    -- Dende
    [250] = 245,    -- Dende Reborn

    [260] = 252,    -- Broly
    [270] = 257,    -- Broly Reborn

    [280] = 272,    -- Uub
    [290] = 274,    -- Uub Reborn

    [300] = 281,    -- Tsuful
    [301] = 282,    -- Tsuful
    [302] = 283,    -- Tsuful
    [303] = 284,    -- Tsuful
    [304] = 285,    -- Tsuful
    [310] = 286,    -- Tsuful Reborn
    [311] = 287,    -- Tsuful Reborn
    [312] = 288,    -- Tsuful Reborn
    [313] = 289,    -- Tsuful Reborn
    [314] = 291,    -- Tsuful Reborn
    [315] = 292,    -- Tsuful Reborn
    [316] = 293,    -- Tsuful Reborn

    [320] = 294,    -- Bardock
    [321] = 296,    -- Bardock
    [322] = 297,    -- Bardock
    [323] = 298,    -- Bardock
    [324] = 299,    -- Bardock
    [330] = 299,    -- Bardock Reborn
    [331] = 300,    -- Bardock Reborn
    [332] = 301,    -- Bardock Reborn
    [333] = 302,    -- Bardock Reborn
    [334] = 303,    -- Bardock Reborn
    [335] = 304,    -- Bardock Reborn
    [336] = 306,    -- Bardock Reborn

    [340] = 307,    -- Kuririn
    [350] = 310,    -- Kuririn Reborn

    [360] = 317,    -- Pan
    [370] = 319,    -- Pan Reborn

    [380] = 328,    -- Shenron
    [390] = 334,    -- Shenron Reborn

    [400] = 341,    -- Kame
    [410] = 346,    -- Kame Reborn

    [420] = 362,    -- Vegetto
    [430] = 362,    -- Vegetto Reborn

    [440] = 373,    -- Zaiko
    [450] = 378,    -- Zaiko Reborn

    [460] = 386,    -- King
    [470] = 391,    -- King Reborn

    [480] = 422,    -- King
    [490] = 427,    -- King Reborn
}

function onLogin(player)
    local vocationId = player:getVocation():getId()

    if vocationOutfits[vocationId] then
        local outfitId = vocationOutfits[vocationId]
        player:setOutfit({lookType = outfitId})
    end

    return true
end

local storage = 8546
local time = 1.0

local transformations = {
    -- Goku Normal
    [2] = { level = 1, newVocation = 1, lookType = 5, effect = 3 },
    [3] = { level = 1, newVocation = 1, lookType = 5, effect = 3 },
    [4] = { level = 1, newVocation = 1, lookType = 5, effect = 3 },
    [5] = { level = 1, newVocation = 1, lookType = 5, effect = 3 },
	-- Goku Reborn
    [11] = { level = 1, newVocation = 10, lookType = 79, effect = 3 },
    [12] = { level = 1, newVocation = 10, lookType = 79, effect = 3 },
    [13] = { level = 1, newVocation = 10, lookType = 79, effect = 3 },
    [14] = { level = 1, newVocation = 10, lookType = 79, effect = 3 },
    [15] = { level = 1, newVocation = 10, lookType = 79, effect = 3 },
    [16] = { level = 1, newVocation = 10, lookType = 79, effect = 3 },

    -- Vegeta Normal
    [21] = { level = 1, newVocation = 20, lookType = 83, effect = 3 },
    [22] = { level = 1, newVocation = 20, lookType = 83, effect = 3 },
    [23] = { level = 1, newVocation = 20, lookType = 83, effect = 3 },
    [24] = { level = 1, newVocation = 20, lookType = 83, effect = 3 },
    -- Vegeta Reborn
    [31] = { level = 1, newVocation = 30, lookType = 90, effect = 3 },
    [32] = { level = 1, newVocation = 30, lookType = 90, effect = 3 },
    [33] = { level = 1, newVocation = 30, lookType = 90, effect = 3 },
    [34] = { level = 1, newVocation = 30, lookType = 90, effect = 3 },
    [35] = { level = 1, newVocation = 30, lookType = 90, effect = 3 },
    [36] = { level = 1, newVocation = 30, lookType = 90, effect = 3 },

    -- Piccolo Normal
    [41] = { level = 1, newVocation = 40, lookType = 97, effect = 3 },
    [42] = { level = 1, newVocation = 40, lookType = 97, effect = 3 },
    [43] = { level = 1, newVocation = 40, lookType = 97, effect = 3 },
    [44] = { level = 1, newVocation = 40, lookType = 97, effect = 3 },
    -- Piccolo Reborn
    [51] = { level = 1, newVocation = 50, lookType = 102, effect = 3 },
    [52] = { level = 1, newVocation = 50, lookType = 102, effect = 3 },
    [53] = { level = 1, newVocation = 50, lookType = 102, effect = 3 },
    [54] = { level = 1, newVocation = 50, lookType = 102, effect = 3 },
    [55] = { level = 1, newVocation = 50, lookType = 102, effect = 3 },
    [56] = { level = 1, newVocation = 50, lookType = 102, effect = 3 },

    -- C17 Normal
    [61] = { level = 1, newVocation = 60, lookType = 110, effect = 3 },
    [62] = { level = 1, newVocation = 60, lookType = 110, effect = 3 },
    [63] = { level = 1, newVocation = 60, lookType = 110, effect = 3 },
    [64] = { level = 1, newVocation = 60, lookType = 110, effect = 3 },
    -- C17 Reborn
    [71] = { level = 1, newVocation = 70, lookType = 114, effect = 3 },
    [72] = { level = 1, newVocation = 70, lookType = 114, effect = 3 },
    [73] = { level = 1, newVocation = 70, lookType = 114, effect = 3 },
    [74] = { level = 1, newVocation = 70, lookType = 114, effect = 3 },
    [75] = { level = 1, newVocation = 70, lookType = 114, effect = 3 },
    [76] = { level = 1, newVocation = 70, lookType = 114, effect = 3 },

    -- C18 Normal
    [81] = { level = 1, newVocation = 80, lookType = 124, effect = 3 },
    [82] = { level = 1, newVocation = 80, lookType = 124, effect = 3 },
    [83] = { level = 1, newVocation = 80, lookType = 124, effect = 3 },
    [84] = { level = 1, newVocation = 80, lookType = 124, effect = 3 },
    -- C18 Reborn
    [91] = { level = 1, newVocation = 90, lookType = 124, effect = 3 },
    [92] = { level = 1, newVocation = 90, lookType = 124, effect = 3 },
    [93] = { level = 1, newVocation = 90, lookType = 124, effect = 3 },
    [94] = { level = 1, newVocation = 90, lookType = 124, effect = 3 },
    [95] = { level = 1, newVocation = 90, lookType = 124, effect = 3 },
    [96] = { level = 1, newVocation = 90, lookType = 124, effect = 3 },

    -- Janemba Normal
    [101] = { level = 1, newVocation = 100, lookType = 133, effect = 3 },
    [102] = { level = 1, newVocation = 100, lookType = 133, effect = 3 },
    [103] = { level = 1, newVocation = 100, lookType = 133, effect = 3 },
    [104] = { level = 1, newVocation = 100, lookType = 133, effect = 3 },
    -- Janemba Reborn
    [111] = { level = 1, newVocation = 110, lookType = 134, effect = 3 },
    [112] = { level = 1, newVocation = 110, lookType = 134, effect = 3 },
    [113] = { level = 1, newVocation = 110, lookType = 134, effect = 3 },
    [114] = { level = 1, newVocation = 110, lookType = 134, effect = 3 },
    [115] = { level = 1, newVocation = 110, lookType = 134, effect = 3 },
    [116] = { level = 1, newVocation = 110, lookType = 134, effect = 3 },

    -- Freeza Normal
    [121] = { level = 1, newVocation = 120, lookType = 146, effect = 3 },
    [122] = { level = 1, newVocation = 120, lookType = 146, effect = 3 },
    [123] = { level = 1, newVocation = 120, lookType = 146, effect = 3 },
    [124] = { level = 1, newVocation = 120, lookType = 146, effect = 3 },
    -- Freeza Reborn
    [131] = { level = 1, newVocation = 130, lookType = 147, effect = 3 },
    [132] = { level = 1, newVocation = 130, lookType = 147, effect = 3 },
    [133] = { level = 1, newVocation = 130, lookType = 147, effect = 3 },
    [134] = { level = 1, newVocation = 130, lookType = 147, effect = 3 },
    [135] = { level = 1, newVocation = 130, lookType = 147, effect = 3 },
    [136] = { level = 1, newVocation = 130, lookType = 147, effect = 3 },

    -- Cooler Normal
    [141] = { level = 1, newVocation = 140, lookType = 156, effect = 3 },
    [142] = { level = 1, newVocation = 140, lookType = 156, effect = 3 },
    [143] = { level = 1, newVocation = 140, lookType = 156, effect = 3 },
    [144] = { level = 1, newVocation = 140, lookType = 156, effect = 3 },
    -- Cooler Reborn
    [151] = { level = 1, newVocation = 150, lookType = 159, effect = 3 },
    [152] = { level = 1, newVocation = 150, lookType = 159, effect = 3 },
    [153] = { level = 1, newVocation = 150, lookType = 159, effect = 3 },
    [154] = { level = 1, newVocation = 150, lookType = 159, effect = 3 },
    [155] = { level = 1, newVocation = 150, lookType = 159, effect = 3 },
    [156] = { level = 1, newVocation = 150, lookType = 159, effect = 3 },

    -- Cell Normal
    [161] = { level = 1, newVocation = 160, lookType = 167, effect = 3 },
    [162] = { level = 1, newVocation = 160, lookType = 167, effect = 3 },
    [163] = { level = 1, newVocation = 160, lookType = 167, effect = 3 },
    [164] = { level = 1, newVocation = 160, lookType = 167, effect = 3 },
    -- Cell Reborn
    [171] = { level = 1, newVocation = 170, lookType = 167, effect = 3 },
    [172] = { level = 1, newVocation = 170, lookType = 167, effect = 3 },
    [173] = { level = 1, newVocation = 170, lookType = 167, effect = 3 },
    [174] = { level = 1, newVocation = 170, lookType = 167, effect = 3 },
    [175] = { level = 1, newVocation = 170, lookType = 167, effect = 3 },
    [176] = { level = 1, newVocation = 170, lookType = 167, effect = 3 },

    -- Gohan Normal
    [181] = { level = 1, newVocation = 180, lookType = 174, effect = 3 },
    [182] = { level = 1, newVocation = 180, lookType = 174, effect = 3 },
    [183] = { level = 1, newVocation = 180, lookType = 174, effect = 3 },
    [184] = { level = 1, newVocation = 180, lookType = 174, effect = 3 },
    -- Gohan Reborn
    [191] = { level = 1, newVocation = 190, lookType = 193, effect = 3 },
    [192] = { level = 1, newVocation = 190, lookType = 193, effect = 3 },
    [193] = { level = 1, newVocation = 190, lookType = 193, effect = 3 },
    [194] = { level = 1, newVocation = 190, lookType = 193, effect = 3 },
    [195] = { level = 1, newVocation = 190, lookType = 193, effect = 3 },
    [196] = { level = 1, newVocation = 190, lookType = 193, effect = 3 },

    -- Trunks Normal
    [201] = { level = 1, newVocation = 200, lookType = 215, effect = 3 },
    [202] = { level = 1, newVocation = 200, lookType = 215, effect = 3 },
    [203] = { level = 1, newVocation = 200, lookType = 215, effect = 3 },
    [204] = { level = 1, newVocation = 200, lookType = 215, effect = 3 },
    -- Trunks Reborn
    [211] = { level = 1, newVocation = 210, lookType = 220, effect = 3 },
    [212] = { level = 1, newVocation = 210, lookType = 220, effect = 3 },
    [213] = { level = 1, newVocation = 210, lookType = 220, effect = 3 },
    [214] = { level = 1, newVocation = 210, lookType = 220, effect = 3 },
    [215] = { level = 1, newVocation = 210, lookType = 220, effect = 3 },
    [216] = { level = 1, newVocation = 210, lookType = 220, effect = 3 },

    -- Boo Normal
    [221] = { level = 1, newVocation = 220, lookType = 229, effect = 3 },
    [222] = { level = 1, newVocation = 220, lookType = 229, effect = 3 },
    [223] = { level = 1, newVocation = 220, lookType = 229, effect = 3 },
    [224] = { level = 1, newVocation = 220, lookType = 229, effect = 3 },
    -- Boo Reborn
    [231] = { level = 1, newVocation = 230, lookType = 229, effect = 3 },
    [232] = { level = 1, newVocation = 230, lookType = 229, effect = 3 },
    [233] = { level = 1, newVocation = 230, lookType = 229, effect = 3 },
    [234] = { level = 1, newVocation = 230, lookType = 229, effect = 3 },
    [235] = { level = 1, newVocation = 230, lookType = 229, effect = 3 },
    [236] = { level = 1, newVocation = 230, lookType = 229, effect = 3 },

    -- Dende Normal
    [241] = { level = 1, newVocation = 240, lookType = 241, effect = 3 },
    [242] = { level = 1, newVocation = 240, lookType = 241, effect = 3 },
    [243] = { level = 1, newVocation = 240, lookType = 241, effect = 3 },
    [244] = { level = 1, newVocation = 240, lookType = 241, effect = 3 },
    -- Dende Reborn
    [251] = { level = 1, newVocation = 250, lookType = 245, effect = 3 },
    [252] = { level = 1, newVocation = 250, lookType = 245, effect = 3 },
    [253] = { level = 1, newVocation = 250, lookType = 245, effect = 3 },
    [254] = { level = 1, newVocation = 250, lookType = 245, effect = 3 },
    [255] = { level = 1, newVocation = 250, lookType = 245, effect = 3 },
    [256] = { level = 1, newVocation = 250, lookType = 245, effect = 3 },

    -- Broly Normal
    [261] = { level = 1, newVocation = 260, lookType = 252, effect = 3 },
    [262] = { level = 1, newVocation = 260, lookType = 252, effect = 3 },
    [263] = { level = 1, newVocation = 260, lookType = 252, effect = 3 },
    [264] = { level = 1, newVocation = 260, lookType = 252, effect = 3 },
    -- Broly Reborn
    [271] = { level = 1, newVocation = 270, lookType = 257, effect = 3 },
    [272] = { level = 1, newVocation = 270, lookType = 257, effect = 3 },
    [273] = { level = 1, newVocation = 270, lookType = 257, effect = 3 },
    [274] = { level = 1, newVocation = 270, lookType = 257, effect = 3 },
    [275] = { level = 1, newVocation = 270, lookType = 257, effect = 3 },
    [276] = { level = 1, newVocation = 270, lookType = 257, effect = 3 },

    -- Uub Normal
    [281] = { level = 1, newVocation = 280, lookType = 272, effect = 3 },
    [282] = { level = 1, newVocation = 280, lookType = 272, effect = 3 },
    [283] = { level = 1, newVocation = 280, lookType = 272, effect = 3 },
    [284] = { level = 1, newVocation = 280, lookType = 272, effect = 3 },
    -- Uub Reborn
    [291] = { level = 1, newVocation = 290, lookType = 274, effect = 3 },
    [292] = { level = 1, newVocation = 290, lookType = 274, effect = 3 },
    [293] = { level = 1, newVocation = 290, lookType = 274, effect = 3 },
    [294] = { level = 1, newVocation = 290, lookType = 274, effect = 3 },
    [295] = { level = 1, newVocation = 290, lookType = 274, effect = 3 },
    [296] = { level = 1, newVocation = 290, lookType = 274, effect = 3 },

    -- Tsuful Normal
    [301] = { level = 1, newVocation = 300, lookType = 281, effect = 3 },
    [302] = { level = 1, newVocation = 300, lookType = 281, effect = 3 },
    [303] = { level = 1, newVocation = 300, lookType = 281, effect = 3 },
    [304] = { level = 1, newVocation = 300, lookType = 281, effect = 3 },
    -- Tsuful Reborn
    [311] = { level = 1, newVocation = 310, lookType = 286, effect = 3 },
    [312] = { level = 1, newVocation = 310, lookType = 286, effect = 3 },
    [313] = { level = 1, newVocation = 310, lookType = 286, effect = 3 },
    [314] = { level = 1, newVocation = 310, lookType = 286, effect = 3 },
    [315] = { level = 1, newVocation = 310, lookType = 286, effect = 3 },
    [316] = { level = 1, newVocation = 310, lookType = 286, effect = 3 },

    -- Bardock Normal
    [321] = { level = 1, newVocation = 320, lookType = 294, effect = 3 },
    [322] = { level = 1, newVocation = 320, lookType = 294, effect = 3 },
    [323] = { level = 1, newVocation = 320, lookType = 294, effect = 3 },
    [324] = { level = 1, newVocation = 320, lookType = 294, effect = 3 },
    -- Bardock Reborn
    [331] = { level = 1, newVocation = 330, lookType = 299, effect = 3 },
    [332] = { level = 1, newVocation = 330, lookType = 299, effect = 3 },
    [333] = { level = 1, newVocation = 330, lookType = 299, effect = 3 },
    [334] = { level = 1, newVocation = 330, lookType = 299, effect = 3 },
    [335] = { level = 1, newVocation = 330, lookType = 299, effect = 3 },
    [336] = { level = 1, newVocation = 330, lookType = 299, effect = 3 },

    -- Kuririn Normal
    [341] = { level = 1, newVocation = 340, lookType = 307, effect = 3 },
    [342] = { level = 1, newVocation = 340, lookType = 307, effect = 3 },
    [343] = { level = 1, newVocation = 340, lookType = 307, effect = 3 },
    [344] = { level = 1, newVocation = 340, lookType = 307, effect = 3 },
    -- Kuririn Reborn
    [351] = { level = 1, newVocation = 350, lookType = 310, effect = 3 },
    [352] = { level = 1, newVocation = 350, lookType = 310, effect = 3 },
    [353] = { level = 1, newVocation = 350, lookType = 310, effect = 3 },
    [354] = { level = 1, newVocation = 350, lookType = 310, effect = 3 },
    [355] = { level = 1, newVocation = 350, lookType = 310, effect = 3 },
    [356] = { level = 1, newVocation = 350, lookType = 310, effect = 3 },

    -- Pan Normal
    [361] = { level = 1, newVocation = 360, lookType = 317, effect = 3 },
    [362] = { level = 1, newVocation = 360, lookType = 317, effect = 3 },
    [363] = { level = 1, newVocation = 360, lookType = 317, effect = 3 },
    [364] = { level = 1, newVocation = 360, lookType = 317, effect = 3 },
    -- Pan Reborn
    [371] = { level = 1, newVocation = 370, lookType = 319, effect = 3 },
    [372] = { level = 1, newVocation = 370, lookType = 319, effect = 3 },
    [373] = { level = 1, newVocation = 370, lookType = 319, effect = 3 },
    [374] = { level = 1, newVocation = 370, lookType = 319, effect = 3 },
    [375] = { level = 1, newVocation = 370, lookType = 319, effect = 3 },
    [376] = { level = 1, newVocation = 370, lookType = 319, effect = 3 },

    -- Shenron Normal
    [381] = { level = 1, newVocation = 380, lookType = 328, effect = 3 },
    [382] = { level = 1, newVocation = 380, lookType = 328, effect = 3 },
    [383] = { level = 1, newVocation = 380, lookType = 328, effect = 3 },
    [384] = { level = 1, newVocation = 380, lookType = 328, effect = 3 },
    -- Shenron Reborn
    [391] = { level = 1, newVocation = 390, lookType = 334, effect = 3 },
    [392] = { level = 1, newVocation = 390, lookType = 334, effect = 3 },
    [393] = { level = 1, newVocation = 390, lookType = 334, effect = 3 },
    [394] = { level = 1, newVocation = 390, lookType = 334, effect = 3 },
    [395] = { level = 1, newVocation = 390, lookType = 334, effect = 3 },
    [396] = { level = 1, newVocation = 390, lookType = 334, effect = 3 },

    -- Kame Normal
    [401] = { level = 1, newVocation = 400, lookType = 341, effect = 3 },
    [402] = { level = 1, newVocation = 400, lookType = 341, effect = 3 },
    [403] = { level = 1, newVocation = 400, lookType = 341, effect = 3 },
    [404] = { level = 1, newVocation = 400, lookType = 341, effect = 3 },
    -- Kame Reborn
    [411] = { level = 1, newVocation = 410, lookType = 346, effect = 3 },
    [412] = { level = 1, newVocation = 410, lookType = 346, effect = 3 },
    [413] = { level = 1, newVocation = 410, lookType = 346, effect = 3 },
    [414] = { level = 1, newVocation = 410, lookType = 346, effect = 3 },
    [415] = { level = 1, newVocation = 410, lookType = 346, effect = 3 },
    [416] = { level = 1, newVocation = 410, lookType = 346, effect = 3 },

    -- Vegetto Normal
    [421] = { level = 1, newVocation = 420, lookType = 362, effect = 3 },
    [422] = { level = 1, newVocation = 420, lookType = 362, effect = 3 },
    [423] = { level = 1, newVocation = 420, lookType = 362, effect = 3 },
    [424] = { level = 1, newVocation = 420, lookType = 362, effect = 3 },
    -- Vegetto Reborn
    [431] = { level = 1, newVocation = 430, lookType = 362, effect = 3 },
    [432] = { level = 1, newVocation = 430, lookType = 362, effect = 3 },
    [433] = { level = 1, newVocation = 430, lookType = 362, effect = 3 },
    [434] = { level = 1, newVocation = 430, lookType = 362, effect = 3 },
    [435] = { level = 1, newVocation = 430, lookType = 362, effect = 3 },
    [436] = { level = 1, newVocation = 430, lookType = 362, effect = 3 },

    -- Zaiko Normal
    [441] = { level = 1, newVocation = 440, lookType = 373, effect = 3 },
    [442] = { level = 1, newVocation = 440, lookType = 373, effect = 3 },
    [443] = { level = 1, newVocation = 440, lookType = 373, effect = 3 },
    [444] = { level = 1, newVocation = 440, lookType = 373, effect = 3 },
    -- Zaiko Reborn
    [451] = { level = 1, newVocation = 450, lookType = 378, effect = 3 },
    [452] = { level = 1, newVocation = 450, lookType = 378, effect = 3 },
    [453] = { level = 1, newVocation = 450, lookType = 378, effect = 3 },
    [454] = { level = 1, newVocation = 450, lookType = 378, effect = 3 },
    [455] = { level = 1, newVocation = 450, lookType = 378, effect = 3 },
    [456] = { level = 1, newVocation = 450, lookType = 378, effect = 3 },

    -- King Normal
    [461] = { level = 1, newVocation = 460, lookType = 386, effect = 3 },
    [462] = { level = 1, newVocation = 460, lookType = 386, effect = 3 },
    [463] = { level = 1, newVocation = 460, lookType = 386, effect = 3 },
    [464] = { level = 1, newVocation = 460, lookType = 386, effect = 3 },
    -- King Reborn
    [471] = { level = 1, newVocation = 470, lookType = 391, effect = 3 },
    [472] = { level = 1, newVocation = 470, lookType = 391, effect = 3 },
    [473] = { level = 1, newVocation = 470, lookType = 391, effect = 3 },
    [474] = { level = 1, newVocation = 470, lookType = 391, effect = 3 },
    [475] = { level = 1, newVocation = 470, lookType = 391, effect = 3 },
    [476] = { level = 1, newVocation = 470, lookType = 391, effect = 3 },

    -- C8
    [481] = { level = 1, newVocation = 460, lookType = 422, effect = 3 },
    [482] = { level = 1, newVocation = 460, lookType = 422, effect = 3 },
    [483] = { level = 1, newVocation = 460, lookType = 422, effect = 3 },
    [484] = { level = 1, newVocation = 460, lookType = 422, effect = 3 },
    -- C8
    [491] = { level = 1, newVocation = 470, lookType = 427, effect = 3 },
    [492] = { level = 1, newVocation = 470, lookType = 427, effect = 3 },
    [493] = { level = 1, newVocation = 470, lookType = 427, effect = 3 },
    [494] = { level = 1, newVocation = 470, lookType = 427, effect = 3 },
    [495] = { level = 1, newVocation = 470, lookType = 427, effect = 3 },
    [496] = { level = 1, newVocation = 470, lookType = 427, effect = 3 },
}

function onSay(player, words, param)

    local vocationId = player:getVocation():getId()
    local transformation = transformations[vocationId]

    if not transformation then
        player:sendTextMessage(MESSAGE_STATUS_SMALL, "Can't revert.")
        return false
    end
	
	if player:getExhaustion(storage) <= 0 then
		player:setExhaustion(storage, time)
		if player:getLevel() >= transformation.level then
			player:setVocation(transformation.newVocation)
			player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "You reversed!")
			player:say("revert!!")
			player:setOutfitLookType(transformation.lookType)
			player:getPosition():sendMagicEffect(transformation.effect)
            if DboSystem then
                DboSystem.setTransformed(player, false)
                DboSystem.syncPlayer(player)
            end
		else
			player:sendTextMessage(MESSAGE_STATUS_WARNING, "You need the level " .. transformation.level .. " to revert.")
		end
	else
		player:sendTextMessage(MESSAGE_STATUS_SMALL,'You are exausted.')
		return false
	end
    return false
end

local transformations = {
    -- Goku Normal
    [1] = { level = 50, newVocation = 2, lookType = 6, effect = 71 },
    [2] = { level = 100, newVocation = 3, lookType = 7, effect = 73 },
    [3] = { level = 150, newVocation = 4, lookType = 80, effect = 73 },
    [4] = { level = 200, newVocation = 5, lookType = 78, effect = 73 },
	-- Goku Reborn
	[10] = { level = 50, newVocation = 11, lookType = 77, effect = 73 },
	[11] = { level = 100, newVocation = 12, lookType = 82, effect = 73 },
	[12] = { level = 150, newVocation = 13, lookType = 60, effect = 80 },
	[13] = { level = 200, newVocation = 14, lookType = 11, effect = 71 },
	[14] = { level = 400, newVocation = 15, lookType = 12, effect = 74 },
	[15] = { level = 600, newVocation = 16, lookType = 15, effect = 80 },

	-- Vegeta Normal
    [20] = { level = 50, newVocation = 21, lookType = 84, effect = 128 },
    [21] = { level = 100, newVocation = 22, lookType = 85, effect = 73 },
    [22] = { level = 150, newVocation = 23, lookType = 86, effect = 75 },
    [23] = { level = 200, newVocation = 24, lookType = 88, effect = 73 },
	-- Vegeta Reborn
	[30] = { level = 50, newVocation = 31, lookType = 91, effect = 73 },
	[31] = { level = 100, newVocation = 32, lookType = 92, effect = 73 },
	[32] = { level = 150, newVocation = 33, lookType = 93, effect = 80 },
	[33] = { level = 200, newVocation = 34, lookType = 95, effect = 75 },
	[34] = { level = 400, newVocation = 35, lookType = 94, effect = 75 },
	[35] = { level = 600, newVocation = 36, lookType = 96, effect = 74 },

	-- Piccolo Normal
	[40] = { level = 50, newVocation = 41, lookType = 98, effect = 81 },
	[41] = { level = 100, newVocation = 42, lookType = 99, effect = 128 },
	[42] = { level = 150, newVocation = 43, lookType = 100, effect = 81 },
	[43] = { level = 200, newVocation = 44, lookType = 101, effect = 81 },
	-- Piccolo Reborn
	[50] = { level = 50, newVocation = 51, lookType = 103, effect = 81 },
	[51] = { level = 100, newVocation = 52, lookType = 104, effect = 81 },
	[52] = { level = 150, newVocation = 53, lookType = 106, effect = 81 },
	[53] = { level = 200, newVocation = 54, lookType = 107, effect = 81 },
	[54] = { level = 400, newVocation = 55, lookType = 108, effect = 81 },
	[55] = { level = 600, newVocation = 56, lookType = 109, effect = 81 },

	-- C17 Normal
	[60] = { level = 50, newVocation = 61, lookType = 111, effect = 75 },
	[61] = { level = 100, newVocation = 62, lookType = 112, effect = 128 },
	[62] = { level = 150, newVocation = 63, lookType = 113, effect = 75 },
	[63] = { level = 200, newVocation = 64, lookType = 115, effect = 75 },
	-- C17 Reborn
	[70] = { level = 50, newVocation = 71, lookType = 116, effect = 75 },
	[71] = { level = 100, newVocation = 72, lookType = 117, effect = 75 },
	[72] = { level = 150, newVocation = 73, lookType = 119, effect = 75 },
	[73] = { level = 200, newVocation = 74, lookType = 120, effect = 75 },
	[74] = { level = 400, newVocation = 75, lookType = 122, effect = 75 },
	[75] = { level = 600, newVocation = 76, lookType = 118, effect = 75 },

	-- C18 Normal
	[80] = { level = 50, newVocation = 81, lookType = 125, effect = 75 },
	[81] = { level = 100, newVocation = 82, lookType = 126, effect = 128 },
	[82] = { level = 150, newVocation = 83, lookType = 127, effect = 75 },
	[83] = { level = 200, newVocation = 84, lookType = 128, effect = 75 },
	-- C18 Reborn
	[90] = { level = 50, newVocation = 91, lookType = 126, effect = 128 },
	[91] = { level = 100, newVocation = 92, lookType = 127, effect = 75 },
	[92] = { level = 150, newVocation = 93, lookType = 128, effect = 75 },
	[93] = { level = 200, newVocation = 94, lookType = 129, effect = 75 },
	[94] = { level = 400, newVocation = 95, lookType = 130, effect = 75 },
	[95] = { level = 600, newVocation = 96, lookType = 131, effect = 75 },

	-- Janemba Normal
	[100] = { level = 50, newVocation = 101, lookType = 134, effect = 75 },
	[101] = { level = 100, newVocation = 102, lookType = 135, effect = 128 },
	[102] = { level = 150, newVocation = 103, lookType = 136, effect = 75 },
	[103] = { level = 200, newVocation = 104, lookType = 137, effect = 75 },
	-- Janemba Reborn
	[110] = { level = 50, newVocation = 111, lookType = 135, effect = 128 },
	[111] = { level = 100, newVocation = 112, lookType = 136, effect = 75 },
	[112] = { level = 150, newVocation = 113, lookType = 137, effect = 75 },
	[113] = { level = 200, newVocation = 114, lookType = 138, effect = 75 },
	[114] = { level = 400, newVocation = 115, lookType = 139, effect = 75 },
	[115] = { level = 600, newVocation = 116, lookType = 140, effect = 75 },

	-- Freeza Normal
	[120] = { level = 50, newVocation = 121, lookType = 147, effect = 72 },
	[121] = { level = 100, newVocation = 122, lookType = 148, effect = 72 },
	[122] = { level = 150, newVocation = 123, lookType = 149, effect = 72 },
	[123] = { level = 200, newVocation = 124, lookType = 150, effect = 72 },
	-- Freeza Reborn
	[130] = { level = 50, newVocation = 131, lookType = 150, effect = 72 },
	[131] = { level = 100, newVocation = 132, lookType = 151, effect = 72 },
	[132] = { level = 150, newVocation = 133, lookType = 152, effect = 72 },
	[133] = { level = 200, newVocation = 134, lookType = 153, effect = 72 },
	[134] = { level = 400, newVocation = 135, lookType = 154, effect = 72 },
	[135] = { level = 600, newVocation = 136, lookType = 155, effect = 72 },

	-- Cooler Normal
	[140] = { level = 50, newVocation = 141, lookType = 158, effect = 72 },
	[141] = { level = 100, newVocation = 142, lookType = 159, effect = 72 },
	[142] = { level = 150, newVocation = 143, lookType = 160, effect = 72 },
	[143] = { level = 200, newVocation = 144, lookType = 161, effect = 72 },
	-- Cooler Reborn
	[150] = { level = 50, newVocation = 151, lookType = 160, effect = 72 },
	[151] = { level = 100, newVocation = 152, lookType = 161, effect = 72 },
	[152] = { level = 150, newVocation = 153, lookType = 162, effect = 72 },
	[153] = { level = 200, newVocation = 154, lookType = 163, effect = 72 },
	[154] = { level = 400, newVocation = 155, lookType = 164, effect = 72 },
	[155] = { level = 600, newVocation = 156, lookType = 166, effect = 72 },

	-- Cell Normal
	[160] = { level = 50, newVocation = 161, lookType = 168, effect = 81 },
	[161] = { level = 100, newVocation = 162, lookType = 169, effect = 81 },
	[162] = { level = 150, newVocation = 163, lookType = 170, effect = 81 },
	[163] = { level = 200, newVocation = 164, lookType = 171, effect = 81 },
	-- Cell Reborn
	[170] = { level = 50, newVocation = 171, lookType = 168, effect = 81 },
	[171] = { level = 100, newVocation = 172, lookType = 169, effect = 81 },
	[172] = { level = 150, newVocation = 173, lookType = 170, effect = 81 },
	[173] = { level = 200, newVocation = 174, lookType = 171, effect = 81 },
	[174] = { level = 400, newVocation = 175, lookType = 172, effect = 81 },
	[175] = { level = 600, newVocation = 176, lookType = 173, effect = 81 },

	-- Gohan Normal
	[180] = { level = 50, newVocation = 181, lookType = 175, effect = 73 },
	[181] = { level = 100, newVocation = 182, lookType = 176, effect = 73 },
	[182] = { level = 150, newVocation = 183, lookType = 177, effect = 73 },
	[183] = { level = 200, newVocation = 184, lookType = 178, effect = 73 },
	-- Gohan Reborn
	[190] = { level = 50, newVocation = 191, lookType = 194, effect = 73 },
	[191] = { level = 100, newVocation = 192, lookType = 195, effect = 73 },
	[192] = { level = 150, newVocation = 193, lookType = 196, effect = 73 },
	[193] = { level = 200, newVocation = 194, lookType = 182, effect = 73 },
	[194] = { level = 400, newVocation = 195, lookType = 185, effect = 73 },
	[195] = { level = 600, newVocation = 196, lookType = 197, effect = 75 },

	-- Trunks Normal
	[200] = { level = 50, newVocation = 201, lookType = 216, effect = 73 },
	[201] = { level = 100, newVocation = 202, lookType = 217, effect = 75 },
	[202] = { level = 150, newVocation = 203, lookType = 218, effect = 73 },
	[203] = { level = 200, newVocation = 204, lookType = 219, effect = 73 },
	-- Trunks Reborn
	[210] = { level = 50, newVocation = 211, lookType = 221, effect = 75 },
	[211] = { level = 100, newVocation = 212, lookType = 222, effect = 73 },
	[212] = { level = 150, newVocation = 213, lookType = 223, effect = 73 },
	[213] = { level = 200, newVocation = 214, lookType = 225, effect = 73 },
	[214] = { level = 400, newVocation = 215, lookType = 226, effect = 74 },
	[215] = { level = 600, newVocation = 216, lookType = 228, effect = 73 },

	-- Boo Normal
	[220] = { level = 50, newVocation = 221, lookType = 230, effect = 79 },
	[221] = { level = 100, newVocation = 222, lookType = 231, effect = 79 },
	[222] = { level = 150, newVocation = 223, lookType = 232, effect = 79 },
	[223] = { level = 200, newVocation = 224, lookType = 233, effect = 79 },
	-- Boo Reborn
	[230] = { level = 50, newVocation = 231, lookType = 233, effect = 79 },
	[231] = { level = 100, newVocation = 232, lookType = 234, effect = 79 },
	[232] = { level = 150, newVocation = 233, lookType = 235, effect = 79 },
	[233] = { level = 200, newVocation = 234, lookType = 237, effect = 79 },
	[234] = { level = 400, newVocation = 235, lookType = 238, effect = 79 },
	[235] = { level = 600, newVocation = 236, lookType = 236, effect = 79 },

	-- Dende Normal
	[240] = { level = 50, newVocation = 241, lookType = 242, effect = 81 },
	[241] = { level = 100, newVocation = 242, lookType = 243, effect = 81 },
	[242] = { level = 150, newVocation = 243, lookType = 244, effect = 81 },
	[243] = { level = 200, newVocation = 244, lookType = 245, effect = 81 },
	-- Dende Reborn
	[250] = { level = 50, newVocation = 251, lookType = 246, effect = 81 },
	[251] = { level = 100, newVocation = 252, lookType = 247, effect = 81 },
	[252] = { level = 150, newVocation = 253, lookType = 248, effect = 81 },
	[253] = { level = 200, newVocation = 254, lookType = 249, effect = 81 },
	[254] = { level = 400, newVocation = 255, lookType = 250, effect = 81 },
	[255] = { level = 600, newVocation = 256, lookType = 251, effect = 81 },

	-- Broly Normal
	[260] = { level = 50, newVocation = 261, lookType = 253, effect = 128 },
	[261] = { level = 100, newVocation = 262, lookType = 254, effect = 73 },
	[262] = { level = 150, newVocation = 263, lookType = 255, effect = 73 },
	[263] = { level = 200, newVocation = 264, lookType = 256, effect = 73 },
	-- Broly Reborn
	[270] = { level = 50, newVocation = 271, lookType = 258, effect = 73 },
	[271] = { level = 100, newVocation = 272, lookType = 259, effect = 73 },
	[272] = { level = 150, newVocation = 273, lookType = 260, effect = 73 },
	[273] = { level = 200, newVocation = 274, lookType = 262, effect = 73 },
	[274] = { level = 400, newVocation = 275, lookType = 263, effect = 73 },
	[275] = { level = 600, newVocation = 276, lookType = 264, effect = 73 },

	-- Uub Normal
	[280] = { level = 50, newVocation = 281, lookType = 273, effect = 75 },
	[281] = { level = 100, newVocation = 282, lookType = 274, effect = 75 },
	[282] = { level = 150, newVocation = 283, lookType = 275, effect = 75 },
	[283] = { level = 200, newVocation = 284, lookType = 276, effect = 75 },
	-- Uub Reborn
	[290] = { level = 50, newVocation = 291, lookType = 275, effect = 75 },
	[291] = { level = 100, newVocation = 292, lookType = 276, effect = 75 },
	[292] = { level = 150, newVocation = 293, lookType = 277, effect = 75 },
	[293] = { level = 200, newVocation = 294, lookType = 278, effect = 75 },
	[294] = { level = 400, newVocation = 295, lookType = 279, effect = 75 },
	[295] = { level = 600, newVocation = 296, lookType = 280, effect = 75 },

	-- Tsuful Normal
	[300] = { level = 50, newVocation = 301, lookType = 282, effect = 75 },
	[301] = { level = 100, newVocation = 302, lookType = 283, effect = 75 },
	[302] = { level = 150, newVocation = 303, lookType = 284, effect = 75 },
	[303] = { level = 200, newVocation = 304, lookType = 285, effect = 75 },
	-- Tsuful Reborn
	[310] = { level = 50, newVocation = 311, lookType = 287, effect = 75 },
	[311] = { level = 100, newVocation = 312, lookType = 288, effect = 75 },
	[312] = { level = 150, newVocation = 313, lookType = 289, effect = 75 },
	[313] = { level = 200, newVocation = 314, lookType = 291, effect = 75 },
	[314] = { level = 400, newVocation = 315, lookType = 292, effect = 75 },
	[315] = { level = 600, newVocation = 316, lookType = 293, effect = 75 },

	-- Bardock Normal
	[320] = { level = 50, newVocation = 321, lookType = 296, effect = 75 },
	[321] = { level = 100, newVocation = 322, lookType = 297, effect = 75 },
	[322] = { level = 150, newVocation = 323, lookType = 298, effect = 75 },
	[323] = { level = 200, newVocation = 324, lookType = 299, effect = 73 },
	-- Bardock Reborn
	[330] = { level = 50, newVocation = 331, lookType = 300, effect = 73 },
	[331] = { level = 100, newVocation = 332, lookType = 301, effect = 73 },
	[332] = { level = 150, newVocation = 333, lookType = 302, effect = 73 },
	[333] = { level = 200, newVocation = 334, lookType = 303, effect = 75 },
	[334] = { level = 400, newVocation = 335, lookType = 304, effect = 75 },
	[335] = { level = 600, newVocation = 336, lookType = 306, effect = 74 },

	-- Kuririn Normal
	[340] = { level = 50, newVocation = 341, lookType = 308, effect = 75 },
	[341] = { level = 100, newVocation = 342, lookType = 309, effect = 75 },
	[342] = { level = 150, newVocation = 343, lookType = 310, effect = 75 },
	[343] = { level = 200, newVocation = 344, lookType = 311, effect = 75 },
	-- Kuririn Reborn
	[350] = { level = 50, newVocation = 351, lookType = 311, effect = 75 },
	[351] = { level = 100, newVocation = 352, lookType = 312, effect = 75 },
	[352] = { level = 150, newVocation = 353, lookType = 313, effect = 75 },
	[353] = { level = 200, newVocation = 354, lookType = 314, effect = 75 },
	[354] = { level = 400, newVocation = 355, lookType = 315, effect = 75 },
	[355] = { level = 600, newVocation = 356, lookType = 316, effect = 75 },

	-- Pan Normal
	[360] = { level = 50, newVocation = 361, lookType = 318, effect = 75 },
	[361] = { level = 100, newVocation = 362, lookType = 319, effect = 75 },
	[362] = { level = 150, newVocation = 363, lookType = 320, effect = 73 },
	[363] = { level = 200, newVocation = 364, lookType = 321, effect = 73 },
	-- Pan Reborn
	[370] = { level = 50, newVocation = 371, lookType = 320, effect = 73 },
	[371] = { level = 100, newVocation = 372, lookType = 321, effect = 73 },
	[372] = { level = 150, newVocation = 373, lookType = 322, effect = 75 },
	[373] = { level = 200, newVocation = 374, lookType = 323, effect = 75 },
	[374] = { level = 400, newVocation = 375, lookType = 324, effect = 75 },
	[375] = { level = 600, newVocation = 376, lookType = 326, effect = 74 },

	-- Shenron Normal
	[380] = { level = 50, newVocation = 381, lookType = 329, effect = 75 },
	[381] = { level = 100, newVocation = 382, lookType = 330, effect = 75 },
	[382] = { level = 150, newVocation = 383, lookType = 334, effect = 75 },
	[383] = { level = 200, newVocation = 384, lookType = 331, effect = 75 },
	-- Shenron Reborn
	[390] = { level = 50, newVocation = 391, lookType = 47, effect = 75 },
	[391] = { level = 100, newVocation = 392, lookType = 42, effect = 75 },
	[392] = { level = 150, newVocation = 393, lookType = 336, effect = 75 },
	[393] = { level = 200, newVocation = 394, lookType = 337, effect = 75 },
	[394] = { level = 400, newVocation = 395, lookType = 332, effect = 75 },
	[395] = { level = 600, newVocation = 396, lookType = 340, effect = 75 },

	-- Kame Normal
	[400] = { level = 50, newVocation = 401, lookType = 342, effect = 75 },
	[401] = { level = 100, newVocation = 402, lookType = 343, effect = 75 },
	[402] = { level = 150, newVocation = 403, lookType = 344, effect = 75 },
	[403] = { level = 200, newVocation = 404, lookType = 345, effect = 75 },
	-- Kame Reborn
	[410] = { level = 50, newVocation = 411, lookType = 347, effect = 75 },
	[411] = { level = 100, newVocation = 412, lookType = 348, effect = 75 },
	[412] = { level = 150, newVocation = 413, lookType = 349, effect = 75 },
	[413] = { level = 200, newVocation = 414, lookType = 350, effect = 75 },
	[414] = { level = 400, newVocation = 415, lookType = 351, effect = 75 },
	[415] = { level = 600, newVocation = 416, lookType = 357, effect = 75 },

	-- Vegetto Normal
	[420] = { level = 50, newVocation = 421, lookType = 363, effect = 73 },
	[421] = { level = 100, newVocation = 422, lookType = 364, effect = 73 },
	[422] = { level = 150, newVocation = 423, lookType = 365, effect = 73 },
	[423] = { level = 200, newVocation = 424, lookType = 366, effect = 75 },
	-- Vegetto Reborn
	[430] = { level = 50, newVocation = 431, lookType = 365, effect = 73 },
	[431] = { level = 100, newVocation = 432, lookType = 366, effect = 75 },
	[432] = { level = 150, newVocation = 433, lookType = 367, effect = 75 },
	[433] = { level = 200, newVocation = 434, lookType = 368, effect = 73 },
	[434] = { level = 400, newVocation = 435, lookType = 371, effect = 75 },
	[435] = { level = 600, newVocation = 436, lookType = 372, effect = 74 },

	-- Zaiko Normal
	[440] = { level = 50, newVocation = 441, lookType = 374, effect = 75 },
	[441] = { level = 100, newVocation = 442, lookType = 375, effect = 75 },
	[442] = { level = 150, newVocation = 443, lookType = 376, effect = 73 },
	[443] = { level = 200, newVocation = 444, lookType = 377, effect = 73 },
	-- Zaiko Reborn
	[450] = { level = 50, newVocation = 451, lookType = 379, effect = 75 },
	[451] = { level = 100, newVocation = 452, lookType = 380, effect = 75 },
	[452] = { level = 150, newVocation = 453, lookType = 381, effect = 75 },
	[453] = { level = 200, newVocation = 454, lookType = 382, effect = 75 },
	[454] = { level = 400, newVocation = 455, lookType = 383, effect = 75 },
	[455] = { level = 600, newVocation = 456, lookType = 384, effect = 75 },

	-- King Normal
	[460] = { level = 50, newVocation = 461, lookType = 387, effect = 75 },
	[461] = { level = 100, newVocation = 462, lookType = 388, effect = 73 },
	[462] = { level = 150, newVocation = 463, lookType = 389, effect = 73 },
	[463] = { level = 200, newVocation = 464, lookType = 390, effect = 73 },
	-- King Reborn
	[470] = { level = 50, newVocation = 471, lookType = 392, effect = 75 },
	[471] = { level = 100, newVocation = 472, lookType = 393, effect = 73 },
	[472] = { level = 150, newVocation = 473, lookType = 394, effect = 75 },
	[473] = { level = 200, newVocation = 474, lookType = 398, effect = 75 },
	[474] = { level = 400, newVocation = 475, lookType = 395, effect = 75 },
	[475] = { level = 600, newVocation = 476, lookType = 397, effect = 75 },

	-- C8
	[480] = { level = 50, newVocation = 481, lookType = 423, effect = 75 },
	[481] = { level = 100, newVocation = 482, lookType = 424, effect = 73 },
	[482] = { level = 150, newVocation = 483, lookType = 425, effect = 73 },
	[483] = { level = 200, newVocation = 484, lookType = 426, effect = 73 },
	-- C8
	[490] = { level = 50, newVocation = 491, lookType = 429, effect = 75 },
	[491] = { level = 100, newVocation = 492, lookType = 430, effect = 73 },
	[492] = { level = 150, newVocation = 493, lookType = 431, effect = 75 },
	[493] = { level = 200, newVocation = 494, lookType = 432, effect = 75 },
	[494] = { level = 400, newVocation = 495, lookType = 433, effect = 75 },
	[495] = { level = 600, newVocation = 496, lookType = 190, effect = 75 },
}

function onSay(player, words, param)
	local vocationId = player:getVocation():getId()
	local transformation = transformations[vocationId]
	
	if player == nil then
		return false
	end
	
	if not transformation then
		return player:sendTextMessage(MESSAGE_STATUS_SMALL, "Can't transform.") and false
	end
	
	if player:getLevel() >= transformation.level then
		player:setVocation(transformation.newVocation)
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "You have transformed!")
		player:say("Transform!")
		player:setOutfitLookType(transformation.lookType)
		player:getPosition():sendMagicEffect(transformation.effect)
		if DboSystem then
			DboSystem.setTransformed(player, true)
			DboSystem.syncPlayer(player)
		end
	else
		player:sendTextMessage(MESSAGE_STATUS_WARNING, "You need the level " .. transformation.level .. " to transform.")
	end
    return false
end 
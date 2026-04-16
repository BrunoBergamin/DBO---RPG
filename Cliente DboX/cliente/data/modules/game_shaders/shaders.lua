ITEM_SHADERS = {{
    name = 'item_common',
	tex = '/images/shaders/rarity_white.png'
}, {
    name = 'Item - Unusual',
	tex = '/images/shaders/rarity_green.png'
}, {
    name = 'Item - Rare',
	tex = '/images/shaders/rarity_blue.png'
}, {
    name = 'Item - Epic',
	tex = '/images/shaders/rarity_gold.png'
}, {
    name = 'Item - Legendary',
	tex = '/images/shaders/rarity_purple.png'
}}

function init()
  -- add manually your shaders from /data/shaders

  -- map shaders
  g_shaders.createShader("map_default", "/shaders/map_default_vertex", "/shaders/map_default_fragment")  

  g_shaders.createShader("map_rainbow", "/shaders/map_rainbow_vertex", "/shaders/map_rainbow_fragment")
  g_shaders.addTexture("map_rainbow", "/images/shaders/rainbow.png")

  -- use modules.game_interface.gameMapPanel:setShader("map_rainbow") to set shader

  -- outfit shaders
  g_shaders.createOutfitShader("outfit_default", "/shaders/outfit_default_vertex", "/shaders/outfit_default_fragment")

  g_shaders.createOutfitShader("outfit_rainbow", "/shaders/outfit_rainbow_vertex", "/shaders/outfit_rainbow_fragment")
  g_shaders.addTexture("outfit_rainbow", "/images/shaders/rainbow.png")


	-- g_shaders.createShader("item_common", "/shaders/outfit_default_vertex", "/shaders/outfit_default_fragment")
    --g_shaders.addTexture("item_common", "/images/shaders/rarity_purple.png")
	
    for _, opts in pairs(ITEM_SHADERS) do
		--g_shaders.createShader(opts.name, "/shaders/shader_default_vertex", "/shaders/shader_default_fragment")
		--g_shaders.addTexture(opts.name, opts.tex)
    end

  -- you can use creature:setOutfitShader("outfit_rainbow") to set shader

end

function terminate()
end



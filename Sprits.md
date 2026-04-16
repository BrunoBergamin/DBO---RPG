# Sprits.md

## Base tecnica confirmada

- Loja web atual: `html/config.php` + `html/shop.php`.
- Loja web entrega hoje, sem abrir suporte novo, estes tipos de offer:
  - type 1 = item bundle
  - type 2 = premium
  - type 3 = gender change
  - type 4 = name change
  - type 5 = outfit/addons
  - type 6 = mount
  - type 8 = custom service, hoje usado para donate vocation
- Loja client em `Cliente DboX/modules/game_shop/shop.lua` aceita card/categoria do tipo `item`, `outfit` e `image`.
- O pet ja existe no servidor em `dbox/data/scripts/dbo/130_pet_system.lua`.
- O pet atual usa looks genericos e por isso precisa de arte propria:
  - Filhote Selvagem -> `Pet Wild Cub` -> look type 23
  - Raptor Alfa -> `Pet Alpha Raptor` -> look type 22
  - Draco Ancestral -> `Pet Ancient Drake` -> look type 44

## Auditoria do backup

- O backup trouxe UI aproveitavel para `game_donate` e `game_task`, mas nao trouxe sprite sheet pronta para a linha de pet do live.
- Os pets em `DBO/DBO Backup/servidor/data/monster/pets/` servem como referencia de summons premium, nao como arte plug-and-play para `Companheiro Selvagem`.
- `art/source/pets/sheets/` e `art/source/pets/fx/` seguem vazias no projeto live.
- Conclusao operacional: os renders reais da linha evolutiva do pet agora ficam preservados como referencia visual em `art/source/pets/reference/`, enquanto os sprites de gameplay e FX ainda precisam ser criados do zero no pipeline `art/source/...` -> `html/images/...`.

## Onde salvar os sprites

- Masters exportados do OpenArt:
  - `art/source/shop/offers/`
  - `art/source/shop/banners/`
  - `art/source/pets/sheets/`
  - `art/source/pets/fx/`
  - `art/source/pets/reference/`
- Arquivos prontos para uso no site e no client via HTTP:
  - `html/images/shop/offers/`
  - `html/images/shop/banners/`
  - `html/images/pets/cards/`
  - `html/images/pets/fx/`
- Convencao de nome:
  - usar `snake_case` e ASCII, exemplo `starter_senzu_pack.png`
  - manter uma arte final por offer/card e guardar a versao editavel em `art/source/...`
- Uso imediato no shop PHP:
  - adicionar no offer `image_path => '/images/shop/offers/nome_do_arquivo.png'`
  - ou `image_url => 'https://seu-dominio/images/shop/offers/nome_do_arquivo.png'`
- Uso no client shop:
  - preferir a mesma imagem servida pelo AAC via URL HTTP, evitando duplicar asset dentro do client
- Placeholders ativos para entrar em producao agora:
  - banner AAC em `html/images/shop/banners/shop_hero_banner.svg`
  - cards de loja em `html/images/shop/offers/*.svg`
  - preview cards do pet em `html/images/pets/cards/*.svg`
  - renders usados pelos cards do pet em `html/images/pets/cards/pet_*_render.jpg`
  - manifesto operacional em `art/source/sprite_manifest.md`

## Referencia visual do pet

- `art/source/pets/reference/pet_wild_cub_reference.jpg`
- `art/source/pets/reference/pet_alpha_raptor_reference.jpg`
- `art/source/pets/reference/pet_ancient_drake_reference.jpg`
- Uso: guiar a direcao artistica das sheets `SPR-001` a `SPR-003`, mantendo a mesma familia visual das tres evolucoes.

## O que da para vender agora sem mexer em codigo

1. Donate vocations via type 8.
2. Outfit packs via type 5.
3. Mount packs via type 6.
4. Premium, rename e gender service via types 2, 3 e 4.
5. Item bundles via type 1.

## O que precisa de codigo depois da arte

1. Pet unlock ticket na loja.
2. Pet skins trocaveis por shop.
3. Aura unlock direto na loja web.
4. Wings ou voo cosmetico com venda dedicada.
5. Loja PHP com imagem promocional arbitraria por URL, sem depender de item image server.

## OpenArt preset padrao

- Model: `Pixel Art XL`
- Auto Enhance: `OFF`
- Width: `1024`
- Height: `768`
- Sampler: `DPM++ 2M SDE Karras`
- Steps: `25`
- Upscale: `1x`
- Aspect Ratio: `Default`
- Face Enhance: `OFF`
- Anime Enhance: `OFF`
- Tiling: `OFF` para cards e sheets normais
- Seed: fixar por familia para manter consistencia

### Negative prompt padrao

Use sempre junto com qualquer prompt abaixo:

```text
blurry, soft shading, painterly, realistic anatomy, 3d render, anti aliased edges, text, watermark, logo, UI, cropped body, extra limbs, extra heads, broken hands, duplicated frames, messy grid, background scenery, heavy glow bloom
```

### Regra de consistencia

- Pet family: use o mesmo seed para as 3 evolucoes.
- Outfit family: use um seed por pack.
- Mount family: use um seed por mount.
- Cards de vocation: use um seed por personagem para repetir pose e paleta.
- Se o plano Pro liberar tamanho custom, usar `1024x1024` para sheets grandes; se nao, manter `1024x768`.

## Regra comercial recomendada

Para vender melhor e fugir de arte muito derivativa, os prompts abaixo descrevem silhueta, paleta, papel e energia do personagem, sem depender de nome licenciado dentro do prompt. O nome comercial do offer continua sendo o nome do servidor.

## Remap rapido do shop atual

- Offers 1 e 2, type 1: alinhar para `Starter Senzu Pack` e `Senzu Battle Pack`.
- Offers 3 a 6: manter o servico e trocar a arte comercial.
- Offer 7, type 5: manter como pack premium ate existir outfit DBO dedicado.
- Offers 8 e 9, type 6: manter os mounts tecnicos atuais ate existir mount DBO dedicado.
- Offers 10 a 33, type 8: alinhar para a grade real de reborns vendaveis do servidor.

## Backlog fechado de sprites

### P0 - Banner principal da loja

#### SPR-000 `shop_hero_banner`

- Uso: header da loja web, banner do client shop e material de anuncio.
- Entrega: 1 arte larga 1024x768.
- Prompt:

```text
pixel art XL, flat shading, minimalist, premium sci fi martial arts shop banner, glowing capsules on display, aura streaks, holographic sale cards, orange blue gold palette, energetic but clean composition, high readability, no text, no watermark, no character close up, wide hero banner
```

### P0 - Pet obrigatorio do servidor

#### SPR-001 `pet_wild_cub_sheet`

- Uso: stage 1 do Companheiro Selvagem.
- Entrega: 4 directions, idle 4, walk 4, bite attack 4, hit 2, faint 2, face icon 1.
- Prompt:

```text
pixel art XL sprite sheet, cute feral cub battle companion, orange sand fur, green eyes, short fangs, leather collar, prehistoric martial world pet, 4 directions, idle walk bite attack hit faint frames, even grid, flat shading, minimalist, crisp outline, plain dark background, no text, no watermark
```

#### SPR-002 `pet_alpha_raptor_sheet`

- Uso: stage 2 do Companheiro Selvagem.
- Entrega: 4 directions, idle 4, walk 4, claw attack 4, hit 2, faint 2, face icon 1.
- Prompt:

```text
pixel art XL sprite sheet, alpha raptor battle companion, athletic dinosaur predator, emerald scales with sand underbelly, scar marks, sharper claws, red leather neck armor, 4 directions, idle walk claw attack hit faint frames, even grid, flat shading, minimalist, crisp outline, plain dark background, no text, no watermark
```

#### SPR-003 `pet_ancient_drake_sheet`

- Uso: stage 3 do Companheiro Selvagem.
- Entrega: 4 directions, idle 4, walk 4, bite attack 4, breath cast 4, hit 2, faint 2, face icon 1.
- Prompt:

```text
pixel art XL sprite sheet, ancient drake battle companion, compact dragon with ancestral armor scales, deep crimson and bone palette, glowing amber eyes, majestic but battle ready, 4 directions, idle walk bite attack breath cast hit faint frames, even grid, flat shading, minimalist, crisp outline, plain dark background, no text, no watermark
```

#### SPR-004 `pet_summon_fx_sheet`

- Uso: invocacao do pet.
- Entrega: 8 frame loop.
- Prompt:

```text
pixel art XL effect sprite sheet, summon circle for primal pet companion, blue cyan teleport ring, dust swirl, small sparks, 8 frame loop, centered effect, even grid, flat shading, minimalist, plain dark background, no text, no watermark
```

#### SPR-005 `pet_evolution_fx_sheet`

- Uso: evolucao do pet com `!pet evolve`.
- Entrega: 8 frame loop.
- Prompt:

```text
pixel art XL effect sprite sheet, evolution burst for battle pet, gold white energy flash, rune shards, primal aura crack, 8 frame loop, centered effect, even grid, flat shading, minimalist, plain dark background, no text, no watermark
```

#### SPR-006 `pet_guard_fx_sheet`

- Uso: Casca Alfa passiva fatal.
- Entrega: 6 to 8 frames.
- Prompt:

```text
pixel art XL effect sprite sheet, alpha shell protection effect, transparent golden shell, sharp hex energy plates, emergency shield burst, 6 to 8 frame loop, centered effect, even grid, flat shading, minimalist, plain dark background, no text, no watermark
```

#### SPR-007 `pet_renewal_fx_sheet`

- Uso: Renovacao Primordial.
- Entrega: 8 frame loop.
- Prompt:

```text
pixel art XL effect sprite sheet, primal renewal heal burst, blue green healing nova, energy droplets, clean circular pulse, 8 frame loop, centered effect, even grid, flat shading, minimalist, plain dark background, no text, no watermark
```

### P1 - Cards imediatos para reborn shop

#### SPR-010 `card_goku_reborn`

- Uso: offer donate vocation atual.
- Entrega: 1 card 1024x768.
- Prompt:

```text
pixel art XL promotional card, ascended martial hero in orange gi, black spiky hair, silver gold aura storm, heroic frontal pose, mountain sky background, premium collectible shop card, flat shading, minimalist, crisp outline, no text, no watermark
```

#### SPR-011 `card_vegeta_reborn`

- Uso: offer donate vocation atual.
- Entrega: 1 card 1024x768.
- Prompt:

```text
pixel art XL promotional card, royal battle prince in blue combat suit, sharp widow peak silhouette, crossed arms, blue gold aura, elite high contrast pose, premium collectible shop card, flat shading, minimalist, crisp outline, no text, no watermark
```

#### SPR-012 `card_piccolo_reborn`

- Uso: offer donate vocation atual.
- Entrega: 1 card 1024x768.
- Prompt:

```text
pixel art XL promotional card, green mystic warrior with white cape and purple battle robes, stern pose, desert wind aura, spiritual power rings, premium collectible shop card, flat shading, minimalist, crisp outline, no text, no watermark
```

#### SPR-013 `card_android17_reborn`

- Uso: offer donate vocation atual.
- Entrega: 1 card 1024x768.
- Prompt:

```text
pixel art XL promotional card, black haired cyber ranger with scarf and compact combat gear, electric green aura arcs, calm dangerous stance, premium collectible shop card, flat shading, minimalist, crisp outline, no text, no watermark
```

#### SPR-014 `card_android18_reborn`

- Uso: offer donate vocation atual.
- Entrega: 1 card 1024x768.
- Prompt:

```text
pixel art XL promotional card, blonde cyber striker with blue jacket and fierce confident stare, gold energy halo, elegant combat pose, premium collectible shop card, flat shading, minimalist, crisp outline, no text, no watermark
```

#### SPR-015 `card_freeza_reborn`

- Uso: offer donate vocation atual.
- Entrega: 1 card 1024x768.
- Prompt:

```text
pixel art XL promotional card, sleek bio emperor floating above cosmic floor, white violet armor skin, cruel smile, cold purple aura, premium collectible shop card, flat shading, minimalist, crisp outline, no text, no watermark
```

#### SPR-016 `card_cooler_reborn`

- Uso: offer donate vocation atual.
- Entrega: 1 card 1024x768.
- Prompt:

```text
pixel art XL promotional card, armored bio conqueror with dark silver plates and horned silhouette, heavy shadow lighting, violent crimson aura, premium collectible shop card, flat shading, minimalist, crisp outline, no text, no watermark
```

#### SPR-017 `card_majinboo_reborn`

- Uso: offer donate vocation atual.
- Entrega: 1 card 1024x768.
- Prompt:

```text
pixel art XL promotional card, pink elastic demon king with white pants and black gold belt, smoke aura, playful but menacing pose, premium collectible shop card, flat shading, minimalist, crisp outline, no text, no watermark
```

### P1B - Cards adicionais para reborn shop expandido

#### SPR-050 `card_janemba_reborn`

- Uso: offer donate vocation atual.
- Entrega: 1 card 1024x768.
- Prompt:

```text
pixel art XL promotional card, red demon swordsman with segmented armor skin and black shoulder spikes, infernal portal shards, violent crimson aura, premium collectible shop card, flat shading, minimalist, crisp outline, no text, no watermark
```

#### SPR-051 `card_cell_reborn`

- Uso: offer donate vocation atual.
- Entrega: 1 card 1024x768.
- Prompt:

```text
pixel art XL promotional card, bio android emperor with green black carapace and perfect cold pose, emerald energy rain, premium collectible shop card, flat shading, minimalist, crisp outline, no text, no watermark
```

#### SPR-052 `card_gohan_reborn`

- Uso: offer donate vocation atual.
- Entrega: 1 card 1024x768.
- Prompt:

```text
pixel art XL promotional card, young awakened warrior in torn purple gi, explosive white lightning aura, restrained fury expression, premium collectible shop card, flat shading, minimalist, crisp outline, no text, no watermark
```

#### SPR-053 `card_trunks_reborn`

- Uso: offer donate vocation atual.
- Entrega: 1 card 1024x768.
- Prompt:

```text
pixel art XL promotional card, future swordsman with lavender hair and cropped battle jacket, blue blade energy trail, determined stance, premium collectible shop card, flat shading, minimalist, crisp outline, no text, no watermark
```

#### SPR-054 `card_dende_reborn`

- Uso: offer donate vocation atual.
- Entrega: 1 card 1024x768.
- Prompt:

```text
pixel art XL promotional card, small sacred healer with green skin, white robe, golden healing light and calm divine pose, premium collectible shop card, flat shading, minimalist, crisp outline, no text, no watermark
```

#### SPR-055 `card_broly_reborn`

- Uso: offer donate vocation atual.
- Entrega: 1 card 1024x768.
- Prompt:

```text
pixel art XL promotional card, colossal berserker with green wrath aura, scarred armor bands, massive silhouette, unstoppable power pose, premium collectible shop card, flat shading, minimalist, crisp outline, no text, no watermark
```

#### SPR-056 `card_uub_reborn`

- Uso: offer donate vocation atual.
- Entrega: 1 card 1024x768.
- Prompt:

```text
pixel art XL promotional card, lean earth martial fighter with brown skin, white pants, wrapped wrists, disciplined stance and orange aura, premium collectible shop card, flat shading, minimalist, crisp outline, no text, no watermark
```

#### SPR-057 `card_tsuful_reborn`

- Uso: offer donate vocation atual.
- Entrega: 1 card 1024x768.
- Prompt:

```text
pixel art XL promotional card, sleek parasite warrior with biotech armor and violet energy veins, cerebral hostile presence, premium collectible shop card, flat shading, minimalist, crisp outline, no text, no watermark
```

#### SPR-058 `card_bardock_reborn`

- Uso: offer donate vocation atual.
- Entrega: 1 card 1024x768.
- Prompt:

```text
pixel art XL promotional card, rugged rebel saiyan with red headband, battle scars, green brown armor, fierce forward charge pose, premium collectible shop card, flat shading, minimalist, crisp outline, no text, no watermark
```

#### SPR-059 `card_kuririn_reborn`

- Uso: offer donate vocation atual.
- Entrega: 1 card 1024x768.
- Prompt:

```text
pixel art XL promotional card, compact monk warrior with six forehead marks, orange training outfit and sharp golden aura, courageous stance, premium collectible shop card, flat shading, minimalist, crisp outline, no text, no watermark
```

#### SPR-060 `card_pan_reborn`

- Uso: offer donate vocation atual.
- Entrega: 1 card 1024x768.
- Prompt:

```text
pixel art XL promotional card, agile young heroine with red bandana cap and urban martial clothes, playful high kick pose, pink gold aura, premium collectible shop card, flat shading, minimalist, crisp outline, no text, no watermark
```

#### SPR-061 `card_shenron_reborn`

- Uso: offer donate vocation atual.
- Entrega: 1 card 1024x768.
- Prompt:

```text
pixel art XL promotional card, divine dragon humanoid champion with emerald horns and sacred golden whisker energy, celestial pose, premium collectible shop card, flat shading, minimalist, crisp outline, no text, no watermark
```

#### SPR-062 `card_kame_reborn`

- Uso: offer donate vocation atual.
- Entrega: 1 card 1024x768.
- Prompt:

```text
pixel art XL promotional card, wise martial master with beard, sunglasses silhouette, turtle shell motif and ocean aura, premium collectible shop card, flat shading, minimalist, crisp outline, no text, no watermark
```

#### SPR-063 `card_vegetto_reborn`

- Uso: offer donate vocation atual.
- Entrega: 1 card 1024x768.
- Prompt:

```text
pixel art XL promotional card, fusion champion with split orange blue battle palette, folded arms and overwhelming blue white aura, premium collectible shop card, flat shading, minimalist, crisp outline, no text, no watermark
```

#### SPR-064 `card_zaiko_reborn`

- Uso: offer donate vocation atual.
- Entrega: 1 card 1024x768.
- Prompt:

```text
pixel art XL promotional card, dark elite saiyan warrior with long black hair, red black armor, sinister cosmic aura and cold expression, premium collectible shop card, flat shading, minimalist, crisp outline, no text, no watermark
```

#### SPR-065 `card_king_reborn`

- Uso: offer donate vocation atual.
- Entrega: 1 card 1024x768.
- Prompt:

```text
pixel art XL promotional card, imposing demon king with horned silhouette, royal black gold armor and molten crimson aura, premium collectible shop card, flat shading, minimalist, crisp outline, no text, no watermark
```

### P1 - Cards de servico que ja vendem hoje

#### SPR-040 `card_premium_membership`

- Uso: premium membership.
- Entrega: 1 card 1024x768.
- Prompt:

```text
pixel art XL promotional card, glowing premium capsule on a sci fi pedestal, blue gold membership aura, polished collectible shop card, flat shading, minimalist, crisp outline, no text, no watermark
```

#### SPR-041 `card_name_change`

- Uso: change character name.
- Entrega: 1 card 1024x768.
- Prompt:

```text
pixel art XL promotional card, holographic identity rewrite capsule, floating name rune fragments, teal magenta tech glow, premium service card, flat shading, minimalist, crisp outline, no text, no watermark
```

#### SPR-042 `card_gender_change`

- Uso: gender change.
- Entrega: 1 card 1024x768.
- Prompt:

```text
pixel art XL promotional card, bio rewrite capsule with mirrored energy rings, blue pink white effect, clean futuristic service card, flat shading, minimalist, crisp outline, no text, no watermark
```

### P2 - Outfit packs vendaveis

Observacao: aqui o que vale e o gameplay sheet. O card da oferta pode sair depois usando o mesmo seed e paleta.

#### SPR-020 `outfit_turtle_dojo_pack`

- Uso: offer type 5.
- Entrega: base outfit sheet + addon A + addon B.
- Animacao minima: 4 directions, idle 2, walk 4 por direcao.
- Ideia dos addons: A = scarf and wrist wraps, B = shell backpack and sash.
- Prompt:

```text
pixel art XL player outfit sprite sheet, martial dojo gi in orange cream and dark blue, readable belt knot, training gloves, classic heroic silhouette, 4 directions, idle and walk frames, clean overlay ready design for addons, flat shading, minimalist, crisp outline, plain dark background, no text, no watermark
```

#### SPR-021 `outfit_royal_elite_pack`

- Uso: offer type 5.
- Entrega: base outfit sheet + addon A + addon B.
- Animacao minima: 4 directions, idle 2, walk 4 por direcao.
- Ideia dos addons: A = shoulder armor, B = scanner visor and cape.
- Prompt:

```text
pixel art XL player outfit sprite sheet, royal elite battle armor, blue bodysuit with white gold plated armor, proud prince silhouette, 4 directions, idle and walk frames, clean overlay ready design for addons, flat shading, minimalist, crisp outline, plain dark background, no text, no watermark
```

#### SPR-022 `outfit_namek_mystic_pack`

- Uso: offer type 5.
- Entrega: base outfit sheet + addon A + addon B.
- Animacao minima: 4 directions, idle 2, walk 4 por direcao.
- Ideia dos addons: A = cape, B = turban and staff harness.
- Prompt:

```text
pixel art XL player outfit sprite sheet, mystic sage robes in purple white and emerald accents, spiritual martial silhouette, 4 directions, idle and walk frames, clean overlay ready design for addons, flat shading, minimalist, crisp outline, plain dark background, no text, no watermark
```

#### SPR-023 `outfit_red_ribbon_ops_pack`

- Uso: offer type 5.
- Entrega: base outfit sheet + addon A + addon B.
- Animacao minima: 4 directions, idle 2, walk 4 por direcao.
- Ideia dos addons: A = visor and gloves, B = tactical pack and armored boots.
- Prompt:

```text
pixel art XL player outfit sprite sheet, black red tactical sci fi suit, covert ops silhouette, subtle tech plates, 4 directions, idle and walk frames, clean overlay ready design for addons, flat shading, minimalist, crisp outline, plain dark background, no text, no watermark
```

#### SPR-024 `outfit_galactic_patrol_pack`

- Uso: offer type 5.
- Entrega: base outfit sheet + addon A + addon B.
- Animacao minima: 4 directions, idle 2, walk 4 por direcao.
- Ideia dos addons: A = scanner monocle, B = chest plate and shoulder light.
- Prompt:

```text
pixel art XL player outfit sprite sheet, galactic patrol uniform in silver blue and neon green details, lawkeeper sci fi silhouette, 4 directions, idle and walk frames, clean overlay ready design for addons, flat shading, minimalist, crisp outline, plain dark background, no text, no watermark
```

#### SPR-025 `outfit_demon_realm_pack`

- Uso: offer type 5.
- Entrega: base outfit sheet + addon A + addon B.
- Animacao minima: 4 directions, idle 2, walk 4 por direcao.
- Ideia dos addons: A = dark cloak, B = rune belt and flame shoulders.
- Prompt:

```text
pixel art XL player outfit sprite sheet, dark demon realm martial robes, charcoal crimson and bone palette, sinister but premium silhouette, 4 directions, idle and walk frames, clean overlay ready design for addons, flat shading, minimalist, crisp outline, plain dark background, no text, no watermark
```

### P3 - Mount packs vendaveis

Observacao: mount custom vai precisar de mapeamento de IDs depois. A arte vale fazer agora porque o tipo 6 ja existe na loja.

#### SPR-030 `mount_nimbus_cloud_sheet`

- Uso: offer type 6.
- Entrega: 4 directions, idle 2, move 4 por direcao, sem rider.
- Prompt:

```text
pixel art XL mount sprite sheet, golden flying cloud mount, soft but readable silhouette, magical speed trail, 4 directions, idle drift and move frames, no rider, flat shading, minimalist, crisp outline, plain dark background, no text, no watermark
```

#### SPR-031 `mount_capsule_bike_sheet`

- Uso: offer type 6.
- Entrega: 4 directions, idle 2, move 4 por direcao, sem rider.
- Prompt:

```text
pixel art XL mount sprite sheet, compact capsule sci fi bike, rounded fairing, teal lights, red white body paint, 4 directions, idle and move frames, no rider, flat shading, minimalist, crisp outline, plain dark background, no text, no watermark
```

#### SPR-032 `mount_saiyan_pod_sheet`

- Uso: offer type 6.
- Entrega: 4 directions, idle 2, move 4 por direcao, sem rider.
- Prompt:

```text
pixel art XL mount sprite sheet, small attack pod hover mount, white armored shell with black visor window, orange thruster glow, 4 directions, idle hover and move frames, no rider, flat shading, minimalist, crisp outline, plain dark background, no text, no watermark
```

#### SPR-033 `mount_shadow_dragon_board_sheet`

- Uso: offer type 6.
- Entrega: 4 directions, idle 2, move 4 por direcao, sem rider.
- Prompt:

```text
pixel art XL mount sprite sheet, black red dragon hover board, horned front silhouette, ember exhaust trail, 4 directions, idle hover and move frames, no rider, flat shading, minimalist, crisp outline, plain dark background, no text, no watermark
```

## Template rapido para gerar animacoes limpas

Quando um prompt de sheet sair bom mas ainda baguncado, repetir usando esta estrutura e trocando apenas o sujeito:

```text
pixel art XL sprite sheet, [SUJEITO], orthographic game sprite, 4 directions, evenly spaced grid, idle frames, walk frames, attack frames, hit frames, flat shading, minimalist, crisp outline, readable silhouette, plain dark background, no text, no watermark
```

Para efeitos:

```text
pixel art XL effect sprite sheet, [EFEITO], centered VFX only, 6 to 8 frame loop, evenly spaced grid, flat shading, minimalist, crisp outline, plain dark background, no text, no watermark
```

Para cards comerciais:

```text
pixel art XL promotional card, [PRODUTO], premium collectible shop card, strong focal pose, controlled aura lighting, flat shading, minimalist, crisp outline, no text, no watermark
```

## Ordem de producao recomendada

1. Fazer o banner principal da loja.
2. Fazer a linha completa do pet: 3 forms + 4 FX.
3. Fazer as 8 cards de reborn, porque ja vendem hoje.
4. Fazer os 3 cards de servico para limpar a loja atual.
5. Fazer 2 outfit packs primeiro: Turtle Dojo e Royal Elite.
6. Fazer 2 mounts primeiro: Nimbus Cloud e Capsule Bike.
7. Depois fechar o resto dos packs.

## Entrega minima para o primeiro mes Pro

Se for preciso cortar escopo e ainda sair vendendo melhor, a ordem mais eficiente e esta:

1. `SPR-000`
2. `SPR-001` a `SPR-007`
3. `SPR-010` a `SPR-017`
4. `SPR-040` a `SPR-042`

Isso ja resolve o visual da loja, entrega o pet com cara propria e alinha o servidor com a fantasia Dragon Ball sem depender de outro bloco tecnico antes.
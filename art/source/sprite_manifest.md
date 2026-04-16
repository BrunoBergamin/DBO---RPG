# Sprite Manifest

## Regras de uso

- Os placeholders live ficam em `html/images/...` e entram no shop sem outro ajuste.
- Quando a arte final sair, substitua o mesmo basename se quiser manter SVG, ou troque para PNG/WebP e ajuste o path uma vez.
- Os masters continuam em `art/source/...` e o backlog criativo permanece em `Sprits.md`.

## AAC ativo

- Hero banner: `html/images/shop/banners/shop_hero_banner.svg`
- Offer 1: `html/images/shop/offers/starter_senzu_pack.svg`
- Offer 2: `html/images/shop/offers/senzu_battle_pack.svg`
- Offer 3: `html/images/shop/offers/premium_capsule_membership.svg`
- Offers 4 e 5: `html/images/shop/offers/bio_rewrite_token.svg`
- Offer 6: `html/images/shop/offers/name_rewrite_capsule.svg`
- Offer 7: `html/images/shop/offers/premium_hero_outfit_pack.svg`
- Offer 8: `html/images/shop/offers/gnarlhound_mount.svg`
- Offer 9: `html/images/shop/offers/war_horse_mount.svg`
- Reborn saiyan line: `html/images/shop/offers/card_reborn_saiyan_line.svg`
- Reborn royal line: `html/images/shop/offers/card_reborn_royal_line.svg`
- Reborn namek line: `html/images/shop/offers/card_reborn_namek_line.svg`
- Reborn android line: `html/images/shop/offers/card_reborn_android_line.svg`
- Reborn demon line: `html/images/shop/offers/card_reborn_demon_line.svg`
- Reborn martial line: `html/images/shop/offers/card_reborn_martial_line.svg`

## Pet preview cards

- Stage 1: `html/images/pets/cards/pet_wild_cub_card.svg`
- Stage 2: `html/images/pets/cards/pet_alpha_raptor_card.svg`
- Stage 3: `html/images/pets/cards/pet_ancient_drake_card.svg`
- Current preview renders: `html/images/pets/cards/pet_wild_cub_render.jpg`, `pet_alpha_raptor_render.jpg`, `pet_ancient_drake_render.jpg`
- Internal art references: `art/source/pets/reference/pet_wild_cub_reference.jpg`, `pet_alpha_raptor_reference.jpg`, `pet_ancient_drake_reference.jpg`
- Situacao atual: ainda nao existem sprite sheets nem FX finais em `art/source/pets/sheets/` ou `art/source/pets/fx/`; a auditoria do backup confirmou que sera necessario criar essas artes do zero.

## Export targets

- Shop offer masters: `art/source/shop/offers/`
- Shop banner masters: `art/source/shop/banners/`
- Pet sheet masters: `art/source/pets/sheets/`
- Pet FX masters: `art/source/pets/fx/`

## Replacement plan

- `SPR-000` replace `shop_hero_banner.svg`
- `SPR-001` `SPR-003` keep the gameplay sheets in `art/source/pets/sheets/`; os preview cards ja foram substituidos por renders reais da linha do pet.
- `SPR-010` onwards can replace the grouped reborn placeholders with per-vocation cards when desired.
- If you want zero code churn later, keep the grouped placeholders until the whole pack is ready, then I swap all offer paths in one pass.
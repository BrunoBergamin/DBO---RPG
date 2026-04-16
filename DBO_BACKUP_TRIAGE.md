# DBO Backup Triage

## Portar ou minerar agora

- `DBO/DBO Backup/otclient/modules/game_donate/`: UI pronta de meta de doacao com progresso, baus e toggle no topmenu. Vale portar o conceito e a interface, mas reescrevendo opcodes e persistencia no padrao live.
- `DBO/DBO Backup/otclient/modules/game_task/`: melhor base visual encontrada para um modulo de task dedicado. O client live ainda nao tem task custom nativa nesse formato.
- `DBO/DBO Backup/servidor/data/lib/1 - task system.lua`: base reaproveitavel de task por opcode 123. Precisa remapear storages porque a base 30022 colide com o reborn atual do live.
- `DBO/DBO Backup/servidor/data/lib/3003-DonationGoal.lua`: logica de meta mensal que pode virar pacote mensal com recompensa diaria ou progressiva, mas precisa limpeza de linguagem, datas e schema.

## Status em Abril de 2026

- `game_task` ja foi absorvido no live em formato novo: client module `Cliente DboX/modules/game_task/` e servidor `dbox/data/scripts/dbo/37_task_system.lua`, agora usando opcode 196 e storages 910300/910321-910324/910341-910344.
- O backup continua relevante como referencia historica da ideia, mas o fluxo live ja nao depende mais da UI ou do opcode antigo 123.

## Manter so como referencia

- `DBO/DBO Backup/otclient/modules/game_gacha/`: UI existe, mas o fluxo esta improvisado, usa talk action e arte bem acoplada ao projeto antigo. So vale como referencia visual se decidirmos abrir uma linha de gacha depois.
- `DBO/DBO Backup/servidor/data/lib/CraftSystem.lua`: estrutura reaproveitavel de protocolo e categorias, mas o balance e os item IDs estao presos ao set antigo.
- `DBO/DBO Backup/servidor/data/monster/pets/`: os XMLs `mini shenlong.xml`, `guardian.xml`, `dragon skull.xml` e `dragon slayer.xml` servem como referencia de pet premium/summon, nao como arte pronta para o pet live.
- `DBO/DBO Backup/otclient/modules/game_monsterBar/` e `game_market/`: manter so como comparativo historico. O live ja tem `game_monsterbar` e `game_dbo_market` nativos.

## Nao usar no live

- `DBO/DBO Backup/servidor/source/`: source C++ antiga, utilidade baixa para o fluxo atual em `dbox/`.
- `DBO/DBO Backup/otclient/modules/game_dailyreward/`: pasta vazia.
- Logs, pacotes compactados redundantes e arquivos soltos do backup entram como lixo operacional, nao como referencia tecnica.

## Estado das sprites e pets

- O pet live existe em `dbox/data/scripts/dbo/130_pet_system.lua`, com as evolucoes `Pet Wild Cub`, `Pet Alpha Raptor` e `Pet Ancient Drake`.
- Hoje os cards de preview em `html/images/pets/cards/` ja usam renders reais para as tres evolucoes, mas ainda sao assets de site/AAC e nao sprite sheets jogaveis.
- `art/source/pets/sheets/` e `art/source/pets/fx/` ainda estao vazias.
- O backup nao trouxe sprite sheet plug-and-play para essa linha de pet. Trouxe somente XMLs de summons premium e UIs antigas.
- Conclusao: os sprites de gameplay do pet e os FX precisam ser criados do zero no pipeline atual, nao portados do backup.

## Proxima acao recomendada

- Depois decidir entre `game_donate` como modulo de pacote mensal ou como meta mensal de doacao.
- Em paralelo, criar os masters originais de `SPR-001` a `SPR-007` para fechar o pet com arte propria.
# DBO Beta Launch Checklist

## Travar antes do beta

- Fechar a Arena Budokai com coordenadas reais, sala de espera, teleporte e regra de ring-out.
- Auditar `dat/spr`, `looktype`, monsters e item ids para reduzir `invalid thing id` antes de abrir patch para player real.
- Validar a dungeon Lv.50 ponta a ponta: entrada, party, custo, combate, reward e boss final.
- Garantir que logout, death e reconnect nao quebrem Budokai, dungeon e estado de aura/transform.

## Economia e loja

- Fechar fluxo de pagamento PIX/cartao com webhook, log de entrega e rollback manual.
- Separar rewards de beta e rewards permanentes para nao inflar economia antes do wipe ou soft reset.
- Revisar preco de aura, premium vocation e pontos para nao queimar progressao no primeiro mes.
- Definir moeda tematica do servidor para Budokai, dungeons e future raids.

## Conteudo minimo de beta

- 1 dungeon ativa realmente jogavel e repetivel.
- Budokai diario com UX completa no mapa e no painel lateral.
- 1 linha de progressao por quest de aura.
- 1 mapa de treino premium ou endgame baseado em pesquisa web ja convertido em conteudo do servidor.

## Entregas ja prontas para validar

- Kaioh Annex com portal em Earth, hub proprio, NPC em portugues e quest base.
- Progressao do anexo com 3 etapas reais: Snakes, Janembas e Big Janemba.
- Dois portoes internos de quest no anexo para travar liberacao do setor central e da sala do boss.
- Sala do premio com terceiro portao, bau fisico e saida final para Earth.
- Checkpoint por progresso e alavanca do boss para evitar que a etapa final dependa de respawn automatico.
- Snake Way Trial liberado como continuacao do Kaioh Annex, agora em formato de rota longa com palacio, 3 selos fisicos, elite corrompida e boss manual.
- Reward atual do Snake Way ajustado para 1.6kk de experiencia, 16 Senzu Beans e unlock da aura de quest.
- Planeta do Sr. Kaioh liberado como terceira etapa do arco, agora em combate puro: pista orbital, setor 10x com Janemba Summons, elite corrompida e `Furious Janemba` no santuario final.
- O `Furious Janemba` agora usa pulsos de gravidade e invocacoes em fases para fugir do padrao de boss parado.
- Reward atual do treino do Sr. Kaioh ajustado para 2.25kk de experiencia, 20 Senzu Beans e buff permanente de treino de skill 1.5x.

## Balance atual do Kaioh Annex

- Estado atual propositalmente ajustado para teste rapido; a dificuldade pode ser alterada depois sem refazer a estrutura.
- Entrada: level 220.
- Etapa 1: 6 Snakes.
- Etapa 2: 4 Janembas.
- Etapa 3: 1 Big Janemba.
- Recompensa atual: 850k de experiencia e 8 Senzu Beans no bau final.
- Pontos mais faceis de rebalancear depois: `snakeKillsRequired`, `janembaKillsRequired`, `rewardExperience`, `rewardItemCount` e `monsterSpawns`.

## Observabilidade e suporte

- Logar compra de pontos, entrega de shop, join/leave do Budokai e entrada de dungeon.
- Revisar comandos de staff que ficam liberados no beta e bloquear o resto.
- Preparar anuncio de manutencao, reboot rapido e roteiro de rollback.
- Revisar mensagens no site/client para explicar o que ainda esta em teste.

## Regra para novos eventos e quests

- Toda nova quest/evento deve nascer com mapa de referencia pesquisado na web.
- Toda nova quest/evento deve listar bixos, mini-bosses, boss final e reward loop.
- Toda nova quest/evento deve entrar no painel lateral do client quando ficar acessivel.
- Toda nova quest/evento deve ser anotada em `DBO_PROGRESS.md` e no blueprint de conteudo.
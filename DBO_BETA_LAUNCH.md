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
- Tribunal de Yama liberado como quarta etapa do arco, com corredor infernal, ala dos condenados, ossuario de Big Janembas e reward final em bau.
- O `BOSS Skeleton Janemba` agora usa pulsos de julgamento, correntes que reposicionam a party e ondas extras no fim da luta.
- Reward atual do tribunal de Yama ajustado para 3.0kk de experiencia, 24 Senzu Beans e buff permanente de experiencia 1.15x contra monstros.
- Arena celestial liberada como quinta etapa do arco, com anel de abertura, arena superior, salao sagrado de Paikuhan e reward final em bau.
- O `BOSS Vegetto` agora usa rajadas celestiais, golpes de fusao e reposicionamento forcado para fugir do padrao de boss fixo.
- Reward atual da arena celestial ajustado para 3.6kk de experiencia, 28 Senzu Beans e bencao permanente de +2 magic level.
- Campo de Cell liberado como sexta etapa do arco, agora em formato de quest escalavel por estagios configuraveis e sem depender de evento temporario.
- O Cell perfeito agora usa vida ampliada por script, ondas de rajada, regeneracao e reposicionamento forcado para evitar luta estatica.
- Reward atual do campo de Cell ajustado para 4.6kk de experiencia, 32 Senzu Beans e bonus permanente de +18 speed.
- Monster Island liberada como setima etapa do arco, em formato de quest escalavel com costa selvagem, acampamento mecanico, santuario ancestral e reward final em bau.
- O Black Dragon agora usa fases de roar, mergulho, chamas em area e invocacoes de Dragon e Ancient Dinosaur para fugir do padrao de boss parado.
- Reward atual de Monster Island ajustado para 5.6kk de experiencia, 40 Senzu Beans e blessing ofensiva permanente de critico.
- Reward atual de Monster Island agora tambem destrava o `Companheiro Selvagem`, pet evolutivo com summon real, tres formas, XP por kill e duas skills de retenção para o mid/endgame.
- Muscle Tower liberada como oitava etapa do arco, em formato de torre escalavel com cinco pisos, elevadores por progresso, Ninja Murasaki, Buyon e reward final em bau.
- O `Major Metallitron` agora segura o topo da torre com fases de canhao magnetico, pulso de dispersao e invocacoes Red Ribbon para fugir do padrao de boss parado.
- Reward atual da Muscle Tower ajustado para 6.4kk de experiencia, 44 Senzu Beans, blessing permanente de +1400 max HP e pacote direto de materiais para evolucao do pet.
- Namek liberada como nona etapa do arco, em formato de campanha escalavel com praia invadida, vila sagrada, canyon patrulhado e reward final em bau.
- O `Patrol Frost` agora fecha a rota de Namek com rajadas imperiais, dispersao de party e invocacoes em fases para fugir do padrao de boss parado.
- Reward atual de Namek ajustado para 7.6kk de experiencia, 48 Senzu Beans, blessing permanente de +1800 KI maximo e 1 Radar para a futura linha das esferas.
- Sala do Tempo liberada como decima etapa do arco, em formato de quest curta de mastery com ecos, espelhos, sentinelas e reward final em bau.
- O `Chrono Avatar` agora fecha a rota da Sala do Tempo com pulsos de mastery, explosoes temporais, reposicionamento forcado e invocacoes em fases para fugir do padrao de boss parado.
- Reward atual da Sala do Tempo ajustado para 8.8kk de experiencia, 52 Senzu Beans e blessing permanente de +5% max HP e +5% KI maximo.
- Cell Games liberado como decima primeira etapa do arco, em formato de raid-quest fixa com sala de preparo, pads de entrada e arena final travada por grupo.
- O `Perfect Cell` agora fecha a rota do Cell Games com ondas de Cell Juniors, auto-destruicao em janela de burst, reposicionamento forcado e rajadas amplas sobre toda a arena.
- Reward atual do Cell Games ajustado de forma provisória para 10.2kk de experiencia, 56 Senzu Beans e um lote simples de materiais bio-androide para revisao posterior da reward da quest.
- Broly Tower liberada como decima segunda etapa do arco, em formato de torre endgame com quatro camadas, checkpoints por piso, reward room separada por camada e topo final manual.
- Trial de Legado liberada como decima terceira etapa do arco, com rota por linhagem para Goku, Vegeta, Piccolo, Android, Janemba e Shenron, tres setores por rota e blessing permanente por personagem.
- O `Supreme Broly` agora fecha o mes 6 com impactos amplos, dispersao forcada, adds lendarios e caches separados por camada antes do bau final.
- Reward atual da Broly Tower ajustado de forma provisória para 12.8kk de experiencia, 36 Senzu Beans, caches por camada e um pacote final simples de materiais lendarios para futura revisao.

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
- A linha oficial dos proximos 6 meses fica consolidada em `DBO_6_MONTH_CONTENT_ROADMAP.md` para evitar entrega solta sem continuidade.
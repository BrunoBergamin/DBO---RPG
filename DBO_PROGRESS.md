# DBO Progress

## Estado atual

- Criacao de personagem com perfil-base persistido em `player_storage`.
- Aura com unlock por quest/shop e bonus reais de speed e magic level.
- HUD do client mostrando perfil, aura, modo e estado do Budokai.
- Boss tracker do client agora destaca a vida dos bosses principais das quests custom e das Trials de Legado quando o jogador fixa o alvo.
- Modulo nativo de codigos no client com janela propria, botao no topmenu, opcode dedicado e fallback por `!code`, substituindo a ideia antiga de `!codeEventos`/`!codeDoacoes`/`!codeOutros`.
- Mercado interno `Mercado DBO` adicionado como modulo proprio no client + backend Lua no servidor, com anuncios por item da mochila, compra/cancelamento e dupla moeda (`gold` ou `points`).
- O novo mercado usa points sincronizados entre `accounts.premium_points` e `znote_accounts.points`, evitando divergencia entre client shop e AAC.
- A monetizacao do client shop agora ficou separada em tres fluxos reais: `Damage Scroll` por 25 points, scrolls de VIP por dias e vocation scrolls premium por 30 points cada.
- O `Damage Scroll` virou item consumivel real no servidor e, ao ser usado, libera um bonus permanente de +15% de dano total no personagem.
- O bonus ofensivo do shop foi implementado no core de combate do servidor, com storage dedicada (`910274`), em vez de depender de callbacks target-side por spell ou monster.
- A loja web agora aceita arte promocional por offer com `image_path` ou `image_url`, e o backlog `Sprits.md` passou a documentar as pastas reais para masters e imagens finais.
- A AAC agora tambem sobe com arte promocional inicial real: hero banner em `html/images/shop/banners/shop_hero_banner.svg`, cards em `html/images/shop/offers/*.svg`, preview cards do pet em `html/images/pets/cards/*.svg` e manifesto operacional em `art/source/sprite_manifest.md`.
- Os tres preview cards do pet ja foram atualizados com renders reais da linha evolutiva `Pet Wild Cub` -> `Pet Alpha Raptor` -> `Pet Ancient Drake`, mantendo pendentes apenas as sprite sheets e FX jogaveis.
- A auditoria do backup fechou o proximo reaproveitamento tecnico: `game_task` e a base server-side de tasks entram como melhor port futuro, `game_donate` fica como candidato para pacote/meta mensal, e a linha de pet do live segue sem sprite sheet pronta para reaproveitar.
- O primeiro reaproveitamento do backup ja virou sistema live: `Contratos DBO` agora existe como modulo nativo no client com opcode JSON proprio, fallback `!task` no servidor e contracts repeataveis baseados em Monster Island, Muscle Tower, Namek e Sala do Tempo.
- Painel lateral `Eventos DBO` no client reaproveitando o icone de dungeon, agora com aba de Budokai, dungeon ativa e cards de pesquisa para proximos mapas/raids.
- Budokai diario com:
  - janela de inscricao
  - fila persistida por storage do dia
  - bracket automatico por rodadas
  - campeao diario
  - recompensa base de experiencia e item
  - override de teste para staff
- Budokai agora tem arena fisica fixa criada por startup script, com sala de espera, ring-out por bounds, NPC em Earth e `!budokai setup ...` preservado apenas como override manual de staff.
- Pesquisa web adicional consolidada no blueprint com novos eixos de conteudo:
  - Sala do Tempo
  - Cell Games
  - Torre Karin / Sacred Land / Kami
  - Capsule Corp / Sala de Gravidade
  - Monster Island / pets
  - Janemba como raid de Inferno
  - passe mensal sem pay-to-win

## Comandos uteis

- `!aura`
- `!aura status`
- `!aura unlock quest`
- `!aura unlock shop`
- `!budokai status`
- `!budokai bracket`
- `!budokai join`
- `!budokai leave`

## Comandos de staff para teste

- `!budokai test registration 300`
- `!budokai test active 600`
- `!budokai test closed 60`
- `!budokai test reset`
- `!budokai forcewin NomeDoJogador`

## O que ainda falta neste bloco

- Ranking semanal e leitura rapida do historico fora do campeao diario.
- Recompensa em moeda/token tematica do servidor em vez de recompensa generica.
- Levar a dungeon Lv.50 do popup/cheque para fluxo completo com sala, reward e boss final validado.
- Converter a pesquisa web em mapas jogaveis dentro do servidor, com mobs e boss final reais.
- Fechar o proximo passe da loja com produtos cosmeticos reais e pacote mensal com recompensa diaria/task sem misturar isso com vantagem de combate extra.

## Entrega imediata de mapa custom

- Chunk custom autoral `Kaioh Annex` criado via startup script para nao depender de OTBM externo/licenca incerta.
- Entrada fisica em Earth criada a partir da Small City, escolhendo automaticamente um tile livre ao redor do templo.
- Fluxo novo: portal em Earth -> hub isolado -> level door 220 -> mapa custom.
- TP de retorno no hub e no proprio mapa levam de volta para Earth.
- NPC `Guia do Kaioh` criado em portugues dentro do hub do anexo.
- Quest base do mapa adicionada com quest log, progresso por kills e recompensa final.
- Monstros colocados no chunk via respawn script: Snakes, Janembas e Big Janemba.
- Progressao interna agora usa dois portoes de quest reais: um libera o setor dos Janembas e outro libera o boss final.
- Fechamento novo da rota: terceiro portao, sala do premio, bau fisico e saida final para Earth.
- Balance atual mantido simples de editar depois: level 220, 6 Snakes, 4 Janembas, 1 Big Janemba, 850k exp e 8 Senzu Beans.
- Etapa final agora tem checkpoint por progresso e alavanca real para invocar o Big Janemba, sem depender de respawn automatico do boss.
- Nova ala jogavel do arco: `Snake Way Trial`, aceita pelo Guia do Kaioh depois do anexo, com checkpoint por progresso, boss por alavanca e reward em bau.
- O Snake Way deixou de ser so um trecho curto e virou uma rota longa: ponte inicial, zona infernal, Palacio da Princess Snake, camara corrompida e santuario final.
- A prova longa do Snake Way agora usa 3 selos fisicos, 1 camada extra de elite (`Quest Hell Janemba`) e checkpoint separado para o palacio e para a camara corrompida.
- A rota do Snake Way continua ligada no sistema real: ao concluir toda a jornada, o player libera a aura de quest `Alma do Dragao`.
- Novo bloco jogavel do arco apos o Snake Way: `Planeta do Sr. Kaioh - Treino de Gravidade`, aceito pelo mesmo Guia do Kaioh com entrada por palavra-chave e checkpoint por progresso.
- O treino do Sr. Kaioh foi simplificado para combate puro: Janembas orbitais -> Janemba Summons no setor 10x -> elites corrompidas -> `Furious Janemba` -> bau final.
- O `Furious Janemba` agora tem mecanicas de boss em fases: pulsos de gravidade periodicos, invocacoes adicionais e pico de pressao no fim da luta.
- A recompensa do treino do Sr. Kaioh agora tambem libera um buff permanente de treino de skill em 1.5x para o personagem que concluir a rota.
- Quarta etapa do arco liberada: `Tribunal de Yama - Portoes do Inferno`, com corredor infernal, ala dos condenados, ossuario de Big Janembas e boss final `BOSS Skeleton Janemba`.
- O `BOSS Skeleton Janemba` agora usa mecanicas proprias de arena: pulsos de julgamento, correntes que reposicionam os jogadores e invocacoes extras em fases.
- A recompensa do tribunal de Yama libera um buff permanente de experiencia 1.15x contra monstros, aplicado por callback no ganho de experiencia.
- Quinta etapa do arco liberada: `Ceu do Outro Mundo - Arena Celestial`, com anel de abertura, arena superior, salao sagrado de Paikuhan e boss final `BOSS Vegetto`.
- O `BOSS Vegetto` agora usa mecanicas de fusao em fases: rajadas celestiais, reposicionamento forcado na arena e invocacoes de guerreiros do Outro Mundo.
- A recompensa da arena celestial libera uma bencao permanente de +2 magic level aplicada pelo core do sistema DBO.
- Sexta etapa do arco liberada: `Campo de Cell - Prova Escalavel`, estruturada como quest linear com estagios parametrizados por area e kills, sem depender de evento.
- O campo de Cell agora escala por configuracao: anel externo de Cells, palco dos campeoes, ala de regeneracao e boss final Cell perfeito com vida ajustada por script.
- A recompensa do campo de Cell libera um impulso permanente de velocidade, integrado no core de blessings do sistema DBO para futuras quests escalaveis.
- Setima etapa do arco liberada: `Monster Island - Cacada Selvagem`, com costa viva, acampamento mecanico, santuario ancestral e boss final `Black Dragon`.
- Monster Island reaproveita o padrao escalavel do campo de Cell: estagios por area, checkpoints, alavanca do boss, bau final e respawn controlado por script.
- O `Black Dragon` agora entra como boss alfa com mecanicas de roar, mergulho, chamas em area e invocacoes de feras antigas em fases.
- A recompensa de Monster Island libera um blessing ofensivo permanente de +2% critical hit chance e +12% critical extra damage, expandindo o core para buffs de critico.
- Monster Island agora tambem libera o `Companheiro Selvagem`, primeiro pet evolutivo do servidor, com summon real, progressao ate o level 30 e tres formas: `Filhote Selvagem`, `Raptor Alfa` e `Draco Ancestral`.
- O pet ganha bond XP por kill enquanto estiver invocado, recebe bonus extra em alvos de Monster Island e foi desenhado para puxar repeticao de hunt e retorno ao mapa ao longo do mes 1.
- A progressao do pet agora exige materiais de transformacao para liberar `Raptor Alfa` e `Draco Ancestral`, reforcando loop de hunt e retencao.
- A primeira skill do pet virou um passivo de fatal-save: ao tomar dano letal, o player fica com 1 HP, recebe 3 segundos de imunidade e entra em cooldown de 60 segundos; a segunda skill continua como `Renovacao Primordial`, com cura e KI completos em cooldown proprio.
- O segundo mes do roadmap ja saiu do papel com `Muscle Tower - Cerco Red Ribbon`, quest em cinco pisos com soldados Red Ribbon, Ninja Murasaki, Buyon e boss final `Major Metallitron`.
- A recompensa da Muscle Tower libera uma blindagem Red Ribbon permanente de +1400 HP maximos e entrega um pacote direto de materiais para acelerar a evolucao do pet de Monster Island.
- A nona etapa do arco agora esta liberada: `Namek - Guerra pelas Esferas`, com praia invadida, vila sagrada, canyon patrulhado e boss final `Patrol Frost`.
- Namek segue o mesmo padrao escalavel do arco: tres rotas com checkpoints por area, alavanca de boss, bau final e respawn controlado por script.
- O `Patrol Frost` agora usa rajadas imperiais, dispersao da party e fases com adds de `Freeza Raider`, `Freeza Enforcer` e `Dodoria` para evitar luta parada.
- A recompensa de Namek libera uma sintonia permanente de KI de +1800 max mana pelo core de blessings e entrega um `Radar` como gancho direto para a futura linha das esferas.
- A decima etapa do arco agora esta liberada: `Sala do Tempo - Trial de Mastery`, com ala dos ecos, sala dos espelhos, prova de gravidade e boss final `Chrono Avatar`.
- A Sala do Tempo segue o mesmo padrao escalavel do arco: setores curtos, checkpoint por progresso, alavanca de boss, bau final e respawn controlado por script.
- O `Chrono Avatar` agora usa pulsos de mastery, explosoes temporais, reposicionamento forcado da party e invocacoes de `Temporal Echo`, `Mirror Adept` e `Mastery Sentinel` para fugir do padrao de boss parado.
- A recompensa da Sala do Tempo amplia o core de blessings com percentuais e libera +5% max HP e +5% KI maximo de forma permanente.
- A decima primeira etapa do arco agora esta liberada: `Cell Games - Raid Quest`, com aquecimento da arena, ala dos Cell Juniors, elite bio-androide e arena final `Perfect Cell` travada por grupo.
- O Cell Games muda o padrao tecnico do arco no boss final: agora a raid entra por pads, e a alavanca teleporta o grupo para uma arena isolada antes de invocar o Perfect Cell.
- O `Perfect Cell` agora usa rajadas amplas, ondas de Cell Juniors, auto-destruicao com janela de burst e reposicionamento forcado para fugir do padrao de boss parado.
- O reward do Cell Games foi mantido propositalmente provisório, com um pacote de materiais bio-androide simples para permitir revisao individual de reward mais tarde sem travar o roadmap de quests.
- A decima segunda etapa do arco agora esta liberada: `Broly Tower - Endgame Quest`, com quatro camadas brutais, caches separados por camada e topo final `Supreme Broly`.
- A decima terceira etapa do arco agora esta liberada: `Trial de Legado - Raca/Personagem`, com rota dinamica por linhagem para Goku, Vegeta, Piccolo, Android, Janemba e Shenron, tres setores por legado e blessing permanente no bau final.
- A Broly Tower reaproveita a base tecnica da Muscle Tower, mas fecha o mes 6 com uma reward room por camada em vez de um unico bau linear.
- O `Supreme Broly` agora segura o topo com impactos amplos, dispersao forcada e invocacoes de `Broly Berserker`, `Broly Vanguard` e `Legendary Broly` para fugir do padrao de boss parado.
- O reward da Broly Tower foi mantido provisório e separado por camada para permitir revisao individual da reward depois, sem travar a linha futura de trials de raca/personagem.
- Roadmap de 6 meses fechado em `DBO_6_MONTH_CONTENT_ROADMAP.md`, mantendo a expansao em formato de quest escalavel em vez de eventos soltos.

## Proximo alvo recomendado

- O pacote principal de quests de 6 meses foi fechado com a Trial de Legado e o Budokai agora ja roda em arena fisica fixa.
- O proximo passo natural fica em tuning de combate PvP/PvE e no reward loop do Budokai, com ranking semanal e moeda tematica.
- Preparar a tabela de rewards finais da Broly Tower e das trials sem quebrar PvP nem o pacing do endgame.
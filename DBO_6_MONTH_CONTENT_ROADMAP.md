# DBO Roadmap de 6 Meses

## Direcao

- Nada de evento solto como eixo principal. A trilha oficial do servidor continua em formato de quest escalavel, com checkpoint, boss por alavanca, bau final e recompensa permanente ou loop repetivel.
- O objetivo nao e despejar mapa. O objetivo e manter o player ocupado por 6 meses com progressao clara, boss fight diferente e motivo para voltar.

## Mes 1

- Entrega: `Monster Island - Cacada Selvagem`.
- Trials de Raca/Personagem como fechamento do mes 6 para dar identidade de progressao por personagem.

Status atual do mes 6:

- Broly Tower implementada.
- Trial de Legado implementada para as linhas de Goku, Vegeta, Piccolo, Android, Janemba e Shenron.
- Fechamento do pacote de quests de 6 meses concluido; Budokai com arena fisica fixa entrou no bloco pos-roadmap e o proximo eixo recomendado passa a ser combate e tuning de reward/ranking.
- Loop: costa selvagem -> acampamento mecanico -> santuario ancestral -> `Black Dragon`.
- Reward: +2% critical hit chance e +12% critical extra damage.
- Gancho para frente: pet evolutivo ja ativo com bond XP por kill, tres formas, duas skills e base pronta para afinidade, caca de elite e novas especies.

## Mes 2

- Entrega: `Muscle Tower - Cerco Red Ribbon`.
- Estado: implementada.
- Formato: torre escalavel de 5 a 7 andares, um mini-boss por piso e checkpoint a cada duas fases.
- Roster alvo: soldados Red Ribbon, elite, Ninja Murasaki, Buyon e boss de topo mecanico `Major Metallitron`.
- Reward atual: +1400 max HP permanentes e pacote de materiais de evolucao do pet.
- Reuso tecnico: mesmo padrao de setores, gates por storage e boss room isolada.

## Mes 3

- Entrega: `Namek - Guerra pelas Esferas`.
- Estado: implementada.
- Formato: hub reutilizavel + 3 rotas de invasao + boss de patrulha final.
- Roster alvo: `Freeza Raider`, `Namek Guardian`, `Namekuseijin Warrior`, `Freeza Enforcer`, `Dodoria` em fases e boss final `Patrol Frost`.
- Reward atual: +1800 KI maximo permanentes e `Radar` para a futura linha das esferas.
- Reuso tecnico: mapa modular, checkpoints por rota e counters por area.

## Mes 4

- Entrega: `Sala do Tempo - Trial de Mastery`.
- Estado: implementada.
- Formato: arenas curtas e densas, com tres alas de mastery, checkpoint por sala e boss final manual.
- Roster atual: `Temporal Echo`, `Temporal Echo Agile`, `Mirror Adept`, `Mastery Sentinel` e boss final `Chrono Avatar`.
- Reward atual: blessing permanente de +5% max HP e +5% KI maximo.
- Reuso tecnico: quest curta, mapa modular por startup script, respawn simples por tabela e extensao do core para blessings percentuais.

## Mes 5

- Entrega: `Cell Games - Raid Quest`.
- Estado: implementada.
- Formato: raid-quest fixa por quest, com aquecimento da arena, surto de Cell Juniors, sala de preparo e arena final travada por grupo.
- Roster atual: `Cell Games Challenger`, `Cell Junior`, `Cell Junior Elite` e boss final `Perfect Cell`.
- Reward atual: pacote provisório de materiais bio-androide, mantido simples para revisao posterior do reward da quest.
- Reuso tecnico: faseamento de boss mais complexo, auto-destruicao em janela de burst, teleporte por pads e lock da arena final por grupo.

## Mes 6

- Entrega: `Broly Tower` + `Trials de Raca/Personagem`.
- Estado: `Broly Tower` implementada. Trial de Legado implementada como fechamento do pacote de quests e Budokai fisico iniciado no bloco seguinte.
- Formato atual: torre endgame com quatro camadas progressivas, checkpoint por piso, topo manual por alavanca e sala final com caches separados por camada.
- Roster atual: `Broly Brute`, `Broly Berserker`, `Broly Vanguard`, `Legendary Broly` e boss final `Supreme Broly`.
- Reward atual: caches separados por camada + pacote final provisório, mantido simples para revisao posterior do reward da torre.
- Reuso tecnico: torre multi-floor reaproveitando o padrao da Muscle Tower, boss em fases e reward room com chests separados por camada.

## Regra de producao

- Toda entrega nova precisa ter 3 ou 4 estagios jogaveis antes do boss final.
- Todo boss maior precisa ter ao menos 2 fases e uma forma de reposicionar ou punir grupo parado.
- Toda quest nova precisa entrar no Guia do Kaioh, no painel lateral do client, no quest log e na documentacao.
- Toda recompensa permanente precisa entrar pelo core de blessings para manter o sistema escalavel.

## Ordem recomendada de implementacao

1. Muscle Tower.
2. Guerra de Namek.
3. Sala do Tempo.
4. Cell Games.
5. Broly Tower.
6. Trials de raca/personagem.
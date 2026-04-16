# DBO Progress

## Estado atual

- Criacao de personagem com perfil-base persistido em `player_storage`.
- Aura com unlock por quest/shop e bonus reais de speed e magic level.
- HUD do client mostrando perfil, aura, modo e estado do Budokai.
- Painel lateral `Eventos DBO` no client reaproveitando o icone de dungeon, agora com aba de Budokai, dungeon ativa e cards de pesquisa para proximos mapas/raids.
- Budokai diario com:
  - janela de inscricao
  - fila persistida por storage do dia
  - bracket automatico por rodadas
  - campeao diario
  - recompensa base de experiencia e item
  - override de teste para staff
- Budokai agora tem infraestrutura de arena fisica opcional com sala de espera, ring-out por bounds e setup runtime da staff via `!budokai setup ...`, mantendo fallback logico enquanto coordenadas fixas nao forem fechadas.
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

- Coordenadas reais da Arena Budokai e sala de espera.
- Regras de ring-out e teleporte de competidores.
- NPC de inscricao e ranking semanal.
- Recompensa em moeda/token tematica do servidor em vez de recompensa generica.
- Levar a dungeon Lv.50 do popup/cheque para fluxo completo com sala, reward e boss final validado.
- Converter a pesquisa web em mapas jogaveis dentro do servidor, com mobs e boss final reais.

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

## Proximo alvo recomendado

- Subir o proximo bloco do arco Karin -> Snake Way -> Kaioh com um hub social real no planeta do Sr. Kaioh, um treino tecnico adicional ou uma saida para Heaven/Hell apos o treino de gravidade.
- Fechar a Arena Budokai real com uso de `/pos` para capturar coordenadas e acoplar ring-out ao evento atual.
- Escolher a primeira entrega PvE da nova pesquisa: Monster Island ou Cell Games.
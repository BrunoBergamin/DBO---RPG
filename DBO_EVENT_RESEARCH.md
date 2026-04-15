# DBO Event Map Research

## Fontes consultadas

- World Martial Arts Tournament
- Snake Way
- Princess Snake's Palace
- King Kai's Planet
- Hell
- Muscle Tower

## Eventos e mapas priorizados

### Budokai / Papaya Island

- Uso no servidor: evento diario principal de PvP.
- Estrutura de mapa: area de inscricao, preliminares indoor, sala de espera e arena central com ring-out.
- Bixos ou NPCs: announcer, staff de inscricao, maquina de classificatoria opcional.
- Boss final: nao se aplica; o foco e PvP. Para evento especial, pode existir divisao elite com campeao anterior como defensor.
- Reward loop: zeni, token de torneio, cosmetics e aura exclusiva.

### Caminho da Serpente

- Uso no servidor: quest de mobilidade e trial de resistencia.
- Estrutura de mapa: rota linear longa, bordas perigosas, checkpoints e risco de queda para o Inferno.
- Bixos: sweeper, onis menores, sombras de queda e guardas do Outro Mundo.
- Boss final: Princess Snake.
- Reward loop: stamina item, unlock de treino, materiais de aura ou requisito para fly/endgame.

### Princess Snake's Palace

- Uso no servidor: dungeon trap dentro do arco do Snake Way.
- Estrutura de mapa: palacio com lobby, corredores internos, sala da princesa e hot spring falsa.
- Bixos: Mansion Snake, Patrol Ghost, attendants e serpentes elites.
- Boss final: Princess Snake em forma gigante.
- Reward loop: item de progressao, aura rara ou chave para trial do Sr. Kaioh.

### Planeta do Sr. Kaioh

- Uso no servidor: trial tecnico e mapa de treino premium.
- Estrutura de mapa: planeta pequeno, circular, com road de volta completa e poucos landmarks.
- Bixos ou alvos: Bubbles, Gregory e ghosts da Ginyu Force em versao de treino.
- Boss final: prova tecnica do Kaioh ou simulacao de elite training.
- Reward loop: unlock de tecnica, bonus passivo e evolucao de forma.

### Inferno

- Uso no servidor: raid dark de medio e alto nivel.
- Estrutura de mapa: Bloody Pond, setor gelado, Needle Mountain, prisao e area corrompida.
- Bixos: onis, ghosts, zombies, vampires, liches, Cell, Frieza e Ginyu Force como elites.
- Boss final: Janemba.
- Reward loop: loot raro, shader/aura dark, material de transform e token de raid.

### Muscle Tower

- Uso no servidor: dungeon vertical Red Ribbon.
- Estrutura de mapa: torre de 6 andares com garagem, soldados, floor puzzle, labirinto, sala do Buyon e comando final.
- Bixos: soldados RR, Spy Dog, Spy Robot, Murasaki brothers e androides experimentais.
- Boss final: General White no topo, com Major Metallitron e Buyon como checkpoints fortes.
- Reward loop: equipamentos Red Ribbon, chave de laboratorio e gancho para Dr. Gero.

## Ordem sugerida de implementacao

1. Fechar Budokai real no mapa usando a logica que ja existe.
2. Validar a dungeon Lv.50 e promovela para conteudo oficial de beta.
3. Subir Princess Snake's Palace como primeira dungeon pesquisada da web.
4. Subir Muscle Tower como dungeon/quest Red Ribbon.
5. Deixar Inferno + Janemba para raid de endgame depois que a economia estiver estabilizada.

## Regra operacional

- Sempre que criar evento ou quest nova, anexar a referencia de mapa pesquisada.
- Sempre que criar evento ou quest nova, definir bixos comuns, elite e boss final.
- Sempre que criar evento ou quest nova, definir reward loop e motivo de repeticao.
- Sempre que criar evento ou quest nova, refletir o acesso no painel lateral do client.
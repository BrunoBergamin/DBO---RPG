# DBO Content Blueprint

## Base tecnica entregue nesta etapa

- Perfil-base de personagem salvo na criacao via storage `910020`, pronto para apontar para sprites 45 graus futuras.
- Aura com bonus reais no servidor via `Condition(CONDITION_ATTRIBUTES)` e `Condition(CONDITION_HASTE)`.
- Budokai diario com janela de inscricao, fila, broadcast e sync para o HUD do client.
- Budokai agora tambem tem bracket automatico, campeao diario, recompensa base e modo de teste para staff sem depender ainda de arena fixa.
- Client HUD atualizado para mostrar perfil, aura, modo e fase do Budokai.

## Pipeline de sprites e assets

- O renderer atual continua ideal para o teu objetivo porque o OTClient/Tibia ja trabalha em perspectiva isometrica de 45 graus.
- O gargalo nao e o motor. O gargalo e o pipeline de assets: `dat/spr`, outfits, monsters e item ids precisam ficar sincronizados com o servidor.
- Para cada personagem jogavel, o pipeline correto e:
  - definir `profile_id` de criacao
  - mapear esse perfil para `looktype` final do client
  - manter o mesmo `profile_id` para futuras evolucoes, costumes premium e formas especiais
- Para animacao avancada com 9 frames, o cliente aguenta receber novos assets, mas a troca precisa ser feita com alinhamento total dos ids para nao repetir os erros de `invalid thing id` ja vistos no projeto.

## Lugares e ganchos de conteudo

### Arena Budokai

- Referencia forte: Tenkaichi Budokai com preliminares, top 8, ring-out, contagem e premio em zeni.
- Estrutura recomendada:
  - NPC de inscricao
  - sala de espera de participantes
  - maquina de soco para classificatoria rapida
  - chaveamento top 8
  - modo alternativo battle royale para eventos especiais
- Gancho de progressao:
  - ranking semanal
  - cosmeticos exclusivos
  - aura de torneio
  - tickets para divisao elite

### Caminho da Serpente

- Referencia forte: jornada longa, risco de queda, atalhos falsos, Princess Snake e acesso ao Kaioh.
- Loop ideal para MMO:
  - dungeon linear em grupo de 3 a 5 jogadores, e nao corrida solo
  - waves de oni, cobras demoniacas e mini-bosses de ponte
  - castelo da Princess Snake como checkpoint falso com boss de charme e sono
  - quedas laterais levando para rotas punitivas no Inferno em vez de morte simples
  - final servindo como chave de acesso permanente ao Planeta do Sr. Kaioh
- Recompensas recomendadas:
  - acesso ao treino do Kaioh
  - primeiro item de mobilidade/endurance
  - token de rota celestial para futuras quests do Outro Mundo
- O projeto ja cita Caminho da Serpente em quests atuais, entao da para reaproveitar o tema em vez de recriar do zero.

### Planeta do Sr. Kaioh

- Referencia forte: gravidade 10x, Bubbles, Gregory, Kaio-ken, Genki Dama e treino tecnico.
- Loop ideal:
  - mapa pequeno, redondo e denso, com circuito curto mas extremamente perigoso
  - prova inicial de aguentar gravidade antes mesmo de lutar
  - task de capturar Bubbles e trial de acertar Gregory sob penalidade de gravidade
  - treinos diarios e semanais de explosao, controle de KI e resistencias
  - unlock de tecnicas Kai, passivos de KI e refinamento de transformacao
- Regra de design:
  - o planeta nao deve ser um mapa vazio grande; ele deve ser um hub pequeno de treino de alto valor.

- Implementacao provisoria no projeto:
  - `Kaioh Annex` carregado por startup como chunk isolado e acessado por TP em Earth
  - hub de entrada com `gate of expertise` level 220 antes do mapa principal
  - retorno rapido para Earth sem precisar integrar o chunk no `DboX.otbm` agora

### Ceu, Inferno e Outro Mundo

- Referencia forte: King Yemma, Check-In Station, Goz e Mez, setores do Inferno, torneio do Outro Mundo e Janemba.
- Loop ideal:
  - King Yemma como hub de contratos semanais, julgamento e liberacao de acessos
  - prison sectors com Cell, Freeza, Ginyu e zonas corrompidas por Janemba
  - trial de Goz e Mez baseado em forca, velocidade e suporte em grupo
  - portal entre Inferno e Outro Mundo como hub de endgame e reentrada de raids
  - cadeia de raid do Soul Cleansing Machine culminando em Janemba
- O Inferno funciona muito bem para raids, bosses e linhas dark sem quebrar a fantasia do anime.

### Torre Karin, Terra Sagrada e Plataforma Kami

- Referencia forte: Sacred Land of Korin, Karinga Tribe, Korin Tower, Lookout, Pendulum Room e Senzu.
- Funcao ideal no servidor:
  - grande arco de early e midgame de progressao vertical
  - subida da torre como trial real de resistencia e checkpoints
  - questline da tribo Karinga com defesa da floresta e invasores tipo Red Ribbon
  - Pendulum Room como instancia de memoria/espirito para trials especiais
  - Plataforma Kami como hub de tecnicas divinas, teleporte e acesso a Sala do Tempo
- Recompensas recomendadas:
  - uso controlado de Senzu
  - teleporte sagrado
  - trials de KI e meditacao

### Sala do Tempo

- Referencia forte: Hyperbolic Time Chamber com tempo comprimido, gravidade 10x, ar rarefeito e limite de uso.
- Funcao ideal no servidor:
  - instancia semanal de treino solo ou duo com entrada limitada por ticket
  - desafios por fases de sobrevivencia, controle, burst e disciplina de KI
  - ambiente branco/minimalista para destacar efeitos e transformacoes
  - progresso focado em mastery de forma, KI e tecnicas, nao em farm bruto infinito
- Regras de equilibrio:
  - limite de entradas por semana
  - recompensas fortes, mas com teto
  - sem virar sala de grind infinito automatizavel

### Capsule Corp e Sala de Gravidade

- Referencia forte: Gravity Machine de 100G a 500G e treino com drones/alvos.
- Funcao ideal no servidor:
  - sistema permanente de treino escalavel por dificuldade
  - desafios de esquiva, precisao, controle de KI e manutencao de combo sob peso alto
  - desbloqueio progressivo de salas 10G, 50G, 100G, 300G e 500G
  - uso como ponte entre conteudo terrestre e conteudo celestial
- Monetizacao saudavel:
  - vender apenas visual, tema ou atalho de acesso social
  - nunca vender poder bruto por gravidade premium

### Cell Games

- Referencia forte: preparacao publica, arena central, Cell Juniors, auto-destruicao e beam clash final.
- Funcao ideal no servidor:
  - evento semanal/quinzenal de raid com anuncio global e tempo de preparacao
  - fase 1 contra Perfect Cell em arena aberta
  - fase 2 com Cell Juniors punindo grupos sem suporte/tank
  - fase 3 com auto-destruicao, fuga ou counterplay de selamento/teleporte
  - fase final com beam clash ou janela de burst coordenado
- Recompensas recomendadas:
  - materias bio-android raras
  - cosmeticos de campeao
  - itens para evolucao de slots ou pets raros

### Monster Island

- Referencia forte: Android 17 ranger, poachers, Minotaurus e Cell Jr. domados.
- Implementacao atual no servidor: `Monster Island - Cacada Selvagem` como setima etapa do arco, com costa, acampamento mecanico, santuario ancestral e `Black Dragon` como boss alfa.
- Funcao ideal no servidor:
  - zona PvE viva com eventos dinamicos anti-cacadores
  - questline de ranger para desbloqueio do sistema de pets
  - cacadas de elite contra monstros raros e Cell Jr. especiais
  - escolha de um pet final por papel apos concluir a linha principal da ilha
- Pets recomendados para a primeira leva:
  - Guardian: absorve dano e gera escudo curto
  - Support: cura, limpa debuff e acelera KI
  - Assault: dano extra, crit e execucao

### Torneio do Outro Mundo

- Referencia forte: chaveamento de mortos ilustres, regras estranhas, ring-out e premio de treino do Dai Kaioh.
- Funcao ideal no servidor:
  - torneio semanal alternativo ao Budokai, com foco PvE/PvP controlado por NPCs campeoes
  - lutas contra guerreiros especiais com gimmicks proprios, como agua, clones e elasticidade
  - etapa final contra campeao estilo Pikkon ou chefe rotativo do Outro Mundo
- Recompensas recomendadas:
  - manuais de tecnica do Outro Mundo
  - cosmeticos celestiais
  - currency para linhas de endgame espiritual

### Outros universos e planetas do anime

- Estrategia recomendada:
  - comecar por hubs fortes e reutilizaveis
  - depois abrir planetas por arco, nao por volume de mapa
- Ordem sugerida:
  - Terra / Karin / Kami / Capsule Corp
  - Sacred Land / Monster Island / Cell Games
  - Namek / tropas de Freeza / Dragon Balls
  - Outro Mundo / Caminho da Serpente / Kaioh / Sala do Tempo
  - Inferno / Janemba / ressurgimento de viloes
  - Universos extras como seasonal endgame

## Sistemas recomendados

### Fly com sprites proprias

- O jeito certo e separar `estado de voo`, `camada visual` e `regras de colisao`.
- Nao trate fly como simples haste.
- Base recomendada:
  - estado server-side indicando se o player esta voando
  - whitelist de tiles/areas que aceitam voo
  - sprite e animacao proprias por perfil e forma
  - efeitos de subida, hover e pouso
  - não poder estar pk ou pz (quando alguem ataca).

### Colisao de poderes em linha reta

- Melhor abordagem: tratar cada beam como entidade de combate com `owner`, `direction`, `range`, `priority` e `tick`.
- Quando dois beams se encontram:
  - compara poder total
  - gera ponto de colisao
  - cria minigame de empurre ou ruptura
  - resolve explosao, knockback ou beam dominante
- Isso deve nascer como sistema proprio, nao como spell tradicional isolada.

### Aura vendida ou conquistada por quest

- Modelo recomendado:
  - aura de entrada por quest grande
  - aura premium por shop
  - auras raras por raid/budokai/colecao de esferas
- Bonus ideais:
  - speed
  - magic level
  - crit
  - cooldown reduction
  - resistencia por elemento
- O patch atual ja deixa speed e magic level prontos. O resto pode crescer no mesmo sistema.

### Passe mensal de missoes

- Referencia util de web: battle pass moderno funciona melhor quando da rotina e recompensa visual sem virar pay-to-win.
- Modelo recomendado para DBO:
  - trilha gratuita e trilha premium progredindo juntas
  - progresso por quests, tasks, bosses, dungeon e Budokai, nao por grind morto
  - formato por paginas/blocos para o player escolher ordem de recompensa
  - passe ativado nao deve expirar depois da compra, para evitar FOMO toxico
- Regra obrigatoria:
  - nunca colocar transformacao, tecnica, status ou vantagem de combate no passe pago
  - passe mensal deve entregar so cosmetico, quality of life leve, titulo, outfit, trilha de aura, skin de pet e moeda social

### Bosses com telegraph limpo

- Todo boss maior precisa ler bem no chao e na tela.
- Padrao recomendado:
  - circulo vermelho para explosao
  - cone laranja para breath/beam frontal
  - linha branca/azul para corte/raio carregado
  - janela minima de 0.8s a 1.5s entre aviso e impacto
- Aplicacoes diretas:
  - Cell: auto-destruicao com zona crescente
  - Janemba: portais e cortes dimensionais cruzados
  - Kaioh trials: pulsos de gravidade e choque de KI
  - Princess Snake: charme, sono e tapete-trap

### KI, roles e identidade de vocacao

- `magic level` deve virar `KI` na interface e nas descricoes sempre que tocarmos HUD, status e site.
- O endgame tem que ser montado por papel, nao so por sprite bonita.
- Papeis-base recomendados:
  - Striker: burst, beam clash, execute
  - Tank: controle de boss, provocacao, reducao de dano
  - Support: cura, cleanse, buff, shield, ressureicao limitada
  - Control: slow, break de canalizacao, debuff, zone denial
- Vips e vocacoes premium podem ter variedade maior, mas nunca dominar numericamente tudo ao mesmo tempo.

### Pets, raridade e slots

- O sistema de pets precisa nascer junto com Monster Island e Outro Mundo, nao como acessorio solto.
- Regras-base:
  - pet tem nivel, afinidade e evolucao
  - pet tem 3 slots proprios: collar, core e relic
  - gear do jogador pode nascer com 0 a 3 slots conforme raridade
- Raridades recomendadas:
  - comum
  - raro
  - epico
  - lendario
  - divino
- Os melhores efeitos devem misturar utilidade e identidade, nao so numero bruto.

### Ordem realista de execucao

- Fase 1:
  - Karin / Sacred Land / Kami como eixo de progressao inicial
  - Caminho da Serpente em grupo
  - Planeta do Sr. Kaioh como primeira grande unlock de tecnica
- Fase 2:
  - Monster Island e sistema base de pets
  - Cell Games como primeiro raid-evento forte
  - Sala de Gravidade como treino permanente escalavel
- Fase 3:
  - Outro Mundo completo
  - Inferno com Janemba
  - Sala do Tempo e refinamento de transformacoes
- Fase 4:
  - multiverso seasonal
  - passe mensal de missoes so com cosmetico e loop social

## Quests e missoes especiais por personagem

- Em vez de criar uma quest chain para cada vocacao inteira, usa tres camadas:
  - quest global de mundo
  - quest de raca/origem
  - trial unica de personagem
- Exemplo:
  - Piccolo/Namek: meditacao, fusao espiritual, defesa de Namek
  - Vegeta: orgulho saiyajin, invasao elite, rivalidade, gravidade extrema
  - Goku: treino, Kaio-ken, Genki Dama, mastery por sacrificio
  - Gohan: estudos, desbloqueio oculto, rage state
  - Future Trunks: linhas temporais, Androids, missao de ruptura dimensional

## Observacoes de producao

- Nao vale sair trocando sprite aleatoria sem planilha de ids.
- Antes de importar nova arte, fecha uma planilha unica com:
  - `profile_id`
  - `looktype`
  - outfit base por sexo
  - monstruos e seus ids
  - item ids de paredes, portas, chao e objetos especiais
- Para sprites novas, o caminho seguro e usar arte original/comissionada ou devidamente licenciada.

## Proxima fase sugerida

- Levar o Budokai do bracket logico para arena real com coordenadas, sala de espera e ring-out.
- Criar o estado de fly com suporte de area e efeitos.
- Comecar o sistema de beam clash como modulo proprio de combate.
- Fechar a tabela definitiva de `profile_id -> looktype final` antes da troca de assets.
-Regdra : sempre que criar eventos e quests buscar mapas aleatórios na web e ja implementar.
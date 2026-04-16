# Plano de Teste e Hospedagem DboX

Este documento define o caminho recomendado para testar o projeto agora e mover depois para outra maquina sem improviso.

## Resposta curta

- Nao, voce nao precisa de um servidor 24 horas agora para teste local interno.
- Sim, voce vai precisar de uma maquina ligada enquanto houver pessoas testando de fora.
- Para beta fechado ou uso continuo, o melhor custo x praticidade tende a ser uma VPS Linux, nao um servidor dedicado.

## O que fazer agora

### Fase 1: Teste local na mesma maquina

Objetivo:

- validar banco
- validar AAC
- validar criacao de conta e personagem
- validar login no cliente

Checklist:

1. Instalar dependencias locais.
2. Sincronizar AAC, TFS e cliente.
3. Importar o banco.
4. Colocar o TFS para rodar.
5. Fazer smoke test completo.

Comandos previstos no workspace:

```powershell
.\instalar_dependencias_windows.ps1 -Perfil Xampp -Executar
.\configurar_ambiente_local.ps1 -DbPassword SUA_SENHA -ServerName "DboX Teste" -Executar
.\importar_banco_local.ps1 -Executar
.\iniciar_teste_local.ps1
```

Observacao importante:

- o cliente Windows ja existe
- o servidor atual em `dbox/tfs` e Linux ELF
- sem `tfs.exe`, o TFS vai exigir WSL ou um build Windows

## Quando passar para outro computador

### Fase 2: Maquina de teste separada

Objetivo:

- deixar o jogo disponivel para testes fora da maquina de desenvolvimento
- reduzir risco de quebrar o ambiente principal

Topologia mais simples:

- 1 maquina servidor: TFS + banco + site
- 1 ou mais maquinas cliente: OTClient

Fluxo recomendado nessa segunda maquina:

1. Copiar o projeto.
2. Instalar PHP + MySQL ou XAMPP.
3. Se usar Windows, resolver o TFS com `tfs.exe` ou WSL.
4. Rodar o sincronizador de configuracao.
5. Importar o banco.
6. Abrir portas necessarias.
7. Validar login do cliente a partir de outra maquina.

Comando exemplo para adaptar IP e URL na nova maquina:

```powershell
.\configurar_ambiente_local.ps1 \
  -DbPassword SUA_SENHA \
  -ServerIp 192.168.0.50 \
  -SiteUrl http://192.168.0.50 \
  -ServerName "DboX Staging" \
  -Executar
```

Se o teste for so dentro da sua rede local:

- nao precisa 24 horas
- basta ligar a maquina durante a janela de teste

Se o teste for com gente entrando em horarios diferentes:

- sim, a maquina precisa ficar ligada enquanto o teste estiver aberto

## Precisa de servidor 24 horas?

### Nao precisa ainda se:

- o teste e so seu
- o teste e com horario combinado
- o servidor fica apenas na rede local

### Precisa sim se:

- voce quer receber testers em horarios variados
- testers vao conectar pela internet fora da sua casa
- quer deixar site e servidor sempre disponiveis

## O que e melhor: outra maquina ou contratar servidor?

## Opcao A: Outra maquina sua

Melhor quando:

- voce quer gastar zero agora
- esta em fase de smoke test ou teste fechado curto
- os horarios de teste sao controlados

Vantagens:

- custo zero
- setup rapido
- bom para validar fluxo completo

Desvantagens:

- depende da sua energia e internet
- exige porta liberada no roteador para acesso externo
- IP residencial pode mudar
- nao e ideal para ficar publico

## Opcao B: VPS Linux

Melhor quando:

- voce quer testes externos com mais estabilidade
- quer deixar online por longos periodos
- quer um ambiente mais proximo do que seria producao

Vantagens:

- IP fixo publico
- melhor uptime
- nao depende do seu PC ficar ligado
- o projeto ja tem binario Linux do TFS, entao tende a encaixar melhor

Desvantagens:

- custo mensal
- precisa configurar Linux, firewall e servicos

## Opcao C: Servidor dedicado

Hoje nao faz sentido como primeiro passo.

So considere depois se:

- o projeto crescer bastante
- o consumo de CPU/RAM sair do nivel de VPS
- houver necessidade de controle total de hardware

## Recomendacao pratica para voce

Para o seu momento, eu recomendo esta ordem:

1. Fechar o teste local primeiro.
2. Rodar uma fase de staging em outra maquina ou notebook dedicado.
3. Quando precisar uptime real, contratar uma VPS Linux.

Eu nao contrataria servidor agora sem antes validar:

- criacao de conta
- criacao de personagem
- login no cliente
- persistencia no banco
- estabilidade basica do TFS

## Recomendacao de hospedagem inicial

Se chegar na fase de servidor online 24 horas, a melhor primeira aposta e:

- Ubuntu 22.04 ou 24.04
- 2 vCPU
- 4 GB RAM
- 60 a 80 GB SSD
- MariaDB ou MySQL
- Nginx ou Apache com PHP
- TFS + site + banco na mesma VPS no inicio

Isso normalmente e suficiente para teste fechado e inicio de projeto.

## Portas e acesso

Para testes externos, planeje pelo menos:

- 7171 login/status
- 7172 game
- 80 HTTP
- 443 HTTPS, quando for colocar dominio e SSL

Se usar outra maquina em casa, tambem vai precisar:

- IP local fixo na maquina
- redirecionamento de portas no roteador
- idealmente um DNS dinamico se o IP publico mudar

## Caminho recomendado de implantacao

### Etapa 1: Local

- usar scripts PowerShell do workspace
- validar fluxo completo

### Etapa 2: Staging em outra maquina

- repetir install + config + import
- testar acesso de outra maquina

### Etapa 3: VPS Linux

- migrar banco
- subir site
- subir TFS
- apontar cliente para IP ou dominio publico

## Proximo passo objetivo

Agora, o passo certo e este:

1. instalar o ambiente local
2. resolver o runtime do TFS
3. executar o smoke test

Depois disso, a decisao de hospedagem fica simples:

- se for teste curto, use outra maquina sua
- se for teste continuo, va de VPS Linux
# Teste Local DboX

Este guia resume o caminho minimo para subir o projeto localmente no Windows.

## Script de apoio

Existe um script raiz para checagem de prontidao e start parcial:

```powershell
.\iniciar_teste_local.ps1
```

Exemplos:

```powershell
.\iniciar_teste_local.ps1
.\iniciar_teste_local.ps1 -StartSite
.\iniciar_teste_local.ps1 -StartClient
.\iniciar_teste_local.ps1 -StartSite -StartClient -SitePort 8080
```

O script:

- verifica `php`, `mysql`, `cmake`, `winget` e WSL
- detecta se o servidor atual e Windows ou Linux
- confirma o `server_path` do AAC
- mostra comandos de instalacao validos para este Windows
- inicia o site e o cliente quando os pre-requisitos ja existem

Observacao: se voce instalar XAMPP no caminho padrao `C:\xampp`, os scripts tambem detectam `php.exe` e `mysql.exe` mesmo sem ajustar o PATH manualmente.

Existe tambem um script para instalar dependencias por `winget`:

```powershell
.\instalar_dependencias_windows.ps1
.\instalar_dependencias_windows.ps1 -Perfil Separado -IncluirCMake
.\instalar_dependencias_windows.ps1 -Perfil Xampp -Executar
```

E um script para importar o banco usando as configuracoes atuais do AAC:

```powershell
.\importar_banco_local.ps1
.\importar_banco_local.ps1 -Executar
.\importar_banco_local.ps1 -Executar -RecriarBanco
```

Para sincronizar AAC, TFS e cliente sem editar tres arquivos na mao:

```powershell
.\configurar_ambiente_local.ps1
.\configurar_ambiente_local.ps1 -DbPassword MinhaSenha -ServerName DboX Local -Executar
.\configurar_ambiente_local.ps1 -ServerIp 192.168.0.10 -SiteUrl http://192.168.0.10 -Executar
```

Esse script faz backup antes de aplicar mudancas.

## Estado atual validado

- Cliente, servidor e site estao alinhados no protocolo 8.60.
- O banco precisa de dois imports: `dbox.sql` e `html/engine/database/znote_schema.sql`.
- O site ainda esta com `localhost`, `root` e senha vazia em `html/config.php`.
- O servidor ainda esta com `localhost`, `root` e senha vazia em `dbox/config.lua`.
- O site depende de `server_path` apontando para a pasta do servidor.
- Os binarios Windows do cliente ja existem: `Cliente DboX/dbox_directx.exe` e `Cliente DboX/dbox_opengl.exe`.
- O artefato `dbox/tfs` existe, mas e um binario Linux ELF. Ele nao roda nativamente no Windows.

## Ordem recomendada

1. Subir banco.
2. Ajustar configuracao do servidor.
3. Ajustar configuracao do site.
4. Garantir um binario Windows do TFS ou usar WSL.
5. Rodar o cliente e validar login.

## 1. Banco de dados

Crie um banco chamado `dbox` no MySQL ou MariaDB e importe, nesta ordem:

1. `dbox.sql`
2. `html/engine/database/znote_schema.sql`

Checklist rapido:

- Nao use `root` sem senha fora de teste local.
- Depois do import, confirme se as tabelas `accounts`, `players`, `znote`, `znote_accounts` e `znote_news` existem.
- O arquivo `dbox.sql` ja cria uma conta seed de teste. Trate isso como temporario.

## 2. Servidor TFS

Arquivo principal: `dbox/config.lua`

Ajuste pelo menos estes campos:

- `ip`
- `serverName`
- `mysqlHost`
- `mysqlUser`
- `mysqlPass`
- `mysqlDatabase`

O servidor tambem depende de `key.pem`, que ja existe em `dbox/key.pem`.

### Situacao do binario

O workspace nao traz `tfs.exe` para Windows. O arquivo `dbox/tfs` e um binario Linux.

Isso deixa dois caminhos praticos:

1. Compilar o TFS para Windows.
2. Rodar o TFS no WSL e manter banco/site no host ou no proprio WSL.

### Dependencias de build do servidor

O `dbox/CMakeLists.txt` exige:

- CryptoPP ou Crypto++
- fmt 6.1.2+
- MySQL client
- Threads
- PugiXML
- LuaJIT ou Lua
- Boost 1.66 com `date_time`, `system`, `filesystem`, `iostreams`

Exemplo de fluxo com CMake:

```powershell
cmake -S .\dbox -B .\dbox\build
cmake --build .\dbox\build --config Release
```

Se o objetivo for apenas destravar teste interno rapido, WSL tende a ser o caminho mais previsivel enquanto o binario Windows nao existe.

## 3. Site AAC

Arquivos principais:

- `html/config.php`
- `html/engine/init.php`

Ajuste pelo menos:

- `site_url`
- `server_path`
- `sqlHost`
- `sqlUser`
- `sqlPassword`
- `sqlDatabase`
- `status_ip`

Valor esperado para `server_path` neste workspace:

```text
c:/Users/Usuario/OneDrive/Desktop/Project/dbo/dbox
```

Observacao: ajuste para o caminho real da sua maquina e mantenha a pasta final `dbox`.

Requisitos observados no codigo:

- PHP 5.6 ou superior
- `curl` se captcha ou paypal estiverem ligados
- `openssl` se captcha estiver ligado

Para um smoke test rapido, o site pode ser servido localmente com PHP embutido:

```powershell
php -S 127.0.0.1:8080 -t .\html
```

Se voce ja usa XAMPP, Wampserver ou Apache, isso tambem serve.

## 4. Cliente

Arquivo principal: `Cliente DboX/init.lua`

Hoje ele aponta para localhost:

- `entergame = "127.0.0.1:7171:860"`

Isso esta consistente com o projeto para teste local. Se o servidor subir em outro host, atualize esse valor.

Binarios Windows encontrados:

- `Cliente DboX/dbox_directx.exe`
- `Cliente DboX/dbox_opengl.exe`

## 5. Smoke test minimo

Quando banco, site e servidor estiverem ajustados, rode nesta ordem:

1. Suba o banco.
2. Suba o servidor TFS.
3. Suba o site AAC.
4. Abra o site e registre uma conta.
5. Crie um personagem.
6. Abra `Cliente DboX/dbox_directx.exe` ou `Cliente DboX/dbox_opengl.exe`.
7. Faça login e confirme que a lista de personagens aparece.
8. Entre no jogo e valide persistencia basica: login, logout e dados no site.

## Bloqueios atuais antes de um beta publico

- Credenciais default de banco ainda estao ativas.
- A autenticacao web usa SHA1 legado.
- O AAC usa consultas SQL montadas manualmente.
- O layout web e antigo e pouco responsivo fora da wiki.
- O servidor nao tem pipeline Windows pronto no workspace.

## Proximo passo recomendado

Fechar primeiro o ciclo local abaixo:

1. Ajustar configs de banco/site/servidor.
2. Garantir o binario do TFS para o ambiente que voce vai usar.
3. Executar o smoke test completo conta -> personagem -> login -> persistencia.

Depois disso, a proxima frente mais importante e seguranca da camada web.
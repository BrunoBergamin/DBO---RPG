[CmdletBinding()]
param(
    [string]$DbHost,
    [int]$DbPort,
    [string]$DbUser,
    [string]$DbPassword,
    [string]$DbName,
    [switch]$RecriarBanco,
    [switch]$Executar
)

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$siteConfig = Join-Path $root 'html\config.php'
$serverConfig = Join-Path $root 'dbox\config.lua'
$mainSchema = Join-Path $root 'dbox.sql'
$aacSchema = Join-Path $root 'html\engine\database\znote_schema.sql'

function Write-Status {
    param(
        [string]$Level,
        [string]$Message
    )

    $color = switch ($Level) {
        'OK' { 'Green' }
        'WARN' { 'Yellow' }
        'ERR' { 'Red' }
        default { 'White' }
    }

    Write-Host ("[{0}] {1}" -f $Level, $Message) -ForegroundColor $color
}

function Get-ResolvedTool {
    param(
        [string]$Name,
        [string[]]$FallbackPaths = @()
    )

    $command = Get-Command $Name -ErrorAction SilentlyContinue
    if ($command) {
        return [pscustomobject]@{
            Found = $true
            Source = $command.Source
            Via = 'PATH'
        }
    }

    foreach ($path in $FallbackPaths) {
        if (-not [string]::IsNullOrWhiteSpace($path) -and (Test-Path $path)) {
            return [pscustomobject]@{
                Found = $true
                Source = $path
                Via = 'Fallback'
            }
        }
    }

    return [pscustomobject]@{
        Found = $false
        Source = $null
        Via = $null
    }
}

function Get-PhpConfigValue {
    param(
        [string]$Path,
        [string]$Key
    )

    if (-not (Test-Path $Path)) {
        return $null
    }

    $content = Get-Content $Path -Raw
    $prefix = [regex]::Escape("`$config['$Key']")
    $pattern = $prefix + '\s*=\s*[''\"]([^''\"]*)[''\"]'
    $match = [regex]::Match($content, $pattern)
    if ($match.Success) {
        return $match.Groups[1].Value
    }

    return $null
}

function Get-PhpNumericConfigValue {
    param(
        [string]$Path,
        [string]$Key
    )

    if (-not (Test-Path $Path)) {
        return $null
    }

    $content = Get-Content $Path -Raw
    $prefix = [regex]::Escape("`$config['$Key']")
    $pattern = $prefix + '\s*=\s*["'']?([0-9]+)["'']?'
    $match = [regex]::Match($content, $pattern)
    if ($match.Success) {
        return [int]$match.Groups[1].Value
    }

    return $null
}

function Get-LuaConfigValue {
    param(
        [string]$Path,
        [string]$Key
    )

    if (-not (Test-Path $Path)) {
        return $null
    }

    $content = Get-Content $Path -Raw
    $pattern = '(?m)^\s*' + [regex]::Escape($Key) + '\s*=\s*"([^"]*)"'
    $match = [regex]::Match($content, $pattern)
    if ($match.Success) {
        return $match.Groups[1].Value
    }

    return $null
}

function Get-LuaNumericValue {
    param(
        [string]$Path,
        [string]$Key
    )

    if (-not (Test-Path $Path)) {
        return $null
    }

    $content = Get-Content $Path -Raw
    $pattern = '(?m)^\s*' + [regex]::Escape($Key) + '\s*=\s*([0-9]+)'
    $match = [regex]::Match($content, $pattern)
    if ($match.Success) {
        return [int]$match.Groups[1].Value
    }

    return $null
}

function Invoke-MySqlQuery {
    param(
        [string]$MySqlCommand,
        [string[]]$BaseArgs,
        [string]$Query,
        [string]$DatabaseName
    )

    $args = @()
    $args += $BaseArgs
    $args += '--batch'
    $args += '--skip-column-names'
    if (-not [string]::IsNullOrWhiteSpace($DatabaseName)) {
        $args += $DatabaseName
    }
    $args += '--execute'
    $args += $Query

    $output = & $MySqlCommand @args 2>&1
    return [pscustomobject]@{
        ExitCode = $LASTEXITCODE
        Output   = $output
    }
}

function Invoke-SqlImport {
    param(
        [string]$MySqlCommand,
        [string[]]$BaseArgs,
        [string]$DatabaseName,
        [string]$FilePath
    )

    $args = @()
    $args += $BaseArgs
    $args += $DatabaseName

    $output = Get-Content $FilePath -Raw | & $MySqlCommand @args 2>&1
    return [pscustomobject]@{
        ExitCode = $LASTEXITCODE
        Output   = $output
    }
}

$configHost = Get-PhpConfigValue -Path $siteConfig -Key 'sqlHost'
$configPort = Get-PhpNumericConfigValue -Path $siteConfig -Key 'sqlPort'
$configUser = Get-PhpConfigValue -Path $siteConfig -Key 'sqlUser'
$configPassword = Get-PhpConfigValue -Path $siteConfig -Key 'sqlPassword'
$configDatabase = Get-PhpConfigValue -Path $siteConfig -Key 'sqlDatabase'

$serverHost = Get-LuaConfigValue -Path $serverConfig -Key 'mysqlHost'
$serverPort = Get-LuaNumericValue -Path $serverConfig -Key 'mysqlPort'
$serverUser = Get-LuaConfigValue -Path $serverConfig -Key 'mysqlUser'
$serverPassword = Get-LuaConfigValue -Path $serverConfig -Key 'mysqlPass'
$serverDatabase = Get-LuaConfigValue -Path $serverConfig -Key 'mysqlDatabase'

if ([string]::IsNullOrWhiteSpace($DbHost)) {
    $DbHost = $configHost
}

if (-not $PSBoundParameters.ContainsKey('DbPort')) {
    if (-not [string]::IsNullOrWhiteSpace($configPort)) {
        $DbPort = [int]$configPort
    }
    else {
        $DbPort = 3306
    }
}

if ([string]::IsNullOrWhiteSpace($DbUser)) {
    $DbUser = $configUser
}

if ($PSBoundParameters.ContainsKey('DbPassword') -eq $false) {
    $DbPassword = $configPassword
}

if ([string]::IsNullOrWhiteSpace($DbName)) {
    $DbName = $configDatabase
}

Write-Host ''
Write-Host 'Importacao de banco DboX' -ForegroundColor Cyan
Write-Host ''

if (-not (Test-Path $mainSchema)) {
    Write-Status 'ERR' 'Arquivo dbox.sql nao encontrado.'
    exit 1
}

if (-not (Test-Path $aacSchema)) {
    Write-Status 'ERR' 'Arquivo znote_schema.sql nao encontrado.'
    exit 1
}

Write-Status 'OK' ("Host: {0}" -f $DbHost)
Write-Status 'OK' ("Porta: {0}" -f $DbPort)
Write-Status 'OK' ("Usuario: {0}" -f $DbUser)
Write-Status 'OK' ("Database: {0}" -f $DbName)

if ([string]::IsNullOrWhiteSpace($DbPassword)) {
    Write-Status 'WARN' 'Senha vazia configurada para o banco.'
}

if ($DbHost -ne $serverHost -or $DbPort -ne [int]$serverPort -or $DbUser -ne $serverUser -or $DbPassword -ne $serverPassword -or $DbName -ne $serverDatabase) {
    Write-Status 'WARN' 'AAC e TFS usam configuracoes de banco diferentes neste momento.'
}

Write-Host ''
Write-Host 'Arquivos de importacao' -ForegroundColor Cyan
Write-Host ("- {0}" -f $mainSchema)
Write-Host ("- {0}" -f $aacSchema)

if (-not $Executar) {
    Write-Host ''
    Write-Host 'Preview' -ForegroundColor Cyan
    Write-Host '.\importar_banco_local.ps1 -Executar'
    Write-Host '.\importar_banco_local.ps1 -Executar -RecriarBanco'
    Write-Status 'WARN' 'Nenhuma alteracao foi aplicada. Rode novamente com -Executar para importar.'
    exit 0
}

$xamppMySqlPath = Join-Path $env:SystemDrive 'xampp\mysql\bin\mysql.exe'
$xamppMariaDbPath = Join-Path $env:SystemDrive 'xampp\mariadb\bin\mysql.exe'
$mysqlTool = Get-ResolvedTool -Name 'mysql' -FallbackPaths @($xamppMySqlPath, $xamppMariaDbPath)
if (-not $mysqlTool.Found) {
    Write-Status 'ERR' 'mysql nao foi encontrado no PATH.'
    Write-Host 'Instale com: winget install --id Oracle.MySQL -e'
    Write-Host 'Ou use XAMPP em C:\xampp, que este script detecta automaticamente.'
    exit 1
}

if ($mysqlTool.Via -eq 'PATH') {
    Write-Status 'OK' ("mysql encontrado no PATH: {0}" -f $mysqlTool.Source)
}
else {
    Write-Status 'OK' ("mysql encontrado em instalacao local: {0}" -f $mysqlTool.Source)
}

$baseArgs = @(
    "--host=$DbHost",
    "--port=$DbPort",
    "--user=$DbUser",
    '--default-character-set=utf8'
)

if (-not [string]::IsNullOrWhiteSpace($DbPassword)) {
    $baseArgs += "--password=$DbPassword"
}

$databaseProbe = Invoke-MySqlQuery -MySqlCommand $mysqlTool.Source -BaseArgs $baseArgs -Query "SHOW DATABASES LIKE '$DbName';"
if ($databaseProbe.ExitCode -ne 0) {
    Write-Status 'ERR' 'Falha ao conectar no MySQL com os parametros atuais.'
    if ($databaseProbe.Output) {
        Write-Host ($databaseProbe.Output | Out-String)
    }
    exit 1
}

$databaseExists = ($databaseProbe.Output | Out-String).Trim() -eq $DbName

if ($RecriarBanco -and $databaseExists) {
    Write-Status 'WARN' ("Recriando banco {0}." -f $DbName)
    $dropResult = Invoke-MySqlQuery -MySqlCommand $mysqlTool.Source -BaseArgs $baseArgs -Query "DROP DATABASE $DbName;"
    if ($dropResult.ExitCode -ne 0) {
        Write-Status 'ERR' 'Falha ao remover o banco existente.'
        if ($dropResult.Output) {
            Write-Host ($dropResult.Output | Out-String)
        }
        exit 1
    }
    $databaseExists = $false
}

if ($databaseExists) {
    $accountsProbe = Invoke-MySqlQuery -MySqlCommand $mysqlTool.Source -BaseArgs $baseArgs -DatabaseName $DbName -Query "SHOW TABLES LIKE 'accounts';"
    $znoteProbe = Invoke-MySqlQuery -MySqlCommand $mysqlTool.Source -BaseArgs $baseArgs -DatabaseName $DbName -Query "SHOW TABLES LIKE 'znote';"
    $hasAccounts = (($accountsProbe.Output | Out-String).Trim() -eq 'accounts')
    $hasZnote = (($znoteProbe.Output | Out-String).Trim() -eq 'znote')
    if (($hasAccounts -or $hasZnote) -and -not $RecriarBanco) {
        Write-Status 'ERR' 'O banco ja parece inicializado. Use -RecriarBanco para reiniciar a base antes do import.'
        exit 1
    }
}

if (-not $databaseExists) {
    $createResult = Invoke-MySqlQuery -MySqlCommand $mysqlTool.Source -BaseArgs $baseArgs -Query "CREATE DATABASE IF NOT EXISTS $DbName CHARACTER SET utf8 COLLATE utf8_general_ci;"
    if ($createResult.ExitCode -ne 0) {
        Write-Status 'ERR' 'Falha ao criar o banco.'
        if ($createResult.Output) {
            Write-Host ($createResult.Output | Out-String)
        }
        exit 1
    }
}

Write-Status 'OK' 'Importando schema principal do servidor.'
$mainImport = Invoke-SqlImport -MySqlCommand $mysqlTool.Source -BaseArgs $baseArgs -DatabaseName $DbName -FilePath $mainSchema
if ($mainImport.ExitCode -ne 0) {
    Write-Status 'ERR' 'Falha ao importar dbox.sql.'
    if ($mainImport.Output) {
        Write-Host ($mainImport.Output | Out-String)
    }
    exit 1
}

Write-Status 'OK' 'Importando schema do AAC.'
$aacImport = Invoke-SqlImport -MySqlCommand $mysqlTool.Source -BaseArgs $baseArgs -DatabaseName $DbName -FilePath $aacSchema
if ($aacImport.ExitCode -ne 0) {
    Write-Status 'ERR' 'Falha ao importar znote_schema.sql.'
    if ($aacImport.Output) {
        Write-Host ($aacImport.Output | Out-String)
    }
    exit 1
}

Write-Host ''
Write-Status 'OK' 'Importacao concluida com sucesso.'
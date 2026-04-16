param(
    [int]$SitePort = 8080,
    [switch]$StartSite,
    [switch]$StartClient
)

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$serverDir = Join-Path $root 'dbox'
$siteDir = Join-Path $root 'html'
$serverConfig = Join-Path $serverDir 'config.lua'
$siteConfig = Join-Path $siteDir 'config.php'
$serverWindowsBin = Join-Path $serverDir 'tfs.exe'
$serverLinuxBin = Join-Path $serverDir 'tfs'
$clientDirectX = Join-Path $root 'Cliente DboX\dbox_directx.exe'
$clientOpenGL = Join-Path $root 'Cliente DboX\dbox_opengl.exe'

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

function Test-Tool {
    param([string]$Name)

    return [bool](Get-Command $Name -ErrorAction SilentlyContinue)
}

function Get-ResolvedTool {
    param(
        [string]$Name,
        [string[]]$FallbackPaths = @()
    )

    $command = Get-Command $Name -ErrorAction SilentlyContinue
    if ($command) {
        return [pscustomobject]@{
            Found  = $true
            Source = $command.Source
            Via    = 'PATH'
        }
    }

    foreach ($path in $FallbackPaths) {
        if (-not [string]::IsNullOrWhiteSpace($path) -and (Test-Path $path)) {
            return [pscustomobject]@{
                Found  = $true
                Source = $path
                Via    = 'Fallback'
            }
        }
    }

    return [pscustomobject]@{
        Found  = $false
        Source = $null
        Via    = $null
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

function Get-ClientEntergameValue {
    param([string]$Path)

    if (-not (Test-Path $Path)) {
        return $null
    }

    $content = Get-Content $Path -Raw
    $match = [regex]::Match($content, '(?m)^\s*entergame\s*=\s*"([^"]+)"')
    if ($match.Success) {
        return $match.Groups[1].Value
    }

    return $null
}

function Get-LinuxBinarySignature {
    param([string]$Path)

    if (-not (Test-Path $Path)) {
        return $null
    }

    $bytes = Get-Content $Path -Encoding Byte -TotalCount 4
    if ($bytes.Length -ne 4) {
        return $null
    }

    return [System.BitConverter]::ToString($bytes)
}

function Test-WslFeatureInstalled {
    if (-not (Get-Command Get-WindowsOptionalFeature -ErrorAction SilentlyContinue)) {
        return $null
    }

    try {
        $feature = Get-WindowsOptionalFeature -Online -FeatureName Microsoft-Windows-Subsystem-Linux -ErrorAction Stop
        return $feature.State -eq 'Enabled'
    }
    catch {
        return $null
    }
}

$xamppPhpPath = Join-Path $env:SystemDrive 'xampp\php\php.exe'
$xamppMySqlPath = Join-Path $env:SystemDrive 'xampp\mysql\bin\mysql.exe'
$xamppMariaDbPath = Join-Path $env:SystemDrive 'xampp\mariadb\bin\mysql.exe'
$cmakeDefaultPath = Join-Path $env:ProgramFiles 'CMake\bin\cmake.exe'

$phpTool = Get-ResolvedTool -Name 'php' -FallbackPaths @($xamppPhpPath)
$mysqlTool = Get-ResolvedTool -Name 'mysql' -FallbackPaths @($xamppMySqlPath, $xamppMariaDbPath)
$cmakeTool = Get-ResolvedTool -Name 'cmake' -FallbackPaths @($cmakeDefaultPath)
$wingetInstalled = Test-Tool 'winget'
$wslCommandInstalled = Test-Tool 'wsl'
$wslFeatureInstalled = Test-WslFeatureInstalled

$siteUrl = Get-PhpConfigValue -Path $siteConfig -Key 'site_url'
$serverPath = Get-PhpConfigValue -Path $siteConfig -Key 'server_path'
$sqlUser = Get-PhpConfigValue -Path $siteConfig -Key 'sqlUser'
$sqlPassword = Get-PhpConfigValue -Path $siteConfig -Key 'sqlPassword'
$sqlDatabase = Get-PhpConfigValue -Path $siteConfig -Key 'sqlDatabase'
$sqlHost = Get-PhpConfigValue -Path $siteConfig -Key 'sqlHost'
$sqlPort = Get-PhpNumericConfigValue -Path $siteConfig -Key 'sqlPort'

$serverIp = Get-LuaConfigValue -Path $serverConfig -Key 'ip'
$serverDbHost = Get-LuaConfigValue -Path $serverConfig -Key 'mysqlHost'
$serverDbUser = Get-LuaConfigValue -Path $serverConfig -Key 'mysqlUser'
$serverDbPassword = Get-LuaConfigValue -Path $serverConfig -Key 'mysqlPass'
$serverDbName = Get-LuaConfigValue -Path $serverConfig -Key 'mysqlDatabase'
$serverDbPort = Get-LuaNumericValue -Path $serverConfig -Key 'mysqlPort'
$loginPort = Get-LuaNumericValue -Path $serverConfig -Key 'loginProtocolPort'
$clientEntergame = Get-ClientEntergameValue -Path $clientDirectX.Replace('dbox_directx.exe', 'init.lua')

if (-not $clientEntergame) {
    $clientEntergame = Get-ClientEntergameValue -Path (Join-Path $root 'Cliente DboX\init.lua')
}

$linuxSignature = Get-LinuxBinarySignature -Path $serverLinuxBin

Write-Host ''
Write-Host 'Prontidao local DboX' -ForegroundColor Cyan
Write-Host ''

if (Test-Path $clientDirectX) {
    Write-Status 'OK' 'Cliente DirectX encontrado.'
}
elseif (Test-Path $clientOpenGL) {
    Write-Status 'OK' 'Cliente OpenGL encontrado.'
}
else {
    Write-Status 'ERR' 'Nenhum cliente Windows encontrado em Cliente DboX.'
}

if (Test-Path $serverWindowsBin) {
    Write-Status 'OK' 'tfs.exe encontrado para Windows.'
}
elseif ($linuxSignature -eq '7F-45-4C-46') {
    Write-Status 'WARN' 'Existe binario Linux ELF em dbox/tfs, mas nao existe tfs.exe para Windows.'
}
else {
    Write-Status 'ERR' 'Nenhum binario de servidor utilizavel foi encontrado.'
}

if ($phpTool.Found) {
    if ($phpTool.Via -eq 'PATH') {
        Write-Status 'OK' ("PHP encontrado no PATH: {0}" -f $phpTool.Source)
    }
    else {
        Write-Status 'OK' ("PHP encontrado em instalacao local: {0}" -f $phpTool.Source)
    }
}
else {
    Write-Status 'WARN' 'PHP nao encontrado no PATH.'
}

if ($mysqlTool.Found) {
    if ($mysqlTool.Via -eq 'PATH') {
        Write-Status 'OK' ("Cliente mysql encontrado no PATH: {0}" -f $mysqlTool.Source)
    }
    else {
        Write-Status 'OK' ("Cliente mysql encontrado em instalacao local: {0}" -f $mysqlTool.Source)
    }
}
else {
    Write-Status 'WARN' 'Cliente mysql nao encontrado no PATH.'
}

if ($cmakeTool.Found) {
    if ($cmakeTool.Via -eq 'PATH') {
        Write-Status 'OK' ("CMake encontrado no PATH: {0}" -f $cmakeTool.Source)
    }
    else {
        Write-Status 'OK' ("CMake encontrado em instalacao local: {0}" -f $cmakeTool.Source)
    }
}
else {
    Write-Status 'WARN' 'CMake nao encontrado no PATH.'
}

if ($wslCommandInstalled -and $wslFeatureInstalled -eq $true) {
    Write-Status 'OK' 'WSL habilitado.'
}
elseif ($wslCommandInstalled -and $wslFeatureInstalled -eq $false) {
    Write-Status 'WARN' 'wsl.exe existe, mas o recurso WSL nao esta habilitado.'
}
elseif ($wslCommandInstalled) {
    Write-Status 'WARN' 'wsl.exe existe, mas o estado do recurso WSL nao foi confirmado.'
}
else {
    Write-Status 'WARN' 'WSL nao encontrado.'
}

if ([string]::IsNullOrWhiteSpace($serverPath)) {
    Write-Status 'ERR' 'html/config.php ainda esta sem server_path.'
}
else {
    Write-Status 'OK' ("AAC server_path: {0}" -f $serverPath)
}

if ([string]::IsNullOrWhiteSpace($siteUrl)) {
    Write-Status 'WARN' 'site_url nao foi identificado em html/config.php.'
}
else {
    Write-Status 'OK' ("AAC site_url: {0}" -f $siteUrl)
}

if ($sqlUser -eq 'root' -and $sqlPassword -eq '') {
    Write-Status 'WARN' 'AAC ainda esta com root e senha vazia. Isso serve apenas para teste local.'
}
elseif (-not [string]::IsNullOrWhiteSpace($sqlDatabase)) {
    Write-Status 'OK' ("AAC database: {0}" -f $sqlDatabase)
}

if (-not [string]::IsNullOrWhiteSpace($sqlPort)) {
    Write-Status 'OK' ("AAC porta do banco: {0}" -f $sqlPort)
}

if ($sqlHost -eq $serverDbHost -and [int]$sqlPort -eq $serverDbPort -and $sqlUser -eq $serverDbUser -and $sqlPassword -eq $serverDbPassword -and $sqlDatabase -eq $serverDbName) {
    Write-Status 'OK' 'AAC e TFS estao alinhados nas configuracoes de banco.'
}
else {
    Write-Status 'WARN' 'AAC e TFS nao estao alinhados nas configuracoes de banco.'
}

if (-not [string]::IsNullOrWhiteSpace($clientEntergame)) {
    $expectedEntergame = "{0}:{1}:860" -f $serverIp, $loginPort
    if ($clientEntergame -eq $expectedEntergame) {
        Write-Status 'OK' ("Cliente alinhado com o login server: {0}" -f $clientEntergame)
    }
    else {
        Write-Status 'WARN' ("Cliente aponta para {0}, mas o esperado pelo TFS seria {1}." -f $clientEntergame, $expectedEntergame)
    }
}

Write-Host ''
Write-Host 'Comandos de instalacao sugeridos' -ForegroundColor Cyan

if ($wingetInstalled) {
    Write-Host 'PHP:   winget install --id PHP.PHP.8.4 -e'
    Write-Host 'MySQL: winget install --id Oracle.MySQL -e'
    Write-Host 'CMake: winget install --id Kitware.CMake -e'
    Write-Host 'Tudo em um: winget install --id ApacheFriends.Xampp.8.2 -e'
}
else {
    Write-Host 'winget nao esta disponivel para instalacao automatizada.'
}

Write-Host ''
Write-Host 'Proximo fluxo recomendado' -ForegroundColor Cyan
Write-Host '1. Instalar PHP + MySQL, ou instalar XAMPP.'
Write-Host '   Exemplo: .\instalar_dependencias_windows.ps1 -Perfil Xampp -Executar'
Write-Host '2. Sincronizar AAC, TFS e cliente se necessario.'
Write-Host '   Exemplo: .\configurar_ambiente_local.ps1 -DbPassword MinhaSenha -ServerName DboX Local -Executar'
Write-Host '3. Obter tfs.exe para Windows ou habilitar WSL.'
Write-Host '4. Importar dbox.sql e html/engine/database/znote_schema.sql.'
Write-Host '   Exemplo: .\importar_banco_local.ps1 -Executar'
Write-Host '5. Rodar o site local e abrir o cliente.'

if ($StartSite) {
    Write-Host ''
    if ($phpTool.Found) {
        $phpExe = $phpTool.Source
        $command = "Set-Location '$root'; & '$phpExe' -S 127.0.0.1:$SitePort -t '$siteDir'"
        Start-Process powershell -ArgumentList '-NoExit', '-Command', $command | Out-Null
        Write-Status 'OK' ("Servidor PHP iniciado em http://127.0.0.1:{0}" -f $SitePort)
    }
    else {
        Write-Status 'ERR' 'Nao foi possivel iniciar o site porque PHP nao esta instalado no PATH.'
    }
}

if ($StartClient) {
    Write-Host ''
    if (Test-Path $clientDirectX) {
        Start-Process $clientDirectX | Out-Null
        Write-Status 'OK' 'Cliente DirectX iniciado.'
    }
    elseif (Test-Path $clientOpenGL) {
        Start-Process $clientOpenGL | Out-Null
        Write-Status 'OK' 'Cliente OpenGL iniciado.'
    }
    else {
        Write-Status 'ERR' 'Nao foi possivel iniciar o cliente porque nenhum binario Windows foi encontrado.'
    }
}
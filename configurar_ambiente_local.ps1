[CmdletBinding()]
param(
    [string]$DbHost,
    [int]$DbPort,
    [string]$DbUser,
    [string]$DbPassword,
    [string]$DbName,
    [string]$SiteUrl,
    [string]$ServerIp,
    [string]$ServerName,
    [string]$ServerPath,
    [int]$LoginPort,
    [int]$GamePort,
    [int]$ProtocolVersion = 860,
    [switch]$Executar
)

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$siteConfigPath = Join-Path $root 'html\config.php'
$serverConfigPath = Join-Path $root 'dbox\config.lua'
$clientConfigPath = Join-Path $root 'Cliente DboX\init.lua'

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

function Get-PhpConfigValue {
    param(
        [string]$Content,
        [string]$Key
    )

    $prefix = [regex]::Escape("`$config['$Key']")
    $pattern = $prefix + '\s*=\s*[''\"]([^''\"]*)[''\"]'
    $match = [regex]::Match($Content, $pattern)
    if ($match.Success) {
        return $match.Groups[1].Value
    }

    return $null
}

function Get-PhpNumericConfigValue {
    param(
        [string]$Content,
        [string]$Key
    )

    $prefix = [regex]::Escape("`$config['$Key']")
    $pattern = $prefix + '\s*=\s*["'']?([0-9]+)["'']?'
    $match = [regex]::Match($Content, $pattern)
    if ($match.Success) {
        return [int]$match.Groups[1].Value
    }

    return $null
}

function Get-LuaConfigValue {
    param(
        [string]$Content,
        [string]$Key
    )

    $pattern = '(?m)^\s*' + [regex]::Escape($Key) + '\s*=\s*"([^"]*)"'
    $match = [regex]::Match($Content, $pattern)
    if ($match.Success) {
        return $match.Groups[1].Value
    }

    return $null
}

function Get-LuaNumericValue {
    param(
        [string]$Content,
        [string]$Key
    )

    $pattern = '(?m)^\s*' + [regex]::Escape($Key) + '\s*=\s*([0-9]+)'
    $match = [regex]::Match($Content, $pattern)
    if ($match.Success) {
        return [int]$match.Groups[1].Value
    }

    return $null
}

function Replace-Required {
    param(
        [string]$Content,
        [string]$Pattern,
        [string]$Replacement,
        [string]$Label
    )

    $updated = [regex]::Replace($Content, $Pattern, $Replacement, 1)
    if ($updated -eq $Content) {
        throw "Nao foi possivel localizar '$Label' para atualizacao."
    }

    return $updated
}

function Backup-File {
    param([string]$Path)

    $timestamp = Get-Date -Format 'yyyyMMddHHmmss'
    $backupPath = "$Path.bak.$timestamp"
    Copy-Item $Path $backupPath -Force
    return $backupPath
}

if (-not (Test-Path $siteConfigPath)) {
    Write-Status 'ERR' 'html/config.php nao foi encontrado.'
    exit 1
}

if (-not (Test-Path $serverConfigPath)) {
    Write-Status 'ERR' 'dbox/config.lua nao foi encontrado.'
    exit 1
}

if (-not (Test-Path $clientConfigPath)) {
    Write-Status 'ERR' 'Cliente DboX/init.lua nao foi encontrado.'
    exit 1
}

$siteContent = Get-Content $siteConfigPath -Raw
$serverContent = Get-Content $serverConfigPath -Raw
$clientContent = Get-Content $clientConfigPath -Raw

$currentDbHost = Get-PhpConfigValue -Content $siteContent -Key 'sqlHost'
$currentDbPort = Get-PhpNumericConfigValue -Content $siteContent -Key 'sqlPort'
$currentDbUser = Get-PhpConfigValue -Content $siteContent -Key 'sqlUser'
$currentDbPassword = Get-PhpConfigValue -Content $siteContent -Key 'sqlPassword'
$currentDbName = Get-PhpConfigValue -Content $siteContent -Key 'sqlDatabase'
$currentSiteUrl = Get-PhpConfigValue -Content $siteContent -Key 'site_url'
$currentServerPath = Get-PhpConfigValue -Content $siteContent -Key 'server_path'

$currentServerIp = Get-LuaConfigValue -Content $serverContent -Key 'ip'
$currentServerName = Get-LuaConfigValue -Content $serverContent -Key 'serverName'
$currentServerDbPort = Get-LuaNumericValue -Content $serverContent -Key 'mysqlPort'
$currentLoginPort = Get-LuaNumericValue -Content $serverContent -Key 'loginProtocolPort'
$currentGamePort = Get-LuaNumericValue -Content $serverContent -Key 'gameProtocolPort'

$currentEntergame = $null
$entergameMatch = [regex]::Match($clientContent, '(?m)^\s*entergame\s*=\s*"([^"]+)"')
if ($entergameMatch.Success) {
    $currentEntergame = $entergameMatch.Groups[1].Value
}

if ([string]::IsNullOrWhiteSpace($DbHost)) {
    $DbHost = $currentDbHost
}

if (-not $PSBoundParameters.ContainsKey('DbPort')) {
    if (-not [string]::IsNullOrWhiteSpace($currentDbPort)) {
        $DbPort = [int]$currentDbPort
    }
    else {
        $DbPort = 3306
    }
}

if ([string]::IsNullOrWhiteSpace($DbUser)) {
    $DbUser = $currentDbUser
}

if ($PSBoundParameters.ContainsKey('DbPassword') -eq $false) {
    $DbPassword = $currentDbPassword
}

if ([string]::IsNullOrWhiteSpace($DbName)) {
    $DbName = $currentDbName
}

if ([string]::IsNullOrWhiteSpace($SiteUrl)) {
    $SiteUrl = $currentSiteUrl
}

if ([string]::IsNullOrWhiteSpace($ServerIp)) {
    $ServerIp = $currentServerIp
}

if ([string]::IsNullOrWhiteSpace($ServerName)) {
    $ServerName = $currentServerName
}

if ([string]::IsNullOrWhiteSpace($ServerPath)) {
    $ServerPath = $currentServerPath
}

if (-not $PSBoundParameters.ContainsKey('LoginPort')) {
    $LoginPort = $currentLoginPort
}

if (-not $PSBoundParameters.ContainsKey('GamePort')) {
    $GamePort = $currentGamePort
}

$newEntergame = "$ServerIp`:$LoginPort`:$ProtocolVersion"

$changes = @(
    [pscustomobject]@{ Target = 'html/config.php'; Key = 'site_url'; Current = $currentSiteUrl; New = $SiteUrl },
    [pscustomobject]@{ Target = 'html/config.php'; Key = 'server_path'; Current = $currentServerPath; New = $ServerPath },
    [pscustomobject]@{ Target = 'html/config.php'; Key = 'sqlHost'; Current = $currentDbHost; New = $DbHost },
    [pscustomobject]@{ Target = 'html/config.php'; Key = 'sqlPort'; Current = $currentDbPort; New = $DbPort },
    [pscustomobject]@{ Target = 'html/config.php'; Key = 'sqlUser'; Current = $currentDbUser; New = $DbUser },
    [pscustomobject]@{ Target = 'html/config.php'; Key = 'sqlPassword'; Current = $currentDbPassword; New = $DbPassword },
    [pscustomobject]@{ Target = 'html/config.php'; Key = 'sqlDatabase'; Current = $currentDbName; New = $DbName },
    [pscustomobject]@{ Target = 'dbox/config.lua'; Key = 'ip'; Current = $currentServerIp; New = $ServerIp },
    [pscustomobject]@{ Target = 'dbox/config.lua'; Key = 'serverName'; Current = $currentServerName; New = $ServerName },
    [pscustomobject]@{ Target = 'dbox/config.lua'; Key = 'mysqlHost'; Current = Get-LuaConfigValue -Content $serverContent -Key 'mysqlHost'; New = $DbHost },
    [pscustomobject]@{ Target = 'dbox/config.lua'; Key = 'mysqlUser'; Current = Get-LuaConfigValue -Content $serverContent -Key 'mysqlUser'; New = $DbUser },
    [pscustomobject]@{ Target = 'dbox/config.lua'; Key = 'mysqlPass'; Current = Get-LuaConfigValue -Content $serverContent -Key 'mysqlPass'; New = $DbPassword },
    [pscustomobject]@{ Target = 'dbox/config.lua'; Key = 'mysqlDatabase'; Current = Get-LuaConfigValue -Content $serverContent -Key 'mysqlDatabase'; New = $DbName },
    [pscustomobject]@{ Target = 'dbox/config.lua'; Key = 'mysqlPort'; Current = $currentServerDbPort; New = $DbPort },
    [pscustomobject]@{ Target = 'dbox/config.lua'; Key = 'loginProtocolPort'; Current = $currentLoginPort; New = $LoginPort },
    [pscustomobject]@{ Target = 'dbox/config.lua'; Key = 'gameProtocolPort'; Current = $currentGamePort; New = $GamePort },
    [pscustomobject]@{ Target = 'Cliente DboX/init.lua'; Key = 'entergame'; Current = $currentEntergame; New = $newEntergame }
)

Write-Host ''
Write-Host 'Configuracao local DboX' -ForegroundColor Cyan
Write-Host ''
Write-Host ("Modo: {0}" -f ($(if ($Executar) { 'EXECUTE' } else { 'PREVIEW' })))
Write-Host ''
Write-Host 'Mudancas planejadas' -ForegroundColor Cyan

foreach ($change in $changes) {
    $status = if ($change.Current -ceq $change.New) { 'OK' } else { 'WARN' }
    Write-Status $status ("{0} -> {1}: '{2}' => '{3}'" -f $change.Target, $change.Key, $change.Current, $change.New)
}

if (-not $Executar) {
    Write-Host ''
    Write-Host 'Exemplos' -ForegroundColor Cyan
    Write-Host '.\configurar_ambiente_local.ps1 -Executar'
    Write-Host '.\configurar_ambiente_local.ps1 -DbPassword MinhaSenha -ServerName DboX Local -Executar'
    Write-Host '.\configurar_ambiente_local.ps1 -ServerIp 192.168.0.10 -SiteUrl http://192.168.0.10 -Executar'
    Write-Status 'WARN' 'Nenhuma alteracao foi aplicada. Rode novamente com -Executar para salvar.'
    exit 0
}

try {
    $siteBackup = Backup-File -Path $siteConfigPath
    $serverBackup = Backup-File -Path $serverConfigPath
    $clientBackup = Backup-File -Path $clientConfigPath

    $siteUpdated = $siteContent
    $siteUpdated = Replace-Required -Content $siteUpdated -Pattern '(?m)(\$config\[''site_url''\]\s*=\s*)["''][^"'']*["'']' -Replacement ('$1"' + $SiteUrl + '"') -Label 'site_url'
    $siteUpdated = Replace-Required -Content $siteUpdated -Pattern '(?m)(\$config\[''server_path''\]\s*=\s*)["''][^"'']*["'']' -Replacement ('$1''' + $ServerPath + '''') -Label 'server_path'
    $siteUpdated = Replace-Required -Content $siteUpdated -Pattern '(?m)(\$config\[''sqlUser''\]\s*=\s*)["''][^"'']*["'']' -Replacement ('$1''' + $DbUser + '''') -Label 'sqlUser'
    $siteUpdated = Replace-Required -Content $siteUpdated -Pattern '(?m)(\$config\[''sqlPassword''\]\s*=\s*)["''][^"'']*["'']' -Replacement ('$1''' + $DbPassword + '''') -Label 'sqlPassword'
    $siteUpdated = Replace-Required -Content $siteUpdated -Pattern '(?m)(\$config\[''sqlDatabase''\]\s*=\s*)["''][^"'']*["'']' -Replacement ('$1''' + $DbName + '''') -Label 'sqlDatabase'
    $siteUpdated = Replace-Required -Content $siteUpdated -Pattern '(?m)(\$config\[''sqlHost''\]\s*=\s*)["''][^"'']*["'']' -Replacement ('$1''' + $DbHost + '''') -Label 'sqlHost'
    $siteUpdated = Replace-Required -Content $siteUpdated -Pattern '(?m)(\$config\[''sqlPort''\]\s*=\s*)["'']?[0-9]+["'']?' -Replacement ('$1' + $DbPort) -Label 'sqlPort'
    $siteUpdated = Replace-Required -Content $siteUpdated -Pattern '(?m)(\''status_ip\''\s*=>\s*)["''][^"'']*["'']' -Replacement ('$1''' + $ServerIp + '''') -Label 'status_ip'

    $serverUpdated = $serverContent
    $serverUpdated = Replace-Required -Content $serverUpdated -Pattern '(?m)^(\s*ip\s*=\s*)"[^"]*"' -Replacement ('$1"' + $ServerIp + '"') -Label 'ip'
    $serverUpdated = Replace-Required -Content $serverUpdated -Pattern '(?m)^(\s*serverName\s*=\s*)"[^"]*"' -Replacement ('$1"' + $ServerName + '"') -Label 'serverName'
    $serverUpdated = Replace-Required -Content $serverUpdated -Pattern '(?m)^(\s*mysqlHost\s*=\s*)"[^"]*"' -Replacement ('$1"' + $DbHost + '"') -Label 'mysqlHost'
    $serverUpdated = Replace-Required -Content $serverUpdated -Pattern '(?m)^(\s*mysqlUser\s*=\s*)"[^"]*"' -Replacement ('$1"' + $DbUser + '"') -Label 'mysqlUser'
    $serverUpdated = Replace-Required -Content $serverUpdated -Pattern '(?m)^(\s*mysqlPass\s*=\s*)"[^"]*"' -Replacement ('$1"' + $DbPassword + '"') -Label 'mysqlPass'
    $serverUpdated = Replace-Required -Content $serverUpdated -Pattern '(?m)^(\s*mysqlDatabase\s*=\s*)"[^"]*"' -Replacement ('$1"' + $DbName + '"') -Label 'mysqlDatabase'
    $serverUpdated = Replace-Required -Content $serverUpdated -Pattern '(?m)^(\s*mysqlPort\s*=\s*)[0-9]+' -Replacement ('$1' + $DbPort) -Label 'mysqlPort'
    $serverUpdated = Replace-Required -Content $serverUpdated -Pattern '(?m)^(\s*loginProtocolPort\s*=\s*)[0-9]+' -Replacement ('$1' + $LoginPort) -Label 'loginProtocolPort'
    $serverUpdated = Replace-Required -Content $serverUpdated -Pattern '(?m)^(\s*gameProtocolPort\s*=\s*)[0-9]+' -Replacement ('$1' + $GamePort) -Label 'gameProtocolPort'

    $clientUpdated = $clientContent
    $clientUpdated = Replace-Required -Content $clientUpdated -Pattern '(?m)^(\s*entergame\s*=\s*)"[^"]*"' -Replacement ('$1"' + $newEntergame + '"') -Label 'entergame'

    Set-Content -Path $siteConfigPath -Value $siteUpdated -Encoding UTF8
    Set-Content -Path $serverConfigPath -Value $serverUpdated -Encoding UTF8
    Set-Content -Path $clientConfigPath -Value $clientUpdated -Encoding UTF8

    Write-Host ''
    Write-Status 'OK' ("Backup gerado: {0}" -f $siteBackup)
    Write-Status 'OK' ("Backup gerado: {0}" -f $serverBackup)
    Write-Status 'OK' ("Backup gerado: {0}" -f $clientBackup)
    Write-Status 'OK' 'Configuracoes sincronizadas com sucesso.'
}
catch {
    Write-Status 'ERR' $_.Exception.Message
    exit 1
}
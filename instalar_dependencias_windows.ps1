[CmdletBinding()]
param(
    [ValidateSet('Xampp', 'Separado')]
    [string]$Perfil = 'Xampp',

    [switch]$IncluirCMake,
    [switch]$Executar
)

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

function Invoke-WingetInstall {
    param(
        [string]$Id,
        [string]$Label,
        [switch]$Run
    )

    $args = @(
        'install',
        '--id', $Id,
        '-e',
        '--accept-package-agreements',
        '--accept-source-agreements'
    )

    $commandText = 'winget ' + ($args -join ' ')

    if (-not $Run) {
        Write-Host $commandText
        return $true
    }

    Write-Status 'OK' ("Instalando {0}..." -f $Label)
    & winget @args
    if ($LASTEXITCODE -ne 0) {
        Write-Status 'ERR' ("Falha ao instalar {0}." -f $Label)
        return $false
    }

    Write-Status 'OK' ("{0} instalado com sucesso." -f $Label)
    return $true
}

if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    Write-Status 'ERR' 'winget nao foi encontrado nesta maquina.'
    exit 1
}

$packages = New-Object System.Collections.Generic.List[object]

if ($Perfil -eq 'Xampp') {
    $packages.Add([pscustomobject]@{
            Id    = 'ApacheFriends.Xampp.8.2'
            Label = 'XAMPP 8.2'
        })
}
else {
    $packages.Add([pscustomobject]@{
            Id    = 'PHP.PHP.8.4'
            Label = 'PHP 8.4'
        })

    $packages.Add([pscustomobject]@{
            Id    = 'Oracle.MySQL'
            Label = 'MySQL 8.4'
        })
}

if ($IncluirCMake) {
    $packages.Add([pscustomobject]@{
            Id    = 'Kitware.CMake'
            Label = 'CMake'
        })
}

Write-Host ''
Write-Host 'Instalacao de dependencias DboX' -ForegroundColor Cyan
Write-Host ''
Write-Host ("Perfil selecionado: {0}" -f $Perfil)
Write-Host ("Modo: {0}" -f ($(if ($Executar) { 'EXECUTE' } else { 'PREVIEW' })))

if ($Perfil -eq 'Xampp') {
    Write-Status 'WARN' 'XAMPP cobre PHP e MySQL. Use -IncluirCMake se tambem for compilar o servidor.'
    Write-Status 'OK' 'Os scripts locais detectam php.exe e mysql.exe em C:\xampp mesmo sem PATH.'
}
elseif (-not $IncluirCMake) {
    Write-Status 'WARN' 'CMake nao sera instalado neste perfil. Isso impede build local do TFS.'
}

Write-Host ''
Write-Host 'Pacotes planejados' -ForegroundColor Cyan

foreach ($package in $packages) {
    Write-Host ("- {0} ({1})" -f $package.Label, $package.Id)
}

Write-Host ''
Write-Host 'Comandos' -ForegroundColor Cyan

foreach ($package in $packages) {
    $result = Invoke-WingetInstall -Id $package.Id -Label $package.Label -Run:$Executar
    if ($Executar -and -not $result) {
        exit 1
    }
}

Write-Host ''
if ($Executar) {
    Write-Status 'OK' 'Instalacao finalizada. Abra um novo terminal antes de testar os comandos no PATH.'
}
else {
    Write-Status 'WARN' 'Nenhuma instalacao foi executada. Rode novamente com -Executar para aplicar.'
}
#Requires -RunAsAdministrator
<#
.SYNOPSIS
    Installa Sysmon su Windows 11 con la configurazione SwiftOnSecurity, per integrazione con Wazuh.

.DESCRIPTION
    Scarica Sysmon (Microsoft Sysinternals) e il file di configurazione sysmonconfig.xml
    di SwiftOnSecurity, installa il servizio Sysmon64 con tale configurazione e mostra
    lo stato del servizio. Wazuh deve essere già installato e configurato per leggere
    il canale "Microsoft-Windows-Sysmon/Operational".

.NOTES
    Eseguire in una shell PowerShell con privilegi di Amministratore.
#>

[CmdletBinding()]
param(
    [string]$InstallDir = "$env:ProgramData\Sysmon",
    [switch]$Update
)

$ErrorActionPreference = 'Stop'

function Write-Step($msg) {
    Write-Host "==> $msg" -ForegroundColor Cyan
}

# --- 1. Verifica privilegi amministrativi ---
$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    throw "Questo script deve essere eseguito come Amministratore."
}

# --- 2. Verifica architettura (Sysmon64 richiede Windows x64) ---
if (-not [Environment]::Is64BitOperatingSystem) {
    throw "Questo script scarica Sysmon64, ma il sistema non e' a 64 bit. Adatta lo script per usare Sysmon32."
}

New-Item -ItemType Directory -Path $InstallDir -Force | Out-Null

$sysmonZipUrl   = 'https://download.sysinternals.com/files/Sysmon.zip'
$sysmonZipPath  = Join-Path $InstallDir 'Sysmon.zip'
$sysmonExePath  = Join-Path $InstallDir 'Sysmon64.exe'
$configUrl      = 'https://raw.githubusercontent.com/SwiftOnSecurity/sysmon-config/master/sysmonconfig-export.xml'
$configPath     = Join-Path $InstallDir 'sysmonconfig.xml'

# --- 3. Se gia' installato e non e' richiesto un update, esci ---
$existingService = Get-Service -Name 'Sysmon64' -ErrorAction SilentlyContinue
if ($existingService -and -not $Update) {
    Write-Host "Sysmon64 e' gia' installato (stato: $($existingService.Status)). Usa -Update per aggiornare la configurazione." -ForegroundColor Yellow
    exit 0
}

# --- 4. Download Sysmon ---
Write-Step "Download di Sysmon da Sysinternals..."
Invoke-WebRequest -Uri $sysmonZipUrl -OutFile $sysmonZipPath -UseBasicParsing

Write-Step "Estrazione dell'archivio..."
Expand-Archive -Path $sysmonZipPath -DestinationPath $InstallDir -Force
Remove-Item $sysmonZipPath -Force

if (-not (Test-Path $sysmonExePath)) {
    throw "Sysmon64.exe non trovato dopo l'estrazione in $InstallDir"
}

# --- 5. Download configurazione SwiftOnSecurity ---
Write-Step "Download della configurazione SwiftOnSecurity..."
Invoke-WebRequest -Uri $configUrl -OutFile $configPath -UseBasicParsing

# --- 6. Installazione / aggiornamento ---
if ($existingService) {
    Write-Step "Sysmon64 e' gia' installato: aggiorno la configurazione..."
    & $sysmonExePath -c $configPath
} else {
    Write-Step "Installazione del servizio Sysmon64 con configurazione SwiftOnSecurity..."
    & $sysmonExePath -accepteula -i $configPath
}

if ($LASTEXITCODE -ne 0) {
    throw "L'esecuzione di Sysmon64.exe e' terminata con codice di errore $LASTEXITCODE"
}

# --- 7. Verifica stato finale ---
Start-Sleep -Seconds 2
$service = Get-Service -Name 'Sysmon64' -ErrorAction SilentlyContinue
if ($service -and $service.Status -eq 'Running') {
    Write-Host "`nSysmon64 installato e in esecuzione correttamente." -ForegroundColor Green
    Write-Host "Eventi disponibili nel canale: Microsoft-Windows-Sysmon/Operational"
    Write-Host "Verifica che l'agente Wazuh sia configurato per leggere tale canale in ossec.conf:"
    Write-Host @"
  <localfile>
    <location>Microsoft-Windows-Sysmon/Operational</location>
    <log_format>eventchannel</log_format>
  </localfile>
"@
} else {
    Write-Warning "Il servizio Sysmon64 non risulta in esecuzione. Controlla i log con 'Get-Service Sysmon64' e l'Event Viewer."
}

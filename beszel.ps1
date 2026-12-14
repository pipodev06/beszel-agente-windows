# Instala el agente de Beszel en Windows / Windows Server como tarea programada (sin NSSM).
param(
    [Parameter(Mandatory = $true)][string]$Key,
    [Parameter(Mandatory = $true)][string]$Token,
    [Parameter(Mandatory = $true)][string]$Url
)
$ErrorActionPreference = 'Stop'

$identidad = [Security.Principal.WindowsIdentity]::GetCurrent()
if (-not ([Security.Principal.WindowsPrincipal]$identidad).IsInRole('Administrators')) {
    throw 'Ejecuta PowerShell como administrador.'
}

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$carpeta = Join-Path $env:ProgramFiles 'beszel-agent'
$zip = Join-Path $env:TEMP 'beszel-agent.zip'
Invoke-WebRequest -UseBasicParsing 'https://github.com/henrygd/beszel/releases/latest/download/beszel-agent_windows_amd64.zip' -OutFile $zip

# Detiene una instalacion anterior para poder reemplazar el ejecutable
Stop-ScheduledTask -TaskName 'beszel-agent' -ErrorAction SilentlyContinue
Stop-Process -Name 'beszel-agent' -Force -ErrorAction SilentlyContinue
Start-Sleep -Seconds 2

New-Item -ItemType Directory -Force $carpeta | Out-Null
# Solo SYSTEM y Administradores pueden leer el token
icacls $carpeta /inheritance:r /grant '*S-1-5-18:(OI)(CI)F' '*S-1-5-32-544:(OI)(CI)F' | Out-Null
Expand-Archive $zip $carpeta -Force
Remove-Item $zip

$inicio = Join-Path $carpeta 'iniciar.cmd'
@"
@echo off
set "KEY=$Key"
set "TOKEN=$Token"
set "HUB_URL=$Url"
"%~dp0beszel-agent.exe" >> "%~dp0agente.log" 2>&1
"@ | Set-Content $inicio -Encoding ascii

$ajustes = New-ScheduledTaskSettingsSet -ExecutionTimeLimit 0 -RestartCount 3 -RestartInterval (New-TimeSpan -Minutes 1) -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries
Register-ScheduledTask -TaskName 'beszel-agent' -Force -User 'SYSTEM' -RunLevel Highest -Settings $ajustes `
    -Action (New-ScheduledTaskAction -Execute $inicio) `
    -Trigger (New-ScheduledTaskTrigger -AtStartup) | Out-Null
Start-ScheduledTask -TaskName 'beszel-agent'

Write-Host "Agente instalado. Registro: $carpeta\agente.log"

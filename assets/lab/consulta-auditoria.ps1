<#
.SYNOPSIS
  Consulta local de eventos Windows Security 4625 (solo lectura).
.DESCRIPTION
  Ejecutar únicamente en un equipo propio de laboratorio o autorizado,
  con permisos sobre Security. No modifica políticas ni registros.
  Si se indica ExportPath, crea un CSV local sin sobrescribir archivos.
.EXAMPLE
  .\consulta-auditoria.ps1
.EXAMPLE
  .\consulta-auditoria.ps1 -Hours 12 -ExportPath '.\auditoria-4625.csv'
#>
[CmdletBinding()]
param(
    [ValidateRange(1,168)]
    [int]$Hours = 24,
    [string]$ExportPath = ''
)

if ($env:OS -ne 'Windows_NT') {
    Write-Error 'Este script requiere Windows.'
    return
}
$hasta = Get-Date
$desde = $hasta.AddHours(-$Hours)
$filtro = @{
    LogName = 'Security'
    Id = 4625
    StartTime = $desde
    EndTime = $hasta
}
try {
    $eventos = @(Get-WinEvent -FilterHashtable $filtro -ErrorAction Stop |
        Select-Object TimeCreated, Id, ProviderName, RecordId)
} catch {
    if ($_.FullyQualifiedErrorId -like 'NoMatchingEventsFound*') {
        Write-Warning 'No se encontraron coincidencias. Revise alcance, retencion y politica de auditoria; no implica ausencia de incidentes.'
    } else {
        Write-Error ('No se pudo leer el registro. Revise permisos y disponibilidad. Detalle: ' + $_.Exception.Message)
    }
    return
}
Write-Host ('Intervalo: {0} a {1} | Coincidencias: {2}' -f $desde,$hasta,$eventos.Count)
$eventos
if ($ExportPath) {
    try {
        $eventos | Export-Csv -LiteralPath $ExportPath -NoTypeInformation -Encoding UTF8 -NoClobber -ErrorAction Stop
        Write-Host ('CSV creado: ' + $ExportPath + '. Proteja y comparta solo con autorizacion.')
    } catch {
        Write-Error ('No se pudo crear el CSV: ' + $_.Exception.Message)
    }
}

[CmdletBinding()]
param([string[]]$Event,[string]$Actor,[string]$Computer,[string]$Source,
      [datetimeoffset]$From=[datetimeoffset]::MinValue,[datetimeoffset]$Until=[datetimeoffset]::MaxValue,
      [ValidateSet('Actor','Host','Event','Source')][string]$CountBy)
if($Until -le $From){throw 'Empty or reversed interval'}
$rows=Import-Csv (Join-Path $PSScriptRoot 'events.csv') | Where-Object {
    $stamp=[datetimeoffset]$_.Utc
    $stamp -ge $From -and $stamp -lt $Until -and
    (!$Event -or $_.Event -in $Event) -and (!$Actor -or $_.Actor -eq $Actor) -and
    (!$Computer -or $_.Host -eq $Computer) -and (!$Source -or $_.Source -eq $Source)
} | Sort-Object Utc
if($CountBy){$rows | Group-Object -Property $CountBy | Select-Object Name,Count}
else{$rows}

# No Docker, directory connection, writes, network or elevated session required.
$ErrorActionPreference='Stop'
function Assert-Lab($ok,$case){ if(!$ok){throw "Failed $case"}; "PASS $case" }
Get-ChildItem $PSScriptRoot -Recurse -File -Include *.ps1,*.psm1 | ForEach-Object {
    $t=$null;$e=$null
    $null=[Management.Automation.Language.Parser]::ParseFile($_.FullName,[ref]$t,[ref]$e)
    if($e){throw $e[0]}
}
'PASS PowerShell parsing'
Import-Module (Join-Path $PSScriptRoot 'iam/Lifecycle.psm1') -Force -Scope Local
$d=New-LabDirectory
$r=Import-Csv (Join-Path $PSScriptRoot 'iam/intake.csv')
Invoke-LabChange $d Bulk -Rows $r -Ticket IAM-900 -WhatIf
Assert-Lab ($d.Users.Count -eq 5 -and !$d.History.Count) 'preview without mutation'
$blocked=$false
try{Invoke-LabChange $d Bulk -Rows ($r+$r) -Ticket IAM-901}catch{$blocked=$_.Exception.Message -like 'Invalid or duplicate*'}
Assert-Lab ($blocked -and $d.Users.Count -eq 5 -and !$d.History.Count) 'atomic duplicate rejection'
$null=Invoke-LabChange $d Bulk -Rows $r -Ticket IAM-902
$null=Invoke-LabChange $d Join -Id E909 -Name 'Test User' -Team Support -Ticket IAM-903
$blocked=$false
try{Invoke-LabChange $d Grant -Id E909 -Group Finance-Edit -Ticket IAM-904}catch{$blocked=$_.Exception.Message -like 'Outside role*'}
Assert-Lab ($blocked -and $d.Users.Count -eq 9) 'join and forbidden grant'
$null=Invoke-LabChange $d Transfer -Id E909 -Team Finance -Ticket IAM-905
$null=Invoke-LabChange $d Grant -Id E909 -Group Finance-Edit -Ticket IAM-906
Assert-Lab (@(Get-LabReport $d Files | Where-Object {$_.Id -eq 'E909' -and $_.ViaGroup -eq 'Modify'}).Count -eq 1) 'group permission paths'
$null=Invoke-LabChange $d Revoke -Id E909 -Group Finance-Edit -Ticket IAM-907
Assert-Lab ($d.Users[-1].Groups -eq 'Finance-Read') 'transfer and revoke'
$null=Invoke-LabChange $d Disable -Id E909 -Ticket IAM-908
Assert-Lab (!$d.Users[-1].Groups -and $d.Users[-1].Status -eq 'Disabled' -and $d.History.Count -eq 8) 'disable and history'
Assert-Lab (@(Get-LabReport $d Inactive).Count -gt 0 -and @(Get-LabReport $d Review).Count -gt 0) 'review and inactivity reports'
$timeline=Join-Path $PSScriptRoot 'soc/Timeline.ps1'
Assert-Lab (@(& $timeline -Until '2026-12-16T08:00:00Z').Count -eq 0 -and @(& $timeline -CountBy Host).Count -eq 3) 'event boundaries and grouping'
foreach($os in 'windows','linux'){
    [xml]$cfg=Get-Content (Join-Path $PSScriptRoot "soc/$os.xml") -Raw
    Assert-Lab ($null -ne $cfg.ossec_config.localfile) "$os XML structure"
}
$plan=Get-Content (Join-Path $PSScriptRoot 'soc/pilot.json') -Raw | ConvertFrom-Json
Assert-Lab ($plan.activeResponse -eq $false) 'response disabled in plan'
foreach($file in 'compose.yaml','vaultwarden.compose.example.yaml'){
    $model=Get-Content (Join-Path $PSScriptRoot "containers/$file") -Raw | ConvertFrom-Json
    foreach($prop in $model.services.PSObject.Properties){
        $s=$prop.Value
        if($s.privileged -or $s.network_mode -eq 'host' -or $s.volumes -match 'docker.sock' -or @($s.ports | Where-Object {$_ -and $_ -notmatch '^127\.0\.0\.1:'}).Count){throw 'Unsafe service'}
    }
    "PASS $file static boundaries"
}
& (Join-Path $PSScriptRoot 'containers/Test-Commands.ps1')
$tickets=Get-Content (Join-Path $PSScriptRoot 'tickets.md') -Raw
$guide=Get-Content (Join-Path $PSScriptRoot 'solutions.md') -Raw
$pattern='(?m)^## [A-Z]{3}-\d{3}'
$ids=[regex]::Matches($tickets,$pattern).Value
$solutions=[regex]::Matches($guide,$pattern).Value
Assert-Lab ($ids.Count -eq 22 -and ($ids | Sort-Object -Unique).Count -eq 22 -and !($ids | Where-Object {$_ -notin $solutions})) 'ticket coverage'

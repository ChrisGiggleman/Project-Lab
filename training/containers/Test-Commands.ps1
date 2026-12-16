# Local CLI double. No executable or daemon is invoked.
$ErrorActionPreference='Stop'
$LASTEXITCODE=0
$state=@{Endpoint='npipe:////./pipe/dockerDesktopLinuxEngine';Started=$false;Calls=@();Writer=$false;Existing=$false}
function docker {
    $line=$args -join ' '
    $state.Calls+=$line
    if($line -like 'context inspect *'){return $state.Endpoint}
    if(!$line.StartsWith('--context desktop-linux ')){throw 'Unexpected context'}
    if($line -match ' ps -aq ' -and $state.Started){return 'sandbox'}
    if($line -match ' inspect --format '){return (Join-Path $PSScriptRoot 'compose.yaml')}
    if($line -match ' compose ls '){return '[]'}
    if($line -match ' up -d '){$state.Started=$true}
    if($line -match ' volume ls -q --filter label=com' -and $state.Started){return 'pltraining_practice'}
    if($line -match ' volume ls -q --filter label=pltraining.copy'){return 'pltraining_copy_demo'}
    if($line -match ' volume ls -q$' -and $state.Existing){return 'pltraining_copy_demo'}
    if($line -match ' ps -q --filter volume=' -and $state.Writer){return 'writer'}
}
$lab=Join-Path $PSScriptRoot 'Lab.ps1'
function Expect-Block($operation,$reason){
    try{& $lab $operation -Tag demo}catch{if($_.Exception.Message -like $reason){return};throw}
    throw "Missing guard $reason"
}
$state.Endpoint='tcp://invalid.example:2375'
Expect-Block Start 'Use Windows*'
$state.Endpoint='npipe:////./pipe/dockerDesktopLinuxEngine'
$null=& $lab Inventory
$null=& $lab Check
if($state.Calls -match ' up | volume create | run '){throw 'Unexpected mutation in read-only mode'}
foreach($op in 'Start','Tools','Status','Stop'){& $lab $op}
$state.Writer=$true
Expect-Block Backup 'Stop writers*'
$state.Writer=$false
$state.Existing=$true
Expect-Block Backup 'Target exists*'
$state.Existing=$false
& $lab Backup -Tag demo
& $lab RestoreTest -Tag demo
foreach($pattern in 'up -d --no-recreate linux web','--profile tools up -d --no-recreate proxy monitor','pltraining_practice:/work:ro','pltraining_copy_demo:/copy:ro','pltraining_restore_demo:/restore'){
    if(!($state.Calls -match $pattern)){throw "Missing $pattern"}
}
if($state.Calls -match ' prune | down | volume rm '){throw 'Disallowed destructive command'}
'PASS mocked Docker command paths, locality, collision and writer guards'

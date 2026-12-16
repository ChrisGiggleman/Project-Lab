[CmdletBinding()]
param([ValidateSet('Inventory','Check','Start','Tools','Status','Stop','Backup','RestoreTest')][string]$Action='Inventory',
      [ValidatePattern('^[a-z][a-z0-9-]{1,23}$')][string]$Tag='practice01')
$ErrorActionPreference='Stop'
function Invoke-LocalDocker {
    & docker --context desktop-linux @args
    if($LASTEXITCODE -ne 0){throw 'Docker operation failed. Check local Docker Desktop Linux engine.'}
}
function Invoke-TrainingCompose {
    Invoke-LocalDocker compose --project-name pltraining --env-file (Join-Path $PSScriptRoot 'training.env') -f (Join-Path $PSScriptRoot 'compose.yaml') @args
}
$endpoint=(& docker context inspect desktop-linux --format '{{.Endpoints.docker.Host}}')
if($LASTEXITCODE -ne 0 -or $endpoint -ne 'npipe:////./pipe/dockerDesktopLinuxEngine'){throw 'Use Windows Docker Desktop with the local desktop-linux named pipe.'}
if($Action -eq 'Inventory'){
    Invoke-LocalDocker ps -a --format 'table {{.Names}}\t{{.Image}}\t{{.Status}}\t{{.Ports}}'
    Invoke-LocalDocker volume ls --format '{{.Driver}} {{.Name}}'
    (Invoke-LocalDocker compose ls --format json | Out-String | ConvertFrom-Json) | Select-Object Name,Status
    Invoke-LocalDocker stats --no-stream --format '{{.Name}} {{.CPUPerc}} {{.MemUsage}}'
    return
}
Invoke-TrainingCompose --profile tools config --quiet
if($Action -eq 'Check'){return 'Compose model accepted'}
$owner='label=com.docker.compose.project=pltraining'
$ids=@(Invoke-LocalDocker ps -aq --filter $owner)
foreach($id in $ids){
    $src=Invoke-LocalDocker inspect --format '{{index .Config.Labels "com.docker.compose.project.config_files"}}' $id
    if($src -ne (Join-Path $PSScriptRoot 'compose.yaml')){throw 'Project name collision. Leave existing resources intact.'}
}
if(!$ids.Count -and $Action -eq 'Start'){
    if((Invoke-LocalDocker volume ls -q --filter 'name=^pltraining_(practice|proxydata|certs|monitor)$') -or (Invoke-LocalDocker network ls -q --filter name=pltraining_)){throw 'Existing project resources. Review locally first.'}
}
if(!$ids.Count -and $Action -ne 'Start'){throw 'Start the base project first.'}
switch($Action){
    Start { Invoke-TrainingCompose up -d --no-recreate linux web }
    Tools { Invoke-TrainingCompose --profile tools up -d --no-recreate proxy monitor }
    Stop { Invoke-TrainingCompose --profile tools stop }
    Status { Invoke-TrainingCompose --profile tools ps -a }
    default {
        $archive="pltraining_copy_$Tag"
        $restore="pltraining_restore_$Tag"
        $src='pltraining_practice'
        $volumes=@(Invoke-LocalDocker volume ls -q --filter $owner)
        if($src -notin $volumes){throw 'Missing training source volume'}
        $target=if($Action -eq 'Backup'){$archive}else{$restore}
        if($target -in @(Invoke-LocalDocker volume ls -q)){throw 'Target exists. Choose a fresh tag.'}
        if($Action -eq 'RestoreTest' -and $archive -notin @(Invoke-LocalDocker volume ls -q --filter label=pltraining.copy=true)){throw 'No matching practice archive'}
        if($Action -eq 'Backup'){
            if(Invoke-LocalDocker ps -q --filter "volume=$src"){throw 'Stop writers before copying the practice volume.'}
            Invoke-LocalDocker volume create --label pltraining.copy=true $archive
            Invoke-LocalDocker run --rm --network none -v "$($src):/work:ro" -v "$($archive):/copy" alpine:3.22 sh -ec 'cd /copy; tar -czf lab.tgz -C /work .; sha256sum lab.tgz > lab.sha256; tar -tzf lab.tgz'
        } else {
            Invoke-LocalDocker volume create --label pltraining.restore=true $restore
            Invoke-LocalDocker run --rm --network none -v "$($archive):/copy:ro" -v "$($restore):/restore" alpine:3.22 sh -ec 'cd /copy; sha256sum -c lab.sha256; tar -xzpf lab.tgz -C /restore; ls -la /restore'
        }
    }
}

Set-StrictMode -Version Latest
$rules = @{Finance=@('Finance-Read','Finance-Edit');Support=@('Support-Read');HR=@('HR-Read')}
function New-LabDirectory {
    [pscustomobject]@{
        Users=@(Import-Csv (Join-Path $PSScriptRoot 'people.csv'))
        Permissions=@(Import-Csv (Join-Path $PSScriptRoot 'permissions.csv'))
        History=@()
    }
}
function Invoke-LabChange {
    [CmdletBinding(SupportsShouldProcess)]
    param([Parameter(Mandatory)]$Directory,
          [Parameter(Mandatory)][ValidateSet('Join','Transfer','Disable','Grant','Revoke','Bulk')]$Action,
          [string]$Id,[string]$Name,[string]$Team,[string]$Group,
          [object[]]$Rows,[Parameter(Mandatory)][ValidatePattern('^IAM-\d+$')][string]$Ticket)
    $batch=@([pscustomobject]@{Id=$Id;Name=$Name;Team=$Team})
    if ($Action -eq 'Bulk') {
        if (!$Rows) { throw 'Supply intake rows.' }
        $batch=$Rows
    }
    # Stage in memory. A failed row must leave all original records intact.
    $users=@($Directory.Users | ForEach-Object { $_.PSObject.Copy() })
    $audit=@()
    foreach($row in $batch){
        $key=$row.Id
        if ($key -cnotmatch '^E[0-9]{3}$'){throw 'Invalid synthetic ID'}
        $match=@($users | Where-Object Id -eq $key)
        if($Action -in 'Join','Bulk'){
            if($match.Count -or !$rules.ContainsKey([string]$row.Team) -or $row.Name -notmatch "^[A-Za-z][A-Za-z '-]{1,48}$"){throw "Invalid or duplicate intake $key"}
            $before='Absent'
            $u=[pscustomobject]@{Id=$key;Name=$row.Name;Team=$row.Team;Status='Active';LastActive='';Groups=$rules[$row.Team][0]}
            $users+=$u
        } else {
            if($match.Count -ne 1){throw "Unknown or ambiguous ID $key"}
            $u=$match[0]
            $before="$($u.Team)|$($u.Status)|$($u.Groups)"
            $groups=@($u.Groups -split ';' | Where-Object {$_})
            if($u.Status -ne 'Active' -and $Action -ne 'Revoke'){throw 'Inactive identity'}
            switch($Action){
                Transfer {
                    if(!$rules.ContainsKey($Team) -or $Team -eq $u.Team){throw 'Choose a different valid team'}
                    $u.Team=$Team
                    $u.Groups=$rules[$Team][0]
                }
                Disable { $u.Status='Disabled'; $u.Groups='' }
                Grant {
                    if($Group -notin $rules[$u.Team] -or $Group -in $groups){throw 'Outside role or duplicate'}
                    $u.Groups=($groups+$Group) -join ';'
                }
                Revoke {
                    if(!$Group -or $Group -notin $groups){throw 'Membership missing'}
                    $u.Groups=($groups | Where-Object {$_ -ne $Group}) -join ';'
                }
            }
        }
        $audit+=[pscustomobject]@{Sequence=$Directory.History.Count+$audit.Count+1;Ticket=$Ticket;Action=$Action;Id=$key;Before=$before;After="$($u.Team)|$($u.Status)|$($u.Groups)"}
    }
    if($PSCmdlet.ShouldProcess('Synthetic directory',"$Action $Ticket")){
        $Directory.Users=$users
        $Directory.History+=$audit
        $audit
    }
}
function Get-LabReport {
    param([Parameter(Mandatory)]$Directory,
        [ValidateSet('Roster','Inactive','Review','Files','History')]$View='Roster',
        [datetime]$AsOf=[datetime]'2026-12-16',[ValidateRange(1,3650)][int]$Days=90)
    if($View -eq 'History'){return $Directory.History}
    if($View -eq 'Roster'){return $Directory.Users}
    foreach($u in $Directory.Users){
        if($View -eq 'Inactive'){
            if($u.Status -eq 'Active' -and (!$u.LastActive -or [datetime]$u.LastActive -le $AsOf.AddDays(-$Days))){$u}
            continue
        }
        foreach($g in ($u.Groups -split ';' | Where-Object {$_})){
            $valid=($u.Status -eq 'Active' -and $g -in $rules[$u.Team])
            if($View -eq 'Review'){
                [pscustomobject]@{Id=$u.Id;Team=$u.Team;Group=$g;WithinRole=$valid;ExtraApproval=($g -ne $rules[$u.Team][0])}
            }else{
                foreach($p in ($Directory.Permissions | Where-Object Group -eq $g)){
                    $right=if($u.Status -ne 'Active'){'None'}elseif($p.Share -eq 'Change' -and $p.NTFS -eq 'Modify'){'Modify'}else{'Read'}
                    [pscustomobject]@{Id=$u.Id;Resource=$p.Resource;Via=$g;Share=$p.Share;NTFS=$p.NTFS;ViaGroup=$right}
                }
            }
        }
    }
}
Export-ModuleMember -Function New-LabDirectory,Invoke-LabChange,Get-LabReport

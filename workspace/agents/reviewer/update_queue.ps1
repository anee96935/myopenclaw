$queuePath = "C:\Users\ANIL\.openclaw\workspace\shared\queue.json"
$data = Get-Content $queuePath -Raw | ConvertFrom-Json

$completedIds = @(
    'msg-coder-033-yellow-square-assign',
    'msg-coder-034-red-rectangle-assign',
    'msg-coder-035-blue-circle-assign',
    'msg-coder-036-green-button-assign',
    'msg-coder-038-yellow-circle-assign'
)

foreach ($entry in $data) {
    if ($completedIds -contains $entry.id) {
        $entry.status = 'completed'
    }
}

function Add-ReviewMessage {
    param (
        [string]$Id,
        [string]$Project
    )

    if (-not ($script:data | Where-Object { $_.id -eq $Id })) {
        $newEntry = [pscustomobject]@{
            id = $Id
            from = 'reviewer'
            to = 'analyst'
            project_id = $Project
            timestamp = (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
            type = 'auto_workflow'
            status = 'pending'
            content = "Code review completed and approved. Project $Project ready for analysis phase."
        }
        $script:data = @($script:data) + $newEntry
    }
}

Add-ReviewMessage -Id 'msg-reviewer-033yellowsquare-approval' -Project '033-yellow-square'
Add-ReviewMessage -Id 'msg-reviewer-034-red-rectangle-approval' -Project '034-red-rectangle'
Add-ReviewMessage -Id 'msg-reviewer-035-blue-circle-approval' -Project '035-blue-circle'
Add-ReviewMessage -Id 'msg-reviewer-036-green-button-approval' -Project '036-green-button'
Add-ReviewMessage -Id 'msg-reviewer-038-yellow-circle-approval' -Project '038-yellow-circle'

$data | ConvertTo-Json -Depth 6 | Set-Content $queuePath

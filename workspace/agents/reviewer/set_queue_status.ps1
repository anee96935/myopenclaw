param(
    [string]$EntryId,
    [string]$Status
)

$queuePath = "C:\Users\ANIL\.openclaw\workspace\shared\queue.json"
$data = Get-Content $queuePath -Raw | ConvertFrom-Json
foreach ($entry in $data) {
    if ($entry.id -eq $EntryId) {
        $entry.status = $Status
    }
}
$data | ConvertTo-Json -Depth 6 | Set-Content $queuePath

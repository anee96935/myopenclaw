param(
    [Parameter(Mandatory=$true)]
    [string]$RssUrl,
    
    [int]$Count = 5
)

# Validate count
if ($Count -lt 1 -or $Count -gt 10) {
    Write-Error "Count must be between 1 and 10"
    exit 1
}

try {
    # Fetch the RSS feed
    $response = Invoke-WebRequest -Uri $RssUrl -UseBasicParsing -ErrorAction Stop
    
    # Parse XML
    [xml]$feed = $response.Content
    
    # Check if it's RSS or Atom
    $items = @()
    
    if ($feed.rss) {
        # RSS 2.0 format
        $feedItems = $feed.rss.channel.item | Select-Object -First $Count
        foreach ($item in $feedItems) {
            $items += @{
                title = $item.title
                link = $item.link
                description = $item.description -replace '<[^>]+>', '' # Strip HTML tags
                pubDate = $item.pubDate
                guid = $item.guid.'#text'
            }
        }
    }
    elseif ($feed.feed) {
        # Atom format
        $feedItems = $feed.feed.entry | Select-Object -First $Count
        foreach ($item in $feedItems) {
            $link = if ($item.link.href) { $item.link.href } else { $item.link }
            $items += @{
                title = $item.title.'#text' ?? $item.title
                link = $link
                description = ($item.summary.'#text' ?? $item.summary ?? $item.content.'#text' ?? $item.content) -replace '<[^>]+>', ''
                pubDate = $item.updated ?? $item.published
                guid = $item.id
            }
        }
    }
    else {
        Write-Error "Unsupported feed format. Only RSS 2.0 and Atom feeds are supported."
        exit 1
    }
    
    if ($items.Count -eq 0) {
        Write-Error "No items found in feed"
        exit 1
    }
    
    # Output as JSON
    $items | ConvertTo-Json -Depth 3
    
} catch {
    Write-Error "Failed to fetch or parse RSS feed: $_"
    if ($_.Exception.Response) {
        Write-Error "Status Code: $($_.Exception.Response.StatusCode)"
    }
    exit 1
}

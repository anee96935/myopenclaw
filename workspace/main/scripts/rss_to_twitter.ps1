param(
    [Parameter(Mandatory=$false)]
    [string]$RssUrl,
    
    [int]$Count = 5,
    
    [int]$DelaySeconds = 5
)

$ErrorActionPreference = "Stop"

# Load configuration if RSS URL not provided
if (-not $RssUrl) {
    $configPath = "c:\Users\ANIL\.openclaw\workspace\main\twitter-config.json"
    if (Test-Path $configPath) {
        $config = Get-Content $configPath | ConvertFrom-Json
        $RssUrl = $config.defaultRssUrl
    }
    
    if (-not $RssUrl) {
        Write-Error "No RSS URL provided and no default configured in twitter-config.json"
        exit 1
    }
}

Write-Host "Fetching $Count items from RSS feed: $RssUrl" -ForegroundColor Cyan

# Step 1: Fetch RSS items
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$fetchScript = Join-Path $scriptDir "fetch_rss.ps1"
$postScript = Join-Path $scriptDir "post_tweet.ps1"

try {
    $rssJson = & powershell -ExecutionPolicy Bypass -File $fetchScript -RssUrl $RssUrl -Count $Count
    $rssItems = $rssJson | ConvertFrom-Json
    
    if (-not $rssItems) {
        Write-Error "No items retrieved from RSS feed"
        exit 1
    }
    
    Write-Host "Retrieved $($rssItems.Count) items from feed" -ForegroundColor Green
    
} catch {
    Write-Error "Failed to fetch RSS feed: $_"
    exit 1
}

# Step 2: Post each item as a tweet
$results = @{
    success = $true
    posted = 0
    failed = 0
    tweets = @()
}

foreach ($item in $rssItems) {
    try {
        # Format tweet text (title + link, respecting 280 char limit)
        $tweetText = $item.title
        $link = $item.link
        
        # Calculate available space: 280 - link length (approx 23 chars after shortening) - 3 for "... "
        $maxTitleLength = 280 - 23 - 3
        
        if ($tweetText.Length -gt $maxTitleLength) {
            $tweetText = $tweetText.Substring(0, $maxTitleLength - 3) + "..."
        }
        
        $tweetText = "$tweetText $link"
        
        Write-Host "`nPosting: $($item.title)" -ForegroundColor Yellow
        
        # Post tweet
        $postResult = & powershell -ExecutionPolicy Bypass -File $postScript -Text $tweetText
        $postData = $postResult | ConvertFrom-Json
        
        if ($postData.success) {
            Write-Host "✓ Posted successfully (ID: $($postData.tweet_id))" -ForegroundColor Green
            $results.posted++
            $results.tweets += @{
                title = $item.title
                url = $link
                tweet_id = $postData.tweet_id
                status = "posted"
            }
        } else {
            throw "Post failed: $($postData.error)"
        }
        
        # Delay between posts to avoid rate limiting
        if ($rssItems.IndexOf($item) -lt ($rssItems.Count - 1)) {
            Write-Host "Waiting $DelaySeconds seconds before next post..." -ForegroundColor Gray
            Start-Sleep -Seconds $DelaySeconds
        }
        
    } catch {
        Write-Warning "Failed to post '$($item.title)': $_"
        $results.failed++
        $results.tweets += @{
            title = $item.title
            url = $link
            status = "failed"
            error = $_.Exception.Message
        }
        
        # Continue with next item despite failure
        continue
    }
}

# Summary
Write-Host "`n=== Summary ===" -ForegroundColor Cyan
Write-Host "Posted: $($results.posted)" -ForegroundColor Green
Write-Host "Failed: $($results.failed)" -ForegroundColor $(if ($results.failed -gt 0) { "Red" } else { "Green" })

# Output results as JSON
$results | ConvertTo-Json -Depth 3

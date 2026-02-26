param(
    [Parameter(Mandatory=$true)]
    [string]$Text
)

# Load environment variables if not already present
if (-not $env:TWITTER_API_KEY) {
    if (Test-Path "c:\Users\ANIL\.openclaw\.env") {
        Get-Content "c:\Users\ANIL\.openclaw\.env" | ForEach-Object {
            if ($_ -match "TWITTER_API_KEY=(.*)") { $env:TWITTER_API_KEY = $matches[1].Trim() }
            if ($_ -match "TWITTER_API_SECRET=(.*)") { $env:TWITTER_API_SECRET = $matches[1].Trim() }
            if ($_ -match "TWITTER_ACCESS_TOKEN=(.*)") { $env:TWITTER_ACCESS_TOKEN = $matches[1].Trim() }
            if ($_ -match "TWITTER_ACCESS_TOKEN_SECRET=(.*)") { $env:TWITTER_ACCESS_TOKEN_SECRET = $matches[1].Trim() }
        }
    }
}

# Validate credentials
if (-not $env:TWITTER_API_KEY -or -not $env:TWITTER_API_SECRET -or 
    -not $env:TWITTER_ACCESS_TOKEN -or -not $env:TWITTER_ACCESS_TOKEN_SECRET) {
    Write-Error "Missing Twitter API credentials. Required: TWITTER_API_KEY, TWITTER_API_SECRET, TWITTER_ACCESS_TOKEN, TWITTER_ACCESS_TOKEN_SECRET"
    exit 1
}

# Validate tweet length
if ($Text.Length -gt 280) {
    Write-Error "Tweet text exceeds 280 characters (current: $($Text.Length))"
    exit 1
}

# OAuth 1.0a signature generation function
function New-OAuthSignature {
    param(
        [string]$HttpMethod,
        [string]$Url,
        [hashtable]$Parameters,
        [string]$ConsumerSecret,
        [string]$TokenSecret
    )
    
    # Sort parameters and create parameter string
    $sortedParams = $Parameters.GetEnumerator() | Sort-Object Name
    $paramString = ($sortedParams | ForEach-Object { 
        "$([Uri]::EscapeDataString($_.Key))=$([Uri]::EscapeDataString($_.Value.ToString()))" 
    }) -join '&'
    
    # Create signature base string
    $signatureBase = "$HttpMethod&$([Uri]::EscapeDataString($Url))&$([Uri]::EscapeDataString($paramString))"
    
    # Create signing key
    $signingKey = "$([Uri]::EscapeDataString($ConsumerSecret))&$([Uri]::EscapeDataString($TokenSecret))"
    
    # Generate HMAC-SHA1 signature
    $hmacsha1 = New-Object System.Security.Cryptography.HMACSHA1
    $hmacsha1.Key = [Text.Encoding]::UTF8.GetBytes($signingKey)
    $signature = [Convert]::ToBase64String($hmacsha1.ComputeHash([Text.Encoding]::UTF8.GetBytes($signatureBase)))
    
    return $signature
}

try {
    # Twitter API v1.1 endpoint (Free tier)
    $apiUrl = "https://api.twitter.com/1.1/statuses/update.json"
    
    # Generate OAuth parameters
    $timestamp = [int][double]::Parse((Get-Date -UFormat %s))
    $nonce = [Guid]::NewGuid().ToString("N")
    
    # Combine OAuth params with request params for signature
    $allParams = @{
        oauth_consumer_key = $env:TWITTER_API_KEY
        oauth_nonce = $nonce
        oauth_signature_method = "HMAC-SHA1"
        oauth_timestamp = $timestamp
        oauth_token = $env:TWITTER_ACCESS_TOKEN
        oauth_version = "1.0"
        status = $Text  # Include tweet text in signature
    }
    
    # Generate signature
    $signature = New-OAuthSignature -HttpMethod "POST" -Url $apiUrl -Parameters $allParams `
        -ConsumerSecret $env:TWITTER_API_SECRET -TokenSecret $env:TWITTER_ACCESS_TOKEN_SECRET
    
    # Build OAuth header (only OAuth params, not status)
    $oauthParams = @{
        oauth_consumer_key = $env:TWITTER_API_KEY
        oauth_nonce = $nonce
        oauth_signature_method = "HMAC-SHA1"
        oauth_timestamp = $timestamp
        oauth_token = $env:TWITTER_ACCESS_TOKEN
        oauth_version = "1.0"
        oauth_signature = $signature
    }
    
    $oauthHeader = "OAuth " + (($oauthParams.GetEnumerator() | Sort-Object Name | ForEach-Object { 
        "$($_.Key)=`"$([Uri]::EscapeDataString($_.Value))`"" 
    }) -join ', ')
    
    # Prepare form data body
    $body = "status=$([Uri]::EscapeDataString($Text))"
    
    # Make the API request
    $response = Invoke-RestMethod -Uri $apiUrl -Method Post -Headers @{
        Authorization = $oauthHeader
        'Content-Type' = 'application/x-www-form-urlencoded'
    } -Body $body -ErrorAction Stop
    
    # Return success response
    @{
        success = $true
        tweet_id = $response.id_str
        text = $response.text
    } | ConvertTo-Json
    
} catch {
    # Handle errors
    $errorMessage = $_.Exception.Message
    
    if ($_.Exception.Response) {
        try {
            $reader = New-Object System.IO.StreamReader($_.Exception.Response.GetResponseStream())
            $errorBody = $reader.ReadToEnd()
            $errorMessage = "Twitter API Error: $errorBody"
        } catch {
            $errorMessage = "Twitter API Error: $($_.Exception.Response.StatusCode)"
        }
    }
    
    Write-Error $errorMessage
    
    @{
        success = $false
        error = $errorMessage
    } | ConvertTo-Json
    
    exit 1
}

# Main Agent - Twitter RSS Integration

This workspace contains the Twitter posting skill for sharing RSS feed content to X/Twitter.

## Quick Start

### 1. Configure Twitter API Credentials

Get your credentials from [X Developer Portal](https://developer.x.com/en/portal/dashboard):
1. Create a new project and app
2. Enable OAuth 1.0a with Read & Write permissions
3. Generate API Key, API Secret, Access Token, and Access Token Secret

Add them to `c:\Users\ANIL\.openclaw\.env`:
```
TWITTER_API_KEY=your_api_key_here
TWITTER_API_SECRET=your_api_secret_here
TWITTER_ACCESS_TOKEN=your_access_token_here
TWITTER_ACCESS_TOKEN_SECRET=your_access_token_secret_here
```

### 2. Configure Default RSS Feed (Optional)

Edit [twitter-config.json](twitter-config.json) to set a default RSS feed URL:
```json
{
  "defaultRssUrl": "https://your-blog.com/feed.xml"
}
```

### 3. Test the Skill

```powershell
# Test RSS fetching
powershell -ExecutionPolicy Bypass -File "c:\Users\ANIL\.openclaw\workspace\main\scripts\fetch_rss.ps1" -RssUrl "https://example.com/feed.xml" -Count 5

# Test tweet posting (make sure credentials are configured!)
powershell -ExecutionPolicy Bypass -File "c:\Users\ANIL\.openclaw\workspace\main\scripts\post_tweet.ps1" -Text "Test tweet from OpenClaw"

# Test full workflow
powershell -ExecutionPolicy Bypass -File "c:\Users\ANIL\.openclaw\workspace\main\scripts\rss_to_twitter.ps1" -RssUrl "https://example.com/feed.xml" -Count 3
```

### 4. Use via Agent

Talk to the main agent:
```
"Use the twitter skill to post the 5 latest items from https://techcrunch.com/feed/"
```

Or with default RSS URL configured:
```
"Post the latest blog posts to Twitter"
```

## Files

- **[TOOLS.md](TOOLS.md)** - Tool documentation for the agent
- **[skills/twitter/SKILL.md](skills/twitter/SKILL.md)** - Detailed skill documentation
- **[scripts/fetch_rss.ps1](scripts/fetch_rss.ps1)** - RSS feed parser
- **[scripts/post_tweet.ps1](scripts/post_tweet.ps1)** - Twitter API posting script
- **[scripts/rss_to_twitter.ps1](scripts/rss_to_twitter.ps1)** - Main orchestrator script
- **[twitter-config.json](twitter-config.json)** - Configuration file
- **[.env.example](.env.example)** - Example environment variables

## Features

- ✅ Fetches from RSS 2.0 and Atom feeds
- ✅ Automatic tweet text formatting (title + link)
- ✅ Respects 280 character limit
- ✅ Configurable delay between posts
- ✅ Error handling and retry logic
- ✅ JSON output for agent parsing
- ✅ Supports custom RSS feed URLs
- ✅ OAuth 1.0a authentication

## Limitations

- Twitter API v2 Free tier: 1,500 tweets/month
- 5-10 second delay recommended between posts
- Links are shortened by Twitter (count as ~23 characters)
- No image/media upload support yet

````skill
---
name: twitter-post
description: Posts content to X/Twitter. Can fetch latest items from an RSS feed and post them as tweets. Useful for automated sharing of blog posts, news, or updates.
---
# Twitter Post Skill

Description: Posts content to X/Twitter. Can fetch latest items from an RSS feed and post them as tweets. Useful for automated sharing of blog posts, news, or updates.

## Usage

### Post from RSS Feed

Use the `exec` tool to run the orchestrator script that fetches RSS feed items and posts them to Twitter:

```powershell
powershell -ExecutionPolicy Bypass -File "c:\Users\ANIL\.openclaw\workspace\main\scripts\rss_to_twitter.ps1" -RssUrl "FEED_URL" -Count 5
```

**Parameters:**
- `-RssUrl`: The RSS/Atom feed URL to fetch items from
- `-Count`: Number of latest items to post (default: 5, max: 10)

### Post Custom Tweet

Use the tweet posting script directly for custom content:

```powershell
powershell -ExecutionPolicy Bypass -File "c:\Users\ANIL\.openclaw\workspace\main\scripts\post_tweet.ps1" -Text "YOUR TWEET TEXT"
```

**Parameters:**
- `-Text`: The tweet text (max 280 characters)

## Response

The script returns JSON with results:
```json
{
  "success": true,
  "posted": 5,
  "failed": 0,
  "tweets": [
    {
      "title": "Article Title",
      "url": "https://...",
      "tweet_id": "123456789",
      "status": "posted"
    }
  ]
}
```

## Configuration

Required environment variables in `.env`:
- `TWITTER_API_KEY` - Your X/Twitter API key
- `TWITTER_API_SECRET` - Your X/Twitter API secret
- `TWITTER_ACCESS_TOKEN` - Your X/Twitter access token
- `TWITTER_ACCESS_TOKEN_SECRET` - Your X/Twitter access token secret

Optional configuration file at `workspace/main/twitter-config.json`:
```json
{
  "defaultRssUrl": "https://example.com/feed.xml",
  "maxTweetLength": 280,
  "includeHashtags": true,
  "defaultHashtags": ["#tech", "#news"]
}
```

## Requirements

- Twitter API v2 access (Free, Basic, or Pro tier)
- OAuth 1.0a credentials (API Key, Secret, Access Token, Access Token Secret)
- RSS feed must be publicly accessible

````

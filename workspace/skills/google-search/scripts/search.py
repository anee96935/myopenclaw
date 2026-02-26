import sys
import json
import requests
import os
from urllib.parse import quote_plus
import xml.etree.ElementTree as ET


def google_search(query, api_key, cse_id, num_results=5):
    url = "https://www.googleapis.com/customsearch/v1"
    params = {
        "q": query,
        "key": api_key,
        "cx": cse_id,
        "num": num_results,
    }
    response = requests.get(url, params=params, timeout=15)
    response.raise_for_status()
    return {
        "source": "google-customsearch",
        "items": response.json().get("items", []),
    }


def google_news_fallback(query, num_results=5, hl="en-IN", gl="IN", ceid="IN:en"):
    """Fetch results from Google News RSS when Custom Search creds are missing."""
    encoded_query = quote_plus(query)
    url = (
        f"https://news.google.com/rss/search?q={encoded_query}&hl={hl}&gl={gl}&ceid={ceid}"
    )
    response = requests.get(url, timeout=15)
    response.raise_for_status()

    root = ET.fromstring(response.text)
    channel = root.find("channel")
    items = []
    if channel is not None:
        for item in channel.findall("item")[:num_results]:
            title = item.findtext("title") or ""
            link = item.findtext("link") or ""
            pub_date = item.findtext("pubDate") or ""
            items.append({"title": title, "link": link, "pubDate": pub_date})

    return {"source": "google-news-rss", "items": items}


if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: python google_search.py <query> [num_results]")
        sys.exit(1)

    query = sys.argv[1]
    num_results = int(sys.argv[2]) if len(sys.argv) > 2 else 5

    api_key = os.getenv("GOOGLE_API_KEY")
    cse_id = os.getenv("GOOGLE_CSE_ID")

    try:
        if api_key and cse_id:
            results = google_search(query, api_key, cse_id, num_results)
        else:
            results = google_news_fallback(query, num_results)

        print(json.dumps(results, indent=2))
    except Exception as e:
        print(json.dumps({"error": str(e)}))
        sys.exit(1)

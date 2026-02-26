import requests, json
subs = ['LocalLLaMA','MachineLearning']
headers = {'User-Agent':'Mozilla/5.0 (compatible; openclaw-bot/0.1)'}
for sub in subs:
    url = f'https://www.reddit.com/r/{sub}/top/.json'
    params = dict(t='day', limit=10)
    r = requests.get(url, params=params, headers=headers, timeout=15)
    r.raise_for_status()
    data = r.json()
    print('SUB', sub)
    for child in data['data']['children']:
        d = child['data']
        item = {
            'title': d.get('title'),
            'score': d.get('score'),
            'comments': d.get('num_comments'),
            'url': 'https://www.reddit.com'+d.get('permalink',''),
            'flair': d.get('link_flair_text'),
            'created_utc': d.get('created_utc')
        }
        print(json.dumps(item, ensure_ascii=False))
    print('---')

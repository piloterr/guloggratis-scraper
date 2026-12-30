<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=guloggratis-scraper"><img src="images/banner.png" alt="Guloggratis Scraper API by Piloterr – scrape Guloggratis data as JSON" width="100%"></a>
</p>

# Guloggratis Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=guloggratis-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Guloggratis Scraper API** lets you extract public data from Guloggratis as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Guloggratis Ad API** — Get the title, price in DKK, location, description, image and date of a Guloggratis classified ad from its URL, for price tracking or research.
- **Guloggratis Search API** — Search Guloggratis classified ads by keyword or results URL and get titles, prices in DKK, locations, images and paging, for market monitoring.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Guloggratis Ad API](#guloggratis-ad-api) | `/v2/guloggratis/ad` | 100 | Get the title, price in DKK, location, description, image and date of a Guloggratis classified ad from its URL, for price tracking or research. |
| [Guloggratis Search API](#guloggratis-search-api) | `/v2/guloggratis/search` | 100 | Search Guloggratis classified ads by keyword or results URL and get titles, prices in DKK, locations, images and paging, for market monitoring. |

## Table of contents

- [How it works](#how-it-works)
- [Guloggratis Ad API](#guloggratis-ad-api)
- [Guloggratis Search API](#guloggratis-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=guloggratis-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Guloggratis Ad API

Get the title, price in DKK, location, description, image and date of a Guloggratis classified ad from its URL, for price tracking or research.

`GET | POST https://api.piloterr.com/v2/guloggratis/ad` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Full URL of an ad on guloggratis.dk, such as a url value returned by Guloggratis Search. |
| `return_page_source` | boolean | — | When true, returns the page HTML in result instead of the parsed ad. Default false. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/guloggratis/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.guloggratis.dk/annonce/135c9ca3-cdee-4d2c-a735-dfe16ed02ba4/engwe-n1-pro-carbonstel-centermotor-kun-lidt-brugt",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type GuloggratisAd = {
  url?: string;
  date?: string;
  image?: string;
  price?: number;
  title?: string;
  currency?: string;
  location?: string;
  description?: string;
  price_display?: string;
};

const params = new URLSearchParams({
  "query": "https://www.guloggratis.dk/annonce/135c9ca3-cdee-4d2c-a735-dfe16ed02ba4/engwe-n1-pro-carbonstel-centermotor-kun-lidt-brugt",
});

const response = await fetch(`https://api.piloterr.com/v2/guloggratis/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as GuloggratisAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/guloggratis/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.guloggratis.dk/annonce/135c9ca3-cdee-4d2c-a735-dfe16ed02ba4/engwe-n1-pro-carbonstel-centermotor-kun-lidt-brugt"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "url": "https://www.guloggratis.dk/annonce/135c9ca3-cdee-4d2c-a735-dfe16ed02ba4/engwe-n1-pro-carbonstel-centermotor-kun-lidt-brugt",
  "date": "2026-12-22",
  "image": "https://assets.guloggratis.dk/images/17358038-bee6-4cb5-b7dc-07d9349bb68a/17358038-bee6-4cb5-b7dc-07d9349bb68a-1280x960.webp",
  "price": 9500,
  "title": "ENGWE N1 Pro carbonstel,centermotor kun lidt brugt",
  "currency": "DKK",
  "location": "8700 Horsens",
  "description": "Sælger min ENGWE N1 Pro i blækgrøn. Købt den 25. august 2026 for 12.689,00 kr. og kun brugt sammenlagt maks. én måned. Faktura haves.\n\nLe…",
  "price_display": "9.500 kr."
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `url` | string | URL of the ad on guloggratis.dk. |
| `date` | string | Date the ad was published, YYYY-MM-DD. |
| `image` | string | URL of the first image of the ad. |
| `price` | integer | Asking price in Danish kroner. |
| `title` | string | Title of the ad. |
| `currency` | string | Currency of the price, DKK. |
| `location` | string | Postal code and town shown on the ad. |
| `description` | string | Text written by the seller, with its line breaks. |
| `price_display` | string | Price as written on the site, such as 9.500 kr. |

## Guloggratis Search API

Search Guloggratis classified ads by keyword or results URL and get titles, prices in DKK, locations, images and paging, for market monitoring.

`GET | POST https://api.piloterr.com/v2/guloggratis/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A search keyword, or the full URL of a results page on guloggratis.dk. |
| `page` | number | — | Page number, a whole number starting at 1. |
| `return_page_source` | boolean | — | When true, returns the page HTML in result instead of the parsed list. Default false. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/guloggratis/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "cykel",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type GuloggratisSearch = {
  results?: {
    url?: string;
    image?: string;
    price?: number;
    title?: string;
    currency?: string;
    location?: string;
    price_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "cykel",
});

const response = await fetch(`https://api.piloterr.com/v2/guloggratis/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as GuloggratisSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/guloggratis/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "cykel"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "url": "https://www.guloggratis.dk/annonce/135c9ca3-cdee-4d2c-a735-dfe16ed02ba4/engwe-n1-pro-carbonstel-centermotor-kun-lidt-brugt",
      "image": "https://assets.guloggratis.dk/images/17358038-bee6-4cb5-b7dc-07d9349bb68a/17358038-bee6-4cb5-b7dc-07d9349bb68a-640x480.webp",
      "price": 9500,
      "title": "ENGWE N1 Pro carbonstel,centermotor kun lidt brugt",
      "currency": "DKK",
      "location": "8700 Horsens",
      "price_display": "9.500 kr."
    },
    {
      "url": "https://www.guloggratis.dk/annonce/a4388e6d-911f-4cbd-a885-df56d21e97c3/velholdt-cykel-til-pige-dame-fra-kildemoes",
      "image": "https://assets.guloggratis.dk/images/880631c8-3138-4f1e-845d-315d8e85b3c2/880631c8-3138-4f1e-845d-315d8e85b3c2-640x480.webp",
      "price": 1750,
      "title": "Velholdt cykel til pige/dame fra Kildemoes",
      "currency": "DKK",
      "location": "5492 Vissenbjerg",
      "price_display": "1.750 kr."
    }
  ],
  "pagination": {
    "next": "https://www.guloggratis.dk/s/q-cykel/?page=2",
    "page": 1,
    "per_page": 60,
    "total_pages": 69,
    "total_results": 4117
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Ads of the page, promoted first: title, url, price, price_display, currency, location and image. |
| `results[].url` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].title` | string |  |
| `results[].currency` | string |  |
| `results[].location` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object | page, per_page, total_results, total_pages and next, the URL of the following results page. |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Ad | Search |
|---|---|---|
| cURL (Bash) | [`ad`](examples/curl/ad.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`ad`](examples/php/ad.php) | [`search`](examples/php/search.php) |
| C# | [`ad`](examples/csharp/Ad.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`ad`](examples/go/ad.go) | [`search`](examples/go/search.go) |
| Java | [`ad`](examples/java/AdExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`ad`](examples/ruby/ad.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`ad`](examples/nodejs/ad.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Guloggratis plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=guloggratis-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Guloggratis?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/guloggratis/ad` **100**, `/v2/guloggratis/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=guloggratis-scraper) for plans.

### What data does the Guloggratis API return?

Each endpoint returns structured JSON: **Guloggratis Ad** — `url`, `date`, `image`, `price`, `title`, `currency`; **Guloggratis Search** — `results[]`, `results[].url`, `results[].image`, `results[].price`, `results[].title`, `results[].currency`.

### How do I paginate Guloggratis results?

Use the `page` parameter and keep requesting while the response indicates more results.

### Can I get the raw HTML instead of JSON?

Yes. Set `return_page_source=true` and the response becomes `{"result": "..."}` with the page source.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=guloggratis-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=guloggratis-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=guloggratis-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=guloggratis-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Guloggratis is a trademark of its respective owner. This repository is not affiliated with or endorsed by Guloggratis. Examples are released under the MIT license.</sub>

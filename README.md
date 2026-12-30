<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=gocar-scraper"><img src="images/banner.png" alt="GoCar Scraper API by Piloterr – scrape GoCar data as JSON" width="100%"></a>
</p>

# GoCar Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=gocar-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr GoCar Scraper API** lets you extract public data from GoCar as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **GoCar Ad API** — Get one car listing from GoCar, a Belgian car marketplace, by its URL: price, mileage, engine, emissions, colours, location and seller.
- **GoCar Search API** — Search used cars on GoCar, a Belgian car marketplace, by keyword or search URL and get price, year, mileage, fuel and seller for each listing.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [GoCar Ad API](#gocar-ad-api) | `/v2/gocar/ad` | 200 | Get one car listing from GoCar, a Belgian car marketplace, by its URL |
| [GoCar Search API](#gocar-search-api) | `/v2/gocar/search` | 200 | Search used cars on GoCar, a Belgian car marketplace, by keyword or search URL and get price, year, mileage, fuel and seller for each listing. |

## Table of contents

- [How it works](#how-it-works)
- [GoCar Ad API](#gocar-ad-api)
- [GoCar Search API](#gocar-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=gocar-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## GoCar Ad API

Get one car listing from GoCar, a Belgian car marketplace, by its URL: price, mileage, engine, emissions, colours, location and seller.

`GET | POST https://api.piloterr.com/v2/gocar/ad` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of a car listing on gocar.be. It contains /id/ followed by the listing number. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/gocar/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://gocar.be/fr/voitures/seat/leon/st-20-tdi-121000km-2023-garantie/id/5411927",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type GocarAd = {
  id?: string;
  url?: string;
  body?: string;
  fuel?: string;
  make?: string;
  name?: string;
  year?: number;
  color?: string;
  doors?: number;
  image?: string;
  model?: string;
  price?: number;
  seats?: number;
  mileage?: number;
  version?: string;
  co2_g_km?: number;
  interior?: string;
  location?: string;
  power_hp?: number;
  power_kw?: number;
  condition?: string;
  cylinders?: number;
  engine_cc?: number;
  registered?: string;
  seller_name?: string;
  [key: string]: unknown;
};

const params = new URLSearchParams({
  "query": "https://gocar.be/fr/voitures/seat/leon/st-20-tdi-121000km-2023-garantie/id/5411927",
});

const response = await fetch(`https://api.piloterr.com/v2/gocar/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as GocarAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/gocar/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://gocar.be/fr/voitures/seat/leon/st-20-tdi-121000km-2023-garantie/id/5411927"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "5411927",
  "url": "https://gocar.be/fr/voitures/seat/leon/st-20-tdi-121000km-2023-garantie/id/5411927",
  "body": "Break",
  "fuel": "Diesel",
  "make": "SEAT",
  "name": "SEAT Leon",
  "year": 2023,
  "color": "Gris",
  "doors": 5,
  "image": "https://storage-04.gocarcdn.com/vehicles/26/12/30931633/5411927-h7d.jpg",
  "model": "Leon",
  "price": 14399,
  "seats": 5,
  "mileage": 121057,
  "version": "ST 2.0 TDI | 121.000km | 2023 | Garantie",
  "co2_g_km": 115,
  "interior": "Tissu",
  "location": "3550 Zolder",
  "power_hp": 116,
  "power_kw": 85,
  "condition": "Occasion",
  "cylinders": 4,
  "engine_cc": 1968,
  "registered": "07/2023",
  "seller_name": "example"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Listing number. |
| `url` | string | Address of the listing. |
| `body` | string | Body type, in French. |
| `fuel` | string | Fuel type. |
| `make` | string | Car make. |
| `name` | string | Make and model. |
| `year` | integer | Year of registration. |
| `color` | string | Exterior colour, in French. |
| `doors` | integer | Number of doors. |
| `image` | string | Main photo. |
| `model` | string | Car model. |
| `price` | integer | Asking price in euros. |
| `seats` | integer | Number of seats. |
| `mileage` | integer | Distance driven, in kilometres. |
| `version` | string | Version line written by the seller. |
| `co2_g_km` | integer | CO2 emissions in grams per kilometre. |
| `interior` | string | Upholstery, in French. |
| `location` | string | Postcode and town of the seller. |
| `power_hp` | integer | Power in horsepower. |
| `power_kw` | integer | Power in kilowatts. |
| `condition` | string | Condition, such as used. |
| `cylinders` | integer | Number of cylinders. |
| `engine_cc` | integer | Engine size in cubic centimetres. |
| `registered` | string | Month and year of first registration. |
| `seller_name` | string | Seller or dealer name. |

## GoCar Search API

Search used cars on GoCar, a Belgian car marketplace, by keyword or search URL and get price, year, mileage, fuel and seller for each listing.

`GET | POST https://api.piloterr.com/v2/gocar/search` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword such as a car make, or a search URL from gocar.be. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/gocar/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://gocar.be/fr/search/u_voiture-occasion",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type GocarSearch = {
  results?: {
    id?: string;
    url?: string;
    fuel?: string;
    name?: string;
    year?: number;
    image?: string;
    price?: number;
    mileage?: number;
    version?: string;
    location?: string;
    condition?: string;
    registered?: string;
    image_count?: number;
    seller_name?: string;
    transmission?: string;
    price_display?: string;
    mileage_display?: string;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: unknown;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "https://gocar.be/fr/search/u_voiture-occasion",
});

const response = await fetch(`https://api.piloterr.com/v2/gocar/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as GocarSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/gocar/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://gocar.be/fr/search/u_voiture-occasion"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "5411927",
      "url": "https://gocar.be/fr/voitures/seat/leon/st-20-tdi-121000km-2023-garantie/id/5411927",
      "fuel": "Diesel",
      "name": "SEAT Leon",
      "year": 2023,
      "image": "https://storage-04.gocarcdn.com/vehicles/26/12/30931633/5411927-h7d.jpg",
      "price": 14399,
      "mileage": 121057,
      "version": "ST 2.0 TDI | 121.000km | 2023 | Garantie",
      "location": "3550 Zolder",
      "condition": "occasion",
      "registered": "07/2023",
      "image_count": 18,
      "seller_name": "example",
      "transmission": "Manuelle",
      "price_display": "14.399 €",
      "mileage_display": "121.057 km"
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 50,
    "total_pages": null,
    "total_results": 47999
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Listings on the page: id, name, version, url, price, price_display, year, registered, mileage, mileage_display, fuel, transmission, condition, location, seller_ |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].fuel` | string |  |
| `results[].name` | string |  |
| `results[].year` | integer |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].mileage` | integer |  |
| `results[].version` | string |  |
| `results[].location` | string |  |
| `results[].condition` | string |  |
| `results[].registered` | string |  |
| `results[].image_count` | integer |  |
| `results[].seller_name` | string |  |
| `results[].transmission` | string |  |
| `results[].price_display` | string |  |
| `results[].mileage_display` | string |  |
| `pagination` | object | page, per_page (listings on this page), total_results, total_pages (null) and next (null). |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | null |  |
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
- **One API key, hundreds of sources** — GoCar plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=gocar-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape GoCar?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/gocar/ad` **200**, `/v2/gocar/search` **200**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=gocar-scraper) for plans.

### What data does the GoCar API return?

Each endpoint returns structured JSON: **GoCar Ad** — `id`, `url`, `body`, `fuel`, `make`, `name`; **GoCar Search** — `results[]`, `results[].id`, `results[].url`, `results[].fuel`, `results[].name`, `results[].year`.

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
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=gocar-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=gocar-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=gocar-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=gocar-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>GoCar is a trademark of its respective owner. This repository is not affiliated with or endorsed by GoCar. Examples are released under the MIT license.</sub>

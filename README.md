# Amazon API

Amazon API for product search, product details, offers, reviews, best sellers, deals, sellers and categories as JSON. 1 credit per successful call.

This repo has runnable Python, JavaScript and cURL examples for every Amazon endpoint, MCP setup for AI agents, and real responses recorded from the API in [`samples/`](samples). The API is [Perceptlayer](https://perceptlayer.com/apis/amazon?utm_source=github&utm_medium=referral&utm_campaign=amazon-api): one key for 650+ websites and 3,500+ endpoints, structured JSON, and you pay only for calls that return data.

## Quick start

1. [Sign up](https://perceptlayer.com/signup?utm_source=github&utm_medium=referral&utm_campaign=amazon-api) with your email. New accounts get 100 free credits, no card.
2. Create a key in the [dashboard](https://perceptlayer.com/dashboard/keys?utm_source=github&utm_medium=referral&utm_campaign=amazon-api) and export it: `export API_KEY=sk_live_...`
3. Run an example:

```bash
curl -s "https://api.perceptlayer.com/v1/amazon/search?query=laptop+stand" -H "X-API-Key: $API_KEY"
```

Response, shortened from [`samples/search.json`](samples/search.json):

```json
{
  "success": true,
  "data": {
    "query": "laptop stand",
    "domain": "US",
    "page": 1,
    "results": [
      {
        "asin": "B08BRCT4JH",
        "title": "BESIGN LS03 Aluminum Laptop Stand, Ergonomic Detachable Computer Stand, Notebook Riser, Laptop Mount Compatible with Air, Pro, Dell, HP, Lenovo More 10-15.6\" Laptops, Silver",
        "url": "/dp/B08BRCT4JH",
        "price": {
          "amount": 15.29,
          "currency": "USD",
          "formatted": "$15.29"
        },
        "rating": 4.8,
        "reviews_count": 24525,
        "image": "https://m.media-amazon.com/images/I/71G8rdQin3L._AC_UY218_.jpg",
        "is_prime": false,
        "is_sponsored": false,
        "badges": [
          "Overall Pick"
        ]
      },
      {
        "asin": "B0C7BKZ883",
        "title": "Adjustable Laptop Stand for Desk, Metal Laptop Riser Holder",
        "url": "/dp/B0C7BKZ883",
        "price": {
          "amount": 15.29,
          "currency": "USD",
          "formatted": "$15.29"
        },
        "rating": 4.5,
        "reviews_count": 4568,
        "image": "https://m.media-amazon.com/images/I/71Api8I7QML._AC_UY218_.jpg",
        "is_prime": false,
        "is_sponsored": false,
        "badges": [
  ...
```

## Endpoints

18 endpoints. Every successful call costs 1 credit.

| Endpoint | Request | Required parameters | Recorded response |
| --- | --- | --- | --- |
| [Autocomplete](https://docs.perceptlayer.com/api-reference/amazon/autocomplete?utm_source=github&utm_medium=referral&utm_campaign=amazon-api) | `GET /v1/amazon/autocomplete` | `domain`, `prefix` | [sample](samples/autocomplete.json) |
| [Best Sellers](https://docs.perceptlayer.com/api-reference/amazon/best-sellers?utm_source=github&utm_medium=referral&utm_campaign=amazon-api) | `GET /v1/amazon/best-sellers` | `category`, `domain` | [sample](samples/best-sellers.json) |
| [Categories](https://docs.perceptlayer.com/api-reference/amazon/categories?utm_source=github&utm_medium=referral&utm_campaign=amazon-api) | `GET /v1/amazon/categories` | `domain`, `category` | [sample](samples/categories.json) |
| [Category Products](https://docs.perceptlayer.com/api-reference/amazon/category-products?utm_source=github&utm_medium=referral&utm_campaign=amazon-api) | `GET /v1/amazon/category-products` | `domain`, `node` | [sample](samples/category-products.json) |
| [Customers Say](https://docs.perceptlayer.com/api-reference/amazon/customers-say?utm_source=github&utm_medium=referral&utm_campaign=amazon-api) | `GET /v1/amazon/customers-say` | `asin`, `domain` | [sample](samples/customers-say.json) |
| [Deals](https://docs.perceptlayer.com/api-reference/amazon/deals?utm_source=github&utm_medium=referral&utm_campaign=amazon-api) | `GET /v1/amazon/deals` | `domain`, `start_index` | [sample](samples/deals.json) |
| [Featured Reviews](https://docs.perceptlayer.com/api-reference/amazon/featured-reviews?utm_source=github&utm_medium=referral&utm_campaign=amazon-api) | `GET /v1/amazon/featured-reviews` | `asin`, `domain` | [sample](samples/featured-reviews.json) |
| [Influencer](https://docs.perceptlayer.com/api-reference/amazon/influencer?utm_source=github&utm_medium=referral&utm_campaign=amazon-api) | `GET /v1/amazon/influencer` | `handle`, `domain` | [sample](samples/influencer.json) |
| [Media Reviews](https://docs.perceptlayer.com/api-reference/amazon/media-reviews?utm_source=github&utm_medium=referral&utm_campaign=amazon-api) | `GET /v1/amazon/media-reviews` | `asin`, `domain` | [sample](samples/media-reviews.json) |
| [New Releases](https://docs.perceptlayer.com/api-reference/amazon/new-releases?utm_source=github&utm_medium=referral&utm_campaign=amazon-api) | `GET /v1/amazon/new-releases` | `category`, `domain` | [sample](samples/new-releases.json) |
| [Offers](https://docs.perceptlayer.com/api-reference/amazon/offers?utm_source=github&utm_medium=referral&utm_campaign=amazon-api) | `GET /v1/amazon/offers` | `asin`, `domain` | [sample](samples/offers.json) |
| [Product](https://docs.perceptlayer.com/api-reference/amazon/product?utm_source=github&utm_medium=referral&utm_campaign=amazon-api) | `GET /v1/amazon/product` | `asin` | [sample](samples/product.json) |
| [Promotion](https://docs.perceptlayer.com/api-reference/amazon/promotion?utm_source=github&utm_medium=referral&utm_campaign=amazon-api) | `GET /v1/amazon/promotion` | `promotionId`, `domain`, `promotion_id` |  |
| [Rating Summary](https://docs.perceptlayer.com/api-reference/amazon/rating-summary?utm_source=github&utm_medium=referral&utm_campaign=amazon-api) | `GET /v1/amazon/rating-summary` | `asin`, `domain` | [sample](samples/rating-summary.json) |
| [Search](https://docs.perceptlayer.com/api-reference/amazon/search?utm_source=github&utm_medium=referral&utm_campaign=amazon-api) | `GET /v1/amazon/search` | `query` | [sample](samples/search.json) |
| [Seller](https://docs.perceptlayer.com/api-reference/amazon/seller?utm_source=github&utm_medium=referral&utm_campaign=amazon-api) | `GET /v1/amazon/seller` | `sellerId`, `domain`, `seller_id` | [sample](samples/seller.json) |
| [Seller Products](https://docs.perceptlayer.com/api-reference/amazon/seller-products?utm_source=github&utm_medium=referral&utm_campaign=amazon-api) | `GET /v1/amazon/seller-products` | `sellerId`, `domain`, `seller_id` | [sample](samples/seller-products.json) |
| [Seller Reviews](https://docs.perceptlayer.com/api-reference/amazon/seller-reviews?utm_source=github&utm_medium=referral&utm_campaign=amazon-api) | `GET /v1/amazon/seller-reviews` | `sellerId`, `domain`, `seller_id` | [sample](samples/seller-reviews.json) |

Full parameter reference: [docs.perceptlayer.com](https://docs.perceptlayer.com/api-reference/amazon/search?utm_source=github&utm_medium=referral&utm_campaign=amazon-api). OpenAPI: [`https://perceptlayer.com/openapi.json`](https://perceptlayer.com/openapi.json).

## What you can get

The Amazon API returns Amazon product, review and seller data as JSON through 18 endpoints. Each takes a `domain`: US or DE for most, with UK added for `best-sellers`, `new-releases` and `categories`.

- **Search:** `search` takes a `query`, with `domain`, `page`, `category`, `node`, `min_price`, `max_price`, `language`, `rh`, `dc` and `sort` (relevance, price-asc, price-desc, rating, newest, bestseller, relevanceblender, price-asc-rank, price-desc-rank, review-rank, date-desc-rank or exact-aware-popularity-rank). `autocomplete` takes a `prefix`, with `limit`.
- **Categories and rankings:** `categories` takes a `category`, with `page`; `category-products` takes a `node`, with `page` and `sort` (relevanceblender, price-asc-rank, price-desc-rank, review-rank or date-desc-rank). `best-sellers` and `new-releases` take a `category`, with `page`.
- **Products:** `product`, `offers`, `customers-say` and `rating-summary` take an `asin`. `offers` also takes `page` and `condition` (new or usedGood).
- **Reviews:** `featured-reviews` and `media-reviews` take an `asin`, for a `domain` of DE, UK, CA, FR, IT, ES, JP, AU or IN.
- **Deals and promotions:** `deals` takes a `start_index`, with `department` and `lightning`. `promotion` takes a `promotion_id`, with `page_token`, for a `domain` of US, CA, IN, DE, IT, JP or AU.
- **Sellers and influencers:** `seller` and `seller-products` take a `seller_id`, with `page`; `seller-reviews` takes the same, with `rating` and `period` (30d, 90d, 365d or lifetime). `influencer` takes a `handle`, for the US `domain`.

The recorded search for "laptop stand" on the US domain returns `results`, each with `asin`, `title`, `url`, `price` (`amount`, `currency` and `formatted`), `rating`, `reviews_count`, `image`, `is_prime`, `is_sponsored` and `badges`. It also returns `results_count`, and `pagination` with `current_page`, `total_pages`, `has_next` and `has_previous`.

## Examples

### Python

[`examples/python/search.py`](examples/python/search.py)

```python
import json
import os

import requests

params = {
    "query": "laptop stand",
}

response = requests.get(
    "https://api.perceptlayer.com/v1/amazon/search",
    params=params,
    headers={"X-API-Key": os.environ["API_KEY"]},
    timeout=60,
)
if not response.ok:
    raise SystemExit(response.json()["error"]["message"])

print("credits used:", response.headers["X-Credits-Used"])
print(json.dumps(response.json(), indent=2)[:4000])
```

### JavaScript (Node.js 18+)

[`examples/javascript/search.mjs`](examples/javascript/search.mjs)

```js
const url = new URL("https://api.perceptlayer.com/v1/amazon/search");
url.searchParams.set("query", "laptop stand");

const response = await fetch(url, {
  headers: { "X-API-Key": process.env.API_KEY },
  signal: AbortSignal.timeout(60_000),
});
const body = await response.json();
if (!response.ok) throw new Error(body.error.message);

console.log("credits used:", response.headers.get("X-Credits-Used"));
console.log(JSON.stringify(body, null, 2).slice(0, 4000));
```

### cURL

[`examples/curl.sh`](examples/curl.sh) calls every endpoint with example parameters.

## Use from AI agents (MCP)

Perceptlayer runs a remote MCP server at `https://api.perceptlayer.com/mcp`. An agent finds the Amazon endpoints with `search_endpoints`, reads their parameters with `get_endpoint` and calls them with `call_endpoint`.

Claude Code:

```bash
claude mcp add --transport http perceptlayer https://api.perceptlayer.com/mcp --header "X-API-Key: $API_KEY"
```

Cursor: [`examples/mcp/cursor.json`](examples/mcp/cursor.json). VS Code: [`examples/mcp/vscode.json`](examples/mcp/vscode.json). Claude and ChatGPT connectors can sign in with OAuth instead of a key. Setup for other clients: [docs.perceptlayer.com/ai-agents](https://docs.perceptlayer.com/ai-agents?utm_source=github&utm_medium=referral&utm_campaign=amazon-api).

## Use cases

- Track prices and Prime eligibility for a list of ASINs
- Watch best sellers and new releases in a category
- Compare offers for a product, new or used
- Summarise what customers say about a product, with its rating summary
- Monitor deals and lightning deals by department
- Compare a seller's products and reviews over 30, 90 or 365 days

## Pricing

- 1 credit per successful call. Invalid parameters, empty results, rate limits and source outages cost nothing; the `X-Credits-Used` header reports each call's cost.
- 100 free credits on signup, no card.
- Prepaid packs, no subscription: from $15 for 10,000 credits ($1.50 per 1,000 calls) down to $0.60 per 1,000. Credits last 12 months. [Pricing](https://perceptlayer.com/pricing?utm_source=github&utm_medium=referral&utm_campaign=amazon-api).

## FAQ

#### How much does the Amazon API cost?

Each successful call costs one credit, and each search page is one call. New accounts get free credits to start, and credit packs bring the price down as you scale.

#### Which Amazon marketplaces can I query?

Most endpoints take a `domain` of US or DE. `best-sellers`, `new-releases` and `categories` add UK, and `featured-reviews` and `media-reviews` cover DE, UK, CA, FR, IT, ES, JP, AU and IN.

#### Do I need an Amazon account?

No. You call this Amazon API with your Perceptlayer key in the `X-API-Key` header, with no Amazon login.

#### What format are responses in?

Every endpoint returns JSON, with no HTML parsing on your side.

## More website APIs

Same key, same JSON conventions: [AliExpress](https://github.com/pratik-dani/aliexpress-api) · [Zillow](https://github.com/pratik-dani/zillow-api) · [Google Maps](https://github.com/pratik-dani/google-maps-api) · [Google Flights](https://github.com/pratik-dani/google-flights-api) · [Booking.com](https://github.com/pratik-dani/booking-api) · [Airbnb](https://github.com/pratik-dani/airbnb-api) · [Indeed](https://github.com/pratik-dani/indeed-api) · [Walmart](https://github.com/pratik-dani/walmart-api) · [Trustpilot](https://github.com/pratik-dani/trustpilot-api) · [Google Trends](https://github.com/pratik-dani/google-trends-api) · [Google Finance](https://github.com/pratik-dani/google-finance-api) · [Trainline](https://github.com/pratik-dani/trainline-api). All 650+ websites and 3,500+ endpoints: [perceptlayer.com/apis](https://perceptlayer.com/apis?utm_source=github&utm_medium=referral&utm_campaign=amazon-api).

## License

The examples in this repo are MIT licensed. Calls go to the Perceptlayer API under its [terms](https://perceptlayer.com/legal/terms?utm_source=github&utm_medium=referral&utm_campaign=amazon-api).

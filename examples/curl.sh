#!/usr/bin/env bash
# Every Amazon endpoint with example parameters. Each successful call costs 1 credit.
# Travel dates were set when this file was generated: move them forward if they have passed.
#
#   export API_KEY=sk_live_...
#   bash examples/curl.sh

set -euo pipefail

# Autocomplete
curl -s "https://api.perceptlayer.com/v1/amazon/autocomplete?domain=US&prefix=echo+d" -H "X-API-Key: $API_KEY"

# Best Sellers
curl -s "https://api.perceptlayer.com/v1/amazon/best-sellers?category=electronics&domain=US" -H "X-API-Key: $API_KEY"

# Categories
curl -s "https://api.perceptlayer.com/v1/amazon/categories?domain=US&category=electronics" -H "X-API-Key: $API_KEY"

# Category Products
curl -s "https://api.perceptlayer.com/v1/amazon/category-products?domain=US&node=281407" -H "X-API-Key: $API_KEY"

# Customers Say
curl -s "https://api.perceptlayer.com/v1/amazon/customers-say?asin=B08BRCT4JH&domain=US" -H "X-API-Key: $API_KEY"

# Deals
curl -s "https://api.perceptlayer.com/v1/amazon/deals?domain=US&start_index=0" -H "X-API-Key: $API_KEY"

# Featured Reviews
curl -s "https://api.perceptlayer.com/v1/amazon/featured-reviews?asin=B08BRCT4JH&domain=DE" -H "X-API-Key: $API_KEY"

# Influencer
curl -s "https://api.perceptlayer.com/v1/amazon/influencer?handle=alix_earle&domain=US" -H "X-API-Key: $API_KEY"

# Media Reviews
curl -s "https://api.perceptlayer.com/v1/amazon/media-reviews?asin=B0BTYCRJSS&domain=DE" -H "X-API-Key: $API_KEY"

# New Releases
curl -s "https://api.perceptlayer.com/v1/amazon/new-releases?category=electronics&domain=US" -H "X-API-Key: $API_KEY"

# Offers
curl -s "https://api.perceptlayer.com/v1/amazon/offers?asin=B08BRCT4JH&domain=US" -H "X-API-Key: $API_KEY"

# Product
curl -s "https://api.perceptlayer.com/v1/amazon/product?asin=B08BRCT4JH&domain=US" -H "X-API-Key: $API_KEY"

# Promotion
curl -s "https://api.perceptlayer.com/v1/amazon/promotion?promotionId=A2CTGHII8OL4I5&promotion_id=A2CTGHII8OL4I5&domain=US" -H "X-API-Key: $API_KEY"

# Rating Summary
curl -s "https://api.perceptlayer.com/v1/amazon/rating-summary?asin=B08BRCT4JH&domain=US" -H "X-API-Key: $API_KEY"

# Search
curl -s "https://api.perceptlayer.com/v1/amazon/search?query=laptop+stand" -H "X-API-Key: $API_KEY"

# Seller
curl -s "https://api.perceptlayer.com/v1/amazon/seller?sellerId=A2UM0X40UXSI2V&seller_id=A2UM0X40UXSI2V&domain=US" -H "X-API-Key: $API_KEY"

# Seller Products
curl -s "https://api.perceptlayer.com/v1/amazon/seller-products?sellerId=A2UM0X40UXSI2V&seller_id=A2UM0X40UXSI2V&domain=US" -H "X-API-Key: $API_KEY"

# Seller Reviews
curl -s "https://api.perceptlayer.com/v1/amazon/seller-reviews?sellerId=A2UM0X40UXSI2V&seller_id=A2UM0X40UXSI2V&domain=US" -H "X-API-Key: $API_KEY"

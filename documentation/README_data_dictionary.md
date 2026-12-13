# ElectroMart Case Study — Data Dictionary

## Scenario and coverage
Synthetic UK online electronics retailer. Data covers 1 January 2024 to 31 December 2025.
All amounts are GBP. Dates/timestamps are local business timestamps. This is fictional training data, not real company data.

## Files and grain
- customers.csv — one row per customer. Primary key: customer_id.
- products.csv — one row per product. Primary key: product_id.
- orders.csv — one row per order. Primary key: order_id. customer_id references customers; campaign_id may be blank.
- order_items.csv — one row per product line within an order. Primary key: order_item_id. order_id references orders; product_id references products.
- supplier_cost_history.csv — one row per product per month. Composite key: product_id + cost_month.
- marketing_campaigns.csv — one row per channel campaign per month. Primary key: campaign_id.
- inventory_snapshots.csv — one row per product per day. Composite key: product_id + snapshot_date.
- customer_support.csv — one row per enquiry. Primary key: enquiry_id. customer_id and order_id reference customers and orders.

## Key calculations
- Line revenue = quantity * unit_selling_price_gbp.
- Order revenue = sum of line revenue for an order.
- Gross profit (simplified training calculation) = line revenue - (quantity * monthly unit purchase cost). This assumes monthly supplier purchase cost is an acceptable proxy for unit cost; it is not a full inventory-accounting COGS calculation.
- AOV for a period = revenue in period / distinct orders in period.
- On-time delivery = actual_delivery_date <= promised_delivery_date. Missing actual dates must be investigated/excluded or reported transparently.
- Fulfilment time = dispatch_date - order_date.
- First-response time = first_response_at - enquiry_created_at. Decide whether to use calendar hours or business hours.
- Daily stockout rate = product-day rows with available_stock_units = 0 / all product-day rows.
- Marketing metrics are aggregated by campaign-month. Attributed revenue is based on orders assigned a campaign_id in this synthetic dataset. Attribution does not prove causation.

## Relationship map
customers 1—many orders
orders 1—many order_items
products 1—many order_items
products 1—many supplier_cost_history
products 1—many inventory_snapshots
customers 1—many customer_support
orders 1—many customer_support
marketing_campaigns 1—many orders (via campaign_id; an order can have no campaign attribution)

## Training notes

The dataset contains some observed data-quality issues, such as inconsistent region labels and missing operational timestamps or fields. Investigate these issues rather than automatically correcting them; their origin should not be assumed without evidence.

Some unusual values may be legitimate business observations. Always inspect the context before treating a value as an error.

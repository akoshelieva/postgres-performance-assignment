CREATE EXTENSION IF NOT EXISTS pg_trgm;

CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_customers_email_trgm
    ON customers USING gin (email gin_trgm_ops);

CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_customers_status_customer
    ON customers (status, customer_id)
    INCLUDE (full_name);

CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_orders_status_city
    ON orders (status, delivery_city);

CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_orders_customer_amount
    ON orders (customer_id)
    INCLUDE (total_amount);

CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_events_time_customer_type
    ON customer_events_wide (event_time, customer_id, event_type);

CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_order_items_product_revenue
    ON order_items (product_id)
    INCLUDE (quantity, unit_price);

VACUUM (ANALYZE) customers;
VACUUM (ANALYZE) orders;
VACUUM (ANALYZE) order_items;
VACUUM (ANALYZE) products;
VACUUM (ANALYZE) customer_events_wide;
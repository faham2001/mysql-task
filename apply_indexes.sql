-- Apply appropriate indexes (Composite & Covering) to optimize the query

-- Index for `users` to handle filtering by `created_at` and retrieve `id` and `name`
CREATE INDEX idx_users_created_at_id_name ON users (created_at, id, name);

-- Index for `orders` to handle join by `user_id` and filters for `status` and `created_at`
-- Composite index (user_id, status, created_at, id) for a covering index skip scan
CREATE INDEX idx_orders_user_status_date_id ON orders (user_id, status, created_at, id);

-- Index for `order_items` to handle join by `order_id` and calculation for `revenue`
-- Composite index (order_id, quantity, unit_price) for a covering index
CREATE INDEX idx_order_items_order_revenue ON order_items (order_id, quantity, unit_price);

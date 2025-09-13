# Foreign keys do not index the referencing column (2025-09-13)

CREATE TABLE order_items (
  order_id bigint NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
  sku      text   NOT NULL
);

CREATE INDEX idx_order_items_order_id ON order_items (order_id);

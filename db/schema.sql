-- The schema as it is in production, with every merged migration.
CREATE TABLE customers (
    id int PRIMARY KEY,
    email text NOT NULL UNIQUE
);

CREATE TABLE orders (
    id bigint PRIMARY KEY,
    customer_id int NOT NULL REFERENCES customers,
    amount numeric(10,2) NOT NULL,
    note text,
    created_at timestamptz NOT NULL,
    tracking_number text
);

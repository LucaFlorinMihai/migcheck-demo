-- The ids are running out: int ends at about 2.1 billion.
ALTER TABLE orders ALTER COLUMN id TYPE bigint;

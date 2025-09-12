# UUID versus bigint primary keys and index locality (2025-09-12)

CREATE TABLE events (
  id          bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  external_id uuid NOT NULL DEFAULT gen_random_uuid() UNIQUE,
  payload     jsonb NOT NULL
);

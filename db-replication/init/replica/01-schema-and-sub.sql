CREATE TABLE IF NOT EXISTS items (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE SUBSCRIPTION app_sub
  CONNECTION 'host=pg-primary port=5432 dbname=app_db user=replicator password=replicator_password'
  PUBLICATION app_pub
  WITH (copy_data = true, enabled = true);

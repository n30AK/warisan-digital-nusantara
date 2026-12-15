-- Run once in Neon SQL Editor. No credentials are included in this file.
-- Foundation only: current FastAPI local storage is not yet migrated.
BEGIN;
CREATE SCHEMA IF NOT EXISTS wdn;
CREATE TABLE IF NOT EXISTS wdn.schema_migrations (
  version integer PRIMARY KEY,
  applied_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE IF NOT EXISTS wdn.artisan_submissions (
  id uuid PRIMARY KEY,
  motif text NOT NULL DEFAULT '',
  community text NOT NULL DEFAULT '',
  origin text NOT NULL DEFAULT '',
  meaning text NOT NULL DEFAULT '',
  maker text NOT NULL DEFAULT '',
  creation_year text NOT NULL DEFAULT '',
  license text NOT NULL DEFAULT '',
  image_sha256 varchar(64) NOT NULL CHECK (image_sha256 ~ '^[0-9a-f]{64}$'),
  image_storage_uri text,
  publication_consent boolean NOT NULL DEFAULT false,
  ai_training_consent boolean NOT NULL DEFAULT false,
  review_status text NOT NULL DEFAULT 'pending' CHECK (review_status IN ('pending','approved','rejected')),
  created_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE IF NOT EXISTS wdn.certificates (
  certificate_id text PRIMARY KEY,
  record jsonb NOT NULL CHECK (jsonb_typeof(record) = 'object'),
  image_sha256 varchar(64) NOT NULL CHECK (image_sha256 ~ '^[0-9a-f]{64}$'),
  image_storage_uri text,
  created_at timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS submissions_created_idx ON wdn.artisan_submissions(created_at DESC);
INSERT INTO wdn.schema_migrations(version) VALUES (1) ON CONFLICT DO NOTHING;
COMMIT;

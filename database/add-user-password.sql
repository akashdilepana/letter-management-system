-- Apply once to an existing database before deploying password authentication.
ALTER TABLE users ADD COLUMN IF NOT EXISTS password_hash VARCHAR(255);

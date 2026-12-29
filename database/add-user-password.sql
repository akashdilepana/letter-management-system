-- Apply once to an existing database before deploying password authentication.
ALTER TABLE users ADD COLUMN password_hash VARCHAR(255) NULL;

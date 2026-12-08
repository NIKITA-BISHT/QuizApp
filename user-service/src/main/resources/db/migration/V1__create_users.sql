CREATE TABLE users (
                       id            BIGSERIAL PRIMARY KEY,
                       name          VARCHAR(100) NOT NULL,
                       email         VARCHAR(255) NOT NULL UNIQUE,
                       password_hash VARCHAR(100) NOT NULL,
                       role          VARCHAR(10)  NOT NULL CHECK (role IN ('USER', 'ADMIN')),
                       created_at    TIMESTAMPTZ  NOT NULL DEFAULT now()
);
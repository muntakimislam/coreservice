CREATE TABLE users
(
    id                VARCHAR(26)     NOT NULL,
    company_id        VARCHAR(26)     NOT NULL,   -- ref to company-service, no FK intentionally
    email             VARCHAR(255) NOT NULL,
    password_hash     VARCHAR(255) NOT NULL,
    first_name        VARCHAR(100),
    last_name         VARCHAR(100),
    phone             VARCHAR(50),
    is_active         BOOLEAN      NOT NULL DEFAULT true,
    is_email_verified BOOLEAN      NOT NULL DEFAULT false,
    last_login        TIMESTAMP,
    created_at        TIMESTAMP    NOT NULL DEFAULT now(),
    updated_at        TIMESTAMP    NOT NULL DEFAULT now(),

    CONSTRAINT pk_users PRIMARY KEY (id),
    CONSTRAINT uq_users_email UNIQUE (email)
);

CREATE INDEX idx_users_company_id ON users (company_id);
CREATE INDEX idx_users_email ON users (email);
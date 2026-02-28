CREATE TABLE roles
(
    id          VARCHAR(26)  NOT NULL,
    name        VARCHAR(100) NOT NULL,
    description VARCHAR(500),
    created_at  TIMESTAMP    NOT NULL DEFAULT now(),
    updated_at  TIMESTAMP    NOT NULL DEFAULT now(),

    CONSTRAINT pk_roles PRIMARY KEY (id),
    CONSTRAINT uq_roles_name UNIQUE (name)
);

-- Seed default roles
INSERT INTO roles (id, name, description, created_at, updated_at)
VALUES ('01ARZ3NDEKTSV4RRFFQ69G5FAV', 'ROLE_ADMIN', 'Administrator with full access', now(), now()),
       ('01ARZ3NDEKTSV4RRFFQ69G5FAW', 'ROLE_USER', 'Standard user with limited access', now(), now()),
       ('01ARZ3NDEKTSV4RRFFQ69G5FAX', 'ROLE_AGENT', 'Real estate agent', now(), now());
-- Admin user for estateflow
-- Password: Admin@1234 (bcrypt hashed, cost 12)
INSERT INTO users (id,
                   company_id,
                   email,
                   password_hash,
                   first_name,
                   last_name,
                   phone,
                   is_active,
                   is_email_verified,
                   last_login,
                   created_at,
                   updated_at)
VALUES ('01HRZADMIN000000000000001',
        '01HRZCOMPANY00000000001',          -- placeholder, real id comes from company-service
        'admin@estateflow.com',
        '$2a$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', -- Admin@1234
        'Estate',
        'Admin',
        NULL,
        true,
        true,
        NULL,
        now(),
        now());

-- Assign ROLE_ADMIN to admin user
INSERT INTO user_roles (user_id, role_id)
VALUES ('01HRZADMIN000000000000001',
        '01ARZ3NDEKTSV4RRFFQ69G5FAV');  -- ROLE_ADMIN seeded in V1
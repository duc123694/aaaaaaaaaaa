-- Sample accounts for local development.
-- Password for every account below: password

INSERT INTO users (full_name, email, phone, password, role, status, created_at, updated_at)
VALUES
    ('System Admin', 'admin@library.com', '0900000001',
     '$2a$14$d2SLCDORUpGSkgrFrR7Ua.nzqt.3O1TcT5baWPv7efJag3Zu42yxG',
     'ADMIN', 'ACTIVE', NOW(), NOW()),
    ('Main Librarian', 'librarian@library.com', '0900000002',
     '$2a$14$d2SLCDORUpGSkgrFrR7Ua.nzqt.3O1TcT5baWPv7efJag3Zu42yxG',
     'LIBRARIAN', 'ACTIVE', NOW(), NOW()),
    ('Nguyen Van An', 'user1@library.com', '0900000003',
     '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
     'USER', 'ACTIVE', NOW(), NOW()),
    ('Tran Thi Binh', 'user2@library.com', '0900000004',
     '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
     'USER', 'ACTIVE', NOW(), NOW()),
    ('Le Van Cuong', 'locked.user@library.com', '0900000005',
     '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
     'USER', 'LOCKED', NOW(), NOW()),
    ('Test Login User', 'test@library.com', '0900000006',
     '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
     'USER', 'ACTIVE', NOW(), NOW())
ON DUPLICATE KEY UPDATE
    full_name = VALUES(full_name),
    password = VALUES(password),
    role = VALUES(role),
    status = VALUES(status),
    updated_at = NOW();

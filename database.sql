-- Run this once to set up the database before starting the app

CREATE DATABASE IF NOT EXISTS user_management;
USE user_management;

CREATE TABLE IF NOT EXISTS users (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    name       VARCHAR(100)                       NOT NULL,
    email      VARCHAR(150)                       NOT NULL UNIQUE,
    password   VARCHAR(255)                       NOT NULL,
    role       ENUM('Admin', 'Regular User')      NOT NULL DEFAULT 'Regular User',
    created_at TIMESTAMP                          DEFAULT CURRENT_TIMESTAMP
);

-- Seed an admin account (password: admin123)
INSERT INTO users (name, email, password, role) VALUES
(
    'Alice',
    'alice@example.com',
    '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', -- admin123
    'Admin'
);

-- Seed a regular user (password: user123)
INSERT INTO users (name, email, password, role) VALUES
(
    'Bob',
    'bob@example.com',
    '$2y$10$TKh8H1.PfbuNIhhs/T6ZXeS9bpnVi4LXalXkQPVk8VBLGHsGw7GVi', -- user123
    'Regular User'
);

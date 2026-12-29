-- Run against a fresh local letter_management database, before letters.sql.
CREATE TABLE IF NOT EXISTS pages (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    parent INT,
    name VARCHAR(100) NOT NULL,
    url VARCHAR(255) UNIQUE,
    `level` INT NOT NULL,
    icon VARCHAR(100),
    odr INT,
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    ent_by INT,
    ent_on DATETIME,
    mod_by INT,
    mod_on DATETIME
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS user_type (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    pages JSON NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    ent_by INT,
    ent_on DATETIME,
    mod_by INT,
    mod_on DATETIME
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS users (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255),
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    user_type INT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    ent_by INT,
    ent_on DATETIME,
    mod_by INT,
    mod_on DATETIME,
    CONSTRAINT fk_users_user_type FOREIGN KEY (user_type) REFERENCES user_type (id)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS top_level_designation (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    ent_by INT,
    ent_on DATETIME,
    mod_by INT,
    mod_on DATETIME
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS division_level_designation LIKE top_level_designation;

START TRANSACTION;

INSERT INTO pages (name, url, `level`, icon, odr) VALUES
    ('Dashboard', '/index', 1, 'feather icon-home', 10),
    ('Letters', '/letters', 1, 'feather icon-file-text', 20),
    ('Users', '/users', 1, 'feather icon-users', 30),
    ('User Types', '/userType', 1, 'feather icon-shield', 40),
    ('Top Level Designations', '/topLevelDesignation', 1, 'feather icon-layers', 50),
    ('Division Level Designations', '/divisionLevelDesignation', 1, 'feather icon-briefcase', 60)
ON DUPLICATE KEY UPDATE id = pages.id;

INSERT INTO user_type (name, pages, ent_on, mod_on)
SELECT 'Local Administrator', JSON_ARRAYAGG(id), CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM pages
WHERE url IN ('/index', '/letters', '/users', '/userType', '/topLevelDesignation', '/divisionLevelDesignation')
ON DUPLICATE KEY UPDATE id = user_type.id;

INSERT INTO users (username, full_name, email, user_type, ent_on, mod_on)
SELECT 'local_admin', 'Local Administrator', 'local-admin@example.invalid', id, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM user_type
WHERE name = 'Local Administrator'
ON DUPLICATE KEY UPDATE id = users.id;

COMMIT;

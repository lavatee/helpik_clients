CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    email VARCHAR(255),
    name VARCHAR(255),
    password_hash VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS assistants (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    tag VARCHAR(255) UNIQUE,
    first_message VARCHAR(500),
    user_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    telegram_bot_token_hash VARCHAR(255) DEFAULT "",
    api_token VARCHAR(255)
);


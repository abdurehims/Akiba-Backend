CREATE TABLE
    users (
        id SERIAL PRIMARY KEY,
        email VARCHAR(255) NOT NULL UNIQUE CHECK (email <> ''),
        password_hash TEXT NOT NULL CHECK (password_hash <> ''),
        is_active BOOLEAN NOT NULL DEFAULT TRUE,
        created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
    );

CREATE TABLE
    categories (
        id SERIAL PRIMARY KEY,
        name VARCHAR(100) NOT NULL UNIQUE CHECK (name <> '')
    );

CREATE TABLE
    documents (
        id SERIAL PRIMARY KEY,
        author_id INTEGER NOT NULL REFERENCES users (id) ON DELETE RESTRICT,
        category_id INTEGER REFERENCES categories (id) ON DELETE SET NULL,
        title VARCHAR(255) NOT NULL UNIQUE CHECK (title <> ''),
        body TEXT NOT NULL CHECK (body <> ''),
        is_published BOOLEAN NOT NULL DEFAULT FALSE,
        created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
    );

CREATE TABLE
    tags (
        id SERIAL PRIMARY KEY,
        name VARCHAR(50) NOT NULL UNIQUE CHECK (name <> '')
    );

CREATE TABLE
    document_tags (
        document_id INTEGER NOT NULL REFERENCES documents (id) ON DELETE CASCADE,
        tag_id INTEGER NOT NULL REFERENCES tags (id) ON DELETE CASCADE,
        PRIMARY KEY (document_id, tag_id)
    );
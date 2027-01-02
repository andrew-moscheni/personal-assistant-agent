CREATE EXTENSION IF NOT EXISTS vector;

-- Create tables
CREATE TABLE IF NOT EXISTS users(
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    username VARCHAR(255),
    password TEXT,
    first_name VARCHAR(80),
    last_name VARCHAR(80),
    job VARCHAR(255),
    age INT
);

CREATE TABLE IF NOT EXISTS documents(
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id INT REFERENCES users(id),
    document_name VARCHAR(255),
    doc_binary BYTEA
);

CREATE TABLE IF NOT EXISTS jobs(
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    company_name VARCHAR(255),
    role VARCHAR(255),
    opened_date DATE,
    deadline DATE
);

CREATE TABLE IF NOT EXISTS chunks(
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    chunk_position INT NOT NULL,
    chunk_text text NOT NULL,
    embedding vector(1536),

    -- ENSURE ONLY ONE OF EITHER documents OR jobs IS REFERENCED!
    doc_id INT REFERENCES documents(id) ON DELETE CASCADE,
    job_id INT REFERENCES jobs(id) ON DELETE CASCADE,
    CHECK ((doc_id IS NOT NULL) <> (job_id IS NOT NULL))
);

-- Make indices for the embeddings of the jobs to make searching quicker
CREATE INDEX ON chunks USING ivfflat(embedding vector_cosine_ops) WITH (lists=100);
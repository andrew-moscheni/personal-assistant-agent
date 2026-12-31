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

CREATE TABLE IF NOT EXISTS chunks {
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    chunk_position INT NOT NULL,
    chunk_text text NOT NULL,

    -- ENSURE ONLY ONE OF EITHER documents OR jobs IS REFERENCED!
    doc_id INT REFERENCES documents(id) ON DELETE CASCADE,
    job_id INT REFERENCES jobs(id) ON DELETE CASCADE,
    CHECK (doc_id IS NOT NULL)::int + (job_id IS NOT NULL)::int = 1
}

CREATE TABLE IF NOT EXISTS jobs(
    job_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    company_name VARCHAR(255),
    role VARCHAR(255),
    opened_date DATE,
    deadline DATE,
    embeddings FLOAT8[]
);

-- TODO: figure out how to combine the embeddings when searching for ranked documents

-- Make indices for the embeddings of the jobs to make searching quicker
CREATE INDEX ON jobs USING ivfflat(embeddings vector_cosine_ops) WITH (lists=100);
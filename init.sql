CREATE EXTENSION IF NOT EXISTS vector;

-- Create tables
CREATE TABLE IF NOT EXISTS users(
    id INT PRIMARY KEY,
    username VARCHAR(255),
    password TEXT,
    first_name VARCHAR(80),
    last_name VARCHAR(80),
    job VARCHAR(255),
    age INT
);

CREATE TABLE IF NOT EXISTS documents(
    id INT PRIMARY KEY,
    user_id INT REFERENCES users(id),
    document_name VARCHAR(255),
    doc_binary BYTEA
);

CREATE TABLE IF NOT EXISTS jobs(
    job_id INT PRIMARY KEY,
    company_name VARCHAR(255),
    role VARCHAR(255),
    opened_date DATE,
    deadline DATE,
    embeddings FLOAT8[]
);

-- TODO: create child class to hold chunks of a job description and a resume

-- TODO: figure out how to combine the embeddings when searching for ranked documents

-- Make indices for the embeddings of the jobs to make searching quicker
CREATE INDEX ON jobs USING ivfflat(embeddings vector_cosine_ops) WITH (lists=100);
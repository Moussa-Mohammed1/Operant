-- Enable pgvector in the main Operant database
CREATE EXTENSION IF NOT EXISTS vector;

-- Create a separate database for MLflow tracking metadata
SELECT 'CREATE DATABASE mlflow_db'
WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = 'mlflow_db')\gexec
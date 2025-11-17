-- PostgreSQL initialization script for Dagster
-- This script creates additional schemas and extensions needed by Dagster

-- Enable required extensions
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Create schemas if they don't exist
CREATE SCHEMA IF NOT EXISTS dagster;
CREATE SCHEMA IF NOT EXISTS dagster_schedule_storage;
CREATE SCHEMA IF NOT EXISTS dagster_run_storage;
CREATE SCHEMA IF NOT EXISTS dagster_event_log_storage;

-- Set proper permissions
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA dagster TO dagster_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA dagster_schedule_storage TO dagster_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA dagster_run_storage TO dagster_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA dagster_event_log_storage TO dagster_user;

-- Grant usage on schemas
GRANT USAGE ON SCHEMA dagster TO dagster_user;
GRANT USAGE ON SCHEMA dagster_schedule_storage TO dagster_user;
GRANT USAGE ON SCHEMA dagster_run_storage TO dagster_user;
GRANT USAGE ON SCHEMA dagster_event_log_storage TO dagster_user;
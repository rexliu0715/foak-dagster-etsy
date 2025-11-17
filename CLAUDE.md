# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This appears to be a new Dagster project (foak-dagster). Dagster is a data orchestrator for building and managing data pipelines.

## Initial Setup Commands

Since this is an empty project, you'll likely need to initialize it. Common Dagster setup commands:

```bash
# Initialize a new Dagster project
dagster project scaffold

# Install Dagster (if not already installed)
pip install dagster dagster-webserver

# Install additional common dependencies
pip install dagster-pandas dagster-postgres dagster-aws
```

## Development Commands

### Docker Development (Recommended)

```bash
# Start all services using Docker Compose
docker compose up -d

# Stop all services
docker compose down

# View logs for all services
docker compose logs

# View logs for specific service
docker compose logs dagster-webserver
docker compose logs dagster-daemon

# Access the Dagster CLI container for interactive use
docker compose exec dagster-cli bash

# Access web UI
# http://localhost:3000
```

### Local Development (without Docker)

Once the project is set up, typical Dagster development commands include:

```bash
# Install Dagster locally
pip install dagster dagster-webserver dagster-postgres

# Run the Dagster development server
dagster dev

# Validate Dagster definitions
dagster project check

# List all assets/jobs
dagster asset list

# Run a specific asset materialization
dagster asset materialize --select <asset_name>

# Run the entire pipeline
dagster run
```

## Project Structure (Expected)

A typical Dagster project structure includes:

- `workspace.yaml` - Dagster workspace configuration
- `dagster.yaml` - Dagster instance configuration
- `__init__.py` files for Python package structure
- `assets/` - Directory for data assets
- `jobs/` or `pipelines/` - Directory for data pipelines
- `schedules/` - Directory for scheduled jobs
- `sensors/` - Directory for sensors
- `resources/` - Directory for resources and connections
- `tests/` - Directory for tests

## Common Dagster Patterns

- Assets are the primary building blocks - functions that produce data
- Jobs/Pipelines orchestrate the execution of assets
- Resources manage external connections (databases, APIs, etc.)
- Schedules and sensors automate pipeline execution
- Use materialization to compute and store assets

## Testing

```bash
# Run tests (once test structure is created)
pytest

# Run specific test file
pytest tests/test_assets.py
```

## Notes

- This project is currently empty and needs to be initialized
- Consider using `dagster project scaffold` to create the basic structure
- Ensure you have Python virtual environment set up before installing dependencies
- Dagster webserver provides UI for pipeline visualization and execution at http://localhost:3000
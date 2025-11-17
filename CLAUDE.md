# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Constitutional Compliance

**MANDATORY**: Before performing any work, you MUST read and follow `.claude/commands/speckit.constitution.md` every time. This contains the complete constitution that governs all development activities. All code, decisions, and implementations MUST comply with the eleven core principles:

1. KISS (Keep It Simple, Stupid)
2. SRP (Single Responsibility Principle) with Detailed Naming Conventions
3. DRY (Don't Repeat Yourself)
4. YAGNI (You Aren't Gonna Need It)
5. Production Data Accuracy
6. Modification-First Development
7. Zero Hallucination Compliance with Mandatory Fact-Checking
8. Context7 Research Protocol with Double-Check Verification
9. Simplified Parameter Validation
10. Unified Error Handling
11. Essential Functions Only

**Compliance Requirements**:
- Read the full constitution before starting any work
- **MANDATORY**: Read all files in `docs/` directory before ANY planning or architectural work
- Follow all validation and error handling patterns specified
- Ensure all functions are necessary and non-redundant
- Apply fact-checking and research protocols for all technical decisions
- Use simplified parameter validation and unified error handling approaches

## Project Overview

This is an Etsy Data Extraction System built with Dagster (foak-dagster). Dagster is a data orchestrator for building and managing data pipelines.

## Documentation Requirements

**CRITICAL**: Before performing ANY planning, architectural decisions, or implementation work, you MUST:

1. Read ALL files in the `docs/` directory:
   - `README.md` - Essential documentation overview
   - `sql-schema.sql` - PostgreSQL schema and function declarations
   - `etsy-function-declarations.md` - Python function signatures and organization
   - `file-structure.md` - Project structure documentation
   - `use-cases.md` - Complete use cases and implementation examples

2. Understand the complete system architecture:
   - 25 verified Etsy API v3 entities
   - PostgreSQL database schema with advanced indexing
   - Dagster-based data pipeline orchestration
   - OAuth2 authentication and rate limiting

3. Verify all technical decisions against the documentation to ensure **Zero Hallucination Compliance**

Failure to read and understand the complete documentation before work violates constitutional principles.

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

- This project implements the Etsy Data Extraction System as documented in `docs/`
- The system handles 25 verified Etsy API v3 entities with PostgreSQL storage
- All development must follow the constitutional principles and documentation specifications
- Ensure you have Python virtual environment set up before installing dependencies
- Dagster webserver provides UI for pipeline visualization and execution at http://localhost:3000

## Documentation Compliance

**REMINDER**: Always start by reading `docs/README.md` and all documentation files before any work. This ensures:
- Accurate understanding of the 25-entity system architecture
- Compliance with verified API specifications
- Proper implementation of PostgreSQL schema
- Correct use of Dagster patterns and conventions
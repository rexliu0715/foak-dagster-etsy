# Etsy Data Extraction System - File Structure

## Project Structure Overview

```
foak-dagster/
├── README.md                          # Main project documentation
├── CLAUDE.md                          # Claude Code development guidelines
├── workspace.yaml                     # Dagster workspace configuration
├── dagster.yaml                       # Dagster instance configuration
├── api.json                           # Etsy API v3 OpenAPI specification
├── docker-compose.yml                 # Docker development environment
├── requirements.txt                   # Python dependencies
├── pyproject.toml                     # Python project configuration
│
├── .claude/                           # Claude Code configuration
│   └── commands/
│       ├── speckit.constitution.md    # Development constitution
│       ├── speckit.plan.md           # Implementation plan
│       ├── speckit.tasks.md          # Task definitions
│       └── speckit.checklist.md      # Development checklist
│
├── docs/                              # Documentation directory
│   ├── README.md                      # Essential documentation overview
│   ├── sql-schema.sql                 # PostgreSQL schema and function declarations
│   ├── etsy-function-declarations.md  # Python function signatures and organization
│   └── file-structure.md              # This file - project structure documentation
│
├── src/                               # Source code directory
│   └── foak_dagster/                  # Main Python package
│       ├── __init__.py                # Package initialization
│       │
│       ├── assets/                    # Dagster assets (data processing units)
│       │   ├── __init__.py
│       │   ├── shops/                 # Shop-related assets
│       │   │   ├── __init__.py
│       │   │   ├── shop_assets.py
│       │   │   ├── shop_section_assets.py
│       │   │   ├── shop_receipt_assets.py
│       │   │   ├── return_policy_assets.py
│       │   │   └── shipping_profile_assets.py
│       │   │
│       │   ├── users/                 # User-related assets
│       │   │   ├── __init__.py
│       │   │   ├── user_assets.py
│       │   │   └── user_address_assets.py
│       │   │
│       │   ├── listings/              # Product catalog assets
│       │   │   ├── __init__.py
│       │   │   ├── listing_assets.py
│       │   │   ├── listing_image_assets.py
│       │   │   ├── listing_video_assets.py
│       │   │   ├── listing_translation_assets.py
│       │   │   ├── listing_inventory_assets.py
│       │   │   ├── listing_property_assets.py
│       │   │   ├── production_partner_assets.py
│       │   │   └── review_assets.py
│       │   │
│       │   ├── taxonomy/              # Configuration data assets
│       │   │   ├── __init__.py
│       │   │   ├── taxonomy_node_assets.py
│       │   │   └── taxonomy_property_assets.py
│       │   │
│       │   ├── system/                # System data assets
│       │   │   ├── __init__.py
│       │   │   ├── api_usage_metrics_assets.py
│       │   │   ├── data_sync_status_assets.py
│       │   │   ├── holiday_preference_assets.py
│       │   │   └── payment_ledger_assets.py
│       │   │
│       │   └── additional/            # Additional entities
│       │       ├── __init__.py
│       │       ├── shipping_carrier_assets.py
│       │       └── transaction_assets.py
│       │
│       ├── jobs/                      # Dagster jobs (pipeline orchestrations)
│       │   ├── __init__.py
│       │   ├── shop_jobs.py           # Shop data processing jobs
│       │   ├── user_jobs.py           # User data processing jobs
│       │   ├── listing_jobs.py        # Product catalog jobs
│       │   ├── taxonomy_jobs.py       # Configuration data jobs
│       │   ├── system_jobs.py         # System data jobs
│       │   └── enhancement_jobs.py    # Data enhancement jobs
│       │
│       ├── schedules/                 # Scheduled job definitions
│       │   ├── __init__.py
│       │   ├── shop_schedules.py      # Shop data schedules
│       │   ├── user_schedules.py      # User data schedules
│       │   ├── listing_schedules.py   # Product catalog schedules
│       │   └── system_schedules.py    # System data schedules
│       │
│       ├── sensors/                   # Event-based triggers
│       │   ├── __init__.py
│       │   ├── api_sensor.py          # API availability sensor
│       │   └── data_quality_sensor.py # Data quality monitoring sensor
│       │
│       ├── resources/                 # External system connections
│       │   ├── __init__.py
│       │   ├── etsy_api.py            # Etsy API client resource
│       │   ├── postgres.py            # PostgreSQL database resource
│       │   └── monitoring.py          # Monitoring and alerting resource
│       │
│       ├── extractors/                # Data extraction logic
│       │   ├── __init__.py
│       │   ├── base_extractor.py      # Base extractor class
│       │   ├── shop_extractors.py     # Shop data extractors
│       │   ├── user_extractors.py     # User data extractors
│       │   ├── listing_extractors.py  # Listing data extractors
│       │   ├── taxonomy_extractors.py # Taxonomy data extractors
│       │   └── system_extractors.py   # System data extractors
│       │
│       ├── database/                  # Database operations
│       │   ├── __init__.py
│       │   ├── connection.py          # Database connection management
│       │   ├── operations.py          # CRUD operations
│       │   ├── schema.py              # Schema creation and management
│       │   ├── migrations.py          # Database migrations
│       │   └── indexes.py             # Index management
│       │
│       ├── validation/                # Data validation
│       │   ├── __init__.py
│       │   ├── base_validator.py      # Base validation class
│       │   ├── entity_validators.py   # Entity-specific validators
│       │   ├── schema_validators.py   # Schema validation
│       │   └── quality_checks.py      # Data quality checks
│       │
│       ├── utils/                     # Utility functions
│       │   ├── __init__.py
│       │   ├── auth.py                # OAuth2 authentication
│       │   ├── rate_limiter.py        # API rate limiting
│       │   ├── pagination.py          # API response pagination
│       │   ├── error_handling.py      # Error handling utilities
│       │   ├── logging.py             # Logging configuration
│       │   └── config.py              # Configuration management
│       │
│       └── types/                     # Type definitions
│           ├── __init__.py
│           ├── etsy_types.py          # Etsy API type definitions
│           ├── database_types.py      # Database type definitions
│           └── common_types.py        # Common type definitions
│
├── docker-compose.yml                 # Docker development environment
```

## Directory Descriptions

### Root Configuration Files
- **README.md**: Project overview and getting started guide
- **CLAUDE.md**: Development guidelines for Claude Code
- **workspace.yaml**: Dagster workspace configuration
- **dagster.yaml**: Dagster instance configuration
- **api.json**: Official Etsy API v3 OpenAPI specification

### `.claude/` - Claude Code Configuration
Contains constitution, plans, tasks, and checklists for development governance.

### `docs/` - Documentation
- **sql-schema.sql**: PostgreSQL schema definitions and function declarations
- **etsy-function-declarations.md**: Python function signatures and organization
- **file-structure.md**: This file documenting the project structure

### `src/foak_dagster/` - Main Source Code
Organized by functional areas following constitutional principles:

#### `assets/` - Dagster Assets (25 Entity Types)
Data processing units organized by entity categories:
- **Shop Management** (7 assets)
- **User Management** (2 assets)
- **Product Catalog** (8 assets)
- **Configuration Data** (2 assets)
- **System Data** (4 assets)
- **Additional** (2 assets)

#### `jobs/` - Pipeline Orchestration
Dagster jobs that orchestrate asset execution with proper dependency management.

#### `schedules/` - Scheduled Executions
Time-based job scheduling for different data categories.

#### `sensors/` - Event-Based Triggers
Sensors that trigger jobs based on external events or conditions.

#### `resources/` - External System Connections
Managed connections to external systems (Etsy API, PostgreSQL, monitoring).

#### `extractors/` - Data Extraction Logic
Specialized extractors for each entity type with single responsibility.

#### `database/` - Database Operations
All database-related operations including schema, migrations, and indexes.

#### `validation/` - Data Validation
Comprehensive validation system for data integrity and quality.

#### `utils/` - Utility Functions
Shared utilities for authentication, rate limiting, error handling, etc.

#### `types/` - Type Definitions
Type hints and data models for type safety and documentation.

### `tests/` - Test Suite
Comprehensive testing with unit, integration, and end-to-end tests.

### `scripts/` - Utility Scripts
Operational scripts for setup, migration, and maintenance.

### `deployment/` - Deployment Configurations
Docker, Kubernetes, and Terraform configurations for different deployment scenarios.

## Key Principles

1. **Single Responsibility**: Each directory and file has a clear, focused purpose
2. **Modular Design**: Related functionality grouped together
3. **Separation of Concerns**: Clear boundaries between different system components
4. **Scalability**: Structure supports easy addition of new entities and features
5. **Testability**: Comprehensive test structure supporting all code components

## Entity Coverage (25 Total)

This structure supports all 25 verified Etsy API v3 entities:
- **Shop Management**: shops, sections, receipts, return policies, shipping profiles, destinations, upgrades
- **User Management**: users, addresses
- **Product Catalog**: listings, images, videos, translations, inventory, properties, production partners, reviews
- **Configuration Data**: taxonomy nodes, taxonomy properties
- **System Data**: API usage metrics, data sync status, holiday preferences, payment ledger entries
- **Additional**: shipping carriers, transactions

Note: Receipts serve as orders in Etsy's API model, containing multiple transactions as line items.
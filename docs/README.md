# Etsy Data Extraction System - Essential Documentation

## Overview

Comprehensive system for extracting Etsy data via API v3 and storing in optimized PostgreSQL database tables. Production-ready, scalable system with 25 database entities.

## Architecture

### Core Components

1. **Database Schema** - 25 PostgreSQL tables with advanced indexing
   - Shop Management (7 entities)
   - User Management (2 entities)
   - Product Catalog (8 entities)
   - Configuration Data (2 entities)
   - System Data (4 entities)
   - Additional (2 entities)

**Note**: In Etsy's API model, "receipts" serve as orders, containing multiple "transactions" as line items.

2. **Data Pipeline** - Dagster-based orchestraton
   - Separate job categories for each entity type
   - Dependency management and error isolation
   - Parallel execution with resource management

3. **API Integration** - Etsy Open API v3
   - OAuth2 authentication
   - Rate limiting and request queuing
   - Batch processing for large volumes

## Key Files

### Database Schema
[`sql-schema.sql`](./sql-schema.sql) - Complete PostgreSQL schema and Python function declarations

- PostgreSQL function declarations for table creation
- Python function signatures for data processing
- Comprehensive indexing strategy
- Search optimization with generated columns
- Data validation and integrity checking

### Configuration
- `.claude/commands/speckit.constitution.md` - Development constitution
- `CLAUDE.md` - Project setup and development guidelines

## Implementation Approach

### Phase 1: Foundation
- Database schema creation with all 25 tables
- Core extractor functions for all entities
- API client foundation with OAuth2 setup

### Phase 2: Enhanced Features
- Search optimization with full-text search
- Advanced validation and data consistency
- Performance analysis and index optimization

### Phase 3: Pipeline Implementation
- All job categories implemented
- Job dependency management and orchestration
- Monitoring and alerting systems

### Phase 4: Advanced Features
- Incremental updates with change detection
- Performance monitoring and optimization
- Quality assurance and testing

### Phase 5: Production Deployment
- Production environment setup
- Monitoring dashboards and alerting
- Operational procedures and documentation

## Technical Stack

- **Database**: PostgreSQL 14+ with advanced indexing
- **API**: Etsy Open API v3 with OAuth2 authentication
- **Orchestration**: Dagster data pipeline framework
- **Data Format**: JSONB for raw API response storage
- **Search**: Full-text search with multi-language support

## Design Principles

Following constitutional principles:

1. **KISS** - Simple, direct implementations
2. **SRP** - Single responsibility for each function
3. **DRY** - Reusable components and patterns
4. **YAGNI** - Only necessary features implemented
5. **Essential Functions Only** - No redundant or unused code
6. **Simplified Parameter Validation** - Consistent validation patterns

## Getting Started

### Prerequisites
- PostgreSQL 14+
- Python 3.8+
- Etsy API v3 credentials
- Dagster framework

### Quick Start
1. Setup database: `SELECT create_complete_etsy_schema();`
2. Configure API credentials in environment variables
3. Run data extraction pipeline: `dagster run`
4. Monitor progress via Dagster web UI at http://localhost:3000

## API Limitations

**Note**: Conversations and messages between buyers/sellers are **not available** in the current Etsy API v3. Shop "messages" refer to automated notification messages only.

## Documentation

- **Complete Schema**: [`sql-schema.sql`](./sql-schema.sql)
- **Development Guidelines**: [`CLAUDE.md`](../CLAUDE.md)
- **Constitution**: `.claude/commands/speckit.constitution.md`

## Performance Features

- **Indexed IDs**: All primary keys use BIGINT with proper indexing
- **Foreign Key Indexes**: Optimal JOIN performance
- **GIN Indexes**: Array fields and JSONB search optimization
- **Full-Text Search**: PostgreSQL tsvector indexes with language support
- **Generated Columns**: Computed search fields for consistent transformation
- **Partial Indexes**: Optimized for common query subsets

## Support

For implementation details, refer to the complete schema in `sql-schema.sql` and follow the development guidelines in `CLAUDE.md`.
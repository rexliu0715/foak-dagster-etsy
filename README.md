# Dagster Docker Compose Configuration

This repository contains a comprehensive Docker Compose setup for running Dagster with PostgreSQL and Redis for a development environment.

## Architecture

The setup includes the following services:

- **PostgreSQL**: Primary database for storing Dagster run history, schedules, and metadata
- **Redis**: Caching and coordination service
- **Dagster Daemon**: Background service for running schedules and sensors
- **Dagster Webserver**: Web UI for Dagster
- **Dagster Run Worker**: Optional worker for distributed job execution

## Quick Start

1. **Clone and Setup**
   ```bash
   # Copy environment variables file
   cp .env.example .env

   # Edit the .env file if needed for custom configuration
   ```

2. **Start Services**
   ```bash
   # Start all services
   docker-compose up -d

   # View logs
   docker-compose logs -f
   ```

3. **Access Dagster Web UI**

   Open your browser and navigate to: http://localhost:3000

4. **Stop Services**
   ```bash
   # Stop all services
   docker-compose down

   # Stop and remove volumes (warning: this deletes all data)
   docker-compose down -v
   ```

## Configuration

### Environment Variables

Key environment variables that can be customized:

- `POSTGRES_USER`: PostgreSQL username (default: dagster_user)
- `POSTGRES_PASSWORD`: PostgreSQL password (default: dagster_password)
- `POSTGRES_DB`: PostgreSQL database name (default: dagster_db)
- `DAGSTER_WEBSERVER_PORT`: Web UI port (default: 3000)

### Volume Mounts

- `./dagster_home`: Dagster configuration and local storage
- `./src`: Your Dagster pipeline definitions
- `postgres_data`: PostgreSQL data persistence
- `redis_data`: Redis data persistence

## Directory Structure

```
.
├── docker-compose.yml          # Main compose configuration
├── .env.example                # Environment variables template
├── README.md                   # This file
├── init-scripts/              # PostgreSQL initialization scripts
│   └── 01-init.sql            # Database schema setup
├── dagster_home/              # Dagster configuration directory
└── src/                      # Your Dagster pipeline code
    ├── __init__.py
    └── definitions.py         # Main Dagster definitions file
```

## Development Workflow

1. **Add Your Assets**: Place your Dagster assets, jobs, schedules, and sensors in the `src/` directory
2. **Update Definitions**: Modify `src/definitions.py` to include your assets and jobs
3. **Restart Services**: After code changes, restart the services:
   ```bash
   docker-compose restart dagster-webserver dagster-daemon
   ```

## Health Checks

All services include health checks:
- PostgreSQL: Uses `pg_isready` to verify database connectivity
- Redis: Uses `redis-cli ping` to verify Redis is responding
- Dagster services: Check for HTTP responses on their respective ports

## Networking

Services communicate through a custom bridge network (`dagster-network`) with subnet `172.20.0.0/16` to avoid conflicts with other Docker networks.

## Production Considerations

For production use, consider:

1. **Security**:
   - Use strong, unique passwords
   - Enable SSL/TLS for database connections
   - Use secrets management instead of environment variables

2. **Performance**:
   - Adjust resource limits and reservations
   - Consider external managed database services
   - Implement proper monitoring and alerting

3. **Backup Strategy**:
   - Regular PostgreSQL backups
   - Backup `dagster_home` configuration
   - Consider volume snapshots

4. **Scaling**:
   - Multiple run workers for parallel execution
   - Load balancer for webserver instances
   - Consider Kubernetes deployment for orchestration

## Troubleshooting

### Common Issues

1. **Port Conflicts**: If ports 3000, 5432, or 6379 are already in use, modify them in `docker-compose.yml`

2. **Permission Issues**: Ensure Docker daemon is running and user has proper permissions

3. **Database Connection**: Check PostgreSQL health check logs for connection issues

### Useful Commands

```bash
# Check service status
docker-compose ps

# View specific service logs
docker-compose logs dagster-webserver
docker-compose logs postgres

# Execute commands in containers
docker-compose exec dagster-webserver bash
docker-compose exec postgres psql -U dagster_user -d dagster_db

# Force recreate containers
docker-compose up --force-recreate

# Clean up unused resources
docker system prune -f
```

## Next Steps

1. Add your first Dagster asset to `src/definitions.py`
2. Create schedules and sensors as needed
3. Set up monitoring and alerting
4. Implement backup and recovery procedures

## Resources

- [Dagster Documentation](https://docs.dagster.io)
- [Docker Compose Documentation](https://docs.docker.com/compose/)
- [PostgreSQL Docker Hub](https://hub.docker.com/_/postgres)
- [Redis Docker Hub](https://hub.docker.com/_/redis)
# SQL Server Docker Setup

A docker-compose setup for running SQL Server locally in a Docker container.

## Prerequisites

- Docker and Docker Compose installed on your machine
- At least 2GB of RAM allocated to Docker

## Quick Start

1. **Clone the repository**
   ```bash
   git clone https://github.com/jeff-s-environments/sql-server.git
   cd sql-server
   ```

2. **Set up environment variables (optional)**
   ```bash
   cp .env.example .env
   # Edit .env to customize SA_PASSWORD and other settings
   ```

3. **Start SQL Server**
   ```bash
   docker-compose up -d
   ```

4. **Check status**
   ```bash
   docker-compose ps
   docker-compose logs -f sqlserver
   ```

## Connecting to SQL Server

### Connection Details
- **Host**: `localhost` (or `127.0.0.1`)
- **Port**: `1433`
- **Username**: `sa`
- **Password**: The value of `SA_PASSWORD` from your `.env` file (default: `YourStrong!Passw0rd`)

### Connection String Examples

**ADO.NET / Entity Framework**
```
Server=localhost,1433;Database=master;User Id=sa;Password=YourStrong!Passw0rd;TrustServerCertificate=True;
```

**JDBC**
```
jdbc:sqlserver://localhost:1433;databaseName=master;user=sa;password=YourStrong!Passw0rd;encrypt=true;trustServerCertificate=true;
```

**ODBC**
```
Driver={ODBC Driver 18 for SQL Server};Server=localhost,1433;Database=master;UID=sa;PWD=YourStrong!Passw0rd;TrustServerCertificate=yes;
```

### Using SQL Server Management Studio (SSMS) or Azure Data Studio

1. Open SSMS or Azure Data Studio
2. Connect to server:
   - Server name: `localhost,1433` or `127.0.0.1,1433`
   - Authentication: SQL Server Authentication
   - Login: `sa`
   - Password: Your `SA_PASSWORD` value

### Using sqlcmd from the container

```bash
docker exec -it sqlserver /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -P 'YourStrong!Passw0rd' -C
```

Note: The `-C` flag is used to trust the self-signed certificate.

### Running SQL Scripts

You can execute SQL scripts from your host machine:

```bash
docker exec -i sqlserver /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -P 'YourStrong!Passw0rd' -C < example.sql
```

An `example.sql` file is provided to demonstrate creating a database, table, and inserting sample data.

## Managing the Database

### Stop SQL Server
```bash
docker-compose down
```

### Stop and remove data (WARNING: This will delete all data)
```bash
docker-compose down -v
```

### View logs
```bash
docker-compose logs -f sqlserver
```

### Restart SQL Server
```bash
docker-compose restart
```

## Configuration

### Environment Variables

You can customize the following environment variables in your `.env` file:

- `SA_PASSWORD`: The system administrator password (must be strong: min 8 characters with uppercase, lowercase, numbers, and symbols)
- `MSSQL_PID`: SQL Server edition (Developer, Express, Standard, Enterprise, EnterpriseCore)

### Data Persistence

Database files are stored in a Docker volume named `sqlserver_data`. This ensures your data persists even when containers are stopped or removed (unless you use `docker-compose down -v`).

## Troubleshooting

### Container fails to start
- Check logs: `docker-compose logs sqlserver`
- Ensure password meets complexity requirements
- Verify you have enough memory allocated to Docker (minimum 2GB)

### Cannot connect to SQL Server
- Verify the container is running: `docker-compose ps`
- Check if port 1433 is available: `netstat -an | grep 1433` (or `lsof -i :1433` on Mac/Linux)
- Wait for the healthcheck to pass: `docker-compose ps` should show "healthy" status

### Permission errors
- On Linux, you may need to run docker commands with `sudo`
- Ensure your user is in the `docker` group: `sudo usermod -aG docker $USER`

## License

This project is licensed under the terms specified in the LICENSE file.

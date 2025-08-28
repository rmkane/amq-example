# ELK Stack Configuration

This directory contains the configuration files for the ELK (Elasticsearch, Logstash, Kibana) stack.

## Kibana Data View Auto-Creation

The system automatically creates Kibana data views for new log indices, ensuring that you don't need to manually create them.

### How It Works

1. **Automatic Service**: A dedicated `kibana-setup` service runs continuously in the background
2. **Periodic Checks**: Every 5 minutes, it scans Elasticsearch for new log indices
3. **Pattern Detection**: Automatically detects log index patterns (e.g., `logs-*`, `test-logs-*`)
4. **Data View Creation**: Creates appropriate data views in Kibana for new index patterns
5. **Smart Pattern Matching**: Handles various log index naming conventions

### Supported Patterns

- `logs-YYYY.MM.DD` → `logs-*` data view
- `test-logs-YYYY.MM.DD` → `test-logs-*` data view
- Any other pattern with date suffix → `pattern-*` data view

### Configuration Files

- **`auto-create-data-views.sh`**: Main script that creates data views
- **`kibana-setup/Dockerfile`**: Container definition for the auto-creation service
- **`docker-compose.yml`**: Orchestrates the entire system

### Service Details

- **Service Name**: `kibana-setup`
- **Check Interval**: 5 minutes
- **Dependencies**: Elasticsearch and Kibana must be healthy
- **Restart Policy**: `unless-stopped` (runs continuously)

### Manual Execution

You can also run the script manually:

```bash
./config/auto-create-data-views.sh
```

### Monitoring

Check the service logs:

```bash
docker-compose logs kibana-setup
```

### Current Status

The service automatically:
- ✅ Creates `logs-*` data view for standard log indices
- ✅ Creates `test-logs-*` data view for test log indices  
- ✅ Monitors for new index patterns
- ✅ Ensures all log data is accessible in Kibana

### Benefits

1. **Zero Configuration**: No manual data view setup required
2. **Automatic Discovery**: New log sources are automatically available
3. **Consistent Naming**: Follows Elasticsearch index naming conventions
4. **Real-time Updates**: New indices are available within 5 minutes
5. **Reliable Operation**: Continuous monitoring with automatic recovery

## Index Template

An Elasticsearch index template is configured to ensure all `logs-*` indices have consistent mapping:

- `@timestamp`: Date field for time-based queries
- `level`: Log level (keyword for aggregations)
- `message`: Log message content
- `service`: Service name identifier
- `type`: Log type classification

## Access Points

- **Kibana**: http://localhost:5601
- **Elasticsearch**: http://localhost:9200
- **Logstash**: http://localhost:5001 (TCP/UDP), http://localhost:9600 (HTTP)

<!-- omit in toc -->
# ActiveMQ Example

A complete example demonstrating ActiveMQ message queuing with Spring Boot producer and worker services, now with centralized logging via the ELK stack.

<!-- omit in toc -->
## Table of contents

- [🚀 Quick Start](#-quick-start)
- [📊 Monitoring \& Health](#-monitoring--health)
  - [Service Health](#service-health)
  - [API Documentation](#api-documentation)
  - [Message Flow](#message-flow)
- [📈 Centralized Logging with ELK Stack](#-centralized-logging-with-elk-stack)
  - [🐘 ELK Stack Components](#-elk-stack-components)
  - [🔧 Configuration Management](#-configuration-management)
  - [🔍 Accessing Kibana](#-accessing-kibana)
  - [🚀 Quick Start with ELK](#-quick-start-with-elk)
  - [📊 Log Examples in Kibana](#-log-examples-in-kibana)
  - [📝 Logging \& Monitoring](#-logging--monitoring)
- [🔧 ActiveMQ Console](#-activemq-console)
  - [Web Console](#web-console)
  - [Alternative: Jolokia REST API](#alternative-jolokia-rest-api)
  - [🔍 Identifying Workers in ActiveMQ Web UI](#-identifying-workers-in-activemq-web-ui)
- [🛠️ Available Commands](#️-available-commands)
- [🚨 Troubleshooting](#-troubleshooting)
  - [API Returns 500 Error](#api-returns-500-error)
  - [ActiveMQ Console Issues](#activemq-console-issues)
  - [Service Connection Problems](#service-connection-problems)
- [🏗️ Architecture](#️-architecture)
- [📝 Development](#-development)


## 🚀 Quick Start

```shell
# Build and start all services including ELK stack
./scripts/start-with-kibana.sh

# Or use the traditional method
make && make up

# Verify services are running
docker compose ps
```

## 📊 Monitoring & Health

### Service Health

```shell
# Check producer service health
curl -s http://localhost:8080/actuator/health | jq .

# View service status
docker compose ps
```

### API Documentation

```shell
# Swagger UI (Interactive API docs)
# Visit: http://localhost:8080/swagger-ui.html

# OpenAPI JSON specification
curl -s http://localhost:8080/api-docs | jq .
```

### Message Flow

```shell
# Send test messages
curl -s -X POST "http://localhost:8080/api/publish?count=10"

# Monitor worker processing
docker compose logs -f worker

# Check broker logs
docker compose logs broker

# Check producer logs
docker compose logs producer

# Check worker logs
docker compose logs worker
```

## 📈 Centralized Logging with ELK Stack

The project now includes a complete ELK (Elasticsearch, Logstash, Kibana) stack for centralized logging and monitoring, with all configuration consolidated in one place.

### 🐘 ELK Stack Components

- **Elasticsearch** (Port 9200): Log storage and indexing
- **Logstash** (Port 5001 TCP/UDP, 9600 HTTP): Log collection and processing
- **Kibana** (Port 5601): Log visualization and analysis

### 🔧 Configuration Management

All ELK configuration is now consolidated in the `config/` directory:

```bash
config/
├── elk-config.yml           # Main configuration for all services
├── load-config.sh           # Configuration loader script
├── elasticsearch/           # Elasticsearch settings
├── logstash/               # Logstash pipeline config
└── kibana/                 # Kibana settings
```

**Benefits:**

- ✅ **Single source of truth** for all ELK settings
- ✅ **Organized structure** by service
- ✅ **Easy customization** and maintenance
- ✅ **Version controlled** configuration

### 🔍 Accessing Kibana

1. **Open Kibana**: <http://localhost:5601>
2. **Create Index Pattern**:
   - Go to Stack Management → Index Patterns
   - Create pattern: `logs-*`
   - Set time field: `@timestamp`
3. **View Logs**: Go to Discover to see all your application logs

### 🚀 Quick Start with ELK

```shell
# Start everything including ELK stack
./scripts/start-with-kibana.sh

# Or manually
docker-compose up -d

# Load configuration
./scripts/load-config.sh
```

**Note**: First startup may take 2-3 minutes for Elasticsearch and Kibana to be ready.

### 📊 Log Examples in Kibana

**Producer Service Logs**:

- Message publishing start/completion
- Request validation and limits
- JMS connection status

**Worker Service Logs**:

- Message processing events
- Worker identification
- Error handling details

**Filtering in Kibana**:

- `service: producer-service` - View only producer logs
- `level: ERROR` - View only error logs
- `@timestamp:[now-1h TO now]` - Last hour's logs

### 📝 Logging & Monitoring

The services now include comprehensive logging for better observability:

**Producer Service Logs:**

- API request/response logging
- Message publishing details
- Error handling and validation
- JMS connection status

**Worker Service Logs:**

- Message processing start/completion
- Worker identification and concurrency
- Error handling with stack traces
- JMS listener status

**Log Levels:**

- `INFO`: Normal operations and important events
- `WARN`: Non-critical issues (e.g., exceeded limits)
- `ERROR`: Failures and exceptions
- `DEBUG`: Detailed JMS operations

**Viewing Logs:**

```shell
# Follow producer logs in real-time
docker compose logs -f producer

# Follow worker logs in real-time  
docker compose logs -f worker

# View recent logs with timestamps
docker compose logs --tail=50 producer
docker compose logs --tail=50 worker

# View logs in Kibana (recommended)
# Open http://localhost:5601 → Discover
```

## 🔧 ActiveMQ Console

### Web Console

> **Note:** Using classic ActiveMQ 5.x with reliable web console at <http://localhost:8161/admin>
>
> **Credentials:** `admin` / `admin`

### Alternative: Jolokia REST API

```shell
# Get broker status
curl -u admin:admin http://localhost:8161/api/jolokia/read/org.apache.activemq:type=Broker,brokerName=localhost

# List all queues
curl -u admin:admin http://localhost:8161/api/jolokia/exec/org.apache.activemq:type=Broker,brokerName=localhost/listQueues

# Get queue details
curl -u admin:admin http://localhost:8161/api/jolokia/read/org.apache.activemq:type=Broker,brokerName=localhost,type=Queue,destinationName=work.queue
```

### 🔍 Identifying Workers in ActiveMQ Web UI

**Problem**: The web console shows cryptic connection IDs instead of readable worker names.

**Solution**: Each worker now uses a custom client ID based on its container hostname.

**In the Web Console** (`/queueConsumers.jsp`):

- **Client ID**: Will show `amq-example-worker-1`, `amq-example-worker-2`, etc.
- **Connection ID**: Still cryptic but now linked to readable client IDs
- **Message Counts**: See how many messages each worker processed

**Benefits**:

- ✅ **Clear Identification**: Know exactly which worker is which
- ✅ **Performance Tracking**: Monitor individual worker message counts
- ✅ **Debugging**: Easily identify problematic workers
- ✅ **Load Balancing**: Verify message distribution across workers

**Note**: After scaling workers, rebuild and restart to see the new client IDs in the web console.

## 🛠️ Available Commands

```shell
# Build all services
make build

# Start services
make up

# Stop and clean up
make down

# Clean build artifacts
make clean

# Scale workers (default: 3)
make scale WORKERS=5

# Publish messages
make pub N=20

# View logs
make logs
```

## 🚨 Troubleshooting

### API Returns 500 Error

**Symptom:** `{"status":500,"error":"Internal Server Error"}`

**Cause:** Missing Maven compiler parameters for Spring Boot parameter binding.

**Solution:**

```shell
# Rebuild with proper compiler settings
make clean && make build && make up
```

**Prevention:** The fix is already applied in the BOM configuration with `<parameters>true</parameters>`.

### ActiveMQ Console Issues

**Symptom:** Cannot access web console at <http://localhost:8161/admin>

**Solutions:**

1. **Verify credentials:** Use `admin` / `admin`
2. **Check service logs:** `docker compose logs broker`
3. **Verify broker is running:** `docker compose ps`
4. **Use Jolokia REST API** as alternative (see above)

### Service Connection Problems

**Symptoms:** Services fail to start or connect to broker

**Debugging Steps:**

1. Check service status: `docker compose ps`
2. Verify broker logs: `docker compose logs broker`
3. Check startup order (broker → producer/worker)
4. Verify network connectivity between containers

## 🏗️ Architecture

- **ActiveMQ 5.x Broker**: Message broker on port 61616, web console on 8161/admin
- **Producer Service**: REST API on port 8080 for publishing messages
- **Worker Service**: Background service consuming messages from queues
- **Common Library**: Shared JMS configuration and message payloads

## 📝 Development

```shell
# Rebuild after code changes
make build

# View specific service logs
docker compose logs producer
docker compose logs worker
docker compose logs broker

# Access service shells
docker compose exec producer sh
docker compose exec worker sh
```

# Scripts Directory

This directory contains all the bash scripts for managing the AMQ + ELK stack.

## 📁 Script Organization

### 🚀 Startup Scripts

- **`start-with-kibana.sh`** - Main startup script that launches all services with ELK stack
- **`setup-kibana.sh`** - One-time Kibana configuration and dashboard setup

### 🔧 Configuration Scripts

- **`load-config.sh`** - Loads configuration from the config/ directory
- **`auto-create-data-views.sh`** - Automatically creates Kibana data views for new log indices

## 🎯 Script Purposes

### `start-with-kibana.sh`

- Builds all Maven services
- Starts Docker Compose services
- Waits for Elasticsearch and Kibana to be healthy
- Provides access URLs and instructions
- **Usage**: `./scripts/start-with-kibana.sh`

### `setup-kibana.sh`

- Configures Kibana data views
- Creates basic dashboards
- Sets up index patterns
- **Usage**: `./scripts/setup-kibana.sh`

### `load-config.sh`

- Loads configuration files
- Applies settings to services
- **Usage**: `./scripts/load-config.sh`

### `auto-create-data-views.sh`

- Automatically detects new log indices
- Creates appropriate Kibana data views
- Runs continuously via Docker service
- **Manual Usage**: `./scripts/auto-create-data-views.sh`

## 🚀 **Quick Start**

1. **Start everything**: `./scripts/start-with-kibana.sh`
2. **Setup Kibana**: `./scripts/setup-kibana.sh`
3. **Manual data view creation**: `./scripts/auto-create-data-views.sh`

## 📋 **Dependencies**

All scripts require:

- Docker and Docker Compose
- Maven (for building services)
- `jq` (for JSON processing)
- `curl` (for HTTP requests)

## 🔄 **Auto-Execution**

The `auto-create-data-views.sh` script runs automatically every 5 minutes via the `kibana-setup` Docker service, ensuring new log indices always have corresponding data views in Kibana.

## 📝 **Customization**

Scripts can be customized by editing the configuration files in the `config/` directory. The scripts will automatically pick up changes when services are restarted.

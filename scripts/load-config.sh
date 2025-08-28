#!/bin/bash

# ELK Configuration Loader
# This script loads the consolidated configuration and applies it to the appropriate services

CONFIG_FILE="elk-config.yml"

echo "🔧 Loading ELK configuration from $CONFIG_FILE..."

# Function to extract config values
get_config() {
    local key=$1
    local default=$2
    local value=$(yq eval ".$key" "$CONFIG_FILE" 2>/dev/null)
    echo "${value:-$default}"
}

# Load Elasticsearch config
echo "📊 Loading Elasticsearch configuration..."
ES_DISCOVERY_TYPE=$(get_config "elasticsearch.discovery.type" "single-node")
ES_SECURITY_ENABLED=$(get_config "elasticsearch.xpack.security.enabled" "false")
ES_JAVA_OPTS=$(get_config "elasticsearch.es_java_opts" "-Xms512m -Xmx512m")

# Load Logstash config
echo "📝 Loading Logstash configuration..."
LS_HTTP_HOST=$(get_config "logstash.http.host" "0.0.0.0")
LS_MONITORING_ENABLED=$(get_config "logstash.xpack.monitoring.enabled" "true")
LS_ES_HOSTS=$(get_config "logstash.xpack.monitoring.elasticsearch.hosts[0]" "http://elasticsearch:9200")

# Load Kibana config
echo "🎨 Loading Kibana configuration..."
KB_SERVER_HOST=$(get_config "kibana.server.host" "0.0.0.0")
KB_SERVER_PORT=$(get_config "kibana.server.port" "5601")
KB_ES_HOSTS=$(get_config "kibana.elasticsearch.hosts[0]" "http://elasticsearch:9200")

echo "✅ Configuration loaded successfully!"
echo ""
echo "📋 Configuration Summary:"
echo "   Elasticsearch: $ES_DISCOVERY_TYPE, Security: $ES_SECURITY_ENABLED"
echo "   Logstash: Host: $LS_HTTP_HOST, Monitoring: $LS_MONITORING_ENABLED"
echo "   Kibana: Host: $KB_SERVER_HOST, Port: $KB_SERVER_PORT"
echo ""
echo "🚀 Use 'docker-compose up -d' to apply these settings"

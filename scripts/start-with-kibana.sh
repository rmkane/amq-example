#!/bin/bash

echo "🚀 Starting ActiveMQ + ELK Stack..."
echo ""

# Build the services
echo "📦 Building services..."
mvn clean package -DskipTests

echo ""
echo "🐳 Starting Docker services..."
docker-compose up -d

echo ""
echo "⏳ Waiting for services to be ready..."
echo "   This may take a few minutes on first run..."

# Wait for Elasticsearch
echo "   Waiting for Elasticsearch..."
until curl -s http://localhost:9200/_cluster/health > /dev/null 2>&1; do
    echo "   Elasticsearch not ready yet, waiting..."
    sleep 5
done
echo "   ✅ Elasticsearch is ready!"

# Wait for Kibana
echo "   Waiting for Kibana..."
until curl -s http://localhost:5601/api/status > /dev/null 2>&1; do
    echo "   Kibana not ready yet, waiting..."
    sleep 5
done
echo "   ✅ Kibana is ready!"

echo ""
echo "🎉 All services are ready!"
echo ""
echo "📊 Access your services:"
echo "   - Producer Service: http://localhost:8080"
echo "   - Producer Swagger UI: http://localhost:8080/swagger-ui.html"
echo "   - ActiveMQ Admin: http://localhost:8161/admin (admin/admin)"
echo "   - Kibana: http://localhost:5601"
echo "   - Elasticsearch: http://localhost:9200"
echo "   - Logstash: http://localhost:5001 (TCP/UDP), http://localhost:9600 (HTTP)"
echo ""
echo "📝 To view logs in Kibana:"
echo "   1. Open http://localhost:5601"
echo "   2. The logs-* data view is automatically created"
echo "   3. Go to Discover to view your logs"
echo "   4. New log indices will automatically get data views"
echo ""
echo "🔧 To manually run data view setup: ./scripts/auto-create-data-views.sh"
echo ""
echo "🔄 To stop all services: docker-compose down"
echo "📋 To view logs: docker-compose logs -f [service-name]"

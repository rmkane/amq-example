#!/bin/bash

echo "🔧 Setting up Kibana configuration..."
echo ""

# Wait for Kibana to be ready
echo "⏳ Waiting for Kibana to be ready..."
until curl -s http://localhost:5601/api/status > /dev/null 2>&1; do
    echo "   Kibana not ready yet, waiting..."
    sleep 5
done
echo "   ✅ Kibana is ready!"

# Wait for Elasticsearch to have data
echo "⏳ Waiting for logs to appear in Elasticsearch..."
until curl -s http://localhost:9200/_cat/indices | grep -q logs; do
    echo "   No logs indices yet, waiting..."
    sleep 5
done
echo "   ✅ Logs indices found!"

echo ""
echo "📊 Creating Kibana data view..."

# Create the logs-* data view
curl -X POST "http://localhost:5601/api/data_views/data_view" \
  -H "kbn-xsrf: true" \
  -H "Content-Type: application/json" \
  -d '{
    "data_view": {
      "title": "logs-*",
      "name": "logs-*",
      "timeFieldName": "@timestamp"
    }
  }' \
  -s | jq '.'

echo ""
echo "🎯 Setting logs-* as default data view..."

# Set as default data view
curl -X POST "http://localhost:5601/api/data_views/data_view/logs-*/default" \
  -H "kbn-xsrf: true" \
  -s | jq '.'

echo ""
echo "📋 Creating basic dashboard..."

# Create a basic dashboard
curl -X POST "http://localhost:5601/api/kibana/dashboards/import" \
  -H "kbn-xsrf: true" \
  -H "Content-Type: application/json" \
  -d '{
    "version": "8.11.0",
    "objects": [
      {
        "id": "logs-overview",
        "type": "dashboard",
        "attributes": {
          "title": "Logs Overview",
          "hits": 0,
          "description": "Overview of application logs",
          "panelsJSON": "[]",
          "optionsJSON": "{\"hidePanelTitles\":false,\"useMargins\":true}",
          "version": "1",
          "timeRestore": false,
          "kibanaSavedObjectMeta": {
            "searchSourceJSON": "{\"query\":{\"query\":\"\",\"language\":\"kuery\"},\"filter\":[]}"
          }
        },
        "references": [
          {
            "name": "logs-*",
            "type": "data-view",
            "id": "logs-*"
          }
        ]
      }
    ]
  }' \
  -s | jq '.'

echo ""
echo "🎉 Kibana setup complete!"
echo ""
echo "📊 Access your configured Kibana:"
echo "   - Main URL: http://localhost:5601"
echo "   - Discover (with logs-*): http://localhost:5601/app/discover"
echo "   - Dashboard: http://localhost:5601/app/dashboards#/view/logs-overview"
echo ""
echo "🔍 The logs-* data view is now:"
echo "   - ✅ Created automatically"
echo "   - ✅ Set as default"
echo "   - ✅ Ready to use in Discover"

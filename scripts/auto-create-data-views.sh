#!/bin/bash

echo "🔍 Checking for new log indices and creating data views..."

# Wait for Kibana to be ready
until curl -s http://kibana:5601/api/status > /dev/null 2>&1; do
    echo "   Kibana not ready yet, waiting..."
    sleep 5
done

# Wait for Elasticsearch to be ready
until curl -s http://elasticsearch:9200/_cluster/health > /dev/null 2>&1; do
    echo "   Elasticsearch not ready yet, waiting..."
    sleep 5
done

# Get all existing log indices (including test-logs-*)
echo "📊 Getting existing log indices..."
EXISTING_INDICES=$(curl -s "http://elasticsearch:9200/_cat/indices?v" | grep -E "(logs-|test-logs-)" | awk '{print $3}' | sort)

# Get all existing data views in Kibana
echo "📋 Getting existing Kibana data views..."
EXISTING_DATA_VIEWS=$(curl -s "http://kibana:5601/api/data_views" | jq -r '.data_view[]?.title // empty' 2>/dev/null)

# Check if logs-* data view exists
if echo "$EXISTING_DATA_VIEWS" | grep -q "logs-*"; then
    echo "✅ logs-* data view already exists"
else
    echo "📝 Creating logs-* data view..."
    curl -X POST "http://kibana:5601/api/data_views/data_view" \
        -H "kbn-xsrf: true" \
        -H "Content-Type: application/json" \
        -d '{
            "data_view": {
                "title": "logs-*",
                "name": "logs-*",
                "timeFieldName": "@timestamp"
            }
        }' > /dev/null 2>&1
    
    if [ $? -eq 0 ]; then
        echo "✅ logs-* data view created successfully"
    else
        echo "❌ Failed to create logs-* data view"
    fi
fi

# For each log index, check if we need to create a specific data view
for index in $EXISTING_INDICES; do
    # Extract the pattern for different log index types
    if [[ "$index" =~ ^logs-[0-9]{4}\.[0-9]{2}\.[0-9]{2}$ ]]; then
        pattern="logs-*"
    elif [[ "$index" =~ ^test-logs-[0-9]{4}\.[0-9]{2}\.[0-9]{2}$ ]]; then
        pattern="test-logs-*"
    else
        # For any other pattern, create a wildcard version
        pattern=$(echo "$index" | sed 's/-[0-9]\{4\}\.[0-9]\{2\}\.[0-9]\{2\}$/-*/')
    fi
    
    if echo "$EXISTING_DATA_VIEWS" | grep -q "^$pattern$"; then
        echo "✅ Data view for $pattern already exists"
    else
        echo "📝 Creating data view for $pattern..."
        curl -X POST "http://kibana:5601/api/data_views/data_view" \
            -H "kbn-xsrf: true" \
            -H "Content-Type: application/json" \
            -d "{
                \"data_view\": {
                    \"title\": \"$pattern\",
                    \"name\": \"$pattern\",
                    \"timeFieldName\": \"@timestamp\"
                }
            }" > /dev/null 2>&1
        
        if [ $? -eq 0 ]; then
            echo "✅ Data view for $pattern created successfully"
        else
            echo "❌ Failed to create data view for $pattern"
        fi
    fi
done

echo "🎉 Data view auto-creation complete!"
echo ""
echo "📊 Current log indices:"
echo "$EXISTING_INDICES" | while read -r index; do
    if [ -n "$index" ]; then
        echo "   - $index"
    fi
done

echo ""
echo "📋 Current data views:"
curl -s "http://kibana:5601/api/data_views" | jq -r '.data_view[]?.title // empty' | while read -r dv; do
    if [ -n "$dv" ]; then
        echo "   - $dv"
    fi
done

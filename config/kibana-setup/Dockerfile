FROM alpine:latest

# Install required packages
RUN apk add --no-cache bash curl jq

# Note: The auto-create-data-views.sh script is mounted as a volume in docker-compose.yml

# Create a startup script that runs periodically
RUN echo '#!/bin/bash' > /usr/local/bin/start.sh && \
    echo 'echo "Starting Kibana data view auto-creation service..."' >> /usr/local/bin/start.sh && \
    echo 'while true; do' >> /usr/local/bin/start.sh && \
    echo '  echo "$(date): Checking for new log indices..."' >> /usr/local/bin/start.sh && \
    echo '  /usr/local/bin/auto-create-data-views.sh' >> /usr/local/bin/start.sh && \
    echo '  echo "$(date): Waiting 5 minutes before next check..."' >> /usr/local/bin/start.sh && \
    echo '  sleep 300' >> /usr/local/bin/start.sh && \
    echo 'done' >> /usr/local/bin/start.sh && \
    chmod +x /usr/local/bin/start.sh

# Set the entrypoint
ENTRYPOINT ["/usr/local/bin/start.sh"]
